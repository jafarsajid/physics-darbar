-- CSCA Chemistry: engine items, English lessons, bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.t003', pg_temp.tid('csca_chem', 1, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.2.t003","topic":"C1.2","level":2,"contexts":[{"eq":"Fe₂O₃ + aCO → 2Fe + 3CO₂","a":3},{"eq":"aAl + 3O₂ → 2Al₂O₃","a":4},{"eq":"2KClO₃ → 2KCl + aO₂","a":3},{"eq":"C₂H₄ + aO₂ → 2CO₂ + 2H₂O","a":3},{"eq":"4FeS₂ + aO₂ → 2Fe₂O₃ + 8SO₂","a":11},{"eq":"aNa + 2H₂O → 2NaOH + H₂","a":2},{"eq":"3NO₂ + H₂O → aHNO₃ + NO","a":2},{"eq":"2Na₂O₂ + 2H₂O → aNaOH + O₂","a":4},{"eq":"Cu + aHNO₃(conc) → Cu(NO₃)₂ + 2NO₂ + 2H₂O","a":4},{"eq":"C₆H₁₂O₆ + aO₂ → 6CO₂ + 6H₂O","a":6},{"eq":"2Al + 2NaOH + 2H₂O → 2NaAlO₂ + aH₂","a":3},{"eq":"4NH₃ + 5O₂ → aNO + 6H₂O","a":4}],"variants":[{"stems":["Balance the equation: {eq}. What is the coefficient a?","In the balanced equation {eq}, a = ?"],"answer":"a","format":"int","distractors":[{"expr":"a+1","why":"Count every atom of each element on both sides again."},{"expr":"a-1","why":"Check O (or H) last: both sides must match."},{"expr":"2*a","why":"Coefficients are the smallest whole numbers that balance."}],"solution":["Count atoms of each element on both sides.","Only a = {a} makes every element balance."]}],"concept":["Change coefficients, never subscripts."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation Fe₂O₃ + aCO → 2Fe + 3CO₂, a = ?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation Fe₂O₃ + aCO → 2Fe + 3CO₂, a = ?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 3 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **B:** Coefficients are the smallest whole numbers that balance.
- **C:** Count every atom of each element on both sides again.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation C₆H₁₂O₆ + aO₂ → 6CO₂ + 6H₂O, a = ?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation C₆H₁₂O₆ + aO₂ → 6CO₂ + 6H₂O, a = ?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"6"},{"key":"c","text":"12"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 6 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **C:** Coefficients are the smallest whole numbers that balance.
- **D:** Count every atom of each element on both sides again.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation aAl + 3O₂ → 2Al₂O₃, a = ?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation aAl + 3O₂ → 2Al₂O₃, a = ?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 4 makes every element balance.

Why not the others:
- **A:** Count every atom of each element on both sides again.
- **C:** Coefficients are the smallest whole numbers that balance.
- **D:** Check O (or H) last: both sides must match.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation Cu + aHNO₃(conc) → Cu(NO₃)₂ + 2NO₂ + 2H₂O, a = ?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation Cu + aHNO₃(conc) → Cu(NO₃)₂ + 2NO₂ + 2H₂O, a = ?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 4 makes every element balance.

Why not the others:
- **B:** Count every atom of each element on both sides again.
- **C:** Check O (or H) last: both sides must match.
- **D:** Coefficients are the smallest whole numbers that balance.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: 3NO₂ + H₂O → aHNO₃ + NO. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: 3NO₂ + H₂O → aHNO₃ + NO. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 2 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **B:** Count every atom of each element on both sides again.
- **D:** Coefficients are the smallest whole numbers that balance.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: C₂H₄ + aO₂ → 2CO₂ + 2H₂O. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: C₂H₄ + aO₂ → 2CO₂ + 2H₂O. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 3 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **B:** Count every atom of each element on both sides again.
- **C:** Coefficients are the smallest whole numbers that balance.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation aNa + 2H₂O → 2NaOH + H₂, a = ?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation aNa + 2H₂O → 2NaOH + H₂, a = ?$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 2 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **B:** Coefficients are the smallest whole numbers that balance.
- **D:** Count every atom of each element on both sides again.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: 4NH₃ + 5O₂ → aNO + 6H₂O. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: 4NH₃ + 5O₂ → aNO + 6H₂O. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 4 makes every element balance.

Why not the others:
- **A:** Check O (or H) last: both sides must match.
- **B:** Count every atom of each element on both sides again.
- **C:** Coefficients are the smallest whole numbers that balance.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: Cu + aHNO₃(conc) → Cu(NO₃)₂ + 2NO₂ + 2H₂O. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: Cu + aHNO₃(conc) → Cu(NO₃)₂ + 2NO₂ + 2H₂O. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 4 makes every element balance.

Why not the others:
- **A:** Coefficients are the smallest whole numbers that balance.
- **C:** Count every atom of each element on both sides again.
- **D:** Check O (or H) last: both sides must match.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: 4FeS₂ + aO₂ → 2Fe₂O₃ + 8SO₂. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"22"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: 4FeS₂ + aO₂ → 2Fe₂O₃ + 8SO₂. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"11"},{"key":"c","text":"22"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 11 makes every element balance.

Why not the others:
- **A:** Count every atom of each element on both sides again.
- **C:** Coefficients are the smallest whole numbers that balance.
- **D:** Check O (or H) last: both sides must match.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: C₆H₁₂O₆ + aO₂ → 6CO₂ + 6H₂O. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: C₆H₁₂O₆ + aO₂ → 6CO₂ + 6H₂O. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 6 makes every element balance.

Why not the others:
- **A:** Count every atom of each element on both sides again.
- **B:** Coefficients are the smallest whole numbers that balance.
- **C:** Check O (or H) last: both sides must match.

> Change coefficients, never subscripts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Balance the equation: aNa + 2H₂O → 2NaOH + H₂. What is the coefficient a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Balance the equation: aNa + 2H₂O → 2NaOH + H₂. What is the coefficient a?$j$ and x.options = $j$[{"key":"a","text":"4"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Count atoms of each element on both sides.
Only a = 2 makes every element balance.

Why not the others:
- **A:** Coefficients are the smallest whole numbers that balance.
- **B:** Check O (or H) last: both sides must match.
- **D:** Count every atom of each element on both sides again.

> Change coefficients, never subscripts.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.p001', pg_temp.tid('csca_chem', 1, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.2.p001","topic":"C1.2","level":2,"stems":{"pick_true":["Which chemical formula or equation is written correctly?"],"pick_false":["Which chemical formula or equation is NOT written correctly?"]},"true":[{"text":"Aluminium oxide: Al₂O₃","why":"Al³⁺ and O²⁻ → 2 : 3."},{"text":"Ammonium sulfate: (NH₄)₂SO₄","why":"NH₄⁺ ×2 balances SO₄²⁻."},{"text":"2NaHCO₃ →(Δ) Na₂CO₃ + H₂O + CO₂↑","why":"Balanced, with conditions."},{"text":"Fe + CuSO₄ → FeSO₄ + Cu","why":"Fe gives Fe²⁺."},{"text":"Calcium hydroxide: Ca(OH)₂","why":"Ca²⁺ needs two OH⁻."},{"text":"3Fe + 2O₂ →(ignite) Fe₃O₄","why":"Iron burns in O₂ to Fe₃O₄."}],"false":[{"text":"Aluminium chloride: AlCl₂","why":"Al is +3: AlCl₃."},{"text":"2Fe + 6HCl → 2FeCl₃ + 3H₂↑","why":"Fe + HCl gives FeCl₂."},{"text":"Sodium sulfate: NaSO₄","why":"Na₂SO₄."},{"text":"Cu + H₂SO₄(dil) → CuSO₄ + H₂↑","why":"No reaction."},{"text":"Magnesium nitrate: MgNO₃","why":"Mg(NO₃)₂."},{"text":"4Fe + 3O₂ →(ignite) 2Fe₂O₃","why":"Burning in O₂ gives Fe₃O₄."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q005', pg_temp.tid('csca_chem', 1, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q005","topic":"C1.2","level":2,"stems":["In which species does Cl have the highest oxidation number?"],"options":["HClO₄","KClO₃","NaClO","Cl₂"],"answer":0,"why_wrong":{"1":"+5.","2":"+1.","3":"0."},"explanation":["HClO₄: +1 + x − 8 = 0 → x = +7."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In which species does Cl have the highest oxidation number?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"NaClO"},{"key":"b","text":"Cl₂"},{"key":"c","text":"KClO₃"},{"key":"d","text":"HClO₄"}]$j$::jsonb, 'engine:C1.2.q005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In which species does Cl have the highest oxidation number?$j$ and x.options = $j$[{"key":"a","text":"NaClO"},{"key":"b","text":"Cl₂"},{"key":"c","text":"KClO₃"},{"key":"d","text":"HClO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$HClO₄: +1 + x − 8 = 0 → x = +7.

Why not the others:
- **A:** +1.
- **B:** 0.
- **C:** +5.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q006', pg_temp.tid('csca_chem', 1, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q006","topic":"C1.2","level":1,"stems":["Which is the correct ionisation equation?"],"options":["NaHCO₃ → Na⁺ + HCO₃⁻","NaHCO₃ → Na⁺ + H⁺ + CO₃²⁻","H₂SO₄ → H₂⁺ + SO₄²⁻","CH₃COOH → CH₃COO⁻ + H⁺ (complete)"],"answer":0,"why_wrong":{"1":"HCO₃⁻ stays together (weak acid ion).","2":"Two separate H⁺: 2H⁺.","3":"Weak acid: use ⇌."},"explanation":["Sodium hydrogencarbonate gives Na⁺ and HCO₃⁻."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t006', pg_temp.tid('csca_chem', 1, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.4.t006","topic":"C1.4","level":2,"contexts":[{"f":"Na₂SO₄","M":142,"k":2,"ion":"Na⁺"},{"f":"CaCl₂","M":111,"k":2,"ion":"Cl⁻"},{"f":"AlCl₃","M":133.5,"k":3,"ion":"Cl⁻"},{"f":"Fe₂(SO₄)₃","M":400,"k":3,"ion":"SO₄²⁻"},{"f":"K₂CO₃","M":138,"k":2,"ion":"K⁺"}],"vars":{"c":{"set":[0.1,0.2,0.5]},"V":{"set":[100,200,500,1000]}},"derived":{"n":"c*V/1000*k"},"variants":[{"stems":["How many moles of {ion} are in {V} mL of {c} mol/L {f} solution?"],"answer":"n","unit":"mol","format":"auto","distractors":[{"expr":"c*V/1000","why":"Each {f} gives {k} {ion}."},{"expr":"c*k","why":"Multiply by the volume in L."},{"expr":"c*V*k","why":"Change mL to L."}],"solution":["n({f}) = cV = {c} × {=V/1000} = {=c*V/1000} mol.","{ion}: × {k} → {n} mol."]},{"stems":["What is c({ion}) in {c} mol/L {f} solution?"],"answer":"c*k","unit":"mol/L","format":"auto","distractors":[{"expr":"c","why":"Each formula unit gives {k} {ion}."},{"expr":"c/k","why":"Multiply, don't divide."},{"expr":"c*(k+1)","why":"Count only {ion}."}],"solution":["c({ion}) = {k} × {c} = {=c*k} mol/L (volume doesn't matter)."]}],"concept":["Ion concentration = salt concentration × number of that ion per formula."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Cl⁻) in 0.1 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.3 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Cl⁻) in 0.1 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.3 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c(Cl⁻) = 2 × 0.1 = 0.2 mol/L (volume doesn't matter).

Why not the others:
- **B:** Count only Cl⁻.
- **C:** Multiply, don't divide.
- **D:** Each formula unit gives 2 Cl⁻.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Na⁺ are in 100 mL of 0.1 mol/L Na₂SO₄ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol"},{"key":"b","text":"0.02 mol"},{"key":"c","text":"0.01 mol"},{"key":"d","text":"20 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Na⁺ are in 100 mL of 0.1 mol/L Na₂SO₄ solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol"},{"key":"b","text":"0.02 mol"},{"key":"c","text":"0.01 mol"},{"key":"d","text":"20 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(Na₂SO₄) = cV = 0.1 × 0.1 = 0.01 mol.
Na⁺: × 2 → 0.02 mol.

Why not the others:
- **A:** Multiply by the volume in L.
- **C:** Each Na₂SO₄ gives 2 Na⁺.
- **D:** Change mL to L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 500 mL of 0.2 mol/L AlCl₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.3 mol"},{"key":"b","text":"0.6 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"300 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 500 mL of 0.2 mol/L AlCl₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.3 mol"},{"key":"b","text":"0.6 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"300 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(AlCl₃) = cV = 0.2 × 0.5 = 0.1 mol.
Cl⁻: × 3 → 0.3 mol.

Why not the others:
- **B:** Multiply by the volume in L.
- **C:** Each AlCl₃ gives 3 Cl⁻.
- **D:** Change mL to L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(K⁺) in 0.2 mol/L K₂CO₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 mol/L"},{"key":"b","text":"0.6 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(K⁺) in 0.2 mol/L K₂CO₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.4 mol/L"},{"key":"b","text":"0.6 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c(K⁺) = 2 × 0.2 = 0.4 mol/L (volume doesn't matter).

Why not the others:
- **B:** Count only K⁺.
- **C:** Multiply, don't divide.
- **D:** Each formula unit gives 2 K⁺.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Na⁺ are in 200 mL of 0.1 mol/L Na₂SO₄ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.02 mol"},{"key":"b","text":"0.04 mol"},{"key":"c","text":"40 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Na⁺ are in 200 mL of 0.1 mol/L Na₂SO₄ solution?$j$ and x.options = $j$[{"key":"a","text":"0.02 mol"},{"key":"b","text":"0.04 mol"},{"key":"c","text":"40 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(Na₂SO₄) = cV = 0.1 × 0.2 = 0.02 mol.
Na⁺: × 2 → 0.04 mol.

Why not the others:
- **A:** Each Na₂SO₄ gives 2 Na⁺.
- **C:** Change mL to L.
- **D:** Multiply by the volume in L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(K⁺) in 0.1 mol/L K₂CO₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.3 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(K⁺) in 0.1 mol/L K₂CO₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.3 mol/L"},{"key":"c","text":"0.05 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c(K⁺) = 2 × 0.1 = 0.2 mol/L (volume doesn't matter).

Why not the others:
- **B:** Count only K⁺.
- **C:** Multiply, don't divide.
- **D:** Each formula unit gives 2 K⁺.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Cl⁻) in 0.5 mol/L AlCl₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1.5 mol/L"},{"key":"d","text":"$\\frac{1}{6}$ mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Cl⁻) in 0.5 mol/L AlCl₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1.5 mol/L"},{"key":"d","text":"$\\frac{1}{6}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c(Cl⁻) = 3 × 0.5 = 1.5 mol/L (volume doesn't matter).

Why not the others:
- **A:** Each formula unit gives 3 Cl⁻.
- **B:** Count only Cl⁻.
- **D:** Multiply, don't divide.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of SO₄²⁻ are in 500 mL of 0.2 mol/L Fe₂(SO₄)₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"300 mol"},{"key":"b","text":"0.6 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"0.3 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of SO₄²⁻ are in 500 mL of 0.2 mol/L Fe₂(SO₄)₃ solution?$j$ and x.options = $j$[{"key":"a","text":"300 mol"},{"key":"b","text":"0.6 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"0.3 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n(Fe₂(SO₄)₃) = cV = 0.2 × 0.5 = 0.1 mol.
SO₄²⁻: × 3 → 0.3 mol.

Why not the others:
- **A:** Change mL to L.
- **B:** Multiply by the volume in L.
- **C:** Each Fe₂(SO₄)₃ gives 3 SO₄²⁻.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Na⁺ are in 1000 mL of 0.5 mol/L Na₂SO₄ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1000 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Na⁺ are in 1000 mL of 0.5 mol/L Na₂SO₄ solution?$j$ and x.options = $j$[{"key":"a","text":"1000 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n(Na₂SO₄) = cV = 0.5 × 1 = 0.5 mol.
Na⁺: × 2 → 1 mol.

Why not the others:
- **A:** Change mL to L.
- **B:** A common slip value — recheck each step.
- **C:** Each Na₂SO₄ gives 2 Na⁺.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(SO₄²⁻) in 0.1 mol/L Fe₂(SO₄)₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 mol/L"},{"key":"b","text":"0.1 mol/L"},{"key":"c","text":"0.3 mol/L"},{"key":"d","text":"0.6 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(SO₄²⁻) in 0.1 mol/L Fe₂(SO₄)₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.4 mol/L"},{"key":"b","text":"0.1 mol/L"},{"key":"c","text":"0.3 mol/L"},{"key":"d","text":"0.6 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c(SO₄²⁻) = 3 × 0.1 = 0.3 mol/L (volume doesn't matter).

Why not the others:
- **A:** Count only SO₄²⁻.
- **B:** Each formula unit gives 3 SO₄²⁻.
- **D:** A common slip value — recheck each step.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Cl⁻) in 0.5 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"0.25 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1.5 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Cl⁻) in 0.5 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"0.25 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"1.5 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c(Cl⁻) = 2 × 0.5 = 1 mol/L (volume doesn't matter).

Why not the others:
- **B:** Multiply, don't divide.
- **C:** Each formula unit gives 2 Cl⁻.
- **D:** Count only Cl⁻.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 500 mL of 0.5 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.25 mol"},{"key":"b","text":"500 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 500 mL of 0.5 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.25 mol"},{"key":"b","text":"500 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"1 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(CaCl₂) = cV = 0.5 × 0.5 = 0.25 mol.
Cl⁻: × 2 → 0.5 mol.

Why not the others:
- **A:** Each CaCl₂ gives 2 Cl⁻.
- **B:** Change mL to L.
- **D:** Multiply by the volume in L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of SO₄²⁻ are in 200 mL of 0.2 mol/L Fe₂(SO₄)₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 mol"},{"key":"b","text":"120 mol"},{"key":"c","text":"0.6 mol"},{"key":"d","text":"0.12 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of SO₄²⁻ are in 200 mL of 0.2 mol/L Fe₂(SO₄)₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.04 mol"},{"key":"b","text":"120 mol"},{"key":"c","text":"0.6 mol"},{"key":"d","text":"0.12 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n(Fe₂(SO₄)₃) = cV = 0.2 × 0.2 = 0.04 mol.
SO₄²⁻: × 3 → 0.12 mol.

Why not the others:
- **A:** Each Fe₂(SO₄)₃ gives 3 SO₄²⁻.
- **B:** Change mL to L.
- **C:** Multiply by the volume in L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Cl⁻) in 0.2 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.1 mol/L"},{"key":"b","text":"0.4 mol/L"},{"key":"c","text":"0.6 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Cl⁻) in 0.2 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L"},{"key":"b","text":"0.4 mol/L"},{"key":"c","text":"0.6 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c(Cl⁻) = 2 × 0.2 = 0.4 mol/L (volume doesn't matter).

Why not the others:
- **A:** Multiply, don't divide.
- **C:** Count only Cl⁻.
- **D:** Each formula unit gives 2 Cl⁻.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Cl⁻) in 0.2 mol/L AlCl₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.6 mol/L"},{"key":"d","text":"1.2 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Cl⁻) in 0.2 mol/L AlCl₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.6 mol/L"},{"key":"d","text":"1.2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c(Cl⁻) = 3 × 0.2 = 0.6 mol/L (volume doesn't matter).

Why not the others:
- **A:** Each formula unit gives 3 Cl⁻.
- **B:** Count only Cl⁻.
- **D:** A common slip value — recheck each step.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is c(Na⁺) in 0.1 mol/L Na₂SO₄ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"0.3 mol/L"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is c(Na⁺) in 0.1 mol/L Na₂SO₄ solution?$j$ and x.options = $j$[{"key":"a","text":"0.05 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"0.1 mol/L"},{"key":"d","text":"0.3 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c(Na⁺) = 2 × 0.1 = 0.2 mol/L (volume doesn't matter).

Why not the others:
- **A:** Multiply, don't divide.
- **C:** Each formula unit gives 2 Na⁺.
- **D:** Count only Na⁺.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 1000 mL of 0.1 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"200 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"0.4 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 1000 mL of 0.1 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol"},{"key":"b","text":"200 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"0.4 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(CaCl₂) = cV = 0.1 × 1 = 0.1 mol.
Cl⁻: × 2 → 0.2 mol.

Why not the others:
- **A:** Each CaCl₂ gives 2 Cl⁻.
- **B:** Change mL to L.
- **D:** A common slip value — recheck each step.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of SO₄²⁻ are in 500 mL of 0.1 mol/L Fe₂(SO₄)₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 mol"},{"key":"b","text":"150 mol"},{"key":"c","text":"0.15 mol"},{"key":"d","text":"0.3 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of SO₄²⁻ are in 500 mL of 0.1 mol/L Fe₂(SO₄)₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.05 mol"},{"key":"b","text":"150 mol"},{"key":"c","text":"0.15 mol"},{"key":"d","text":"0.3 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(Fe₂(SO₄)₃) = cV = 0.1 × 0.5 = 0.05 mol.
SO₄²⁻: × 3 → 0.15 mol.

Why not the others:
- **A:** Each Fe₂(SO₄)₃ gives 3 SO₄²⁻.
- **B:** Change mL to L.
- **D:** Multiply by the volume in L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of K⁺ are in 100 mL of 0.1 mol/L K₂CO₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"20 mol"},{"key":"b","text":"0.01 mol"},{"key":"c","text":"0.02 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of K⁺ are in 100 mL of 0.1 mol/L K₂CO₃ solution?$j$ and x.options = $j$[{"key":"a","text":"20 mol"},{"key":"b","text":"0.01 mol"},{"key":"c","text":"0.02 mol"},{"key":"d","text":"0.2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(K₂CO₃) = cV = 0.1 × 0.1 = 0.01 mol.
K⁺: × 2 → 0.02 mol.

Why not the others:
- **A:** Change mL to L.
- **B:** Each K₂CO₃ gives 2 K⁺.
- **D:** Multiply by the volume in L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Na⁺ are in 1000 mL of 0.2 mol/L Na₂SO₄ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol"},{"key":"b","text":"400 mol"},{"key":"c","text":"0.4 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Na⁺ are in 1000 mL of 0.2 mol/L Na₂SO₄ solution?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol"},{"key":"b","text":"400 mol"},{"key":"c","text":"0.4 mol"},{"key":"d","text":"0.8 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(Na₂SO₄) = cV = 0.2 × 1 = 0.2 mol.
Na⁺: × 2 → 0.4 mol.

Why not the others:
- **A:** Each Na₂SO₄ gives 2 Na⁺.
- **B:** Change mL to L.
- **D:** A common slip value — recheck each step.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 100 mL of 0.2 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 mol"},{"key":"b","text":"0.4 mol"},{"key":"c","text":"0.02 mol"},{"key":"d","text":"40 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 100 mL of 0.2 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.04 mol"},{"key":"b","text":"0.4 mol"},{"key":"c","text":"0.02 mol"},{"key":"d","text":"40 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(CaCl₂) = cV = 0.2 × 0.1 = 0.02 mol.
Cl⁻: × 2 → 0.04 mol.

Why not the others:
- **B:** Multiply by the volume in L.
- **C:** Each CaCl₂ gives 2 Cl⁻.
- **D:** Change mL to L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 100 mL of 0.1 mol/L CaCl₂ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.02 mol"},{"key":"b","text":"20 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"0.01 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 100 mL of 0.1 mol/L CaCl₂ solution?$j$ and x.options = $j$[{"key":"a","text":"0.02 mol"},{"key":"b","text":"20 mol"},{"key":"c","text":"0.2 mol"},{"key":"d","text":"0.01 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(CaCl₂) = cV = 0.1 × 0.1 = 0.01 mol.
Cl⁻: × 2 → 0.02 mol.

Why not the others:
- **B:** Change mL to L.
- **C:** Multiply by the volume in L.
- **D:** Each CaCl₂ gives 2 Cl⁻.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of K⁺ are in 500 mL of 0.5 mol/L K₂CO₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.25 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"500 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of K⁺ are in 500 mL of 0.5 mol/L K₂CO₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.25 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"500 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(K₂CO₃) = cV = 0.5 × 0.5 = 0.25 mol.
K⁺: × 2 → 0.5 mol.

Why not the others:
- **A:** Each K₂CO₃ gives 2 K⁺.
- **B:** Multiply by the volume in L.
- **D:** Change mL to L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many moles of Cl⁻ are in 1000 mL of 0.1 mol/L AlCl₃ solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.6 mol"},{"key":"b","text":"0.3 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"300 mol"}]$j$::jsonb, 'engine:C1.4.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many moles of Cl⁻ are in 1000 mL of 0.1 mol/L AlCl₃ solution?$j$ and x.options = $j$[{"key":"a","text":"0.6 mol"},{"key":"b","text":"0.3 mol"},{"key":"c","text":"0.1 mol"},{"key":"d","text":"300 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(AlCl₃) = cV = 0.1 × 1 = 0.1 mol.
Cl⁻: × 3 → 0.3 mol.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Each AlCl₃ gives 3 Cl⁻.
- **D:** Change mL to L.

> Ion concentration = salt concentration × number of that ion per formula.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p005', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p005","topic":"C2.1","level":2,"stems":{"pick_true":["Which statement about carbon, silicon and their compounds is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"SiO₂ is used to make optical fibres.","why":"High transparency."},{"text":"Silicon is used in solar cells and chips.","why":"Semiconductor."},{"text":"SiO₂ reacts with HF.","why":"That is how glass is etched."},{"text":"CO is poisonous because it binds haemoglobin.","why":"Blocks O₂ transport."},{"text":"Na₂SiO₃ solution can be used as a fire-proofing agent.","why":"Water glass."}],"false":[{"text":"SiO₂ dissolves in water to form H₂SiO₃.","why":"SiO₂ is insoluble in water."},{"text":"SiO₂ reacts with hydrochloric acid.","why":"Only HF reacts."},{"text":"Silicon is the main material of optical fibres.","why":"Fibres are SiO₂; chips are Si."},{"text":"Glass bottles are suitable for storing NaOH with a glass stopper.","why":"NaOH + SiO₂ glues the stopper; use rubber."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p006', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p006","topic":"C2.1","level":3,"stems":{"pick_true":["Which transformation can be done in ONE step?"],"pick_false":["Which transformation can NOT be done in one step?"]},"true":[{"text":"Fe → FeCl₃","why":"Burn in Cl₂."},{"text":"Na → Na₂O₂","why":"Burn in O₂."},{"text":"SO₂ → H₂SO₃","why":"Dissolve in water."},{"text":"Cl₂ → NaClO","why":"React with NaOH."},{"text":"NH₃ → NO","why":"Catalytic oxidation."}],"false":[{"text":"SiO₂ → H₂SiO₃","why":"SiO₂ does not react with water."},{"text":"Al₂O₃ → Al(OH)₃","why":"Al₂O₃ does not react with water."},{"text":"S → SO₃","why":"S burns only to SO₂."},{"text":"N₂ → NO₂","why":"N₂ gives NO first."},{"text":"CuO → Cu(OH)₂","why":"CuO does not react with water."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe → FeCl₃"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"Fe → FeCl₃"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Burn in Cl₂.

Why not the others:
- **B:** False: Al₂O₃ does not react with water.
- **C:** False: CuO does not react with water.
- **D:** False: N₂ gives NO first.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CuO → Cu(OH)₂"},{"key":"b","text":"SO₂ → H₂SO₃"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"CuO → Cu(OH)₂"},{"key":"b","text":"SO₂ → H₂SO₃"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CuO does not react with water.

Why not the others:
- **B:** True: Dissolve in water.
- **C:** True: Burn in Cl₂.
- **D:** True: React with NaOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Al₂O₃ does not react with water.

Why not the others:
- **A:** True: Catalytic oxidation.
- **B:** True: Burn in Cl₂.
- **C:** True: Dissolve in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: React with NaOH.

Why not the others:
- **A:** False: N₂ gives NO first.
- **B:** False: SiO₂ does not react with water.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: N₂ gives NO first.

Why not the others:
- **A:** True: React with NaOH.
- **B:** True: Burn in Cl₂.
- **D:** True: Catalytic oxidation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"NH₃ → NO"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"NH₃ → NO"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: SiO₂ does not react with water.

Why not the others:
- **B:** True: Catalytic oxidation.
- **C:** True: Dissolve in water.
- **D:** True: React with NaOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CuO → Cu(OH)₂"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"Na → Na₂O₂"},{"key":"d","text":"S → SO₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"CuO → Cu(OH)₂"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"Na → Na₂O₂"},{"key":"d","text":"S → SO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Burn in O₂.

Why not the others:
- **A:** False: CuO does not react with water.
- **B:** False: Al₂O₃ does not react with water.
- **D:** False: S burns only to SO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Al₂O₃ → Al(OH)₃"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃ → Al(OH)₃"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Burn in Cl₂.

Why not the others:
- **A:** False: Al₂O₃ does not react with water.
- **B:** False: SiO₂ does not react with water.
- **D:** False: N₂ gives NO first.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"SiO₂ → H₂SiO₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"SiO₂ → H₂SiO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SiO₂ does not react with water.

Why not the others:
- **A:** True: React with NaOH.
- **B:** True: Burn in O₂.
- **C:** True: Burn in Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"NH₃ → NO"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"Fe → FeCl₃"},{"key":"c","text":"NH₃ → NO"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: S burns only to SO₂.

Why not the others:
- **B:** True: Burn in Cl₂.
- **C:** True: Catalytic oxidation.
- **D:** True: React with NaOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"S → SO₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"S → SO₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Burn in O₂.

Why not the others:
- **A:** False: SiO₂ does not react with water.
- **C:** False: S burns only to SO₂.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"SiO₂ → H₂SiO₃"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"SiO₂ → H₂SiO₃"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: React with NaOH.

Why not the others:
- **B:** False: Al₂O₃ does not react with water.
- **C:** False: SiO₂ does not react with water.
- **D:** False: N₂ gives NO first.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Al₂O₃ → Al(OH)₃"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Fe → FeCl₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"Al₂O₃ → Al(OH)₃"},{"key":"b","text":"Na → Na₂O₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Fe → FeCl₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Al₂O₃ does not react with water.

Why not the others:
- **B:** True: Burn in O₂.
- **C:** True: Dissolve in water.
- **D:** True: Burn in Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"N₂ → NO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Catalytic oxidation.

Why not the others:
- **B:** False: S burns only to SO₂.
- **C:** False: CuO does not react with water.
- **D:** False: N₂ gives NO first.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"Al₂O₃ → Al(OH)₃"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"Al₂O₃ → Al(OH)₃"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Catalytic oxidation.

Why not the others:
- **A:** False: N₂ gives NO first.
- **B:** False: S burns only to SO₂.
- **C:** False: Al₂O₃ does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"NH₃ → NO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Catalytic oxidation.

Why not the others:
- **A:** False: SiO₂ does not react with water.
- **B:** False: S burns only to SO₂.
- **C:** False: N₂ gives NO first.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Dissolve in water.

Why not the others:
- **B:** False: SiO₂ does not react with water.
- **C:** False: N₂ gives NO first.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"SO₂ → H₂SO₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ → H₂SiO₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"CuO → Cu(OH)₂"},{"key":"d","text":"SO₂ → H₂SO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Dissolve in water.

Why not the others:
- **A:** False: SiO₂ does not react with water.
- **B:** False: S burns only to SO₂.
- **C:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"Al₂O₃ → Al(OH)₃"},{"key":"c","text":"N₂ → NO₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Dissolve in water.

Why not the others:
- **B:** False: Al₂O₃ does not react with water.
- **C:** False: N₂ gives NO first.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na → Na₂O₂"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"SiO₂ → H₂SiO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"Na → Na₂O₂"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"SiO₂ → H₂SiO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Burn in O₂.

Why not the others:
- **B:** False: S burns only to SO₂.
- **C:** False: SiO₂ does not react with water.
- **D:** False: Al₂O₃ does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe → FeCl₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"SO₂ → H₂SO₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"Fe → FeCl₃"},{"key":"b","text":"S → SO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"SO₂ → H₂SO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: S burns only to SO₂.

Why not the others:
- **A:** True: Burn in Cl₂.
- **C:** True: React with NaOH.
- **D:** True: Dissolve in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Dissolve in water.

Why not the others:
- **A:** False: S burns only to SO₂.
- **B:** False: N₂ gives NO first.
- **D:** False: Al₂O₃ does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Dissolve in water.

Why not the others:
- **A:** False: S burns only to SO₂.
- **B:** False: N₂ gives NO first.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"Na → Na₂O₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"NH₃ → NO"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"Na → Na₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: SiO₂ does not react with water.

Why not the others:
- **A:** True: Catalytic oxidation.
- **C:** True: React with NaOH.
- **D:** True: Burn in O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na → Na₂O₂"},{"key":"b","text":"NH₃ → NO"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"Na → Na₂O₂"},{"key":"b","text":"NH₃ → NO"},{"key":"c","text":"Fe → FeCl₃"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: CuO does not react with water.

Why not the others:
- **A:** True: Burn in O₂.
- **B:** True: Catalytic oxidation.
- **C:** True: Burn in Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"NH₃ → NO"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"SO₂ → H₂SO₃"},{"key":"b","text":"N₂ → NO₂"},{"key":"c","text":"NH₃ → NO"},{"key":"d","text":"Cl₂ → NaClO"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: N₂ gives NO first.

Why not the others:
- **A:** True: Dissolve in water.
- **C:** True: Catalytic oxidation.
- **D:** True: React with NaOH.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"CuO → Cu(OH)₂"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"S → SO₃"},{"key":"b","text":"CuO → Cu(OH)₂"},{"key":"c","text":"Cl₂ → NaClO"},{"key":"d","text":"Al₂O₃ → Al(OH)₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: React with NaOH.

Why not the others:
- **A:** False: S burns only to SO₂.
- **B:** False: CuO does not react with water.
- **D:** False: Al₂O₃ does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can NOT be done in one step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"Cl₂ → NaClO"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Na → Na₂O₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can NOT be done in one step?$j$ and x.options = $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"Cl₂ → NaClO"},{"key":"c","text":"SO₂ → H₂SO₃"},{"key":"d","text":"Na → Na₂O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: N₂ gives NO first.

Why not the others:
- **B:** True: React with NaOH.
- **C:** True: Dissolve in water.
- **D:** True: Burn in O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Na → Na₂O₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"N₂ → NO₂"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Na → Na₂O₂"},{"key":"d","text":"CuO → Cu(OH)₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Burn in O₂.

Why not the others:
- **A:** False: N₂ gives NO first.
- **B:** False: SiO₂ does not react with water.
- **D:** False: CuO does not react with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which transformation can be done in ONE step?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Al₂O₃ → Al(OH)₃"},{"key":"d","text":"S → SO₃"}]$j$::jsonb, 'engine:C2.1.p006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which transformation can be done in ONE step?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ → NaClO"},{"key":"b","text":"SiO₂ → H₂SiO₃"},{"key":"c","text":"Al₂O₃ → Al(OH)₃"},{"key":"d","text":"S → SO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: React with NaOH.

Why not the others:
- **B:** False: SiO₂ does not react with water.
- **C:** False: Al₂O₃ does not react with water.
- **D:** False: S burns only to SO₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.t001', pg_temp.tid('csca_chem', 2, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C2.2.t001","topic":"C2.2","level":2,"contexts":[{"f":"CH₄","x":1,"y":4},{"f":"C₂H₆","x":2,"y":6},{"f":"C₂H₄","x":2,"y":4},{"f":"C₃H₈","x":3,"y":8},{"f":"C₂H₂","x":2,"y":2},{"f":"C₃H₆","x":3,"y":6},{"f":"C₄H₁₀","x":4,"y":10}],"vars":{"n":{"set":[1,2]}},"variants":[{"stems":["How many moles of O₂ are needed to burn {n} mol of {f} completely?"],"answer":"n*(x+y/4)","unit":"mol","format":"auto","distractors":[{"expr":"n*(x+y/2)","why":"Each H₂O uses ½ O₂: y H atoms need y/4 O₂."},{"expr":"n*x","why":"H also burns: + y/4."},{"expr":"n*(2*x+y/2)","why":"That counts O ATOMS; divide by 2 for O₂."}],"solution":["CₓHᵧ + (x + y/4) O₂ → x CO₂ + y/2 H₂O.","x = {x}, y = {y}: {=x+y/4} mol O₂ per mol → {=n*(x+y/4)} mol."]},{"stems":["{n} mol of {f} burns completely. What volume of CO₂ forms at STP?"],"answer":"n*x*22.4","unit":"L","format":"dec2","distractors":[{"expr":"n*22.4","why":"Each molecule has {x} C atoms → {x} CO₂."},{"expr":"n*y/2*22.4","why":"That is the water (as if a gas)."},{"expr":"n*x*24","why":"Vm at STP = 22.4 L/mol."}],"solution":["C atoms are conserved: {n} × {x} = {=n*x} mol CO₂.","V = {=n*x} × 22.4 = {=n*x*22.4} L."]}],"concept":["CₓHᵧ needs x + y/4 mol O₂."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q006', pg_temp.tid('csca_chem', 2, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q006","topic":"C2.2","level":2,"stems":["Which pair are isomers?"],"options":["CH₃CH₂OH and CH₃OCH₃","CH₄ and C₂H₆","O₂ and O₃","¹²C and ¹⁴C"],"answer":0,"why_wrong":{"1":"Homologues (differ by CH₂).","2":"Allotropes.","3":"Isotopes."},"explanation":["Both C₂H₆O, different structures."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which pair are isomers?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CH₃CH₂OH and CH₃OCH₃"}]$j$::jsonb, 'engine:C2.2.q006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which pair are isomers?$j$ and x.options = $j$[{"key":"a","text":"CH₄ and C₂H₆"},{"key":"b","text":"O₂ and O₃"},{"key":"c","text":"¹²C and ¹⁴C"},{"key":"d","text":"CH₃CH₂OH and CH₃OCH₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Both C₂H₆O, different structures.

Why not the others:
- **A:** Homologues (differ by CH₂).
- **B:** Allotropes.
- **C:** Isotopes.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.p003', pg_temp.tid('csca_chem', 2, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.2.p003","topic":"C2.2","level":2,"stems":{"pick_true":["Which statement about everyday organic substances is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"Oils and fats are hydrolysed in NaOH to make soap.","why":"Saponification."},{"text":"Proteins coagulate when heated or in heavy-metal salts.","why":"Denaturation."},{"text":"Starch turns iodine solution blue.","why":"Starch test."},{"text":"75% ethanol is used to disinfect.","why":"Denatures proteins of microbes."},{"text":"PVC and polyethylene are made by addition polymerisation.","why":"From C=C monomers."}],"false":[{"text":"Starch and cellulose are isomers.","why":"n differs: not the same formula."},{"text":"Proteins contain only C, H and O.","why":"Also N (and S…)."},{"text":"Fats are polymers.","why":"Fats are not polymers (small molecules)."},{"text":"Glucose can be hydrolysed.","why":"It is a monosaccharide."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.t003', pg_temp.tid('csca_chem', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.1.t003","topic":"C3.1","level":2,"contexts":[{"Z":11,"p":3,"g":"IA"},{"Z":12,"p":3,"g":"IIA"},{"Z":13,"p":3,"g":"IIIA"},{"Z":14,"p":3,"g":"IVA"},{"Z":15,"p":3,"g":"VA"},{"Z":16,"p":3,"g":"VIA"},{"Z":17,"p":3,"g":"VIIA"},{"Z":7,"p":2,"g":"VA"},{"Z":8,"p":2,"g":"VIA"},{"Z":9,"p":2,"g":"VIIA"},{"Z":19,"p":4,"g":"IA"},{"Z":20,"p":4,"g":"IIA"},{"Z":6,"p":2,"g":"IVA"}],"variants":[{"stems":["An element has atomic number {Z}. Where is it in the periodic table?"],"answer_text":"period {p}, group {g}","distractors":[{"text":"period {=p+1}, group {g}","why":"Period = number of electron shells."},{"text":"period {=p-1}, group {g}","why":"Write the electron arrangement: count the shells."},{"text":"period {p}, group 0","why":"Group = number of outer electrons (main groups)."}],"solution":["Write 2, 8, 8 … arrangement for Z = {Z}.","Shells = {p} → period {p}; outer electrons → group {g}."]}],"concept":["Period = shells; main group = outer electrons."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 6. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 1, group IVA"},{"key":"b","text":"period 2, group IVA"},{"key":"c","text":"period 2, group 0"},{"key":"d","text":"period 3, group IVA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 6. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 1, group IVA"},{"key":"b","text":"period 2, group IVA"},{"key":"c","text":"period 2, group 0"},{"key":"d","text":"period 3, group IVA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 6.
Shells = 2 → period 2; outer electrons → group IVA.

Why not the others:
- **A:** Write the electron arrangement: count the shells.
- **C:** Group = number of outer electrons (main groups).
- **D:** Period = number of electron shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 12. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 4, group IIA"},{"key":"b","text":"period 3, group IIA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 12. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 4, group IIA"},{"key":"b","text":"period 3, group IIA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 12.
Shells = 3 → period 3; outer electrons → group IIA.

Why not the others:
- **A:** Period = number of electron shells.
- **C:** Group = number of outer electrons (main groups).
- **D:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 15. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 4, group VA"},{"key":"b","text":"period 3, group 0"},{"key":"c","text":"period 2, group VA"},{"key":"d","text":"period 3, group VA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 15. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 4, group VA"},{"key":"b","text":"period 3, group 0"},{"key":"c","text":"period 2, group VA"},{"key":"d","text":"period 3, group VA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 15.
Shells = 3 → period 3; outer electrons → group VA.

Why not the others:
- **A:** Period = number of electron shells.
- **B:** Group = number of outer electrons (main groups).
- **C:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 7. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 2, group 0"},{"key":"b","text":"period 3, group VA"},{"key":"c","text":"period 2, group VA"},{"key":"d","text":"period 1, group VA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 7. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 2, group 0"},{"key":"b","text":"period 3, group VA"},{"key":"c","text":"period 2, group VA"},{"key":"d","text":"period 1, group VA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 7.
Shells = 2 → period 2; outer electrons → group VA.

Why not the others:
- **A:** Group = number of outer electrons (main groups).
- **B:** Period = number of electron shells.
- **D:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 13. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 4, group IIIA"},{"key":"b","text":"period 3, group IIIA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IIIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 13. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 4, group IIIA"},{"key":"b","text":"period 3, group IIIA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IIIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 13.
Shells = 3 → period 3; outer electrons → group IIIA.

Why not the others:
- **A:** Period = number of electron shells.
- **C:** Group = number of outer electrons (main groups).
- **D:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 16. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 2, group VIA"},{"key":"b","text":"period 3, group 0"},{"key":"c","text":"period 4, group VIA"},{"key":"d","text":"period 3, group VIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 16. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 2, group VIA"},{"key":"b","text":"period 3, group 0"},{"key":"c","text":"period 4, group VIA"},{"key":"d","text":"period 3, group VIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 16.
Shells = 3 → period 3; outer electrons → group VIA.

Why not the others:
- **A:** Write the electron arrangement: count the shells.
- **B:** Group = number of outer electrons (main groups).
- **C:** Period = number of electron shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 14. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 4, group IVA"},{"key":"b","text":"period 3, group IVA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IVA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 14. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 4, group IVA"},{"key":"b","text":"period 3, group IVA"},{"key":"c","text":"period 3, group 0"},{"key":"d","text":"period 2, group IVA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 14.
Shells = 3 → period 3; outer electrons → group IVA.

Why not the others:
- **A:** Period = number of electron shells.
- **C:** Group = number of outer electrons (main groups).
- **D:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 20. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 4, group IIA"},{"key":"b","text":"period 3, group IIA"},{"key":"c","text":"period 4, group 0"},{"key":"d","text":"period 5, group IIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 20. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 4, group IIA"},{"key":"b","text":"period 3, group IIA"},{"key":"c","text":"period 4, group 0"},{"key":"d","text":"period 5, group IIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 20.
Shells = 4 → period 4; outer electrons → group IIA.

Why not the others:
- **B:** Write the electron arrangement: count the shells.
- **C:** Group = number of outer electrons (main groups).
- **D:** Period = number of electron shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 17. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 2, group VIIA"},{"key":"b","text":"period 3, group VIIA"},{"key":"c","text":"period 4, group VIIA"},{"key":"d","text":"period 3, group 0"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 17. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 2, group VIIA"},{"key":"b","text":"period 3, group VIIA"},{"key":"c","text":"period 4, group VIIA"},{"key":"d","text":"period 3, group 0"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 17.
Shells = 3 → period 3; outer electrons → group VIIA.

Why not the others:
- **A:** Write the electron arrangement: count the shells.
- **C:** Period = number of electron shells.
- **D:** Group = number of outer electrons (main groups).

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 9. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 1, group VIIA"},{"key":"b","text":"period 3, group VIIA"},{"key":"c","text":"period 2, group 0"},{"key":"d","text":"period 2, group VIIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 9. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 1, group VIIA"},{"key":"b","text":"period 3, group VIIA"},{"key":"c","text":"period 2, group 0"},{"key":"d","text":"period 2, group VIIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 9.
Shells = 2 → period 2; outer electrons → group VIIA.

Why not the others:
- **A:** Write the electron arrangement: count the shells.
- **B:** Period = number of electron shells.
- **C:** Group = number of outer electrons (main groups).

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 8. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 3, group VIA"},{"key":"b","text":"period 2, group 0"},{"key":"c","text":"period 1, group VIA"},{"key":"d","text":"period 2, group VIA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 8. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 3, group VIA"},{"key":"b","text":"period 2, group 0"},{"key":"c","text":"period 1, group VIA"},{"key":"d","text":"period 2, group VIA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 8.
Shells = 2 → period 2; outer electrons → group VIA.

Why not the others:
- **A:** Period = number of electron shells.
- **B:** Group = number of outer electrons (main groups).
- **C:** Write the electron arrangement: count the shells.

> Period = shells; main group = outer electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An element has atomic number 19. Where is it in the periodic table?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"period 3, group IA"},{"key":"b","text":"period 4, group 0"},{"key":"c","text":"period 5, group IA"},{"key":"d","text":"period 4, group IA"}]$j$::jsonb, 'engine:C3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An element has atomic number 19. Where is it in the periodic table?$j$ and x.options = $j$[{"key":"a","text":"period 3, group IA"},{"key":"b","text":"period 4, group 0"},{"key":"c","text":"period 5, group IA"},{"key":"d","text":"period 4, group IA"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Write 2, 8, 8 … arrangement for Z = 19.
Shells = 4 → period 4; outer electrons → group IA.

Why not the others:
- **A:** Write the electron arrangement: count the shells.
- **B:** Group = number of outer electrons (main groups).
- **C:** Period = number of electron shells.

> Period = shells; main group = outer electrons.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.p002', pg_temp.tid('csca_chem', 3, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.2.p002","topic":"C3.2","level":2,"stems":{"pick_true":["Which pair has the SAME type of bonding and the same type of solid?"],"pick_false":[]},"true":[{"text":"CO₂ and H₂O","why":"Both covalent, molecular solids."},{"text":"NaCl and KBr","why":"Both ionic."}],"false":[{"text":"SiO₂ and CO₂","why":"SiO₂ is a network solid; CO₂ molecular."},{"text":"NaCl and HCl","why":"Ionic vs covalent."},{"text":"Diamond and C₆₀","why":"Network vs molecular."},{"text":"NaOH and H₂O","why":"NaOH has ionic bonds."},{"text":"MgO and CO","why":"Ionic vs covalent."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.p003', pg_temp.tid('csca_chem', 3, 2), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.2.p003","topic":"C3.2","level":3,"stems":{"pick_true":["Which comparison of boiling or melting points is correct?"],"pick_false":["Which comparison is NOT correct?"]},"true":[{"text":"HF > HCl","why":"HF has hydrogen bonds."},{"text":"NH₃ > PH₃","why":"NH₃ has hydrogen bonds."},{"text":"SiO₂ > CO₂","why":"Network vs molecular."},{"text":"NaCl > CCl₄","why":"Ionic vs molecular."},{"text":"I₂ > Br₂ > Cl₂","why":"Larger molecules, stronger van der Waals."},{"text":"Diamond > NaCl","why":"Network covalent is highest."}],"false":[{"text":"H₂S > H₂O","why":"Water has H-bonds."},{"text":"CH₄ > SiH₄","why":"Larger SiH₄ boils higher (no H-bonds)."},{"text":"CO₂ > SiO₂","why":"SiO₂ is a network solid."},{"text":"Cl₂ > I₂","why":"I₂ is larger."},{"text":"HCl > HF","why":"HF has H-bonds."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SiO₂ is a network solid.

Why not the others:
- **A:** True: Larger molecules, stronger van der Waals.
- **B:** True: NH₃ has hydrogen bonds.
- **C:** True: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"H₂S > H₂O"},{"key":"d","text":"Diamond > NaCl"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"H₂S > H₂O"},{"key":"d","text":"Diamond > NaCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Water has H-bonds.

Why not the others:
- **A:** True: Network vs molecular.
- **B:** True: NH₃ has hydrogen bonds.
- **D:** True: Network covalent is highest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"Cl₂ > I₂"},{"key":"c","text":"NaCl > CCl₄"},{"key":"d","text":"SiO₂ > CO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"Cl₂ > I₂"},{"key":"c","text":"NaCl > CCl₄"},{"key":"d","text":"SiO₂ > CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: I₂ is larger.

Why not the others:
- **A:** True: HF has hydrogen bonds.
- **C:** True: Ionic vs molecular.
- **D:** True: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"NH₃ > PH₃"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"NH₃ > PH₃"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: NH₃ has hydrogen bonds.

Why not the others:
- **A:** False: I₂ is larger.
- **B:** False: Larger SiH₄ boils higher (no H-bonds).
- **D:** False: SiO₂ is a network solid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Larger molecules, stronger van der Waals.

Why not the others:
- **A:** False: Water has H-bonds.
- **B:** False: SiO₂ is a network solid.
- **D:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CH₄ > SiH₄"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"H₂S > H₂O"},{"key":"d","text":"HF > HCl"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ > SiH₄"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"H₂S > H₂O"},{"key":"d","text":"HF > HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: HF has hydrogen bonds.

Why not the others:
- **A:** False: Larger SiH₄ boils higher (no H-bonds).
- **B:** False: SiO₂ is a network solid.
- **C:** False: Water has H-bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"HCl > HF"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"HCl > HF"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Larger molecules, stronger van der Waals.

Why not the others:
- **A:** False: SiO₂ is a network solid.
- **B:** False: HF has H-bonds.
- **D:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CH₄ > SiH₄"},{"key":"b","text":"HCl > HF"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"I₂ > Br₂ > Cl₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CH₄ > SiH₄"},{"key":"b","text":"HCl > HF"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"I₂ > Br₂ > Cl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Larger molecules, stronger van der Waals.

Why not the others:
- **A:** False: Larger SiH₄ boils higher (no H-bonds).
- **B:** False: HF has H-bonds.
- **C:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Diamond > NaCl"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"HCl > HF"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Diamond > NaCl"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"HCl > HF"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: HF has H-bonds.

Why not the others:
- **A:** True: Network covalent is highest.
- **B:** True: Ionic vs molecular.
- **C:** True: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ionic vs molecular.

Why not the others:
- **A:** False: SiO₂ is a network solid.
- **C:** False: HF has H-bonds.
- **D:** False: Larger SiH₄ boils higher (no H-bonds).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"HCl > HF"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"HCl > HF"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ionic vs molecular.

Why not the others:
- **A:** False: SiO₂ is a network solid.
- **C:** False: I₂ is larger.
- **D:** False: HF has H-bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"Diamond > NaCl"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"I₂ > Br₂ > Cl₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"Diamond > NaCl"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"I₂ > Br₂ > Cl₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: HF has H-bonds.

Why not the others:
- **A:** True: Network vs molecular.
- **B:** True: Network covalent is highest.
- **D:** True: Larger molecules, stronger van der Waals.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: I₂ is larger.

Why not the others:
- **A:** True: HF has hydrogen bonds.
- **B:** True: NH₃ has hydrogen bonds.
- **C:** True: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"H₂S > H₂O"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"HF > HCl"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"H₂S > H₂O"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"HF > HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Water has H-bonds.

Why not the others:
- **A:** True: Larger molecules, stronger van der Waals.
- **C:** True: Network covalent is highest.
- **D:** True: HF has hydrogen bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Network vs molecular.

Why not the others:
- **A:** False: I₂ is larger.
- **B:** False: SiO₂ is a network solid.
- **D:** False: Larger SiH₄ boils higher (no H-bonds).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"HF > HCl"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂ > SiO₂"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"HF > HCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: HF has hydrogen bonds.

Why not the others:
- **A:** False: SiO₂ is a network solid.
- **B:** False: Larger SiH₄ boils higher (no H-bonds).
- **C:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"NaCl > CCl₄"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"NaCl > CCl₄"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Water has H-bonds.

Why not the others:
- **A:** True: HF has hydrogen bonds.
- **B:** True: NH₃ has hydrogen bonds.
- **C:** True: Ionic vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"SiO₂ > CO₂"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"SiO₂ > CO₂"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"Cl₂ > I₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Network vs molecular.

Why not the others:
- **A:** False: Water has H-bonds.
- **C:** False: HF has H-bonds.
- **D:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"CH₄ > SiH₄"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"CH₄ > SiH₄"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: HF has hydrogen bonds.

Why not the others:
- **A:** False: I₂ is larger.
- **C:** False: Larger SiH₄ boils higher (no H-bonds).
- **D:** False: Water has H-bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"H₂S > H₂O"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Diamond > NaCl"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SiO₂ > CO₂"},{"key":"b","text":"H₂S > H₂O"},{"key":"c","text":"I₂ > Br₂ > Cl₂"},{"key":"d","text":"Diamond > NaCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Water has H-bonds.

Why not the others:
- **A:** True: Network vs molecular.
- **C:** True: Larger molecules, stronger van der Waals.
- **D:** True: Network covalent is highest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NH₃ > PH₃"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NH₃ > PH₃"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"SiO₂ > CO₂"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Larger SiH₄ boils higher (no H-bonds).

Why not the others:
- **A:** True: NH₃ has hydrogen bonds.
- **B:** True: HF has hydrogen bonds.
- **C:** True: Network vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"CH₄ > SiH₄"},{"key":"d","text":"HCl > HF"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"NH₃ > PH₃"},{"key":"c","text":"CH₄ > SiH₄"},{"key":"d","text":"HCl > HF"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: NH₃ has hydrogen bonds.

Why not the others:
- **A:** False: I₂ is larger.
- **C:** False: Larger SiH₄ boils higher (no H-bonds).
- **D:** False: HF has H-bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"CO₂ > SiO₂"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"CH₄ > SiH₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Network covalent is highest.

Why not the others:
- **A:** False: I₂ is larger.
- **B:** False: SiO₂ is a network solid.
- **D:** False: Larger SiH₄ boils higher (no H-bonds).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"SiO₂ > CO₂"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"I₂ > Br₂ > Cl₂"},{"key":"b","text":"SiO₂ > CO₂"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: SiO₂ is a network solid.

Why not the others:
- **A:** True: Larger molecules, stronger van der Waals.
- **B:** True: Network vs molecular.
- **C:** True: Network covalent is highest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"NH₃ > PH₃"},{"key":"d","text":"NaCl > CCl₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"NH₃ > PH₃"},{"key":"d","text":"NaCl > CCl₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: I₂ is larger.

Why not the others:
- **B:** True: HF has hydrogen bonds.
- **C:** True: NH₃ has hydrogen bonds.
- **D:** True: Ionic vs molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"NaCl > CCl₄"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaCl > CCl₄"},{"key":"b","text":"HF > HCl"},{"key":"c","text":"Diamond > NaCl"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Water has H-bonds.

Why not the others:
- **A:** True: Ionic vs molecular.
- **B:** True: HF has hydrogen bonds.
- **C:** True: Network covalent is highest.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"HCl > HF"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"SiO₂ > CO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"HCl > HF"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"Cl₂ > I₂"},{"key":"d","text":"SiO₂ > CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Network vs molecular.

Why not the others:
- **A:** False: HF has H-bonds.
- **B:** False: Larger SiH₄ boils higher (no H-bonds).
- **C:** False: I₂ is larger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"CO₂ > SiO₂"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ > I₂"},{"key":"b","text":"NaCl > CCl₄"},{"key":"c","text":"CO₂ > SiO₂"},{"key":"d","text":"H₂S > H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ionic vs molecular.

Why not the others:
- **A:** False: I₂ is larger.
- **C:** False: SiO₂ is a network solid.
- **D:** False: Water has H-bonds.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"Cl₂ > I₂"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"HF > HCl"},{"key":"b","text":"Cl₂ > I₂"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"CO₂ > SiO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: HF has hydrogen bonds.

Why not the others:
- **B:** False: I₂ is larger.
- **C:** False: HF has H-bonds.
- **D:** False: SiO₂ is a network solid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which comparison of boiling or melting points is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"NaCl > CCl₄"}]$j$::jsonb, 'engine:C3.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which comparison of boiling or melting points is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂S > H₂O"},{"key":"b","text":"CH₄ > SiH₄"},{"key":"c","text":"HCl > HF"},{"key":"d","text":"NaCl > CCl₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Ionic vs molecular.

Why not the others:
- **A:** False: Water has H-bonds.
- **B:** False: Larger SiH₄ boils higher (no H-bonds).
- **C:** False: HF has H-bonds.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.t001', pg_temp.tid('csca_chem', 3, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.2.t001","topic":"C3.2","level":2,"contexts":[{"f":"N₂","e":3},{"f":"O₂","e":2},{"f":"CO₂","e":4},{"f":"CH₄","e":4},{"f":"NH₃","e":3},{"f":"H₂O","e":2},{"f":"C₂H₄","e":6},{"f":"HCl","e":1},{"f":"C₂H₂","e":5}],"variants":[{"stems":["How many shared electron PAIRS (covalent bonds, counting a double bond as 2) are in one {f} molecule?"],"answer":"e","format":"int","distractors":[{"expr":"2*e","why":"That counts electrons, not pairs."},{"expr":"e+1","why":"Draw the structure: count each bond line."},{"expr":"e+2","why":"Lone pairs are not shared pairs."}],"solution":["Draw the structural formula of {f} and count the lines (= {e})."]}],"concept":["One shared pair = one single bond; double = 2 pairs; triple = 3."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.t004', pg_temp.tid('csca_chem', 3, 3), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C3.3.t004","topic":"C3.3","level":3,"vars":{"a":{"set":[2,4,5,10]},"p":{"set":[20,40,50,60,80]}},"derived":{"x":"a*p/100"},"variants":[{"stems":["{a} mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium {=a*p/100} mol SO₃ is present. What percentage of the SO₂ reacted?"],"answer":"p","unit":"%","format":"int","distractors":[{"expr":"p/2","why":"SO₂ : SO₃ = 2 : 2 = 1 : 1."},{"expr":"100-p","why":"That is the part that did NOT react."},{"expr":"2*p","why":"SO₂ used equals SO₃ formed."}],"solution":["SO₂ used = SO₃ formed = {x} mol.","Conversion = {x}/{a} × 100% = {p}%."]}],"concept":["Conversion = amount used ÷ starting amount."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 3 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"30 %"},{"key":"b","text":"60 %"},{"key":"c","text":"40 %"},{"key":"d","text":"120 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 3 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"30 %"},{"key":"b","text":"60 %"},{"key":"c","text":"40 %"},{"key":"d","text":"120 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$SO₂ used = SO₃ formed = 3 mol.
Conversion = 3/5 × 100% = 60%.

Why not the others:
- **A:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** That is the part that did NOT react.
- **D:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 4 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"80 %"},{"key":"b","text":"160 %"},{"key":"c","text":"40 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 4 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"80 %"},{"key":"b","text":"160 %"},{"key":"c","text":"40 %"},{"key":"d","text":"20 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$SO₂ used = SO₃ formed = 4 mol.
Conversion = 4/5 × 100% = 80%.

Why not the others:
- **B:** SO₂ used equals SO₃ formed.
- **C:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **D:** That is the part that did NOT react.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 0.8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"20 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 0.8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"20 %"},{"key":"d","text":"60 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$SO₂ used = SO₃ formed = 0.8 mol.
Conversion = 0.8/2 × 100% = 40%.

Why not the others:
- **A:** SO₂ used equals SO₃ formed.
- **C:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **D:** That is the part that did NOT react.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"20 %"},{"key":"d","text":"160 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"20 %"},{"key":"d","text":"160 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$SO₂ used = SO₃ formed = 8 mol.
Conversion = 8/10 × 100% = 80%.

Why not the others:
- **B:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** That is the part that did NOT react.
- **D:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 1 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"10 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 1 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"80 %"},{"key":"b","text":"40 %"},{"key":"c","text":"10 %"},{"key":"d","text":"20 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$SO₂ used = SO₃ formed = 1 mol.
Conversion = 1/5 × 100% = 20%.

Why not the others:
- **A:** That is the part that did NOT react.
- **B:** SO₂ used equals SO₃ formed.
- **C:** SO₂ : SO₃ = 2 : 2 = 1 : 1.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 6 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"30 %"},{"key":"c","text":"120 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 6 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"40 %"},{"key":"b","text":"30 %"},{"key":"c","text":"120 %"},{"key":"d","text":"60 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$SO₂ used = SO₃ formed = 6 mol.
Conversion = 6/10 × 100% = 60%.

Why not the others:
- **A:** That is the part that did NOT react.
- **B:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 0.8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"80 %"},{"key":"c","text":"40 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 0.8 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"10 %"},{"key":"b","text":"80 %"},{"key":"c","text":"40 %"},{"key":"d","text":"20 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$SO₂ used = SO₃ formed = 0.8 mol.
Conversion = 0.8/4 × 100% = 20%.

Why not the others:
- **A:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **B:** That is the part that did NOT react.
- **C:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 5 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"50 %"},{"key":"b","text":"25 %"},{"key":"c","text":"51 %"},{"key":"d","text":"100 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 5 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"50 %"},{"key":"b","text":"25 %"},{"key":"c","text":"51 %"},{"key":"d","text":"100 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$SO₂ used = SO₃ formed = 5 mol.
Conversion = 5/10 × 100% = 50%.

Why not the others:
- **B:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** A common slip value — recheck each step.
- **D:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 1.2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"120 %"},{"key":"b","text":"40 %"},{"key":"c","text":"30 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 1.2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"120 %"},{"key":"b","text":"40 %"},{"key":"c","text":"30 %"},{"key":"d","text":"60 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$SO₂ used = SO₃ formed = 1.2 mol.
Conversion = 1.2/2 × 100% = 60%.

Why not the others:
- **A:** SO₂ used equals SO₃ formed.
- **B:** That is the part that did NOT react.
- **C:** SO₂ : SO₃ = 2 : 2 = 1 : 1.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"20 %"},{"key":"c","text":"40 %"},{"key":"d","text":"80 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"10 %"},{"key":"b","text":"20 %"},{"key":"c","text":"40 %"},{"key":"d","text":"80 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$SO₂ used = SO₃ formed = 2 mol.
Conversion = 2/10 × 100% = 20%.

Why not the others:
- **A:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** SO₂ used equals SO₃ formed.
- **D:** That is the part that did NOT react.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"20 %"},{"key":"c","text":"60 %"},{"key":"d","text":"80 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"40 %"},{"key":"b","text":"20 %"},{"key":"c","text":"60 %"},{"key":"d","text":"80 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$SO₂ used = SO₃ formed = 2 mol.
Conversion = 2/5 × 100% = 40%.

Why not the others:
- **B:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **C:** That is the part that did NOT react.
- **D:** SO₂ used equals SO₃ formed.

> Conversion = amount used ÷ starting amount.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 3.2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"160 %"},{"key":"c","text":"20 %"},{"key":"d","text":"80 %"}]$j$::jsonb, 'engine:C3.3.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4 mol of SO₂ and excess O₂ react in a closed vessel: 2SO₂ + O₂ ⇌ 2SO₃. At equilibrium 3.2 mol SO₃ is present. What percentage of the SO₂ reacted?$j$ and x.options = $j$[{"key":"a","text":"40 %"},{"key":"b","text":"160 %"},{"key":"c","text":"20 %"},{"key":"d","text":"80 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$SO₂ used = SO₃ formed = 3.2 mol.
Conversion = 3.2/4 × 100% = 80%.

Why not the others:
- **A:** SO₂ : SO₃ = 2 : 2 = 1 : 1.
- **B:** SO₂ used equals SO₃ formed.
- **C:** That is the part that did NOT react.

> Conversion = amount used ÷ starting amount.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.q002', pg_temp.tid('csca_chem', 3, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.3.q002","topic":"C3.3","level":2,"stems":["For H₂(g) + I₂(g) ⇌ 2HI(g), the volume is halved at constant temperature. Which is correct?"],"options":["the colour darkens but the equilibrium does not shift","the equilibrium shifts right","the equilibrium shifts left","K doubles"],"answer":0,"why_wrong":{"1":"2 mol gas on each side: pressure has no effect on position.","2":"No shift.","3":"K depends only on T."},"explanation":["[I₂] doubles (darker) but the position stays."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.t002', pg_temp.tid('csca_chem', 3, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.4.t002","topic":"C3.4","level":2,"vars":{"n":{"int":[1,3]}},"variants":[{"stems":["What is the pH of {=5*10^(-n-1)|sci} mol/L Ba(OH)₂ solution (25 °C)?"],"answer":"14-n","format":"int","distractors":[{"expr":"n","why":"That is pOH."},{"expr":"14-n-1","why":"Ba(OH)₂ gives TWO OH⁻: [OH⁻] = 10⁻{n}."},{"expr":"7","why":"A strong base: pH > 7."}],"solution":["[OH⁻] = 2 × {=5*10^(-n-1)|sci} = {=10^(-n)|sci} mol/L.","pOH = {n} → pH = {=14-n}."]},{"stems":["What is the pH of {=5*10^(-n-1)|sci} mol/L H₂SO₄ solution (25 °C)?"],"answer":"n","format":"int","distractors":[{"expr":"n+1","why":"H₂SO₄ gives TWO H⁺."},{"expr":"14-n","why":"An acid: pH < 7."},{"expr":"n-1","why":"[H⁺] = 2c = 10⁻{n}."}],"solution":["[H⁺] = 2 × {=5*10^(-n-1)|sci} = {=10^(-n)|sci} mol/L.","pH = {n}."]}],"concept":["Count all H⁺ or OH⁻ per formula."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-4}$ mol/L Ba(OH)₂ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-4}$ mol/L Ba(OH)₂ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = 2 × $5\times10^{-4}$ = $1\times10^{-3}$ mol/L.
pOH = 3 → pH = 11.

Why not the others:
- **A:** Ba(OH)₂ gives TWO OH⁻: [OH⁻] = 10⁻3.
- **B:** A strong base: pH > 7.
- **D:** That is pOH.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-3}$ mol/L H₂SO₄ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-3}$ mol/L H₂SO₄ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"1"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$[H⁺] = 2 × $5\times10^{-3}$ = $1\times10^{-2}$ mol/L.
pH = 2.

Why not the others:
- **A:** An acid: pH < 7.
- **B:** [H⁺] = 2c = 10⁻2.
- **C:** H₂SO₄ gives TWO H⁺.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-3}$ mol/L Ba(OH)₂ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"12"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-3}$ mol/L Ba(OH)₂ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"7"},{"key":"c","text":"12"},{"key":"d","text":"11"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = 2 × $5\times10^{-3}$ = $1\times10^{-2}$ mol/L.
pOH = 2 → pH = 12.

Why not the others:
- **A:** That is pOH.
- **B:** A strong base: pH > 7.
- **D:** Ba(OH)₂ gives TWO OH⁻: [OH⁻] = 10⁻2.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-2}$ mol/L Ba(OH)₂ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-2}$ mol/L Ba(OH)₂ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[OH⁻] = 2 × $5\times10^{-2}$ = $1\times10^{-1}$ mol/L.
pOH = 1 → pH = 13.

Why not the others:
- **B:** That is pOH.
- **C:** A strong base: pH > 7.
- **D:** Ba(OH)₂ gives TWO OH⁻: [OH⁻] = 10⁻1.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-2}$ mol/L H₂SO₄ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"13"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-2}$ mol/L H₂SO₄ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"13"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$[H⁺] = 2 × $5\times10^{-2}$ = $1\times10^{-1}$ mol/L.
pH = 1.

Why not the others:
- **A:** H₂SO₄ gives TWO H⁺.
- **B:** [H⁺] = 2c = 10⁻1.
- **C:** An acid: pH < 7.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of $5\times10^{-4}$ mol/L H₂SO₄ solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C3.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of $5\times10^{-4}$ mol/L H₂SO₄ solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[H⁺] = 2 × $5\times10^{-4}$ = $1\times10^{-3}$ mol/L.
pH = 3.

Why not the others:
- **A:** An acid: pH < 7.
- **B:** [H⁺] = 2c = 10⁻3.
- **D:** H₂SO₄ gives TWO H⁺.

> Count all H⁺ or OH⁻ per formula.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.p003', pg_temp.tid('csca_chem', 3, 4), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.4.p003","topic":"C3.4","level":2,"stems":{"pick_true":["Which is a strong electrolyte?"],"pick_false":["Which is a weak electrolyte?"]},"true":[{"text":"BaSO₄","why":"Insoluble but fully ionised."},{"text":"NaHCO₃","why":"Salt."},{"text":"HNO₃","why":"Strong acid."},{"text":"KOH","why":"Strong base."},{"text":"CH₃COONa","why":"Salt."}],"false":[{"text":"NH₃·H₂O","why":"Weak base."},{"text":"H₂CO₃","why":"Weak acid."},{"text":"HClO","why":"Weak acid."},{"text":"H₂O","why":"Very slightly ionised."},{"text":"HF","why":"Weak acid."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.1.p003', pg_temp.tid('csca_chem', 4, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.1.p003","topic":"C4.1","level":1,"stems":{"pick_true":["Which storage method is correct?"],"pick_false":["Which storage method is NOT correct?"]},"true":[{"text":"Concentrated HNO₃ in a brown bottle in a cool, dark place","why":"Decomposes in light."},{"text":"Sodium under kerosene","why":"Keeps out air and water."},{"text":"NaOH solution in a bottle with a rubber stopper","why":"Glass stoppers stick."},{"text":"Chlorine water in a brown bottle","why":"HClO decomposes in light."},{"text":"White phosphorus under water","why":"Ignites in air."}],"false":[{"text":"NaOH solution in a bottle with a glass stopper","why":"Na₂SiO₃ glues the stopper."},{"text":"Concentrated HNO₃ in a clear bottle in sunlight","why":"Decomposes."},{"text":"Sodium in water","why":"Reacts violently."},{"text":"HF in a glass bottle","why":"HF etches glass; use plastic."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Chlorine water in a brown bottle"},{"key":"b","text":"HF in a glass bottle"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"Sodium in water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water in a brown bottle"},{"key":"b","text":"HF in a glass bottle"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"Sodium in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: HClO decomposes in light.

Why not the others:
- **B:** False: HF etches glass; use plastic.
- **C:** False: Decomposes.
- **D:** False: Reacts violently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Decomposes in light.

Why not the others:
- **A:** False: Na₂SiO₃ glues the stopper.
- **C:** False: Decomposes.
- **D:** False: HF etches glass; use plastic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Chlorine water in a brown bottle"},{"key":"b","text":"NaOH solution in a bottle with a glass stopper"},{"key":"c","text":"Sodium in water"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water in a brown bottle"},{"key":"b","text":"NaOH solution in a bottle with a glass stopper"},{"key":"c","text":"Sodium in water"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: HClO decomposes in light.

Why not the others:
- **B:** False: Na₂SiO₃ glues the stopper.
- **C:** False: Reacts violently.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"White phosphorus under water"},{"key":"b","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"c","text":"Sodium under kerosene"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"White phosphorus under water"},{"key":"b","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"c","text":"Sodium under kerosene"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Decomposes.

Why not the others:
- **A:** True: Ignites in air.
- **C:** True: Keeps out air and water.
- **D:** True: Decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a glass stopper"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Sodium in water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a glass stopper"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Sodium in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Glass stoppers stick.

Why not the others:
- **A:** False: HF etches glass; use plastic.
- **B:** False: Na₂SiO₃ glues the stopper.
- **D:** False: Reacts violently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Sodium in water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Sodium in water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Reacts violently.

Why not the others:
- **A:** True: Decomposes in light.
- **B:** True: HClO decomposes in light.
- **C:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: HClO decomposes in light.

Why not the others:
- **A:** False: HF etches glass; use plastic.
- **C:** False: Na₂SiO₃ glues the stopper.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂SiO₃ glues the stopper.

Why not the others:
- **B:** True: Keeps out air and water.
- **C:** True: Glass stoppers stick.
- **D:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Decomposes.

Why not the others:
- **A:** True: Decomposes in light.
- **B:** True: Ignites in air.
- **D:** True: HClO decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Chlorine water in a brown bottle"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Chlorine water in a brown bottle"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Reacts violently.

Why not the others:
- **A:** True: Keeps out air and water.
- **C:** True: HClO decomposes in light.
- **D:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Reacts violently.

Why not the others:
- **B:** True: Keeps out air and water.
- **C:** True: Glass stoppers stick.
- **D:** True: HClO decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Chlorine water in a brown bottle"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Reacts violently.

Why not the others:
- **B:** True: HClO decomposes in light.
- **C:** True: Glass stoppers stick.
- **D:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Decomposes in light.

Why not the others:
- **A:** False: Decomposes.
- **B:** False: Reacts violently.
- **C:** False: HF etches glass; use plastic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Glass stoppers stick.

Why not the others:
- **B:** False: Reacts violently.
- **C:** False: Decomposes.
- **D:** False: HF etches glass; use plastic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: HF etches glass; use plastic.

Why not the others:
- **A:** True: Keeps out air and water.
- **B:** True: Glass stoppers stick.
- **C:** True: Decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na₂SiO₃ glues the stopper.

Why not the others:
- **A:** True: Decomposes in light.
- **B:** True: Keeps out air and water.
- **D:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Sodium under kerosene"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Sodium under kerosene"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: HF etches glass; use plastic.

Why not the others:
- **B:** True: Glass stoppers stick.
- **C:** True: Ignites in air.
- **D:** True: Keeps out air and water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ignites in air.

Why not the others:
- **A:** False: Reacts violently.
- **C:** False: HF etches glass; use plastic.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Decomposes in light.

Why not the others:
- **A:** False: Na₂SiO₃ glues the stopper.
- **B:** False: Reacts violently.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Ignites in air.

Why not the others:
- **A:** False: Na₂SiO₃ glues the stopper.
- **B:** False: Reacts violently.
- **C:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Concentrated HNO₃ in a clear bottle in sunlight"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ignites in air.

Why not the others:
- **A:** False: Decomposes.
- **C:** False: Na₂SiO₃ glues the stopper.
- **D:** False: HF etches glass; use plastic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Glass stoppers stick.

Why not the others:
- **A:** False: Reacts violently.
- **C:** False: Na₂SiO₃ glues the stopper.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"Chlorine water in a brown bottle"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"White phosphorus under water"},{"key":"c","text":"Chlorine water in a brown bottle"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Decomposes.

Why not the others:
- **A:** True: Keeps out air and water.
- **B:** True: Ignites in air.
- **C:** True: HClO decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"c","text":"White phosphorus under water"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: HF etches glass; use plastic.

Why not the others:
- **B:** True: Decomposes in light.
- **C:** True: Ignites in air.
- **D:** True: HClO decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Sodium in water"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium under kerosene"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Sodium in water"},{"key":"d","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Reacts violently.

Why not the others:
- **A:** True: Keeps out air and water.
- **B:** True: Glass stoppers stick.
- **D:** True: Decomposes in light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium in water"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"HF in a glass bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Keeps out air and water.

Why not the others:
- **A:** False: Reacts violently.
- **C:** False: Na₂SiO₃ glues the stopper.
- **D:** False: HF etches glass; use plastic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"White phosphorus under water"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"NaOH solution in a bottle with a glass stopper"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"White phosphorus under water"},{"key":"b","text":"Sodium in water"},{"key":"c","text":"HF in a glass bottle"},{"key":"d","text":"NaOH solution in a bottle with a glass stopper"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Ignites in air.

Why not the others:
- **B:** False: Reacts violently.
- **C:** False: HF etches glass; use plastic.
- **D:** False: Na₂SiO₃ glues the stopper.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"NaOH solution in a bottle with a glass stopper"},{"key":"d","text":"Concentrated HNO₃ in a clear bottle in sunlight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Glass stoppers stick.

Why not the others:
- **A:** False: HF etches glass; use plastic.
- **C:** False: Na₂SiO₃ glues the stopper.
- **D:** False: Decomposes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"NaOH solution in a bottle with a glass stopper"},{"key":"b","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"c","text":"Concentrated HNO₃ in a brown bottle in a cool, dark place"},{"key":"d","text":"White phosphorus under water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂SiO₃ glues the stopper.

Why not the others:
- **B:** True: Glass stoppers stick.
- **C:** True: Decomposes in light.
- **D:** True: Ignites in air.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which storage method is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb, 'engine:C4.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which storage method is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF in a glass bottle"},{"key":"b","text":"Sodium under kerosene"},{"key":"c","text":"NaOH solution in a bottle with a rubber stopper"},{"key":"d","text":"Chlorine water in a brown bottle"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: HF etches glass; use plastic.

Why not the others:
- **B:** True: Keeps out air and water.
- **C:** True: Glass stoppers stick.
- **D:** True: HClO decomposes in light.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.p002', pg_temp.tid('csca_chem', 4, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.2.p002","topic":"C4.2","level":2,"stems":{"pick_true":["Which gas and drying agent are matched correctly?"],"pick_false":["Which gas and drying agent are NOT matched correctly?"]},"true":[{"text":"Cl₂ — concentrated H₂SO₄","why":"Acidic gas, acidic drier."},{"text":"NH₃ — soda lime","why":"Basic gas, basic drier."},{"text":"CO₂ — concentrated H₂SO₄","why":"No reaction."},{"text":"H₂ — soda lime or conc. H₂SO₄","why":"Neutral gas."},{"text":"O₂ — concentrated H₂SO₄","why":"No reaction."}],"false":[{"text":"NH₃ — concentrated H₂SO₄","why":"Forms (NH₄)₂SO₄."},{"text":"CO₂ — soda lime","why":"Absorbs CO₂."},{"text":"Cl₂ — soda lime","why":"Absorbs Cl₂."},{"text":"NH₃ — anhydrous CaCl₂","why":"Forms CaCl₂·8NH₃."},{"text":"H₂S — concentrated H₂SO₄","why":"Oxidised."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.q005', pg_temp.tid('csca_chem', 4, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.2.q005","topic":"C4.2","level":2,"stems":["Which gas can be collected over water?"],"options":["O₂","NH₃","HCl","SO₂"],"answer":0,"why_wrong":{"1":"Very soluble (1 : 700).","2":"Very soluble (1 : 500).","3":"Quite soluble (1 : 40)."},"explanation":["O₂ is only slightly soluble."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas can be collected over water?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"HCl"},{"key":"d","text":"SO₂"}]$j$::jsonb, 'engine:C4.2.q005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas can be collected over water?$j$ and x.options = $j$[{"key":"a","text":"O₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"HCl"},{"key":"d","text":"SO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$O₂ is only slightly soluble.

Why not the others:
- **B:** Very soluble (1 : 700).
- **C:** Very soluble (1 : 500).
- **D:** Quite soluble (1 : 40).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.3.q003', pg_temp.tid('csca_chem', 4, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.3.q003","topic":"C4.3","level":2,"stems":["When using a separating funnel to separate CCl₄ (containing I₂) from water:"],"options":["run the lower (purple) CCl₄ layer out of the bottom tap","pour both layers out of the top","the CCl₄ layer is on top","the iodine stays in the water layer"],"answer":0,"why_wrong":{"1":"Upper layer leaves from the top, lower from the tap.","2":"CCl₄ is denser than water: bottom.","3":"I₂ moves into CCl₄."},"explanation":["CCl₄ (ρ > 1) is the lower layer."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.p002', pg_temp.tid('csca_chem', 4, 4), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.4.p002","topic":"C4.4","level":2,"stems":{"pick_true":["Which statement about obtaining metals and materials is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"Aluminium is obtained by electrolysing molten Al₂O₃.","why":"Too reactive to reduce with C."},{"text":"Iron is made by reducing iron ore with CO in a blast furnace.","why":"Fe₂O₃ + 3CO → 2Fe + 3CO₂."},{"text":"Sodium is made by electrolysing molten NaCl.","why":"Very active metal."},{"text":"Ostwald process: NH₃ is oxidised to make HNO₃.","why":"NH₃ → NO → NO₂ → HNO₃."},{"text":"Copper can be refined by electrolysis.","why":"Pure Cu at the cathode."}],"false":[{"text":"Aluminium is made by heating Al₂O₃ with carbon.","why":"Electrolysis is needed."},{"text":"Sodium is made by electrolysing NaCl solution.","why":"That gives H₂, not Na."},{"text":"Copper is made by electrolysing molten Cu₂O only.","why":"Cu is obtained by smelting/displacement; refined by electrolysis."},{"text":"In electrolysis of brine, Cl₂ forms at the cathode.","why":"Cl₂ forms at the anode."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.

Why not the others:
- **A:** False: That gives H₂, not Na.
- **B:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **D:** False: Cl₂ forms at the anode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Too reactive to reduce with C.

Why not the others:
- **A:** False: Electrolysis is needed.
- **C:** False: That gives H₂, not Na.
- **D:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cl₂ forms at the anode.

Why not the others:
- **B:** True: Very active metal.
- **C:** True: Pure Cu at the cathode.
- **D:** True: Too reactive to reduce with C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Pure Cu at the cathode.

Why not the others:
- **A:** False: Cl₂ forms at the anode.
- **C:** False: That gives H₂, not Na.
- **D:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: That gives H₂, not Na.

Why not the others:
- **A:** True: Too reactive to reduce with C.
- **B:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **C:** True: Pure Cu at the cathode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"d","text":"Sodium is made by electrolysing molten NaCl."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"d","text":"Sodium is made by electrolysing molten NaCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Very active metal.

Why not the others:
- **A:** False: That gives H₂, not Na.
- **B:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **C:** False: Cl₂ forms at the anode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Sodium is made by electrolysing molten NaCl."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Sodium is made by electrolysing molten NaCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Electrolysis is needed.

Why not the others:
- **B:** True: Pure Cu at the cathode.
- **C:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **D:** True: Very active metal.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Pure Cu at the cathode.

Why not the others:
- **A:** False: Cl₂ forms at the anode.
- **B:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **D:** False: Electrolysis is needed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: NH₃ → NO → NO₂ → HNO₃.

Why not the others:
- **A:** False: Cl₂ forms at the anode.
- **C:** False: That gives H₂, not Na.
- **D:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: NH₃ → NO → NO₂ → HNO₃.

Why not the others:
- **A:** False: Electrolysis is needed.
- **B:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **D:** False: That gives H₂, not Na.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu is obtained by smelting/displacement; refined by electrolysis.

Why not the others:
- **A:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **B:** True: Pure Cu at the cathode.
- **C:** True: Very active metal.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.

Why not the others:
- **B:** False: That gives H₂, not Na.
- **C:** False: Electrolysis is needed.
- **D:** False: Cl₂ forms at the anode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu is obtained by smelting/displacement; refined by electrolysis.

Why not the others:
- **A:** True: Too reactive to reduce with C.
- **B:** True: Very active metal.
- **C:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cl₂ forms at the anode.

Why not the others:
- **B:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **C:** True: Very active metal.
- **D:** True: NH₃ → NO → NO₂ → HNO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cl₂ forms at the anode.

Why not the others:
- **A:** True: Too reactive to reduce with C.
- **C:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **D:** True: NH₃ → NO → NO₂ → HNO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Very active metal.

Why not the others:
- **A:** False: Cl₂ forms at the anode.
- **B:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **D:** False: Electrolysis is needed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"d","text":"Sodium is made by electrolysing NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: That gives H₂, not Na.

Why not the others:
- **A:** True: Very active metal.
- **B:** True: NH₃ → NO → NO₂ → HNO₃.
- **C:** True: Too reactive to reduce with C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Electrolysis is needed.

Why not the others:
- **A:** True: Very active metal.
- **C:** True: NH₃ → NO → NO₂ → HNO₃.
- **D:** True: Too reactive to reduce with C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"Ostwald process: NH₃ is oxidised to make HNO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: NH₃ → NO → NO₂ → HNO₃.

Why not the others:
- **A:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **B:** False: Cl₂ forms at the anode.
- **C:** False: Electrolysis is needed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Copper can be refined by electrolysis."},{"key":"c","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Pure Cu at the cathode.

Why not the others:
- **A:** False: That gives H₂, not Na.
- **C:** False: Cl₂ forms at the anode.
- **D:** False: Electrolysis is needed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing molten NaCl."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"d","text":"In electrolysis of brine, Cl₂ forms at the cathode."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Very active metal.

Why not the others:
- **B:** False: That gives H₂, not Na.
- **C:** False: Electrolysis is needed.
- **D:** False: Cl₂ forms at the anode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing NaCl solution."},{"key":"d","text":"Copper is made by electrolysing molten Cu₂O only."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.

Why not the others:
- **A:** False: Electrolysis is needed.
- **C:** False: That gives H₂, not Na.
- **D:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"Sodium is made by electrolysing molten NaCl."},{"key":"c","text":"Copper can be refined by electrolysis."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: That gives H₂, not Na.

Why not the others:
- **B:** True: Very active metal.
- **C:** True: Pure Cu at the cathode.
- **D:** True: Too reactive to reduce with C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Copper can be refined by electrolysis."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Iron is made by reducing iron ore with CO in a blast furnace."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Copper can be refined by electrolysis."},{"key":"b","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Iron is made by reducing iron ore with CO in a blast furnace."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cu is obtained by smelting/displacement; refined by electrolysis.

Why not the others:
- **A:** True: Pure Cu at the cathode.
- **B:** True: NH₃ → NO → NO₂ → HNO₃.
- **D:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Copper can be refined by electrolysis."},{"key":"b","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Copper can be refined by electrolysis."},{"key":"b","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"c","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Electrolysis is needed.

Why not the others:
- **A:** True: Pure Cu at the cathode.
- **B:** True: Too reactive to reduce with C.
- **C:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is obtained by electrolysing molten Al₂O₃."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Aluminium is made by heating Al₂O₃ with carbon."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Too reactive to reduce with C.

Why not the others:
- **B:** False: Cl₂ forms at the anode.
- **C:** False: Cu is obtained by smelting/displacement; refined by electrolysis.
- **D:** False: Electrolysis is needed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is made by electrolysing NaCl solution."},{"key":"b","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Too reactive to reduce with C.

Why not the others:
- **A:** False: That gives H₂, not Na.
- **B:** False: Cl₂ forms at the anode.
- **C:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Copper can be refined by electrolysis."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"b","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"c","text":"Ostwald process: NH₃ is oxidised to make HNO₃."},{"key":"d","text":"Copper can be refined by electrolysis."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Electrolysis is needed.

Why not the others:
- **A:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **C:** True: NH₃ → NO → NO₂ → HNO₃.
- **D:** True: Pure Cu at the cathode.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about obtaining metals and materials is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Copper can be refined by electrolysis."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about obtaining metals and materials is correct?$j$ and x.options = $j$[{"key":"a","text":"Aluminium is made by heating Al₂O₃ with carbon."},{"key":"b","text":"Sodium is made by electrolysing NaCl solution."},{"key":"c","text":"Copper is made by electrolysing molten Cu₂O only."},{"key":"d","text":"Copper can be refined by electrolysis."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Pure Cu at the cathode.

Why not the others:
- **A:** False: Electrolysis is needed.
- **B:** False: That gives H₂, not Na.
- **C:** False: Cu is obtained by smelting/displacement; refined by electrolysis.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb, 'engine:C4.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In electrolysis of brine, Cl₂ forms at the cathode."},{"key":"b","text":"Iron is made by reducing iron ore with CO in a blast furnace."},{"key":"c","text":"Sodium is made by electrolysing molten NaCl."},{"key":"d","text":"Aluminium is obtained by electrolysing molten Al₂O₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cl₂ forms at the anode.

Why not the others:
- **B:** True: Fe₂O₃ + 3CO → 2Fe + 3CO₂.
- **C:** True: Very active metal.
- **D:** True: Too reactive to reduce with C.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.q004', pg_temp.tid('csca_chem', 4, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.4.q004","topic":"C4.4","level":2,"stems":["In the chlor-alkali process (electrolysis of saturated brine), the cathode products are:"],"options":["H₂ and NaOH","Cl₂","Na metal","O₂"],"answer":0,"why_wrong":{"1":"Cl₂ forms at the anode.","2":"Na forms only from molten NaCl.","3":"Cl⁻ is oxidised before water at the anode."},"explanation":["2H₂O + 2e⁻ → H₂ + 2OH⁻ at the cathode."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
