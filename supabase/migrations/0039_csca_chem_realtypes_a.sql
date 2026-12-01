-- CSCA Chemistry batch 4-5 (real-exam question types): engine items + bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.p002', pg_temp.tid('csca_chem', 1, 2), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.2.p002","topic":"C1.2","level":1,"stems":{"pick_true":["Which name matches its formula?"],"pick_false":["Which name does NOT match its formula?"]},"true":[{"text":"Na₂CO₃: sodium carbonate","why":"Correct name."},{"text":"NaHCO₃: sodium hydrogen carbonate","why":"Correct name."},{"text":"CaCO₃: calcium carbonate","why":"Correct name."},{"text":"KMnO₄: potassium permanganate","why":"Correct name."},{"text":"Fe₂O₃: iron(III) oxide","why":"Correct name."},{"text":"FeCl₂: iron(II) chloride","why":"Correct name."},{"text":"CuSO₄: copper(II) sulfate","why":"Correct name."},{"text":"NH₄Cl: ammonium chloride","why":"Correct name."},{"text":"Ca(OH)₂: calcium hydroxide","why":"Correct name."},{"text":"Al₂(SO₄)₃: aluminium sulfate","why":"Correct name."},{"text":"NaClO: sodium hypochlorite","why":"Correct name."},{"text":"Na₂SO₃: sodium sulfite","why":"Correct name."}],"false":[{"text":"Na₂CO₃: sodium hydrogen carbonate","why":"That is NaHCO₃."},{"text":"FeCl₂: iron(III) chloride","why":"Fe is +2 here."},{"text":"KMnO₄: potassium manganate","why":"K₂MnO₄ is the manganate; KMnO₄ is permanganate."},{"text":"Na₂SO₃: sodium sulfate","why":"Sulfate is SO₄²⁻; SO₃²⁻ is sulfite."},{"text":"Fe₂O₃: iron(II) oxide","why":"Fe is +3."},{"text":"NaClO: sodium chlorate","why":"NaClO₃ is chlorate."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₂O₃: iron(III) oxide"},{"key":"b","text":"Na₂SO₃: sodium sulfate"},{"key":"c","text":"CaCO₃: calcium carbonate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Fe₂O₃: iron(III) oxide"},{"key":"b","text":"Na₂SO₃: sodium sulfate"},{"key":"c","text":"CaCO₃: calcium carbonate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Na₂SO₃: sodium sulfite"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Na₂SO₃: sodium sulfite"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **C:** False: NaClO₃ is chlorate.
- **D:** False: Fe is +3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₂O₃: iron(II) oxide"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Fe₂O₃: iron(II) oxide"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: Fe is +3.
- **B:** False: NaClO₃ is chlorate.
- **D:** False: Fe is +2 here.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"FeCl₂: iron(II) chloride"},{"key":"b","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"c","text":"Al₂(SO₄)₃: aluminium sulfate"},{"key":"d","text":"KMnO₄: potassium manganate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"FeCl₂: iron(II) chloride"},{"key":"b","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"c","text":"Al₂(SO₄)₃: aluminium sulfate"},{"key":"d","text":"KMnO₄: potassium manganate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.

Why not the others:
- **A:** True: Correct name.
- **B:** True: Correct name.
- **C:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"Na₂CO₃: sodium carbonate"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"NaClO: sodium chlorate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"Na₂CO₃: sodium carbonate"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"NaClO: sodium chlorate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: That is NaHCO₃.
- **C:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.
- **D:** False: NaClO₃ is chlorate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CaCO₃: calcium carbonate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"CaCO₃: calcium carbonate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Correct name.

Why not the others:
- **B:** False: That is NaHCO₃.
- **C:** False: Fe is +3.
- **D:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Ca(OH)₂: calcium hydroxide"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"FeCl₂: iron(II) chloride"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Ca(OH)₂: calcium hydroxide"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"FeCl₂: iron(II) chloride"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.

Why not the others:
- **B:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Ca(OH)₂: calcium hydroxide"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Ca(OH)₂: calcium hydroxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **B:** False: NaClO₃ is chlorate.
- **C:** False: Fe is +3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Fe₂O₃: iron(III) oxide"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Ca(OH)₂: calcium hydroxide"},{"key":"d","text":"Na₂SO₃: sodium sulfite"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Fe₂O₃: iron(III) oxide"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Ca(OH)₂: calcium hydroxide"},{"key":"d","text":"Na₂SO₃: sodium sulfite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is NaHCO₃.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Fe₂O₃: iron(II) oxide"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Fe₂O₃: iron(II) oxide"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Correct name.

Why not the others:
- **B:** False: Fe is +3.
- **C:** False: NaClO₃ is chlorate.
- **D:** False: That is NaHCO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium permanganate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium permanganate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Correct name.

Why not the others:
- **B:** False: Fe is +2 here.
- **C:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.
- **D:** False: Fe is +3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NH₄Cl: ammonium chloride"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"NH₄Cl: ammonium chloride"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Correct name.

Why not the others:
- **B:** False: Fe is +2 here.
- **C:** False: That is NaHCO₃.
- **D:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium carbonate"},{"key":"b","text":"Ca(OH)₂: calcium hydroxide"},{"key":"c","text":"NaClO: sodium hypochlorite"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium carbonate"},{"key":"b","text":"Ca(OH)₂: calcium hydroxide"},{"key":"c","text":"NaClO: sodium hypochlorite"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Fe is +2 here.

Why not the others:
- **A:** True: Correct name.
- **B:** True: Correct name.
- **C:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"Na₂CO₃: sodium carbonate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"NaClO: sodium chlorate"},{"key":"c","text":"Na₂CO₃: sodium carbonate"},{"key":"d","text":"Fe₂O₃: iron(II) oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: That is NaHCO₃.
- **B:** False: NaClO₃ is chlorate.
- **D:** False: Fe is +3.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium carbonate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"NaClO: sodium hypochlorite"},{"key":"d","text":"NaHCO₃: sodium hydrogen carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium carbonate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"NaClO: sodium hypochlorite"},{"key":"d","text":"NaHCO₃: sodium hydrogen carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Fe is +2 here.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"CuSO₄: copper(II) sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"CuSO₄: copper(II) sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: NaClO₃ is chlorate.
- **B:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **C:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"NH₄Cl: ammonium chloride"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"NaClO: sodium chlorate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"NH₄Cl: ammonium chloride"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"NaClO: sodium chlorate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: That is NaHCO₃.
- **C:** False: Fe is +3.
- **D:** False: NaClO₃ is chlorate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"FeCl₂: iron(II) chloride"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"FeCl₂: iron(II) chloride"},{"key":"c","text":"CuSO₄: copper(II) sulfate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: That is NaHCO₃.

Why not the others:
- **B:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: NaClO₃ is chlorate.
- **C:** False: Fe is +3.
- **D:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"Fe₂O₃: iron(II) oxide"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"Fe₂O₃: iron(II) oxide"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: NaClO₃ is chlorate.
- **B:** False: Fe is +3.
- **D:** False: That is NaHCO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Na₂CO₃: sodium carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfite"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Na₂CO₃: sodium carbonate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfite"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Fe is +3.

Why not the others:
- **A:** True: Correct name.
- **B:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"NH₄Cl: ammonium chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"KMnO₄: potassium permanganate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium chlorate"},{"key":"b","text":"NH₄Cl: ammonium chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"KMnO₄: potassium permanganate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: NaClO₃ is chlorate.

Why not the others:
- **B:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂SO₃: sodium sulfite"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"d","text":"CaCO₃: calcium carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂SO₃: sodium sulfite"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"NaHCO₃: sodium hydrogen carbonate"},{"key":"d","text":"CaCO₃: calcium carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CuSO₄: copper(II) sulfate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"NH₄Cl: ammonium chloride"},{"key":"d","text":"KMnO₄: potassium permanganate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄: copper(II) sulfate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"NH₄Cl: ammonium chloride"},{"key":"d","text":"KMnO₄: potassium permanganate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is NaHCO₃.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"b","text":"FeCl₂: iron(III) chloride"},{"key":"c","text":"NaClO: sodium chlorate"},{"key":"d","text":"Na₂CO₃: sodium carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: That is NaHCO₃.
- **B:** False: Fe is +2 here.
- **C:** False: NaClO₃ is chlorate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Ca(OH)₂: calcium hydroxide"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Ca(OH)₂: calcium hydroxide"},{"key":"d","text":"FeCl₂: iron(III) chloride"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **B:** False: That is NaHCO₃.
- **D:** False: Fe is +2 here.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Na₂SO₃: sodium sulfate"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"FeCl₂: iron(II) chloride"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"NaClO: sodium hypochlorite"},{"key":"b","text":"Na₂SO₃: sodium sulfate"},{"key":"c","text":"Na₂SO₃: sodium sulfite"},{"key":"d","text":"FeCl₂: iron(II) chloride"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"FeCl₂: iron(II) chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"KMnO₄: potassium manganate"},{"key":"b","text":"FeCl₂: iron(II) chloride"},{"key":"c","text":"Na₂SO₃: sodium sulfate"},{"key":"d","text":"Na₂CO₃: sodium hydrogen carbonate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Correct name.

Why not the others:
- **A:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **C:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.
- **D:** False: That is NaHCO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name does NOT match its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂SO₃: sodium sulfite"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Na₂CO₃: sodium carbonate"},{"key":"d","text":"CuSO₄: copper(II) sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name does NOT match its formula?$j$ and x.options = $j$[{"key":"a","text":"Na₂SO₃: sodium sulfite"},{"key":"b","text":"Na₂CO₃: sodium hydrogen carbonate"},{"key":"c","text":"Na₂CO₃: sodium carbonate"},{"key":"d","text":"CuSO₄: copper(II) sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is NaHCO₃.

Why not the others:
- **A:** True: Correct name.
- **C:** True: Correct name.
- **D:** True: Correct name.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which name matches its formula?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Al₂(SO₄)₃: aluminium sulfate"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb, 'engine:C1.2.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which name matches its formula?$j$ and x.options = $j$[{"key":"a","text":"Al₂(SO₄)₃: aluminium sulfate"},{"key":"b","text":"KMnO₄: potassium manganate"},{"key":"c","text":"Fe₂O₃: iron(II) oxide"},{"key":"d","text":"Na₂SO₃: sodium sulfate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Correct name.

Why not the others:
- **B:** False: K₂MnO₄ is the manganate; KMnO₄ is permanganate.
- **C:** False: Fe is +3.
- **D:** False: Sulfate is SO₄²⁻; SO₃²⁻ is sulfite.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.t004', pg_temp.tid('csca_chem', 1, 2), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.2.t004","topic":"C1.2","level":1,"contexts":[{"m":"Al","v":3,"n":"O","w":2,"f":"Al₂O₃","x1":"AlO","x2":"AlO₃","x3":"Al₃O₂"},{"m":"Mg","v":2,"n":"Cl","w":1,"f":"MgCl₂","x1":"MgCl","x2":"Mg₂Cl","x3":"MgCl₃"},{"m":"Fe(III)","v":3,"n":"SO₄","w":2,"f":"Fe₂(SO₄)₃","x1":"FeSO₄","x2":"Fe₃(SO₄)₂","x3":"Fe(SO₄)₃"},{"m":"Ca","v":2,"n":"PO₄","w":3,"f":"Ca₃(PO₄)₂","x1":"CaPO₄","x2":"Ca₂(PO₄)₃","x3":"Ca₃PO₄"},{"m":"Na","v":1,"n":"SO₄","w":2,"f":"Na₂SO₄","x1":"NaSO₄","x2":"Na(SO₄)₂","x3":"Na₃SO₄"},{"m":"NH₄","v":1,"n":"CO₃","w":2,"f":"(NH₄)₂CO₃","x1":"NH₄CO₃","x2":"NH₄(CO₃)₂","x3":"(NH₄)₃CO₃"},{"m":"Fe(II)","v":2,"n":"OH","w":1,"f":"Fe(OH)₂","x1":"FeOH","x2":"Fe(OH)₃","x3":"Fe₂OH"},{"m":"K","v":1,"n":"O","w":2,"f":"K₂O","x1":"KO","x2":"KO₂","x3":"K₃O"}],"variants":[{"stems":["{m} has valence {v} and the group {n} has valence {w}. The correct formula of the compound is:"],"answer_text":"{f}","distractors":[{"text":"{x1}","why":"Total positive valence must equal total negative valence."},{"text":"{x2}","why":"Cross over the valences: {m} × {w}, {n} × {v}, then simplify."},{"text":"{x3}","why":"The charges do not balance."}],"solution":["Positive total = negative total.","Cross-multiply valences and simplify → {f}."]}],"concept":["Sum of valences in a compound is zero (cross-over rule)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.p003', pg_temp.tid('csca_chem', 1, 2), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.2.p003","topic":"C1.2","level":1,"stems":{"pick_true":["Which element symbol is written correctly?"],"pick_false":["Which element symbol is NOT written correctly?"]},"true":[{"text":"Sodium: Na","why":"From Latin natrium."},{"text":"Potassium: K","why":"Kalium."},{"text":"Iron: Fe","why":"Ferrum."},{"text":"Copper: Cu","why":"Cuprum."},{"text":"Silver: Ag","why":"Argentum."},{"text":"Mercury: Hg","why":"Hydrargyrum."}],"false":[{"text":"Sodium: So","why":"Na."},{"text":"Potassium: P","why":"P is phosphorus; potassium is K."},{"text":"Silver: Si","why":"Si is silicon; silver is Ag."},{"text":"Copper: Co","why":"Co is cobalt; copper is Cu."},{"text":"Magnesium: Mn","why":"Mn is manganese; magnesium is Mg."},{"text":"Chlorine: CL","why":"Second letter lowercase: Cl."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Chlorine: CL"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Magnesium: Mn"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Chlorine: CL"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Magnesium: Mn"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Hydrargyrum.

Why not the others:
- **A:** False: Second letter lowercase: Cl.
- **B:** False: Na.
- **C:** False: Mn is manganese; magnesium is Mg.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Silver: Ag"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Copper: Cu"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver: Ag"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Copper: Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Second letter lowercase: Cl.

Why not the others:
- **A:** True: Argentum.
- **B:** True: Ferrum.
- **D:** True: Cuprum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Silver: Ag"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Silver: Ag"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Co is cobalt; copper is Cu.

Why not the others:
- **B:** True: Ferrum.
- **C:** True: Kalium.
- **D:** True: Argentum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Iron: Fe"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Iron: Fe"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Si is silicon; silver is Ag.

Why not the others:
- **A:** True: Cuprum.
- **B:** True: From Latin natrium.
- **D:** True: Ferrum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Mercury: Hg"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Mercury: Hg"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na.

Why not the others:
- **A:** True: Kalium.
- **B:** True: Hydrargyrum.
- **D:** True: From Latin natrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Potassium: K"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Potassium: K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Kalium.

Why not the others:
- **A:** False: Si is silicon; silver is Ag.
- **B:** False: Na.
- **C:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Co is cobalt; copper is Cu.

Why not the others:
- **A:** True: Cuprum.
- **C:** True: Kalium.
- **D:** True: From Latin natrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Potassium: P"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Silver: Si"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Potassium: P"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Silver: Si"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Kalium.

Why not the others:
- **A:** False: Mn is manganese; magnesium is Mg.
- **B:** False: P is phosphorus; potassium is K.
- **D:** False: Si is silicon; silver is Ag.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Potassium: P"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Chlorine: CL"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Potassium: P"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Chlorine: CL"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Ferrum.

Why not the others:
- **B:** False: P is phosphorus; potassium is K.
- **C:** False: Na.
- **D:** False: Second letter lowercase: Cl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Silver: Ag"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Potassium: P"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Silver: Ag"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Potassium: P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: P is phosphorus; potassium is K.

Why not the others:
- **A:** True: Kalium.
- **B:** True: Argentum.
- **C:** True: Ferrum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: Na"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Mercury: Hg"},{"key":"d","text":"Iron: Fe"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: Na"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Mercury: Hg"},{"key":"d","text":"Iron: Fe"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Na.

Why not the others:
- **A:** True: From Latin natrium.
- **C:** True: Hydrargyrum.
- **D:** True: Ferrum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Copper: Co"},{"key":"d","text":"Silver: Ag"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Copper: Co"},{"key":"d","text":"Silver: Ag"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Argentum.

Why not the others:
- **A:** False: Mn is manganese; magnesium is Mg.
- **B:** False: Second letter lowercase: Cl.
- **C:** False: Co is cobalt; copper is Cu.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Copper: Co"},{"key":"d","text":"Copper: Cu"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Copper: Co"},{"key":"d","text":"Copper: Cu"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Cuprum.

Why not the others:
- **A:** False: Na.
- **B:** False: Second letter lowercase: Cl.
- **C:** False: Co is cobalt; copper is Cu.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Hydrargyrum.

Why not the others:
- **A:** False: Co is cobalt; copper is Cu.
- **B:** False: Na.
- **C:** False: Second letter lowercase: Cl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Chlorine: CL"},{"key":"b","text":"Magnesium: Mn"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Chlorine: CL"},{"key":"b","text":"Magnesium: Mn"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: From Latin natrium.

Why not the others:
- **A:** False: Second letter lowercase: Cl.
- **B:** False: Mn is manganese; magnesium is Mg.
- **C:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: From Latin natrium.

Why not the others:
- **A:** False: Na.
- **B:** False: Co is cobalt; copper is Cu.
- **C:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Mercury: Hg"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Magnesium: Mn"},{"key":"d","text":"Potassium: P"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Mercury: Hg"},{"key":"b","text":"Copper: Co"},{"key":"c","text":"Magnesium: Mn"},{"key":"d","text":"Potassium: P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Hydrargyrum.

Why not the others:
- **B:** False: Co is cobalt; copper is Cu.
- **C:** False: Mn is manganese; magnesium is Mg.
- **D:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Silver: Ag"},{"key":"b","text":"Potassium: K"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Silver: Si"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver: Ag"},{"key":"b","text":"Potassium: K"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Silver: Si"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Si is silicon; silver is Ag.

Why not the others:
- **A:** True: Argentum.
- **B:** True: Kalium.
- **C:** True: Ferrum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Copper: Cu"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Copper: Cu"},{"key":"c","text":"Sodium: So"},{"key":"d","text":"Mercury: Hg"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na.

Why not the others:
- **A:** True: Ferrum.
- **B:** True: Cuprum.
- **D:** True: Hydrargyrum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Copper: Cu"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Magnesium: Mn"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Co"},{"key":"b","text":"Copper: Cu"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Magnesium: Mn"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Cuprum.

Why not the others:
- **A:** False: Co is cobalt; copper is Cu.
- **C:** False: Second letter lowercase: Cl.
- **D:** False: Mn is manganese; magnesium is Mg.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Magnesium: Mn"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: So"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Potassium: K"},{"key":"b","text":"Magnesium: Mn"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: So"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Kalium.

Why not the others:
- **B:** False: Mn is manganese; magnesium is Mg.
- **C:** False: P is phosphorus; potassium is K.
- **D:** False: Na.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Potassium: P"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Iron: Fe"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Potassium: P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Ferrum.

Why not the others:
- **A:** False: Na.
- **C:** False: Si is silicon; silver is Ag.
- **D:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Copper: Co"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Chlorine: CL"},{"key":"d","text":"Copper: Co"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: From Latin natrium.

Why not the others:
- **A:** False: Si is silicon; silver is Ag.
- **C:** False: Second letter lowercase: Cl.
- **D:** False: Co is cobalt; copper is Cu.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Potassium: P"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Magnesium: Mn"},{"key":"b","text":"Sodium: Na"},{"key":"c","text":"Silver: Si"},{"key":"d","text":"Potassium: P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: From Latin natrium.

Why not the others:
- **A:** False: Mn is manganese; magnesium is Mg.
- **C:** False: Si is silicon; silver is Ag.
- **D:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Sodium: Na"},{"key":"d","text":"Potassium: P"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: So"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Sodium: Na"},{"key":"d","text":"Potassium: P"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: From Latin natrium.

Why not the others:
- **A:** False: Na.
- **B:** False: Second letter lowercase: Cl.
- **D:** False: P is phosphorus; potassium is K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Mercury: Hg"},{"key":"c","text":"Silver: Ag"},{"key":"d","text":"Silver: Si"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Mercury: Hg"},{"key":"c","text":"Silver: Ag"},{"key":"d","text":"Silver: Si"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Si is silicon; silver is Ag.

Why not the others:
- **A:** True: Cuprum.
- **B:** True: Hydrargyrum.
- **C:** True: Argentum.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Silver: Si"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: So"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Copper: Cu"},{"key":"b","text":"Silver: Si"},{"key":"c","text":"Potassium: P"},{"key":"d","text":"Sodium: So"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cuprum.

Why not the others:
- **B:** False: Si is silicon; silver is Ag.
- **C:** False: P is phosphorus; potassium is K.
- **D:** False: Na.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Copper: Cu"},{"key":"d","text":"Copper: Co"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is written correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver: Si"},{"key":"b","text":"Sodium: So"},{"key":"c","text":"Copper: Cu"},{"key":"d","text":"Copper: Co"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Cuprum.

Why not the others:
- **A:** False: Si is silicon; silver is Ag.
- **B:** False: Na.
- **D:** False: Co is cobalt; copper is Cu.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron: Fe"},{"key":"b","text":"Chlorine: CL"},{"key":"c","text":"Potassium: K"},{"key":"d","text":"Sodium: Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Second letter lowercase: Cl.

Why not the others:
- **A:** True: Ferrum.
- **C:** True: Kalium.
- **D:** True: From Latin natrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which element symbol is NOT written correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Sodium: Na"},{"key":"b","text":"Silver: Si"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Potassium: K"}]$j$::jsonb, 'engine:C1.2.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which element symbol is NOT written correctly?$j$ and x.options = $j$[{"key":"a","text":"Sodium: Na"},{"key":"b","text":"Silver: Si"},{"key":"c","text":"Iron: Fe"},{"key":"d","text":"Potassium: K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Si is silicon; silver is Ag.

Why not the others:
- **A:** True: From Latin natrium.
- **C:** True: Ferrum.
- **D:** True: Kalium.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.p003', pg_temp.tid('csca_chem', 1, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.1.p003","topic":"C1.1","level":1,"stems":{"pick_true":["Which pair are allotropes?"],"pick_false":["Which pair are NOT allotropes?"]},"true":[{"text":"O₂ and O₃","why":"Two forms of oxygen."},{"text":"diamond and graphite","why":"Two forms of carbon."},{"text":"red phosphorus and white phosphorus","why":"Two forms of P."},{"text":"C₆₀ and graphite","why":"Both pure carbon."}],"false":[{"text":"H₂O and H₂O₂","why":"Compounds, not element forms."},{"text":"¹²C and ¹⁴C","why":"Those are isotopes."},{"text":"CO and CO₂","why":"Different compounds."},{"text":"Na and Na⁺","why":"Atom and ion."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.p004', pg_temp.tid('csca_chem', 1, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.1.p004","topic":"C1.1","level":1,"stems":{"pick_true":["Which substance is classified correctly?"],"pick_false":["Which substance is classified INCORRECTLY?"]},"true":[{"text":"Na₂CO₃ — salt","why":"Metal ion + acid radical."},{"text":"CO₂ — acidic oxide","why":"Reacts with bases."},{"text":"KOH — base","why":"Gives OH⁻."},{"text":"Air — mixture","why":"N₂, O₂, …"},{"text":"NaHCO₃ — salt (acid salt)","why":"Contains replaceable H."}],"false":[{"text":"Na₂CO₃ — base","why":"Soda is basic in solution but it is a salt."},{"text":"CO — acidic oxide","why":"CO is a neutral (non-salt-forming) oxide."},{"text":"Ethanol — base","why":"It has –OH but is not a base."},{"text":"Brine — pure substance","why":"Mixture."},{"text":"Cu₂(OH)₂CO₃ — base","why":"Basic salt."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"KOH — base"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"CO — acidic oxide"},{"key":"d","text":"Air — mixture"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"KOH — base"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"CO — acidic oxide"},{"key":"d","text":"Air — mixture"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: CO is a neutral (non-salt-forming) oxide.

Why not the others:
- **A:** True: Gives OH⁻.
- **B:** True: Contains replaceable H.
- **D:** True: N₂, O₂, …$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Ethanol — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Ethanol — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **B:** False: Soda is basic in solution but it is a salt.
- **C:** False: It has –OH but is not a base.
- **D:** False: Mixture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — salt"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"KOH — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — salt"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"KOH — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Basic salt.

Why not the others:
- **A:** True: Reacts with bases.
- **B:** True: Metal ion + acid radical.
- **D:** True: Gives OH⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Na₂CO₃ — salt"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Na₂CO₃ — salt"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Metal ion + acid radical.

Why not the others:
- **A:** False: CO is a neutral (non-salt-forming) oxide.
- **C:** False: Basic salt.
- **D:** False: Soda is basic in solution but it is a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"KOH — base"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"KOH — base"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CO is a neutral (non-salt-forming) oxide.

Why not the others:
- **B:** True: N₂, O₂, …
- **C:** True: Gives OH⁻.
- **D:** True: Metal ion + acid radical.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **A:** False: CO is a neutral (non-salt-forming) oxide.
- **C:** False: Basic salt.
- **D:** False: It has –OH but is not a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"Brine — pure substance"},{"key":"c","text":"Na₂CO₃ — base"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"Brine — pure substance"},{"key":"c","text":"Na₂CO₃ — base"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Contains replaceable H.

Why not the others:
- **B:** False: Mixture.
- **C:** False: Soda is basic in solution but it is a salt.
- **D:** False: Basic salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Brine — pure substance"},{"key":"b","text":"KOH — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"NaHCO₃ — salt (acid salt)"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"Brine — pure substance"},{"key":"b","text":"KOH — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"NaHCO₃ — salt (acid salt)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Mixture.

Why not the others:
- **B:** True: Gives OH⁻.
- **C:** True: Reacts with bases.
- **D:** True: Contains replaceable H.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mixture.

Why not the others:
- **A:** True: N₂, O₂, …
- **B:** True: Contains replaceable H.
- **D:** True: Metal ion + acid radical.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"Air — mixture"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"Air — mixture"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: N₂, O₂, …

Why not the others:
- **A:** False: Basic salt.
- **B:** False: It has –OH but is not a base.
- **D:** False: CO is a neutral (non-salt-forming) oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Contains replaceable H.

Why not the others:
- **B:** False: Soda is basic in solution but it is a salt.
- **C:** False: Mixture.
- **D:** False: It has –OH but is not a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Ethanol — base"},{"key":"b","text":"Cu₂(OH)₂CO₃ — base"},{"key":"c","text":"KOH — base"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol — base"},{"key":"b","text":"Cu₂(OH)₂CO₃ — base"},{"key":"c","text":"KOH — base"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Gives OH⁻.

Why not the others:
- **A:** False: It has –OH but is not a base.
- **B:** False: Basic salt.
- **D:** False: Soda is basic in solution but it is a salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"NaHCO₃ — salt (acid salt)"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"NaHCO₃ — salt (acid salt)"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Contains replaceable H.

Why not the others:
- **A:** False: Basic salt.
- **B:** False: It has –OH but is not a base.
- **D:** False: CO is a neutral (non-salt-forming) oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"CO — acidic oxide"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Air — mixture"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"CO — acidic oxide"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Air — mixture"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: CO is a neutral (non-salt-forming) oxide.

Why not the others:
- **A:** True: Contains replaceable H.
- **C:** True: Reacts with bases.
- **D:** True: N₂, O₂, …$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **A:** False: Basic salt.
- **B:** False: It has –OH but is not a base.
- **D:** False: Mixture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na₂CO₃ — salt"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Na₂CO₃ — salt"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Metal ion + acid radical.

Why not the others:
- **B:** False: It has –OH but is not a base.
- **C:** False: Mixture.
- **D:** False: Basic salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"KOH — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"KOH — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Basic salt.

Why not the others:
- **A:** True: N₂, O₂, …
- **B:** True: Contains replaceable H.
- **D:** True: Gives OH⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Cu₂(OH)₂CO₃ — base"},{"key":"c","text":"Na₂CO₃ — salt"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"Cu₂(OH)₂CO₃ — base"},{"key":"c","text":"Na₂CO₃ — salt"},{"key":"d","text":"Ethanol — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Metal ion + acid radical.

Why not the others:
- **A:** False: CO is a neutral (non-salt-forming) oxide.
- **B:** False: Basic salt.
- **D:** False: It has –OH but is not a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"KOH — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"KOH — base"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"Na₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Soda is basic in solution but it is a salt.

Why not the others:
- **A:** True: Contains replaceable H.
- **B:** True: Gives OH⁻.
- **C:** True: Reacts with bases.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"NaHCO₃ — salt (acid salt)"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Ethanol — base"},{"key":"c","text":"NaHCO₃ — salt (acid salt)"},{"key":"d","text":"Na₂CO₃ — salt"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It has –OH but is not a base.

Why not the others:
- **A:** True: Reacts with bases.
- **C:** True: Contains replaceable H.
- **D:** True: Metal ion + acid radical.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Na₂CO₃ — salt"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"Air — mixture"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Na₂CO₃ — salt"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: CO is a neutral (non-salt-forming) oxide.

Why not the others:
- **A:** True: N₂, O₂, …
- **B:** True: Reacts with bases.
- **C:** True: Metal ion + acid radical.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Brine — pure substance"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Brine — pure substance"},{"key":"c","text":"CO₂ — acidic oxide"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **A:** False: Basic salt.
- **B:** False: Mixture.
- **D:** False: CO is a neutral (non-salt-forming) oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Ethanol — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"NaHCO₃ — salt (acid salt)"},{"key":"c","text":"Ethanol — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Contains replaceable H.

Why not the others:
- **A:** False: Basic salt.
- **C:** False: It has –OH but is not a base.
- **D:** False: Mixture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Brine — pure substance"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Na₂CO₃ — base"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Brine — pure substance"},{"key":"b","text":"CO₂ — acidic oxide"},{"key":"c","text":"Na₂CO₃ — base"},{"key":"d","text":"CO — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **A:** False: Mixture.
- **C:** False: Soda is basic in solution but it is a salt.
- **D:** False: CO is a neutral (non-salt-forming) oxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"KOH — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"KOH — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Mixture.

Why not the others:
- **A:** True: Reacts with bases.
- **B:** True: N₂, O₂, …
- **D:** True: Gives OH⁻.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"CO₂ — acidic oxide"},{"key":"b","text":"Na₂CO₃ — base"},{"key":"c","text":"Brine — pure substance"},{"key":"d","text":"Cu₂(OH)₂CO₃ — base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Reacts with bases.

Why not the others:
- **B:** False: Soda is basic in solution but it is a salt.
- **C:** False: Mixture.
- **D:** False: Basic salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Ethanol — base"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"KOH — base"},{"key":"d","text":"CO₂ — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"Ethanol — base"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"KOH — base"},{"key":"d","text":"CO₂ — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It has –OH but is not a base.

Why not the others:
- **B:** True: N₂, O₂, …
- **C:** True: Gives OH⁻.
- **D:** True: Reacts with bases.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified INCORRECTLY?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"KOH — base"},{"key":"c","text":"Air — mixture"},{"key":"d","text":"CO₂ — acidic oxide"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified INCORRECTLY?$j$ and x.options = $j$[{"key":"a","text":"CO — acidic oxide"},{"key":"b","text":"KOH — base"},{"key":"c","text":"Air — mixture"},{"key":"d","text":"CO₂ — acidic oxide"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CO is a neutral (non-salt-forming) oxide.

Why not the others:
- **B:** True: Gives OH⁻.
- **C:** True: N₂, O₂, …
- **D:** True: Reacts with bases.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"CO — acidic oxide"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"NaHCO₃ — salt (acid salt)"},{"key":"b","text":"CO — acidic oxide"},{"key":"c","text":"Cu₂(OH)₂CO₃ — base"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Contains replaceable H.

Why not the others:
- **B:** False: CO is a neutral (non-salt-forming) oxide.
- **C:** False: Basic salt.
- **D:** False: Mixture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which substance is classified correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"CO — acidic oxide"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb, 'engine:C1.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which substance is classified correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu₂(OH)₂CO₃ — base"},{"key":"b","text":"Air — mixture"},{"key":"c","text":"CO — acidic oxide"},{"key":"d","text":"Brine — pure substance"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: N₂, O₂, …

Why not the others:
- **A:** False: Basic salt.
- **C:** False: CO is a neutral (non-salt-forming) oxide.
- **D:** False: Mixture.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.q005', pg_temp.tid('csca_chem', 1, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.1.q005","topic":"C1.1","level":1,"stems":["The yellow flame seen when table salt is sprinkled into a fire is due to:"],"options":["the flame test of sodium (physical change)","burning of chlorine","a chemical reaction making Na₂O","decomposition of NaCl"],"answer":0,"why_wrong":{"1":"Chlorine gives no colour.","2":"Flame colour is an atomic emission, a physical process.","3":"NaCl does not decompose in a flame."},"explanation":["Flame tests: Na yellow, K violet, Ca brick-red, Cu green — a physical change."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.t001', pg_temp.tid('csca_chem', 2, 4), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C2.4.t001","topic":"C2.4","level":1,"contexts":[{"e":"Na","c":"yellow","d1":"violet (seen through blue cobalt glass)","d2":"brick-red","d3":"green"},{"e":"K","c":"violet (seen through blue cobalt glass)","d1":"brick-red","d2":"green","d3":"crimson"},{"e":"Ca","c":"brick-red","d1":"green","d2":"crimson","d3":"apple-green"},{"e":"Cu","c":"green","d1":"crimson","d2":"apple-green","d3":"yellow"},{"e":"Li","c":"crimson","d1":"apple-green","d2":"yellow","d3":"violet (seen through blue cobalt glass)"},{"e":"Ba","c":"apple-green","d1":"yellow","d2":"violet (seen through blue cobalt glass)","d3":"brick-red"}],"variants":[{"stems":["What flame colour does a compound of {e} give in a flame test?"],"answer_text":"{c}","distractors":[{"text":"{d1}","why":"Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green."},{"text":"{d2}","why":"Each metal has its own colour."},{"text":"{d3}","why":"Flame colour identifies the metal."}],"solution":["{e}: {c}."]}],"concept":["Flame tests identify metal ions."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of Ca give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"green"},{"key":"b","text":"crimson"},{"key":"c","text":"brick-red"},{"key":"d","text":"apple-green"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of Ca give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"green"},{"key":"b","text":"crimson"},{"key":"c","text":"brick-red"},{"key":"d","text":"apple-green"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ca: brick-red.

Why not the others:
- **A:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.
- **B:** Each metal has its own colour.
- **D:** Flame colour identifies the metal.

> Flame tests identify metal ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of Cu give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"green"},{"key":"b","text":"crimson"},{"key":"c","text":"yellow"},{"key":"d","text":"apple-green"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of Cu give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"green"},{"key":"b","text":"crimson"},{"key":"c","text":"yellow"},{"key":"d","text":"apple-green"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Cu: green.

Why not the others:
- **B:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.
- **C:** Flame colour identifies the metal.
- **D:** Each metal has its own colour.

> Flame tests identify metal ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of Li give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"apple-green"},{"key":"b","text":"yellow"},{"key":"c","text":"crimson"},{"key":"d","text":"violet (seen through blue cobalt glass)"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of Li give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"apple-green"},{"key":"b","text":"yellow"},{"key":"c","text":"crimson"},{"key":"d","text":"violet (seen through blue cobalt glass)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Li: crimson.

Why not the others:
- **A:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.
- **B:** Each metal has its own colour.
- **D:** Flame colour identifies the metal.

> Flame tests identify metal ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of K give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"crimson"},{"key":"b","text":"violet (seen through blue cobalt glass)"},{"key":"c","text":"brick-red"},{"key":"d","text":"green"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of K give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"crimson"},{"key":"b","text":"violet (seen through blue cobalt glass)"},{"key":"c","text":"brick-red"},{"key":"d","text":"green"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$K: violet (seen through blue cobalt glass).

Why not the others:
- **A:** Flame colour identifies the metal.
- **C:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.
- **D:** Each metal has its own colour.

> Flame tests identify metal ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of Na give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"brick-red"},{"key":"b","text":"green"},{"key":"c","text":"yellow"},{"key":"d","text":"violet (seen through blue cobalt glass)"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of Na give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"brick-red"},{"key":"b","text":"green"},{"key":"c","text":"yellow"},{"key":"d","text":"violet (seen through blue cobalt glass)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Na: yellow.

Why not the others:
- **A:** Each metal has its own colour.
- **B:** Flame colour identifies the metal.
- **D:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.

> Flame tests identify metal ions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What flame colour does a compound of Ba give in a flame test?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"violet (seen through blue cobalt glass)"},{"key":"b","text":"yellow"},{"key":"c","text":"brick-red"},{"key":"d","text":"apple-green"}]$j$::jsonb, 'engine:C2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What flame colour does a compound of Ba give in a flame test?$j$ and x.options = $j$[{"key":"a","text":"violet (seen through blue cobalt glass)"},{"key":"b","text":"yellow"},{"key":"c","text":"brick-red"},{"key":"d","text":"apple-green"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Ba: apple-green.

Why not the others:
- **A:** Each metal has its own colour.
- **B:** Learn the list: Na yellow, K violet, Ca brick-red, Cu green, Li crimson, Ba apple-green.
- **C:** Flame colour identifies the metal.

> Flame tests identify metal ions.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p007', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p007","topic":"C2.1","level":1,"stems":{"pick_true":["Which reaction type is matched correctly?"],"pick_false":["Which reaction type is NOT matched correctly?"]},"true":[{"text":"HCl + NaOH → NaCl + H₂O — neutralisation (double displacement)","why":"Acid + base."},{"text":"Zn + CuSO₄ → ZnSO₄ + Cu — displacement","why":"Element replaces element."},{"text":"CaCO₃ → CaO + CO₂ — decomposition","why":"One → several."},{"text":"2H₂ + O₂ → 2H₂O — combination","why":"Several → one."},{"text":"BaCl₂ + Na₂SO₄ → BaSO₄↓ + 2NaCl — double displacement","why":"Partners swap."}],"false":[{"text":"HCl + NaOH → NaCl + H₂O — displacement","why":"No element replaces another."},{"text":"CaO + H₂O → Ca(OH)₂ — decomposition","why":"It is combination."},{"text":"Fe + 2HCl → FeCl₂ + H₂ — double displacement","why":"Element Fe replaces H: displacement."},{"text":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂ — combination","why":"Decomposition."},{"text":"CO + CuO → Cu + CO₂ — displacement","why":"No element reactant: not displacement (it is redox)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.p004', pg_temp.tid('csca_chem', 3, 4), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.4.p004","topic":"C3.4","level":1,"stems":{"pick_true":["Which of the following is a non-electrolyte?"],"pick_false":["Which of the following is an electrolyte?"]},"true":[{"text":"sucrose","why":"Dissolves as molecules."},{"text":"ethanol","why":"No ions in water."},{"text":"CO₂","why":"Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte."},{"text":"NH₃","why":"NH₃·H₂O ionises, not NH₃ itself."},{"text":"glucose","why":"Molecular."}],"false":[{"text":"sodium acetate","why":"Salt."},{"text":"NaOH","why":"Strong base."},{"text":"H₂SO₄","why":"Strong acid."},{"text":"BaSO₄","why":"Insoluble but ionic."},{"text":"acetic acid","why":"Weak electrolyte (still an electrolyte)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"acetic acid"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"acetic acid"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Weak electrolyte (still an electrolyte).

Why not the others:
- **A:** True: NH₃·H₂O ionises, not NH₃ itself.
- **B:** True: Dissolves as molecules.
- **C:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No ions in water.

Why not the others:
- **B:** False: Salt.
- **C:** False: Strong base.
- **D:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"CO₂"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"CO₂"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.

Why not the others:
- **A:** False: Salt.
- **C:** False: Strong base.
- **D:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"NH₃"},{"key":"c","text":"glucose"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"NH₃"},{"key":"c","text":"glucose"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Insoluble but ionic.

Why not the others:
- **A:** True: No ions in water.
- **B:** True: NH₃·H₂O ionises, not NH₃ itself.
- **C:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"sodium acetate"},{"key":"d","text":"glucose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"sodium acetate"},{"key":"d","text":"glucose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Molecular.

Why not the others:
- **A:** False: Weak electrolyte (still an electrolyte).
- **B:** False: Strong acid.
- **C:** False: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.

Why not the others:
- **A:** False: Insoluble but ionic.
- **B:** False: Salt.
- **C:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"acetic acid"},{"key":"d","text":"sodium acetate"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"acetic acid"},{"key":"d","text":"sodium acetate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: NH₃·H₂O ionises, not NH₃ itself.

Why not the others:
- **B:** False: Strong acid.
- **C:** False: Weak electrolyte (still an electrolyte).
- **D:** False: Salt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Insoluble but ionic.

Why not the others:
- **A:** True: No ions in water.
- **B:** True: Dissolves as molecules.
- **C:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"glucose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"glucose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Insoluble but ionic.

Why not the others:
- **B:** True: Dissolves as molecules.
- **C:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.
- **D:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"acetic acid"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"sucrose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"acetic acid"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"sucrose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Dissolves as molecules.

Why not the others:
- **A:** False: Strong acid.
- **B:** False: Weak electrolyte (still an electrolyte).
- **C:** False: Insoluble but ionic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"NaOH"},{"key":"d","text":"sucrose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"H₂SO₄"},{"key":"c","text":"NaOH"},{"key":"d","text":"sucrose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Dissolves as molecules.

Why not the others:
- **A:** False: Salt.
- **B:** False: Strong acid.
- **C:** False: Strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"glucose"},{"key":"c","text":"NaOH"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"glucose"},{"key":"c","text":"NaOH"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Strong base.

Why not the others:
- **A:** True: No ions in water.
- **B:** True: Molecular.
- **D:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"sucrose"},{"key":"c","text":"glucose"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NH₃"},{"key":"b","text":"sucrose"},{"key":"c","text":"glucose"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Strong base.

Why not the others:
- **A:** True: NH₃·H₂O ionises, not NH₃ itself.
- **B:** True: Dissolves as molecules.
- **C:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"ethanol"},{"key":"c","text":"NH₃"},{"key":"d","text":"glucose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"ethanol"},{"key":"c","text":"NH₃"},{"key":"d","text":"glucose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Salt.

Why not the others:
- **B:** True: No ions in water.
- **C:** True: NH₃·H₂O ionises, not NH₃ itself.
- **D:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"NH₃"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"acetic acid"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"NH₃"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"acetic acid"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: NH₃·H₂O ionises, not NH₃ itself.

Why not the others:
- **A:** False: Salt.
- **C:** False: Insoluble but ionic.
- **D:** False: Weak electrolyte (still an electrolyte).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"glucose"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"glucose"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Molecular.

Why not the others:
- **A:** False: Strong base.
- **C:** False: Strong acid.
- **D:** False: Insoluble but ionic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"glucose"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"acetic acid"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"glucose"},{"key":"b","text":"sodium acetate"},{"key":"c","text":"acetic acid"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Molecular.

Why not the others:
- **B:** False: Salt.
- **C:** False: Weak electrolyte (still an electrolyte).
- **D:** False: Insoluble but ionic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"NH₃"},{"key":"c","text":"ethanol"},{"key":"d","text":"glucose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"NH₃"},{"key":"c","text":"ethanol"},{"key":"d","text":"glucose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Strong acid.

Why not the others:
- **B:** True: NH₃·H₂O ionises, not NH₃ itself.
- **C:** True: No ions in water.
- **D:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"sucrose"},{"key":"c","text":"ethanol"},{"key":"d","text":"NH₃"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"sucrose"},{"key":"c","text":"ethanol"},{"key":"d","text":"NH₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Strong acid.

Why not the others:
- **B:** True: Dissolves as molecules.
- **C:** True: No ions in water.
- **D:** True: NH₃·H₂O ionises, not NH₃ itself.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"sucrose"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"BaSO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"sucrose"},{"key":"c","text":"H₂SO₄"},{"key":"d","text":"BaSO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Dissolves as molecules.

Why not the others:
- **A:** False: Strong base.
- **C:** False: Strong acid.
- **D:** False: Insoluble but ionic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"ethanol"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"NaOH"},{"key":"b","text":"ethanol"},{"key":"c","text":"BaSO₄"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No ions in water.

Why not the others:
- **A:** False: Strong base.
- **C:** False: Insoluble but ionic.
- **D:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sucrose"},{"key":"b","text":"CO₂"},{"key":"c","text":"glucose"},{"key":"d","text":"sodium acetate"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sucrose"},{"key":"b","text":"CO₂"},{"key":"c","text":"glucose"},{"key":"d","text":"sodium acetate"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Salt.

Why not the others:
- **A:** True: Dissolves as molecules.
- **B:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.
- **C:** True: Molecular.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"CO₂"},{"key":"c","text":"NH₃"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"ethanol"},{"key":"b","text":"CO₂"},{"key":"c","text":"NH₃"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Strong base.

Why not the others:
- **A:** True: No ions in water.
- **B:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.
- **C:** True: NH₃·H₂O ionises, not NH₃ itself.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"acetic acid"},{"key":"c","text":"NaOH"},{"key":"d","text":"CO₂"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"acetic acid"},{"key":"c","text":"NaOH"},{"key":"d","text":"CO₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.

Why not the others:
- **A:** False: Insoluble but ionic.
- **B:** False: Weak electrolyte (still an electrolyte).
- **C:** False: Strong base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"NH₃"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sodium acetate"},{"key":"b","text":"NH₃"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: NH₃·H₂O ionises, not NH₃ itself.

Why not the others:
- **A:** False: Salt.
- **C:** False: Strong base.
- **D:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"CO₂"},{"key":"c","text":"glucose"},{"key":"d","text":"sucrose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"H₂SO₄"},{"key":"b","text":"CO₂"},{"key":"c","text":"glucose"},{"key":"d","text":"sucrose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Strong acid.

Why not the others:
- **B:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.
- **C:** True: Molecular.
- **D:** True: Dissolves as molecules.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"glucose"},{"key":"c","text":"sucrose"},{"key":"d","text":"ethanol"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"BaSO₄"},{"key":"b","text":"glucose"},{"key":"c","text":"sucrose"},{"key":"d","text":"ethanol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Insoluble but ionic.

Why not the others:
- **B:** True: Molecular.
- **C:** True: Dissolves as molecules.
- **D:** True: No ions in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a non-electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"sucrose"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a non-electrolyte?$j$ and x.options = $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"sucrose"},{"key":"c","text":"NaOH"},{"key":"d","text":"H₂SO₄"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Dissolves as molecules.

Why not the others:
- **A:** False: Weak electrolyte (still an electrolyte).
- **C:** False: Strong base.
- **D:** False: Strong acid.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"sucrose"},{"key":"b","text":"glucose"},{"key":"c","text":"NaOH"},{"key":"d","text":"ethanol"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"sucrose"},{"key":"b","text":"glucose"},{"key":"c","text":"NaOH"},{"key":"d","text":"ethanol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Strong base.

Why not the others:
- **A:** True: Dissolves as molecules.
- **B:** True: Molecular.
- **D:** True: No ions in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is an electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"glucose"}]$j$::jsonb, 'engine:C3.4.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is an electrolyte?$j$ and x.options = $j$[{"key":"a","text":"acetic acid"},{"key":"b","text":"sucrose"},{"key":"c","text":"CO₂"},{"key":"d","text":"glucose"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Weak electrolyte (still an electrolyte).

Why not the others:
- **B:** True: Dissolves as molecules.
- **C:** True: Its solution conducts because H₂CO₃ forms, but CO₂ itself is a non-electrolyte.
- **D:** True: Molecular.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.p004', pg_temp.tid('csca_chem', 2, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.2.p004","topic":"C2.2","level":2,"stems":{"pick_true":["Which pair are homologues?"],"pick_false":["Which pair are NOT homologues?"]},"true":[{"text":"CH₄ and C₃H₈","why":"Both alkanes, differ by 2 CH₂."},{"text":"C₂H₄ and C₃H₆ (propene)","why":"Both alkenes, differ by CH₂."},{"text":"CH₃OH and C₂H₅OH","why":"Both alcohols."},{"text":"HCOOH and CH₃COOH","why":"Both carboxylic acids."}],"false":[{"text":"C₂H₄ and C₂H₆","why":"Different classes (alkene vs alkane), same C."},{"text":"CH₃CH₂OH and CH₃OCH₃","why":"Isomers, not homologues."},{"text":"O₂ and O₃","why":"Allotropes."},{"text":"C₂H₅OH and CH₃COOH","why":"Different functional groups."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.p005', pg_temp.tid('csca_chem', 2, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.2.p005","topic":"C2.2","level":2,"stems":{"pick_true":["Which observation is matched to the correct reaction?"],"pick_false":["Which observation is NOT matched correctly?"]},"true":[{"text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO).","why":"Aldehydes reduce Ag(NH₃)₂⁺."},{"text":"Bromine water decolourises — the substance has C=C (addition).","why":"Alkene test."},{"text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO).","why":"Reducing sugar."},{"text":"Iodine turns blue — starch.","why":"Starch test."},{"text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution.","why":"Benzene ring keeps its stability."}],"false":[{"text":"Silver mirror with Tollens' reagent — the substance is an alcohol.","why":"Alcohols don't; aldehydes do."},{"text":"Benzene decolourises bromine water by addition.","why":"No addition; only extraction."},{"text":"Ethanol gives a silver mirror.","why":"Needs –CHO."},{"text":"Starch gives a silver mirror.","why":"Non-reducing; test with iodine."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Benzene ring keeps its stability.

Why not the others:
- **B:** False: No addition; only extraction.
- **C:** False: Non-reducing; test with iodine.
- **D:** False: Needs –CHO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs –CHO.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **B:** True: Aldehydes reduce Ag(NH₃)₂⁺.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Starch test.

Why not the others:
- **A:** False: Alcohols don't; aldehydes do.
- **B:** False: Non-reducing; test with iodine.
- **C:** False: No addition; only extraction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Non-reducing; test with iodine.

Why not the others:
- **A:** True: Alkene test.
- **B:** True: Aldehydes reduce Ag(NH₃)₂⁺.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Alcohols don't; aldehydes do.

Why not the others:
- **B:** True: Starch test.
- **C:** True: Aldehydes reduce Ag(NH₃)₂⁺.
- **D:** True: Reducing sugar.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Alcohols don't; aldehydes do.

Why not the others:
- **B:** True: Aldehydes reduce Ag(NH₃)₂⁺.
- **C:** True: Benzene ring keeps its stability.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Reducing sugar.

Why not the others:
- **A:** False: Alcohols don't; aldehydes do.
- **B:** False: Non-reducing; test with iodine.
- **C:** False: No addition; only extraction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Aldehydes reduce Ag(NH₃)₂⁺.

Why not the others:
- **A:** False: Alcohols don't; aldehydes do.
- **C:** False: Needs –CHO.
- **D:** False: Non-reducing; test with iodine.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Alkene test.

Why not the others:
- **A:** False: Needs –CHO.
- **B:** False: No addition; only extraction.
- **D:** False: Alcohols don't; aldehydes do.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Aldehydes reduce Ag(NH₃)₂⁺.

Why not the others:
- **B:** False: No addition; only extraction.
- **C:** False: Needs –CHO.
- **D:** False: Alcohols don't; aldehydes do.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Starch test.

Why not the others:
- **A:** False: No addition; only extraction.
- **C:** False: Needs –CHO.
- **D:** False: Non-reducing; test with iodine.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Alcohols don't; aldehydes do.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **C:** True: Starch test.
- **D:** True: Alkene test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Reducing sugar.

Why not the others:
- **A:** False: No addition; only extraction.
- **B:** False: Non-reducing; test with iodine.
- **D:** False: Needs –CHO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Iodine turns blue — starch."},{"key":"c","text":"Benzene decolourises bromine water by addition."},{"key":"d","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: No addition; only extraction.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **B:** True: Starch test.
- **D:** True: Aldehydes reduce Ag(NH₃)₂⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Reducing sugar.

Why not the others:
- **A:** False: Needs –CHO.
- **C:** False: Alcohols don't; aldehydes do.
- **D:** False: No addition; only extraction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Benzene ring keeps its stability.

Why not the others:
- **B:** False: Alcohols don't; aldehydes do.
- **C:** False: Non-reducing; test with iodine.
- **D:** False: Needs –CHO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: No addition; only extraction.

Why not the others:
- **A:** True: Alkene test.
- **B:** True: Reducing sugar.
- **C:** True: Aldehydes reduce Ag(NH₃)₂⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Aldehydes reduce Ag(NH₃)₂⁺.

Why not the others:
- **A:** False: Alcohols don't; aldehydes do.
- **B:** False: Non-reducing; test with iodine.
- **D:** False: No addition; only extraction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Benzene ring keeps its stability.

Why not the others:
- **A:** False: Alcohols don't; aldehydes do.
- **B:** False: No addition; only extraction.
- **C:** False: Non-reducing; test with iodine.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises bromine water by addition."},{"key":"b","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: No addition; only extraction.

Why not the others:
- **B:** True: Benzene ring keeps its stability.
- **C:** True: Starch test.
- **D:** True: Reducing sugar.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs –CHO.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **B:** True: Reducing sugar.
- **D:** True: Alkene test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine turns blue — starch."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine turns blue — starch."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"d","text":"Ethanol gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Needs –CHO.

Why not the others:
- **A:** True: Starch test.
- **B:** True: Reducing sugar.
- **C:** True: Benzene ring keeps its stability.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine turns blue — starch."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine turns blue — starch."},{"key":"b","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs –CHO.

Why not the others:
- **A:** True: Starch test.
- **B:** True: Aldehydes reduce Ag(NH₃)₂⁺.
- **D:** True: Reducing sugar.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch gives a silver mirror."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Starch gives a silver mirror."},{"key":"b","text":"Benzene decolourises bromine water by addition."},{"key":"c","text":"Ethanol gives a silver mirror."},{"key":"d","text":"Bromine water decolourises — the substance has C=C (addition)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Alkene test.

Why not the others:
- **A:** False: Non-reducing; test with iodine.
- **B:** False: No addition; only extraction.
- **C:** False: Needs –CHO.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Iodine turns blue — starch."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Non-reducing; test with iodine.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **B:** True: Reducing sugar.
- **D:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"b","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"c","text":"A silver mirror forms with Tollens' reagent — the substance has an aldehyde group (–CHO)."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Non-reducing; test with iodine.

Why not the others:
- **A:** True: Benzene ring keeps its stability.
- **B:** True: Alkene test.
- **C:** True: Aldehydes reduce Ag(NH₃)₂⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Ethanol gives a silver mirror."},{"key":"b","text":"Starch gives a silver mirror."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Alkene test.

Why not the others:
- **A:** False: Needs –CHO.
- **B:** False: Non-reducing; test with iodine.
- **D:** False: Alcohols don't; aldehydes do.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"b","text":"Benzene + Br₂ (FeBr₃) gives bromobenzene — substitution."},{"key":"c","text":"Iodine turns blue — starch."},{"key":"d","text":"Starch gives a silver mirror."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Non-reducing; test with iodine.

Why not the others:
- **A:** True: Alkene test.
- **B:** True: Benzene ring keeps its stability.
- **C:** True: Starch test.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"b","text":"Ethanol gives a silver mirror."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Brick-red precipitate with fresh Cu(OH)₂ on heating — glucose (–CHO)."},{"key":"b","text":"Ethanol gives a silver mirror."},{"key":"c","text":"Starch gives a silver mirror."},{"key":"d","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Reducing sugar.

Why not the others:
- **B:** False: Needs –CHO.
- **C:** False: Non-reducing; test with iodine.
- **D:** False: Alcohols don't; aldehydes do.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which observation is matched to the correct reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Starch gives a silver mirror."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which observation is matched to the correct reaction?$j$ and x.options = $j$[{"key":"a","text":"Starch gives a silver mirror."},{"key":"b","text":"Silver mirror with Tollens' reagent — the substance is an alcohol."},{"key":"c","text":"Bromine water decolourises — the substance has C=C (addition)."},{"key":"d","text":"Benzene decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Alkene test.

Why not the others:
- **A:** False: Non-reducing; test with iodine.
- **B:** False: Alcohols don't; aldehydes do.
- **D:** False: No addition; only extraction.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.t004', pg_temp.tid('csca_chem', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.1.t004","topic":"C3.1","level":2,"contexts":[{"s":"Ca²⁺","a":"2, 8, 8","b":"2, 8, 8, 2","c":"2, 8, 10","d":"2, 8, 6"},{"s":"Na⁺","a":"2, 8","b":"2, 8, 1","c":"2, 9","d":"2, 7"},{"s":"Cl⁻","a":"2, 8, 8","b":"2, 8, 7","c":"2, 8, 6","d":"2, 7, 8"},{"s":"S²⁻","a":"2, 8, 8","b":"2, 8, 6","c":"2, 8, 7","d":"2, 6, 8"},{"s":"Mg²⁺","a":"2, 8","b":"2, 8, 2","c":"2, 6","d":"2, 8, 4"},{"s":"Al³⁺","a":"2, 8","b":"2, 8, 3","c":"2, 5","d":"2, 8, 6"},{"s":"O²⁻","a":"2, 8","b":"2, 6","c":"2, 4","d":"2, 8, 2"},{"s":"K⁺","a":"2, 8, 8","b":"2, 8, 8, 1","c":"2, 8, 9","d":"2, 8, 7"}],"variants":[{"stems":["Which is the electron arrangement of {s}?"],"answer_text":"{a}","distractors":[{"text":"{b}","why":"That is the neutral atom; the ion has gained/lost electrons."},{"text":"{c}","why":"Shells fill 2, 8, 8 for these elements."},{"text":"{d}","why":"Count the electrons: Z − charge."}],"solution":["Electrons = Z − charge.","{s}: {a} (noble-gas arrangement)."]}],"concept":["Main-group ions reach the nearest noble-gas arrangement."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t006', pg_temp.tid('csca_chem', 1, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.3.t006","topic":"C1.3","level":1,"vars":{"m":{"set":[5,10,20,25,30]},"w":{"set":[45,70,80,95,120]}},"derived":{"p":"100*m/(m+w)"},"constraints":["nice(p, 'dec1')"],"variants":[{"stems":["{m} g of NaCl is dissolved in {w} g of water. What is the mass fraction of NaCl?"],"answer":"p","unit":"%","format":"auto","distractors":[{"expr":"100*m/w","why":"Divide by the mass of SOLUTION (solute + water)."},{"expr":"m","why":"Mass fraction = m(solute)/m(solution) × 100%."},{"expr":"100*w/(m+w)","why":"That is the water's fraction."}],"solution":["m(solution) = {m} + {w} = {=m+w} g.","w = {m}/{=m+w} × 100% = {p}%."]}],"concept":["Mass fraction = m(solute)/m(solution) × 100%."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 g of NaCl is dissolved in 70 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12.5 %"},{"key":"b","text":"10 %"},{"key":"c","text":"87.5 %"},{"key":"d","text":"$\\frac{100}{7}$ %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 g of NaCl is dissolved in 70 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"12.5 %"},{"key":"b","text":"10 %"},{"key":"c","text":"87.5 %"},{"key":"d","text":"$\\frac{100}{7}$ %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m(solution) = 10 + 70 = 80 g.
w = 10/80 × 100% = 12.5%.

Why not the others:
- **B:** Mass fraction = m(solute)/m(solution) × 100%.
- **C:** That is the water's fraction.
- **D:** Divide by the mass of SOLUTION (solute + water).

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 g of NaCl is dissolved in 80 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20 %"},{"key":"b","text":"40 %"},{"key":"c","text":"25 %"},{"key":"d","text":"80 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$20 g of NaCl is dissolved in 80 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"20 %"},{"key":"b","text":"40 %"},{"key":"c","text":"25 %"},{"key":"d","text":"80 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m(solution) = 20 + 80 = 100 g.
w = 20/100 × 100% = 20%.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Divide by the mass of SOLUTION (solute + water).
- **D:** That is the water's fraction.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 g of NaCl is dissolved in 45 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30 %"},{"key":"b","text":"40 %"},{"key":"c","text":"60 %"},{"key":"d","text":"$\\frac{200}{3}$ %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$30 g of NaCl is dissolved in 45 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"30 %"},{"key":"b","text":"40 %"},{"key":"c","text":"60 %"},{"key":"d","text":"$\\frac{200}{3}$ %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m(solution) = 30 + 45 = 75 g.
w = 30/75 × 100% = 40%.

Why not the others:
- **A:** Mass fraction = m(solute)/m(solution) × 100%.
- **C:** That is the water's fraction.
- **D:** Divide by the mass of SOLUTION (solute + water).

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 g of NaCl is dissolved in 120 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"80 %"},{"key":"b","text":"25 %"},{"key":"c","text":"20 %"},{"key":"d","text":"30 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$30 g of NaCl is dissolved in 120 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"80 %"},{"key":"b","text":"25 %"},{"key":"c","text":"20 %"},{"key":"d","text":"30 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m(solution) = 30 + 120 = 150 g.
w = 30/150 × 100% = 20%.

Why not the others:
- **A:** That is the water's fraction.
- **B:** Divide by the mass of SOLUTION (solute + water).
- **D:** Mass fraction = m(solute)/m(solution) × 100%.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 g of NaCl is dissolved in 95 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"95 %"},{"key":"c","text":"5 %"},{"key":"d","text":"2.5 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 g of NaCl is dissolved in 95 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"10 %"},{"key":"b","text":"95 %"},{"key":"c","text":"5 %"},{"key":"d","text":"2.5 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m(solution) = 5 + 95 = 100 g.
w = 5/100 × 100% = 5%.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is the water's fraction.
- **D:** A common slip value — recheck each step.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 g of NaCl is dissolved in 120 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{25}{6}$ %"},{"key":"b","text":"96 %"},{"key":"c","text":"4 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 g of NaCl is dissolved in 120 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{25}{6}$ %"},{"key":"b","text":"96 %"},{"key":"c","text":"4 %"},{"key":"d","text":"5 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m(solution) = 5 + 120 = 125 g.
w = 5/125 × 100% = 4%.

Why not the others:
- **A:** Divide by the mass of SOLUTION (solute + water).
- **B:** That is the water's fraction.
- **D:** Mass fraction = m(solute)/m(solution) × 100%.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 g of NaCl is dissolved in 70 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30 %"},{"key":"b","text":"70 %"},{"key":"c","text":"$\\frac{300}{7}$ %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$30 g of NaCl is dissolved in 70 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"30 %"},{"key":"b","text":"70 %"},{"key":"c","text":"$\\frac{300}{7}$ %"},{"key":"d","text":"60 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m(solution) = 30 + 70 = 100 g.
w = 30/100 × 100% = 30%.

Why not the others:
- **B:** That is the water's fraction.
- **C:** Divide by the mass of SOLUTION (solute + water).
- **D:** A common slip value — recheck each step.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 g of NaCl is dissolved in 45 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"90 %"},{"key":"b","text":"$\\frac{100}{9}$ %"},{"key":"c","text":"10 %"},{"key":"d","text":"5 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5 g of NaCl is dissolved in 45 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"90 %"},{"key":"b","text":"$\\frac{100}{9}$ %"},{"key":"c","text":"10 %"},{"key":"d","text":"5 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m(solution) = 5 + 45 = 50 g.
w = 5/50 × 100% = 10%.

Why not the others:
- **A:** That is the water's fraction.
- **B:** Divide by the mass of SOLUTION (solute + water).
- **D:** Mass fraction = m(solute)/m(solution) × 100%.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 g of NaCl is dissolved in 95 g of water. What is the mass fraction of NaCl?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48 %"},{"key":"b","text":"76 %"},{"key":"c","text":"30 %"},{"key":"d","text":"24 %"}]$j$::jsonb, 'engine:C1.3.t006', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$30 g of NaCl is dissolved in 95 g of water. What is the mass fraction of NaCl?$j$ and x.options = $j$[{"key":"a","text":"48 %"},{"key":"b","text":"76 %"},{"key":"c","text":"30 %"},{"key":"d","text":"24 %"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m(solution) = 30 + 95 = 125 g.
w = 30/125 × 100% = 24%.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is the water's fraction.
- **C:** Mass fraction = m(solute)/m(solution) × 100%.

> Mass fraction = m(solute)/m(solution) × 100%.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.q002', pg_temp.tid('csca_chem', 1, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.3.q002","topic":"C1.3","level":2,"stems":["At constant temperature, some water is evaporated from a SATURATED KNO₃ solution (crystals appear). The mass fraction of KNO₃ in the remaining solution:"],"options":["stays the same","increases","decreases","becomes 100%"],"answer":0,"why_wrong":{"1":"Still saturated at the same T: same fraction.","2":"Solute crystallises out with the lost water.","3":"Solution remains."},"explanation":["A saturated solution at a given temperature always has the same concentration."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t007', pg_temp.tid('csca_chem', 1, 4), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.4.t007","topic":"C1.4","level":3,"vars":{"c":{"set":[12,24,36]},"k":{"set":[1,2,3]}},"variants":[{"stems":["{c} g of carbon burns completely in {=c/12*0.75} mol of O₂ (all the carbon and oxygen are used up). The gas produced is:"],"answer_text":"a mixture of CO and CO₂","distractors":[{"text":"CO₂ only","why":"CO₂ needs 1 mol O₂ per mol C; here O₂/C = 0.75 < 1."},{"text":"CO only","why":"CO needs only 0.5 mol O₂ per mol C; 0.75 > 0.5."},{"text":"CO₂ and unreacted O₂","why":"All the O₂ is used and O₂/C < 1."}],"solution":["n(C) = {=c/12} mol; n(O₂) = {=c/12*0.75} mol → ratio 0.75.","Between 0.5 (all CO) and 1 (all CO₂) → a mixture."]}],"concept":["C + O₂ → CO₂ (1 : 1); 2C + O₂ → 2CO (2 : 1)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$36 g of carbon burns completely in 2.25 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"a mixture of CO and CO₂"},{"key":"b","text":"CO only"},{"key":"c","text":"CO₂ and unreacted O₂"},{"key":"d","text":"CO₂ only"}]$j$::jsonb, 'engine:C1.4.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$36 g of carbon burns completely in 2.25 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$ and x.options = $j$[{"key":"a","text":"a mixture of CO and CO₂"},{"key":"b","text":"CO only"},{"key":"c","text":"CO₂ and unreacted O₂"},{"key":"d","text":"CO₂ only"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(C) = 3 mol; n(O₂) = 2.25 mol → ratio 0.75.
Between 0.5 (all CO) and 1 (all CO₂) → a mixture.

Why not the others:
- **B:** CO needs only 0.5 mol O₂ per mol C; 0.75 > 0.5.
- **C:** All the O₂ is used and O₂/C < 1.
- **D:** CO₂ needs 1 mol O₂ per mol C; here O₂/C = 0.75 < 1.

> C + O₂ → CO₂ (1 : 1); 2C + O₂ → 2CO (2 : 1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 g of carbon burns completely in 0.75 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO only"},{"key":"b","text":"a mixture of CO and CO₂"},{"key":"c","text":"CO₂ and unreacted O₂"},{"key":"d","text":"CO₂ only"}]$j$::jsonb, 'engine:C1.4.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$12 g of carbon burns completely in 0.75 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$ and x.options = $j$[{"key":"a","text":"CO only"},{"key":"b","text":"a mixture of CO and CO₂"},{"key":"c","text":"CO₂ and unreacted O₂"},{"key":"d","text":"CO₂ only"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(C) = 1 mol; n(O₂) = 0.75 mol → ratio 0.75.
Between 0.5 (all CO) and 1 (all CO₂) → a mixture.

Why not the others:
- **A:** CO needs only 0.5 mol O₂ per mol C; 0.75 > 0.5.
- **C:** All the O₂ is used and O₂/C < 1.
- **D:** CO₂ needs 1 mol O₂ per mol C; here O₂/C = 0.75 < 1.

> C + O₂ → CO₂ (1 : 1); 2C + O₂ → 2CO (2 : 1).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$24 g of carbon burns completely in 1.5 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"CO₂ only"},{"key":"b","text":"CO only"},{"key":"c","text":"a mixture of CO and CO₂"},{"key":"d","text":"CO₂ and unreacted O₂"}]$j$::jsonb, 'engine:C1.4.t007', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$24 g of carbon burns completely in 1.5 mol of O₂ (all the carbon and oxygen are used up). The gas produced is:$j$ and x.options = $j$[{"key":"a","text":"CO₂ only"},{"key":"b","text":"CO only"},{"key":"c","text":"a mixture of CO and CO₂"},{"key":"d","text":"CO₂ and unreacted O₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(C) = 2 mol; n(O₂) = 1.5 mol → ratio 0.75.
Between 0.5 (all CO) and 1 (all CO₂) → a mixture.

Why not the others:
- **A:** CO₂ needs 1 mol O₂ per mol C; here O₂/C = 0.75 < 1.
- **B:** CO needs only 0.5 mol O₂ per mol C; 0.75 > 0.5.
- **D:** All the O₂ is used and O₂/C < 1.

> C + O₂ → CO₂ (1 : 1); 2C + O₂ → 2CO (2 : 1).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.p002', pg_temp.tid('csca_chem', 2, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.3.p002","topic":"C2.3","level":2,"stems":{"pick_true":["For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is correct?"],"pick_false":["For a Zn–Cu galvanic cell with dilute H₂SO₄, which statement is NOT correct?"]},"true":[{"text":"Zn is the negative electrode and is oxidised.","why":"Zn → Zn²⁺ + 2e⁻."},{"text":"Bubbles of H₂ appear on the copper plate.","why":"2H⁺ + 2e⁻ → H₂ at Cu."},{"text":"Electrons flow from Zn to Cu through the wire.","why":"From the negative to the positive electrode."},{"text":"Chemical energy is converted into electrical energy.","why":"That is what a galvanic cell does."},{"text":"The zinc plate gets lighter.","why":"Zn dissolves."}],"false":[{"text":"Cu is the negative electrode.","why":"The more active metal (Zn) is negative."},{"text":"Electrons flow through the solution.","why":"Ions move in the solution; electrons in the wire."},{"text":"The copper plate dissolves.","why":"Cu does not react; H₂ forms on it."},{"text":"Electrical energy is converted into chemical energy.","why":"That is electrolysis."},{"text":"H⁺ moves towards the zinc plate.","why":"Cations move to the positive electrode (Cu)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p008', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p008","topic":"C2.1","level":2,"stems":{"pick_true":["Which property of concentrated H₂SO₄ is matched correctly?"],"pick_false":["Which property is NOT matched correctly?"]},"true":[{"text":"Drying H₂ or CO₂ — water-absorbing property","why":"Absorbs free water."},{"text":"Sugar turns black — dehydrating property","why":"Removes H and O as water."},{"text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property","why":"S +6 → +4."},{"text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property","why":"Oxide film."},{"text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing","why":"Absorbs moisture."}],"false":[{"text":"Drying gases — dehydrating property","why":"Drying uses water ABSORPTION (free water)."},{"text":"Sugar turns black — water-absorbing property","why":"That is DEHYDRATION (removes combined H, O)."},{"text":"Conc. H₂SO₄ can dry NH₃.","why":"Reacts with NH₃."},{"text":"Conc. H₂SO₄ in an open beaker loses mass.","why":"It gains mass (absorbs water); conc. HCl loses mass."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **A:** False: It gains mass (absorbs water); conc. HCl loses mass.
- **B:** False: Reacts with NH₃.
- **D:** False: That is DEHYDRATION (removes combined H, O).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **B:** True: Oxide film.
- **C:** True: S +6 → +4.
- **D:** True: Removes H and O as water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is DEHYDRATION (removes combined H, O).

Why not the others:
- **A:** True: Absorbs moisture.
- **C:** True: Removes H and O as water.
- **D:** True: Absorbs free water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Absorbs moisture.

Why not the others:
- **A:** False: Reacts with NH₃.
- **C:** False: That is DEHYDRATION (removes combined H, O).
- **D:** False: It gains mass (absorbs water); conc. HCl loses mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It gains mass (absorbs water); conc. HCl loses mass.

Why not the others:
- **B:** True: S +6 → +4.
- **C:** True: Absorbs moisture.
- **D:** True: Removes H and O as water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: That is DEHYDRATION (removes combined H, O).

Why not the others:
- **A:** True: Absorbs moisture.
- **B:** True: Oxide film.
- **C:** True: Removes H and O as water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"c","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"c","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **A:** True: S +6 → +4.
- **B:** True: Absorbs moisture.
- **C:** True: Oxide film.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Absorbs free water.

Why not the others:
- **A:** False: Reacts with NH₃.
- **B:** False: Drying uses water ABSORPTION (free water).
- **D:** False: It gains mass (absorbs water); conc. HCl loses mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: S +6 → +4.

Why not the others:
- **B:** False: That is DEHYDRATION (removes combined H, O).
- **C:** False: Reacts with NH₃.
- **D:** False: It gains mass (absorbs water); conc. HCl loses mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: S +6 → +4.

Why not the others:
- **A:** False: Reacts with NH₃.
- **B:** False: Drying uses water ABSORPTION (free water).
- **D:** False: That is DEHYDRATION (removes combined H, O).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **B:** False: Drying uses water ABSORPTION (free water).
- **C:** False: That is DEHYDRATION (removes combined H, O).
- **D:** False: It gains mass (absorbs water); conc. HCl loses mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **A:** True: Absorbs free water.
- **C:** True: Removes H and O as water.
- **D:** True: Oxide film.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **A:** True: Oxide film.
- **C:** True: S +6 → +4.
- **D:** True: Absorbs free water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Oxide film.

Why not the others:
- **A:** False: Reacts with NH₃.
- **C:** False: It gains mass (absorbs water); conc. HCl loses mass.
- **D:** False: That is DEHYDRATION (removes combined H, O).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Absorbs free water.

Why not the others:
- **A:** False: Drying uses water ABSORPTION (free water).
- **B:** False: That is DEHYDRATION (removes combined H, O).
- **D:** False: It gains mass (absorbs water); conc. HCl loses mass.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — water-absorbing property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Removes H and O as water.

Why not the others:
- **B:** False: Drying uses water ABSORPTION (free water).
- **C:** False: That is DEHYDRATION (removes combined H, O).
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Absorbs free water.

Why not the others:
- **A:** False: It gains mass (absorbs water); conc. HCl loses mass.
- **B:** False: That is DEHYDRATION (removes combined H, O).
- **C:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Sugar turns black — dehydrating property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"b","text":"Sugar turns black — dehydrating property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **B:** True: Removes H and O as water.
- **C:** True: Absorbs free water.
- **D:** True: S +6 → +4.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"d","text":"Sugar turns black — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Absorbs free water.

Why not the others:
- **B:** False: Drying uses water ABSORPTION (free water).
- **C:** False: Reacts with NH₃.
- **D:** False: That is DEHYDRATION (removes combined H, O).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Sugar turns black — dehydrating property"},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Sugar turns black — dehydrating property"},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Drying uses water ABSORPTION (free water).

Why not the others:
- **B:** True: Removes H and O as water.
- **C:** True: Absorbs moisture.
- **D:** True: Oxide film.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Drying uses water ABSORPTION (free water).

Why not the others:
- **A:** True: S +6 → +4.
- **C:** True: Removes H and O as water.
- **D:** True: Absorbs moisture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Drying uses water ABSORPTION (free water).

Why not the others:
- **A:** True: Absorbs free water.
- **C:** True: Removes H and O as water.
- **D:** True: Absorbs moisture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"c","text":"Drying gases — dehydrating property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"c","text":"Drying gases — dehydrating property"},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: S +6 → +4.

Why not the others:
- **B:** False: It gains mass (absorbs water); conc. HCl loses mass.
- **C:** False: Drying uses water ABSORPTION (free water).
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Sugar turns black — water-absorbing property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Sugar turns black — dehydrating property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is DEHYDRATION (removes combined H, O).

Why not the others:
- **A:** True: Oxide film.
- **C:** True: S +6 → +4.
- **D:** True: Removes H and O as water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property of concentrated H₂SO₄ is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property of concentrated H₂SO₄ is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying gases — dehydrating property"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"d","text":"Conc. H₂SO₄ can dry NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Oxide film.

Why not the others:
- **A:** False: Drying uses water ABSORPTION (free water).
- **C:** False: It gains mass (absorbs water); conc. HCl loses mass.
- **D:** False: Reacts with NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"b","text":"Drying gases — dehydrating property"},{"key":"c","text":"Sugar turns black — dehydrating property"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Drying uses water ABSORPTION (free water).

Why not the others:
- **A:** True: S +6 → +4.
- **C:** True: Removes H and O as water.
- **D:** True: Absorbs free water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sugar turns black — water-absorbing property"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Sugar turns black — water-absorbing property"},{"key":"b","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"c","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"d","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: That is DEHYDRATION (removes combined H, O).

Why not the others:
- **B:** True: Oxide film.
- **C:** True: Absorbs free water.
- **D:** True: Absorbs moisture.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"c","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"d","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"b","text":"Conc. H₂SO₄ in an open beaker loses mass."},{"key":"c","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"d","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It gains mass (absorbs water); conc. HCl loses mass.

Why not the others:
- **A:** True: Absorbs free water.
- **C:** True: Oxide film.
- **D:** True: S +6 → +4.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Sugar turns black — dehydrating property"},{"key":"b","text":"Drying H₂ or CO₂ — water-absorbing property"},{"key":"c","text":"Cu + conc. H₂SO₄ (heat) → SO₂ — strong oxidising property"},{"key":"d","text":"Conc. H₂SO₄ in an open beaker loses mass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It gains mass (absorbs water); conc. HCl loses mass.

Why not the others:
- **A:** True: Removes H and O as water.
- **B:** True: Absorbs free water.
- **C:** True: S +6 → +4.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which property is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb, 'engine:C2.1.p008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which property is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iron is passivated in cold conc. H₂SO₄ — oxidising property"},{"key":"b","text":"Conc. H₂SO₄ can dry NH₃."},{"key":"c","text":"Mass of an open beaker of conc. H₂SO₄ increases — water-absorbing"},{"key":"d","text":"Drying H₂ or CO₂ — water-absorbing property"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Reacts with NH₃.

Why not the others:
- **A:** True: Oxide film.
- **C:** True: Absorbs moisture.
- **D:** True: Absorbs free water.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.p004', pg_temp.tid('csca_chem', 1, 2), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.2.p004","topic":"C1.2","level":1,"stems":{"pick_true":["Which chemical notation is written correctly?"],"pick_false":["Which chemical notation is NOT written correctly?"]},"true":[{"text":"3 oxygen atoms: 3O","why":"Number before the symbol counts atoms."},{"text":"2 hydrogen molecules: 2H₂","why":"Molecule formula H₂, two of them."},{"text":"4 water molecules: 4H₂O","why":"Coefficient × formula."},{"text":"5 sodium ions: 5Na⁺","why":"Charge on the ion."},{"text":"2 sulfate ions: 2SO₄²⁻","why":"Charge 2−."},{"text":"1 nitrogen molecule: N₂","why":"Diatomic."}],"false":[{"text":"2 hydrogen molecules: 2H","why":"2H = 2 hydrogen ATOMS; molecules are 2H₂."},{"text":"4 water molecules: 4H₂O₂","why":"H₂O₂ is hydrogen peroxide."},{"text":"5 sodium ions: 5Na","why":"Ions need the charge: 5Na⁺."},{"text":"3 oxygen atoms: O₃","why":"O₃ is one ozone molecule."},{"text":"2 magnesium ions: 2Mg⁺²","why":"Write the number before the sign: Mg²⁺."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.t005', pg_temp.tid('csca_chem', 1, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.2.t005","topic":"C1.2","level":2,"contexts":[{"sp":"NH₄NO₃","el":"N","a":"−3 and +5","b":"+5 and −3","c":"+1 and +5","d":"−3 and +3"},{"sp":"NH₄NO₂","el":"N","a":"−3 and +3","b":"+3 and −3","c":"−3 and +5","d":"+1 and +3"},{"sp":"Fe₃O₄ (FeO·Fe₂O₃)","el":"Fe","a":"+2 and +3","b":"+3 only","c":"+2 only","d":"+8/3 only, no other answer is possible"},{"sp":"Na₂S₂O₃ (average)","el":"S","a":"+2","b":"+4","c":"+6","d":"−2"},{"sp":"K₂Cr₂O₇","el":"Cr","a":"+6","b":"+7","c":"+3","d":"+12"},{"sp":"H₂O₂","el":"O","a":"−1","b":"−2","c":"0","d":"+1"}],"variants":[{"stems":["In {sp}, the oxidation number(s) of {el} is/are:","What oxidation number(s) does {el} have in {sp}?"],"answer_text":"{a}","distractors":[{"text":"{b}","why":"Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2."},{"text":"{c}","why":"Sum of oxidation numbers = charge of the ion/compound."},{"text":"{d}","why":"Recount the O and H atoms."}],"solution":["Split into ions where needed; H +1, O −2 (−1 in peroxides).","Answer: {a}."]}],"concept":["The same element can have different oxidation numbers in different ions of one compound."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does N have in NH₄NO₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+1 and +5"},{"key":"b","text":"+5 and −3"},{"key":"c","text":"−3 and +3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does N have in NH₄NO₃?$j$ and x.options = $j$[{"key":"a","text":"+1 and +5"},{"key":"b","text":"+5 and −3"},{"key":"c","text":"−3 and +3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −3 and +5.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **B:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **C:** Recount the O and H atoms.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In NH₄NO₂, the oxidation number(s) of N is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−3 and +5"},{"key":"b","text":"+3 and −3"},{"key":"c","text":"+1 and +3"},{"key":"d","text":"−3 and +3"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In NH₄NO₂, the oxidation number(s) of N is/are:$j$ and x.options = $j$[{"key":"a","text":"−3 and +5"},{"key":"b","text":"+3 and −3"},{"key":"c","text":"+1 and +3"},{"key":"d","text":"−3 and +3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −3 and +3.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **B:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **C:** Recount the O and H atoms.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In H₂O₂, the oxidation number(s) of O is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"+1"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In H₂O₂, the oxidation number(s) of O is/are:$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"+1"},{"key":"c","text":"−1"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −1.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **B:** Recount the O and H atoms.
- **D:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In K₂Cr₂O₇, the oxidation number(s) of Cr is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+6"},{"key":"b","text":"+12"},{"key":"c","text":"+7"},{"key":"d","text":"+3"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In K₂Cr₂O₇, the oxidation number(s) of Cr is/are:$j$ and x.options = $j$[{"key":"a","text":"+6"},{"key":"b","text":"+12"},{"key":"c","text":"+7"},{"key":"d","text":"+3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +6.

Why not the others:
- **B:** Recount the O and H atoms.
- **C:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **D:** Sum of oxidation numbers = charge of the ion/compound.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does Fe have in Fe₃O₄ (FeO·Fe₂O₃)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+2 only"},{"key":"b","text":"+3 only"},{"key":"c","text":"+8/3 only, no other answer is possible"},{"key":"d","text":"+2 and +3"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does Fe have in Fe₃O₄ (FeO·Fe₂O₃)?$j$ and x.options = $j$[{"key":"a","text":"+2 only"},{"key":"b","text":"+3 only"},{"key":"c","text":"+8/3 only, no other answer is possible"},{"key":"d","text":"+2 and +3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +2 and +3.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **B:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **C:** Recount the O and H atoms.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In NH₄NO₃, the oxidation number(s) of N is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+1 and +5"},{"key":"b","text":"−3 and +3"},{"key":"c","text":"+5 and −3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In NH₄NO₃, the oxidation number(s) of N is/are:$j$ and x.options = $j$[{"key":"a","text":"+1 and +5"},{"key":"b","text":"−3 and +3"},{"key":"c","text":"+5 and −3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −3 and +5.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **B:** Recount the O and H atoms.
- **C:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does N have in NH₄NO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+1 and +3"},{"key":"b","text":"−3 and +3"},{"key":"c","text":"+3 and −3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does N have in NH₄NO₂?$j$ and x.options = $j$[{"key":"a","text":"+1 and +3"},{"key":"b","text":"−3 and +3"},{"key":"c","text":"+3 and −3"},{"key":"d","text":"−3 and +5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −3 and +3.

Why not the others:
- **A:** Recount the O and H atoms.
- **C:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **D:** Sum of oxidation numbers = charge of the ion/compound.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does O have in H₂O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"+1"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does O have in H₂O₂?$j$ and x.options = $j$[{"key":"a","text":"0"},{"key":"b","text":"−1"},{"key":"c","text":"−2"},{"key":"d","text":"+1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: −1.

Why not the others:
- **A:** Sum of oxidation numbers = charge of the ion/compound.
- **C:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **D:** Recount the O and H atoms.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does S have in Na₂S₂O₃ (average)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+2"},{"key":"b","text":"−2"},{"key":"c","text":"+6"},{"key":"d","text":"+4"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does S have in Na₂S₂O₃ (average)?$j$ and x.options = $j$[{"key":"a","text":"+2"},{"key":"b","text":"−2"},{"key":"c","text":"+6"},{"key":"d","text":"+4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +2.

Why not the others:
- **B:** Recount the O and H atoms.
- **C:** Sum of oxidation numbers = charge of the ion/compound.
- **D:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In Fe₃O₄ (FeO·Fe₂O₃), the oxidation number(s) of Fe is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+8/3 only, no other answer is possible"},{"key":"b","text":"+2 and +3"},{"key":"c","text":"+3 only"},{"key":"d","text":"+2 only"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In Fe₃O₄ (FeO·Fe₂O₃), the oxidation number(s) of Fe is/are:$j$ and x.options = $j$[{"key":"a","text":"+8/3 only, no other answer is possible"},{"key":"b","text":"+2 and +3"},{"key":"c","text":"+3 only"},{"key":"d","text":"+2 only"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +2 and +3.

Why not the others:
- **A:** Recount the O and H atoms.
- **C:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **D:** Sum of oxidation numbers = charge of the ion/compound.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In Na₂S₂O₃ (average), the oxidation number(s) of S is/are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+2"},{"key":"b","text":"+6"},{"key":"c","text":"−2"},{"key":"d","text":"+4"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In Na₂S₂O₃ (average), the oxidation number(s) of S is/are:$j$ and x.options = $j$[{"key":"a","text":"+2"},{"key":"b","text":"+6"},{"key":"c","text":"−2"},{"key":"d","text":"+4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +2.

Why not the others:
- **B:** Sum of oxidation numbers = charge of the ion/compound.
- **C:** Recount the O and H atoms.
- **D:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What oxidation number(s) does Cr have in K₂Cr₂O₇?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"+7"},{"key":"b","text":"+12"},{"key":"c","text":"+3"},{"key":"d","text":"+6"}]$j$::jsonb, 'engine:C1.2.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What oxidation number(s) does Cr have in K₂Cr₂O₇?$j$ and x.options = $j$[{"key":"a","text":"+7"},{"key":"b","text":"+12"},{"key":"c","text":"+3"},{"key":"d","text":"+6"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Split into ions where needed; H +1, O −2 (−1 in peroxides).
Answer: +6.

Why not the others:
- **A:** Work out each ion separately (e.g. NH₄⁺ and NO₃⁻), keeping H +1, O −2.
- **B:** Recount the O and H atoms.
- **C:** Sum of oxidation numbers = charge of the ion/compound.

> The same element can have different oxidation numbers in different ions of one compound.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.p005', pg_temp.tid('csca_chem', 1, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.1.p005","topic":"C1.1","level":1,"stems":{"pick_true":["Which of the following is a solution?"],"pick_false":["Which of the following is NOT a solution?"]},"true":[{"text":"brine (salt water)","why":"Uniform, stable."},{"text":"iodine tincture (I₂ in ethanol)","why":"Uniform mixture."},{"text":"soda water","why":"CO₂ dissolved in water."},{"text":"vinegar","why":"Acetic acid in water."},{"text":"CuSO₄ solution","why":"Clear blue."}],"false":[{"text":"milk","why":"Emulsion/colloid."},{"text":"muddy water","why":"Suspension."},{"text":"distilled water","why":"Pure substance."},{"text":"Fe(OH)₃ colloid","why":"Colloid, Tyndall effect."},{"text":"oil shaken with water","why":"Emulsion; separates."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.q003', pg_temp.tid('csca_chem', 1, 3), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.3.q003","topic":"C1.3","level":1,"stems":["A few drops of phenolphthalein turn a solution red. The solution is:"],"options":["basic","acidic","neutral","a salt solution that must be neutral"],"answer":0,"why_wrong":{"1":"Phenolphthalein stays colourless in acid.","2":"Colourless in neutral.","3":"Some salts (Na₂CO₃) are basic."},"explanation":["Phenolphthalein: colourless in acid/neutral, red/pink in base (pH > ~8.2)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A few drops of phenolphthalein turn a solution red. The solution is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"acidic"},{"key":"b","text":"basic"},{"key":"c","text":"a salt solution that must be neutral"},{"key":"d","text":"neutral"}]$j$::jsonb, 'engine:C1.3.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A few drops of phenolphthalein turn a solution red. The solution is:$j$ and x.options = $j$[{"key":"a","text":"acidic"},{"key":"b","text":"basic"},{"key":"c","text":"a salt solution that must be neutral"},{"key":"d","text":"neutral"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Phenolphthalein: colourless in acid/neutral, red/pink in base (pH > ~8.2).

Why not the others:
- **A:** Phenolphthalein stays colourless in acid.
- **C:** Some salts (Na₂CO₃) are basic.
- **D:** Colourless in neutral.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t007', pg_temp.tid('csca_chem', 1, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.3.t007","topic":"C1.3","level":1,"contexts":[{"f":"NaOH"},{"f":"NaCl"},{"f":"HCl"},{"f":"KNO₃"}],"vars":{"c":{"set":[0.1,0.5,1,2]},"V":{"set":[1,2]},"v":{"set":[10,25,50,100]}},"variants":[{"stems":["From {V} L of {c} mol/L {f} solution, {v} mL is poured out. What is the molar concentration of the {v} mL portion?"],"answer":"c","unit":"mol/L","format":"auto","distractors":[{"expr":"c*v/(1000*V)","why":"A sample of a uniform solution has the SAME concentration."},{"expr":"c*v/1000","why":"That is the number of moles in the sample."},{"expr":"c/2","why":"Concentration does not change when you pour some out."}],"solution":["A solution is uniform: every part has the same concentration.","c = {c} mol/L (only the amount, n = cV, is smaller)."]}],"concept":["Taking out part of a solution changes n, not c."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t008', pg_temp.tid('csca_chem', 1, 3), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.3.t008","topic":"C1.3","level":3,"vars":{"c":{"set":[0.005,0.0005]},"V":{"set":[100,200]},"k":{"set":[10]}},"variants":[{"stems":["At 25 °C, {V} mL of {c} mol/L H₂SO₄ is concentrated by evaporating water until the volume is {=V/k} mL (no H₂SO₄ is lost). What is the pH now?"],"answer":"-lg(2*c*k)","format":"int","distractors":[{"expr":"-lg(2*c)","why":"That is the pH BEFORE evaporation."},{"expr":"-lg(c*k)","why":"H₂SO₄ gives 2H⁺ per formula."},{"expr":"-lg(2*c)+1","why":"Concentrating makes it MORE acidic (pH falls)."}],"solution":["New c(H₂SO₄) = {c} × {k} = {=c*k} mol/L → [H⁺] = {=2*c*k} mol/L.","pH = {=-lg(2*c*k)}."]}],"concept":["c₁V₁ = c₂V₂; H₂SO₄ gives two H⁺."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At 25 °C, 100 mL of $5\times10^{-3}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 10 mL (no H₂SO₄ is lost). What is the pH now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.3.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At 25 °C, 100 mL of $5\times10^{-3}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 10 mL (no H₂SO₄ is lost). What is the pH now?$j$ and x.options = $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$New c(H₂SO₄) = $5\times10^{-3}$ × 10 = 0.05 mol/L → [H⁺] = 0.1 mol/L.
pH = 1.

Why not the others:
- **B:** That is the pH BEFORE evaporation.
- **C:** A common slip value — recheck each step.
- **D:** Concentrating makes it MORE acidic (pH falls).

> c₁V₁ = c₂V₂; H₂SO₄ gives two H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At 25 °C, 200 mL of $5\times10^{-3}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 20 mL (no H₂SO₄ is lost). What is the pH now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.3.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At 25 °C, 200 mL of $5\times10^{-3}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 20 mL (no H₂SO₄ is lost). What is the pH now?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$New c(H₂SO₄) = $5\times10^{-3}$ × 10 = 0.05 mol/L → [H⁺] = 0.1 mol/L.
pH = 1.

Why not the others:
- **A:** That is the pH BEFORE evaporation.
- **C:** A common slip value — recheck each step.
- **D:** Concentrating makes it MORE acidic (pH falls).

> c₁V₁ = c₂V₂; H₂SO₄ gives two H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At 25 °C, 100 mL of $5\times10^{-4}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 10 mL (no H₂SO₄ is lost). What is the pH now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At 25 °C, 100 mL of $5\times10^{-4}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 10 mL (no H₂SO₄ is lost). What is the pH now?$j$ and x.options = $j$[{"key":"a","text":"3"},{"key":"b","text":"1"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$New c(H₂SO₄) = $5\times10^{-4}$ × 10 = $5\times10^{-3}$ mol/L → [H⁺] = 0.01 mol/L.
pH = 2.

Why not the others:
- **A:** That is the pH BEFORE evaporation.
- **B:** A common slip value — recheck each step.
- **C:** Concentrating makes it MORE acidic (pH falls).

> c₁V₁ = c₂V₂; H₂SO₄ gives two H⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At 25 °C, 200 mL of $5\times10^{-4}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 20 mL (no H₂SO₄ is lost). What is the pH now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.3.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At 25 °C, 200 mL of $5\times10^{-4}$ mol/L H₂SO₄ is concentrated by evaporating water until the volume is 20 mL (no H₂SO₄ is lost). What is the pH now?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$New c(H₂SO₄) = $5\times10^{-4}$ × 10 = $5\times10^{-3}$ mol/L → [H⁺] = 0.01 mol/L.
pH = 2.

Why not the others:
- **B:** Concentrating makes it MORE acidic (pH falls).
- **C:** That is the pH BEFORE evaporation.
- **D:** A common slip value — recheck each step.

> c₁V₁ = c₂V₂; H₂SO₄ gives two H⁺.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p009', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p009","topic":"C2.1","level":1,"stems":{"pick_true":["Which statement about the uses of substances is correct?"],"pick_false":["Which statement about the uses of substances is INCORRECT?"]},"true":[{"text":"NaHCO₃ is used in baking powder.","why":"Gives CO₂ on heating/with acid."},{"text":"Al(OH)₃ is used to treat excess stomach acid.","why":"Weak base."},{"text":"Na₂O₂ supplies oxygen in submarines.","why":"Reacts with CO₂ → O₂."},{"text":"Dry ice is used for artificial rain.","why":"Sublimation absorbs heat."},{"text":"SiO₂ is used to make optical fibres.","why":"Transparent."}],"false":[{"text":"NaOH is used to treat stomach acid.","why":"Strongly corrosive."},{"text":"Si is used to make optical fibres.","why":"SiO₂ is; Si is for chips."},{"text":"Concentrated H₂SO₄ is used to dry NH₃.","why":"Reacts with NH₃."},{"text":"BaCO₃ is used as a 'barium meal' for X-rays.","why":"Dissolves in stomach acid (toxic Ba²⁺); BaSO₄ is used."},{"text":"Formaldehyde solution is used to preserve food.","why":"Toxic."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.p003', pg_temp.tid('csca_chem', 3, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.1.p003","topic":"C3.1","level":1,"stems":{"pick_true":["Which group of elements belongs to the same main group?"],"pick_false":["Which group of elements does NOT belong to the same main group?"]},"true":[{"text":"Li, Na, K","why":"Group IA."},{"text":"F, Cl, Br","why":"Group VIIA."},{"text":"O, S, Se","why":"Group VIA."},{"text":"Mg, Ca, Ba","why":"Group IIA."},{"text":"C, Si, Ge","why":"Group IVA."},{"text":"N, P, As","why":"Group VA."}],"false":[{"text":"Na, Mg, Al","why":"Same PERIOD, different groups."},{"text":"He, Ne, Na","why":"Na is IA, not 0."},{"text":"H, He, Li","why":"Different groups."},{"text":"O, F, Ne","why":"Period 2, different groups."},{"text":"C, N, O","why":"Same period."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"F, Cl, Br"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"F, Cl, Br"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group VIIA.

Why not the others:
- **B:** False: Na is IA, not 0.
- **C:** False: Different groups.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"C, N, O"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"C, N, O"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group IVA.

Why not the others:
- **B:** False: Na is IA, not 0.
- **C:** False: Same period.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"C, N, O"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"C, N, O"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Group IIA.

Why not the others:
- **A:** False: Na is IA, not 0.
- **C:** False: Same period.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"C, N, O"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"Mg, Ca, Ba"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"C, N, O"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"Mg, Ca, Ba"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Group IIA.

Why not the others:
- **A:** False: Period 2, different groups.
- **B:** False: Same period.
- **C:** False: Different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H, He, Li"},{"key":"b","text":"C, Si, Ge"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"H, He, Li"},{"key":"b","text":"C, Si, Ge"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Group IVA.

Why not the others:
- **A:** False: Different groups.
- **C:** False: Na is IA, not 0.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"O, F, Ne"},{"key":"c","text":"N, P, As"},{"key":"d","text":"O, S, Se"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"O, F, Ne"},{"key":"c","text":"N, P, As"},{"key":"d","text":"O, S, Se"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Period 2, different groups.

Why not the others:
- **A:** True: Group IA.
- **C:** True: Group VA.
- **D:** True: Group VIA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na, Mg, Al"},{"key":"b","text":"N, P, As"},{"key":"c","text":"Mg, Ca, Ba"},{"key":"d","text":"C, Si, Ge"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Na, Mg, Al"},{"key":"b","text":"N, P, As"},{"key":"c","text":"Mg, Ca, Ba"},{"key":"d","text":"C, Si, Ge"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Same PERIOD, different groups.

Why not the others:
- **B:** True: Group VA.
- **C:** True: Group IIA.
- **D:** True: Group IVA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"Na, Mg, Al"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"Na, Mg, Al"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Group IA.

Why not the others:
- **A:** False: Na is IA, not 0.
- **C:** False: Same PERIOD, different groups.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"H, He, Li"},{"key":"b","text":"C, N, O"},{"key":"c","text":"N, P, As"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"H, He, Li"},{"key":"b","text":"C, N, O"},{"key":"c","text":"N, P, As"},{"key":"d","text":"O, F, Ne"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Group VA.

Why not the others:
- **A:** False: Different groups.
- **B:** False: Same period.
- **D:** False: Period 2, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, N, O"},{"key":"b","text":"F, Cl, Br"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"He, Ne, Na"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, N, O"},{"key":"b","text":"F, Cl, Br"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"He, Ne, Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Group VIIA.

Why not the others:
- **A:** False: Same period.
- **C:** False: Period 2, different groups.
- **D:** False: Na is IA, not 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"H, He, Li"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"H, He, Li"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Group IA.

Why not the others:
- **A:** False: Na is IA, not 0.
- **C:** False: Period 2, different groups.
- **D:** False: Different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group IVA.

Why not the others:
- **B:** False: Na is IA, not 0.
- **C:** False: Period 2, different groups.
- **D:** False: Same PERIOD, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"Li, Na, K"},{"key":"d","text":"O, S, Se"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"Li, Na, K"},{"key":"d","text":"O, S, Se"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na is IA, not 0.

Why not the others:
- **B:** True: Group IIA.
- **C:** True: Group IA.
- **D:** True: Group VIA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"N, P, As"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"N, P, As"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na is IA, not 0.

Why not the others:
- **B:** True: Group IIA.
- **C:** True: Group VIA.
- **D:** True: Group VA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"C, N, O"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"He, Ne, Na"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"C, N, O"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"He, Ne, Na"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group IA.

Why not the others:
- **B:** False: Same period.
- **C:** False: Period 2, different groups.
- **D:** False: Na is IA, not 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"C, N, O"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"N, P, As"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"C, N, O"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"N, P, As"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Group VA.

Why not the others:
- **A:** False: Period 2, different groups.
- **B:** False: Same period.
- **C:** False: Na is IA, not 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"F, Cl, Br"},{"key":"d","text":"N, P, As"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"F, Cl, Br"},{"key":"d","text":"N, P, As"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na is IA, not 0.

Why not the others:
- **B:** True: Group IA.
- **C:** True: Group VIIA.
- **D:** True: Group VA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O, S, Se"},{"key":"b","text":"C, N, O"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"O, S, Se"},{"key":"b","text":"C, N, O"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group VIA.

Why not the others:
- **B:** False: Same period.
- **C:** False: Period 2, different groups.
- **D:** False: Same PERIOD, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"He, Ne, Na"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"Na, Mg, Al"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Group VIA.

Why not the others:
- **A:** False: Na is IA, not 0.
- **B:** False: Different groups.
- **D:** False: Same PERIOD, different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, N, O"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, N, O"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Group IA.

Why not the others:
- **A:** False: Same period.
- **B:** False: Different groups.
- **C:** False: Na is IA, not 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"N, P, As"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Mg, Ca, Ba"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"N, P, As"},{"key":"b","text":"Li, Na, K"},{"key":"c","text":"O, F, Ne"},{"key":"d","text":"Mg, Ca, Ba"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Period 2, different groups.

Why not the others:
- **A:** True: Group VA.
- **B:** True: Group IA.
- **D:** True: Group IIA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"Na, Mg, Al"},{"key":"c","text":"C, N, O"},{"key":"d","text":"H, He, Li"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"Na, Mg, Al"},{"key":"c","text":"C, N, O"},{"key":"d","text":"H, He, Li"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Group IVA.

Why not the others:
- **B:** False: Same PERIOD, different groups.
- **C:** False: Same period.
- **D:** False: Different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Mg, Ca, Ba"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Mg, Ca, Ba"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Different groups.

Why not the others:
- **A:** True: Group IIA.
- **C:** True: Group VIA.
- **D:** True: Group IA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"Na, Mg, Al"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"O, F, Ne"},{"key":"b","text":"Na, Mg, Al"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Group IA.

Why not the others:
- **A:** False: Period 2, different groups.
- **B:** False: Same PERIOD, different groups.
- **C:** False: Different groups.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"F, Cl, Br"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"C, Si, Ge"},{"key":"d","text":"N, P, As"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"F, Cl, Br"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"C, Si, Ge"},{"key":"d","text":"N, P, As"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Na is IA, not 0.

Why not the others:
- **A:** True: Group VIIA.
- **C:** True: Group IVA.
- **D:** True: Group VA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"N, P, As"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"Mg, Ca, Ba"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"N, P, As"},{"key":"b","text":"He, Ne, Na"},{"key":"c","text":"Mg, Ca, Ba"},{"key":"d","text":"Li, Na, K"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Na is IA, not 0.

Why not the others:
- **A:** True: Group VA.
- **C:** True: Group IIA.
- **D:** True: Group IA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements belongs to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Na, Mg, Al"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"F, Cl, Br"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements belongs to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Na, Mg, Al"},{"key":"b","text":"H, He, Li"},{"key":"c","text":"He, Ne, Na"},{"key":"d","text":"F, Cl, Br"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Group VIIA.

Why not the others:
- **A:** False: Same PERIOD, different groups.
- **B:** False: Different groups.
- **C:** False: Na is IA, not 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"O, F, Ne"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"F, Cl, Br"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"O, F, Ne"},{"key":"c","text":"O, S, Se"},{"key":"d","text":"F, Cl, Br"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Period 2, different groups.

Why not the others:
- **A:** True: Group IVA.
- **C:** True: Group VIA.
- **D:** True: Group VIIA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"N, P, As"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"C, Si, Ge"},{"key":"b","text":"Mg, Ca, Ba"},{"key":"c","text":"H, He, Li"},{"key":"d","text":"N, P, As"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Different groups.

Why not the others:
- **A:** True: Group IVA.
- **B:** True: Group IIA.
- **D:** True: Group VA.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of elements does NOT belong to the same main group?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"O, S, Se"},{"key":"c","text":"C, Si, Ge"},{"key":"d","text":"C, N, O"}]$j$::jsonb, 'engine:C3.1.p003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of elements does NOT belong to the same main group?$j$ and x.options = $j$[{"key":"a","text":"Li, Na, K"},{"key":"b","text":"O, S, Se"},{"key":"c","text":"C, Si, Ge"},{"key":"d","text":"C, N, O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Same period.

Why not the others:
- **A:** True: Group IA.
- **B:** True: Group VIA.
- **C:** True: Group IVA.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p010', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p010","topic":"C2.1","level":1,"stems":{"pick_true":["Which of the following is an oxide?"],"pick_false":["Which of the following is NOT an oxide?"]},"true":[{"text":"H₂O","why":"Two elements, one is O."},{"text":"CO₂","why":"Oxide."},{"text":"Fe₃O₄","why":"Oxide."},{"text":"Na₂O₂","why":"Peroxide (an oxide of sodium)."},{"text":"MnO₂","why":"Oxide."}],"false":[{"text":"KClO₃","why":"Three elements: a salt."},{"text":"O₂","why":"An element."},{"text":"NaOH","why":"Three elements: a base."},{"text":"H₂SO₄","why":"An acid."},{"text":"C₂H₅OH","why":"Organic compound with three elements."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.t005', pg_temp.tid('csca_chem', 3, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.3.t005","topic":"C3.3","level":2,"vars":{"V":{"set":[2,4,5]},"dn":{"set":[2,4,6,8]},"t":{"set":[5,10,20]}},"derived":{"v":"dn/V/t"},"constraints":["nice(v, 'dec2')"],"variants":[{"stems":["In a {V} L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In {t} s, SO₂ decreases by {dn} mol. What is the average rate of O₂ consumption?"],"answer":"v/2","unit":"mol/(L·s)","format":"auto","distractors":[{"expr":"v","why":"That is v(SO₂); O₂ is half of it (2 : 1)."},{"expr":"dn/t","why":"Divide by the volume too: rate is in mol/(L·s)."},{"expr":"2*v","why":"O₂ has the smaller coefficient."}],"solution":["v(SO₂) = {dn}/({V} × {t}) = {v} mol/(L·s).","v(O₂) = ½ v(SO₂) = {=v/2} mol/(L·s)."]}],"concept":["v = Δn/(V·Δt); rates ∝ coefficients."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"1.6 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"1.6 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v(SO₂) = 8/(2 × 5) = 0.8 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.4 mol/(L·s).

Why not the others:
- **A:** That is v(SO₂); O₂ is half of it (2 : 1).
- **B:** Divide by the volume too: rate is in mol/(L·s).
- **C:** A common slip value — recheck each step.

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.4 mol/(L·s)"},{"key":"d","text":"0.16 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.4 mol/(L·s)"},{"key":"d","text":"0.16 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v(SO₂) = 8/(5 × 20) = 0.08 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.04 mol/(L·s).

Why not the others:
- **B:** That is v(SO₂); O₂ is half of it (2 : 1).
- **C:** Divide by the volume too: rate is in mol/(L·s).
- **D:** O₂ has the smaller coefficient.

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.8 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.8 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v(SO₂) = 8/(4 × 10) = 0.2 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.1 mol/(L·s).

Why not the others:
- **B:** Divide by the volume too: rate is in mol/(L·s).
- **C:** That is v(SO₂); O₂ is half of it (2 : 1).
- **D:** O₂ has the smaller coefficient.

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(SO₂) = 4/(2 × 10) = 0.2 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.1 mol/(L·s).

Why not the others:
- **A:** Divide by the volume too: rate is in mol/(L·s).
- **B:** That is v(SO₂); O₂ is half of it (2 : 1).
- **D:** A common slip value — recheck each step.

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"0.05 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 8 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.4 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"0.05 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(SO₂) = 8/(4 × 20) = 0.1 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.05 mol/(L·s).

Why not the others:
- **A:** Divide by the volume too: rate is in mol/(L·s).
- **B:** That is v(SO₂); O₂ is half of it (2 : 1).
- **D:** O₂ has the smaller coefficient.

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 6 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.2 mol/(L·s)"},{"key":"b","text":"0.15 mol/(L·s)"},{"key":"c","text":"0.3 mol/(L·s)"},{"key":"d","text":"0.6 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 6 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"1.2 mol/(L·s)"},{"key":"b","text":"0.15 mol/(L·s)"},{"key":"c","text":"0.3 mol/(L·s)"},{"key":"d","text":"0.6 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(SO₂) = 6/(2 × 5) = 0.6 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.3 mol/(L·s).

Why not the others:
- **A:** Divide by the volume too: rate is in mol/(L·s).
- **B:** A common slip value — recheck each step.
- **D:** That is v(SO₂); O₂ is half of it (2 : 1).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"0.05 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 4 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"0.05 mol/(L·s)"},{"key":"d","text":"0.4 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(SO₂) = 4/(4 × 10) = 0.1 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.05 mol/(L·s).

Why not the others:
- **A:** O₂ has the smaller coefficient.
- **B:** That is v(SO₂); O₂ is half of it (2 : 1).
- **D:** Divide by the volume too: rate is in mol/(L·s).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.16 mol/(L·s)"},{"key":"d","text":"0.08 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.16 mol/(L·s)"},{"key":"d","text":"0.08 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v(SO₂) = 4/(5 × 10) = 0.08 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.04 mol/(L·s).

Why not the others:
- **B:** Divide by the volume too: rate is in mol/(L·s).
- **C:** O₂ has the smaller coefficient.
- **D:** That is v(SO₂); O₂ is half of it (2 : 1).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 6 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.12 mol/(L·s)"},{"key":"b","text":"1.2 mol/(L·s)"},{"key":"c","text":"0.48 mol/(L·s)"},{"key":"d","text":"0.24 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 5 s, SO₂ decreases by 6 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.12 mol/(L·s)"},{"key":"b","text":"1.2 mol/(L·s)"},{"key":"c","text":"0.48 mol/(L·s)"},{"key":"d","text":"0.24 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v(SO₂) = 6/(5 × 5) = 0.24 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.12 mol/(L·s).

Why not the others:
- **B:** Divide by the volume too: rate is in mol/(L·s).
- **C:** O₂ has the smaller coefficient.
- **D:** That is v(SO₂); O₂ is half of it (2 : 1).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.02 mol/(L·s)"},{"key":"d","text":"0.04 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.02 mol/(L·s)"},{"key":"d","text":"0.04 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v(SO₂) = 4/(5 × 20) = 0.04 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.02 mol/(L·s).

Why not the others:
- **A:** Divide by the volume too: rate is in mol/(L·s).
- **B:** O₂ has the smaller coefficient.
- **D:** That is v(SO₂); O₂ is half of it (2 : 1).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2.5\\times10^{-2}$ mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 2 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 20 s, SO₂ decreases by 4 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"$2.5\\times10^{-2}$ mol/(L·s)"},{"key":"b","text":"0.2 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.05 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v(SO₂) = 4/(2 × 20) = 0.1 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.05 mol/(L·s).

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide by the volume too: rate is in mol/(L·s).
- **C:** That is v(SO₂); O₂ is half of it (2 : 1).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 2 mol. What is the average rate of O₂ consumption?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.02 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 5 L closed container, 2SO₂ + O₂ ⇌ 2SO₃ occurs. In 10 s, SO₂ decreases by 2 mol. What is the average rate of O₂ consumption?$j$ and x.options = $j$[{"key":"a","text":"0.04 mol/(L·s)"},{"key":"b","text":"0.08 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.02 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v(SO₂) = 2/(5 × 10) = 0.04 mol/(L·s).
v(O₂) = ½ v(SO₂) = 0.02 mol/(L·s).

Why not the others:
- **A:** That is v(SO₂); O₂ is half of it (2 : 1).
- **B:** O₂ has the smaller coefficient.
- **C:** Divide by the volume too: rate is in mol/(L·s).

> v = Δn/(V·Δt); rates ∝ coefficients.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.p003', pg_temp.tid('csca_chem', 3, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.3.p003","topic":"C3.3","level":2,"stems":{"pick_true":["For which equilibrium will BOTH lowering the pressure AND raising the temperature shift it to the RIGHT?"],"pick_false":[]},"true":[{"text":"C(s) + H₂O(g) ⇌ CO(g) + H₂(g), ΔH > 0","why":"More gas on the right and endothermic forward."},{"text":"N₂O₄(g) ⇌ 2NO₂(g), ΔH > 0","why":"1 → 2 gas moles; endothermic."},{"text":"CaCO₃(s) ⇌ CaO(s) + CO₂(g), ΔH > 0","why":"Gas only on the right; endothermic."}],"false":[{"text":"N₂ + 3H₂ ⇌ 2NH₃, ΔH < 0","why":"Low P and high T both shift LEFT."},{"text":"2SO₂ + O₂ ⇌ 2SO₃, ΔH < 0","why":"Both shift left."},{"text":"H₂ + I₂(g) ⇌ 2HI, ΔH < 0","why":"Pressure has no effect; heat shifts left."},{"text":"2NO₂ ⇌ N₂O₄, ΔH < 0","why":"Both shift left."},{"text":"PCl₃ + Cl₂ ⇌ PCl₅, ΔH < 0","why":"Both shift left."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t008', pg_temp.tid('csca_chem', 1, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.4.t008","topic":"C1.4","level":2,"vars":{"n":{"set":[0.02,0.04,0.1,0.2]}},"variants":[{"stems":["Water is split by sunlight: 2H₂O → 2H₂ + O₂. If {n} mol of water decomposes, what mass of O₂ forms?"],"answer":"n/2*32","unit":"g","format":"auto","distractors":[{"expr":"n*32","why":"2 mol H₂O gives only 1 mol O₂."},{"expr":"n*2","why":"That is the mass of H₂."},{"expr":"n/2*16","why":"M(O₂) = 32 g/mol."}],"solution":["n(O₂) = {n}/2 = {=n/2} mol.","m = {=n/2} × 32 = {=n/2*32} g."]},{"stems":["Water is split by sunlight: 2H₂O → 2H₂ + O₂. If {n} mol of water decomposes, what volume of H₂ forms at STP?"],"answer":"n*22.4","unit":"L","format":"auto","distractors":[{"expr":"n/2*22.4","why":"That is O₂; H₂ : H₂O = 1 : 1."},{"expr":"n*2","why":"That is the mass of H₂ in g."},{"expr":"n*3/2*22.4","why":"Only H₂ is asked."}],"solution":["n(H₂) = n(H₂O) = {n} mol.","V = {n} × 22.4 = {=n*22.4} L."]}],"concept":["Read the mole ratio from the balanced equation."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.1 mol of water decomposes, what volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3.36 L"},{"key":"b","text":"1.12 L"},{"key":"c","text":"0.2 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.1 mol of water decomposes, what volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"3.36 L"},{"key":"b","text":"1.12 L"},{"key":"c","text":"0.2 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n(H₂) = n(H₂O) = 0.1 mol.
V = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **A:** Only H₂ is asked.
- **B:** That is O₂; H₂ : H₂O = 1 : 1.
- **C:** That is the mass of H₂ in g.

> Read the mole ratio from the balanced equation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.2 mol of water decomposes, what volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6.72 L"},{"key":"b","text":"0.4 L"},{"key":"c","text":"4.48 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.2 mol of water decomposes, what volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"6.72 L"},{"key":"b","text":"0.4 L"},{"key":"c","text":"4.48 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(H₂) = n(H₂O) = 0.2 mol.
V = 0.2 × 22.4 = 4.48 L.

Why not the others:
- **A:** Only H₂ is asked.
- **B:** That is the mass of H₂ in g.
- **D:** That is O₂; H₂ : H₂O = 1 : 1.

> Read the mole ratio from the balanced equation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.1 mol of water decomposes, what mass of O₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.6 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"0.2 g"},{"key":"d","text":"0.8 g"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.1 mol of water decomposes, what mass of O₂ forms?$j$ and x.options = $j$[{"key":"a","text":"1.6 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"0.2 g"},{"key":"d","text":"0.8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(O₂) = 0.1/2 = 0.05 mol.
m = 0.05 × 32 = 1.6 g.

Why not the others:
- **B:** 2 mol H₂O gives only 1 mol O₂.
- **C:** That is the mass of H₂.
- **D:** M(O₂) = 32 g/mol.

> Read the mole ratio from the balanced equation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.02 mol of water decomposes, what mass of O₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.64 g"},{"key":"b","text":"0.04 g"},{"key":"c","text":"0.32 g"},{"key":"d","text":"0.16 g"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.02 mol of water decomposes, what mass of O₂ forms?$j$ and x.options = $j$[{"key":"a","text":"0.64 g"},{"key":"b","text":"0.04 g"},{"key":"c","text":"0.32 g"},{"key":"d","text":"0.16 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(O₂) = 0.02/2 = 0.01 mol.
m = 0.01 × 32 = 0.32 g.

Why not the others:
- **A:** 2 mol H₂O gives only 1 mol O₂.
- **B:** That is the mass of H₂.
- **D:** M(O₂) = 32 g/mol.

> Read the mole ratio from the balanced equation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.2 mol of water decomposes, what mass of O₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.6 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"0.4 g"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.2 mol of water decomposes, what mass of O₂ forms?$j$ and x.options = $j$[{"key":"a","text":"1.6 g"},{"key":"b","text":"3.2 g"},{"key":"c","text":"6.4 g"},{"key":"d","text":"0.4 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(O₂) = 0.2/2 = 0.1 mol.
m = 0.1 × 32 = 3.2 g.

Why not the others:
- **A:** M(O₂) = 32 g/mol.
- **C:** 2 mol H₂O gives only 1 mol O₂.
- **D:** That is the mass of H₂.

> Read the mole ratio from the balanced equation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.04 mol of water decomposes, what mass of O₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.28 g"},{"key":"b","text":"0.64 g"},{"key":"c","text":"0.32 g"},{"key":"d","text":"0.08 g"}]$j$::jsonb, 'engine:C1.4.t008', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water is split by sunlight: 2H₂O → 2H₂ + O₂. If 0.04 mol of water decomposes, what mass of O₂ forms?$j$ and x.options = $j$[{"key":"a","text":"1.28 g"},{"key":"b","text":"0.64 g"},{"key":"c","text":"0.32 g"},{"key":"d","text":"0.08 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(O₂) = 0.04/2 = 0.02 mol.
m = 0.02 × 32 = 0.64 g.

Why not the others:
- **A:** 2 mol H₂O gives only 1 mol O₂.
- **C:** M(O₂) = 32 g/mol.
- **D:** That is the mass of H₂.

> Read the mole ratio from the balanced equation.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t009', pg_temp.tid('csca_chem', 1, 4), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.4.t009","topic":"C1.4","level":3,"vars":{"x":{"set":[0.1,0.2,0.25,0.3]},"y":{"set":[3.2,6.4,1.6]}},"derived":{"m0":"x*80+y","m1":"x*64+y"},"variants":[{"stems":["CO reduces a mixture of CuO and Cu powder. {m0} g of the mixture reacts completely and leaves {m1} g of copper. What mass of CuO was in the mixture?"],"answer":"x*80","unit":"g","format":"auto","distractors":[{"expr":"m0-m1","why":"That is the mass of O removed; CuO = O lost × 80/16."},{"expr":"x*64","why":"That is the Cu formed from CuO."},{"expr":"m1","why":"That is all the copper at the end."}],"solution":["Mass lost = O removed = {m0} − {m1} = {=m0-m1} g = {=x} mol O.","n(CuO) = {x} mol → m = {x} × 80 = {=x*80} g."]}],"concept":["Difference method: mass lost = oxygen removed from CuO."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.q004', pg_temp.tid('csca_chem', 3, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.4.q004","topic":"C3.4","level":2,"stems":["Which operation can show that CH₃COOH is a WEAK electrolyte?"],"options":["measure the pH of 0.1 mol/L CH₃COOH (pH > 1)","add CaCO₃ and see bubbles","check that it dissolves in water","add a few drops of litmus (it turns red)"],"answer":0,"why_wrong":{"1":"Any acid stronger than H₂CO₃ does that.","2":"Solubility says nothing about ionisation.","3":"Any acid turns litmus red."},"explanation":["If it ionised completely, 0.1 mol/L would give pH 1; pH > 1 shows partial ionisation."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation can show that CH₃COOH is a WEAK electrolyte?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"check that it dissolves in water"},{"key":"b","text":"add a few drops of litmus (it turns red)"},{"key":"c","text":"add CaCO₃ and see bubbles"},{"key":"d","text":"measure the pH of 0.1 mol/L CH₃COOH (pH > 1)"}]$j$::jsonb, 'engine:C3.4.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation can show that CH₃COOH is a WEAK electrolyte?$j$ and x.options = $j$[{"key":"a","text":"check that it dissolves in water"},{"key":"b","text":"add a few drops of litmus (it turns red)"},{"key":"c","text":"add CaCO₃ and see bubbles"},{"key":"d","text":"measure the pH of 0.1 mol/L CH₃COOH (pH > 1)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$If it ionised completely, 0.1 mol/L would give pH 1; pH > 1 shows partial ionisation.

Why not the others:
- **A:** Solubility says nothing about ionisation.
- **B:** Any acid turns litmus red.
- **C:** Any acid stronger than H₂CO₃ does that.$j$ from q;
