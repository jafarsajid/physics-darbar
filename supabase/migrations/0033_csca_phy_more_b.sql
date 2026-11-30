-- CSCA Physics batch 2: bank snapshots (part B).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A, B, C are three charged balls. A attracts B, and B repels C. If C is positive, A is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"negative or uncharged"},{"key":"b","text":"certainly negative"},{"key":"c","text":"positive"},{"key":"d","text":"certainly uncharged"}]$j$::jsonb, 'engine:PD.P2.1.q010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A, B, C are three charged balls. A attracts B, and B repels C. If C is positive, A is:$j$ and x.options = $j$[{"key":"a","text":"negative or uncharged"},{"key":"b","text":"certainly negative"},{"key":"c","text":"positive"},{"key":"d","text":"certainly uncharged"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B repels C → B positive. A attracts B → A is negative, or neutral (induced attraction).

Why not the others:
- **B:** A neutral object is also attracted.
- **C:** A attracts B (positive): A could be negative OR neutral (induction).
- **D:** A negative one also attracts.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 72 N/C at distance r. What is it at distance 3r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"648 N/C"},{"key":"b","text":"72 N/C"},{"key":"c","text":"24 N/C"},{"key":"d","text":"8 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 72 N/C at distance r. What is it at distance 3r?$j$ and x.options = $j$[{"key":"a","text":"648 N/C"},{"key":"b","text":"72 N/C"},{"key":"c","text":"24 N/C"},{"key":"d","text":"8 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E ∝ 1/r².
E′ = 72/9 = 8 N/C.

Why not the others:
- **A:** Farther away → weaker.
- **B:** E falls with distance.
- **C:** E = kQ/r²: inverse SQUARE.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 144 N/C at distance r. What is it at distance 2r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"144 N/C"},{"key":"b","text":"36 N/C"},{"key":"c","text":"72 N/C"},{"key":"d","text":"576 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 144 N/C at distance r. What is it at distance 2r?$j$ and x.options = $j$[{"key":"a","text":"144 N/C"},{"key":"b","text":"36 N/C"},{"key":"c","text":"72 N/C"},{"key":"d","text":"576 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E ∝ 1/r².
E′ = 144/4 = 36 N/C.

Why not the others:
- **A:** E falls with distance.
- **C:** E = kQ/r²: inverse SQUARE.
- **D:** Farther away → weaker.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 72 N/C at distance r. What is it at distance 2r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"72 N/C"},{"key":"b","text":"288 N/C"},{"key":"c","text":"36 N/C"},{"key":"d","text":"18 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 72 N/C at distance r. What is it at distance 2r?$j$ and x.options = $j$[{"key":"a","text":"72 N/C"},{"key":"b","text":"288 N/C"},{"key":"c","text":"36 N/C"},{"key":"d","text":"18 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E ∝ 1/r².
E′ = 72/4 = 18 N/C.

Why not the others:
- **A:** E falls with distance.
- **B:** Farther away → weaker.
- **C:** E = kQ/r²: inverse SQUARE.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 36 N/C at distance r. What is it at distance 2r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"36 N/C"},{"key":"b","text":"9 N/C"},{"key":"c","text":"18 N/C"},{"key":"d","text":"144 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 36 N/C at distance r. What is it at distance 2r?$j$ and x.options = $j$[{"key":"a","text":"36 N/C"},{"key":"b","text":"9 N/C"},{"key":"c","text":"18 N/C"},{"key":"d","text":"144 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E ∝ 1/r².
E′ = 36/4 = 9 N/C.

Why not the others:
- **A:** E falls with distance.
- **C:** E = kQ/r²: inverse SQUARE.
- **D:** Farther away → weaker.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 144 N/C at distance r. What is it at distance 3r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"144 N/C"},{"key":"b","text":"16 N/C"},{"key":"c","text":"48 N/C"},{"key":"d","text":"1296 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 144 N/C at distance r. What is it at distance 3r?$j$ and x.options = $j$[{"key":"a","text":"144 N/C"},{"key":"b","text":"16 N/C"},{"key":"c","text":"48 N/C"},{"key":"d","text":"1296 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E ∝ 1/r².
E′ = 144/9 = 16 N/C.

Why not the others:
- **A:** E falls with distance.
- **C:** E = kQ/r²: inverse SQUARE.
- **D:** Farther away → weaker.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 36 N/C at distance r. What is it at distance 3r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 N/C"},{"key":"b","text":"4 N/C"},{"key":"c","text":"324 N/C"},{"key":"d","text":"36 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 36 N/C at distance r. What is it at distance 3r?$j$ and x.options = $j$[{"key":"a","text":"12 N/C"},{"key":"b","text":"4 N/C"},{"key":"c","text":"324 N/C"},{"key":"d","text":"36 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E ∝ 1/r².
E′ = 36/9 = 4 N/C.

Why not the others:
- **A:** E = kQ/r²: inverse SQUARE.
- **C:** Farther away → weaker.
- **D:** E falls with distance.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 144 N/C at distance r. What is it at distance 4r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2304 N/C"},{"key":"b","text":"144 N/C"},{"key":"c","text":"9 N/C"},{"key":"d","text":"36 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 144 N/C at distance r. What is it at distance 4r?$j$ and x.options = $j$[{"key":"a","text":"2304 N/C"},{"key":"b","text":"144 N/C"},{"key":"c","text":"9 N/C"},{"key":"d","text":"36 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E ∝ 1/r².
E′ = 144/16 = 9 N/C.

Why not the others:
- **A:** Farther away → weaker.
- **B:** E falls with distance.
- **D:** E = kQ/r²: inverse SQUARE.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 36 N/C at distance r. What is it at distance 4r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"36 N/C"},{"key":"b","text":"576 N/C"},{"key":"c","text":"2.25 N/C"},{"key":"d","text":"9 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 36 N/C at distance r. What is it at distance 4r?$j$ and x.options = $j$[{"key":"a","text":"36 N/C"},{"key":"b","text":"576 N/C"},{"key":"c","text":"2.25 N/C"},{"key":"d","text":"9 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E ∝ 1/r².
E′ = 36/16 = 2.25 N/C.

Why not the others:
- **A:** E falls with distance.
- **B:** Farther away → weaker.
- **D:** E = kQ/r²: inverse SQUARE.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field of a point charge is 72 N/C at distance r. What is it at distance 4r?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1152 N/C"},{"key":"b","text":"4.5 N/C"},{"key":"c","text":"72 N/C"},{"key":"d","text":"18 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The field of a point charge is 72 N/C at distance r. What is it at distance 4r?$j$ and x.options = $j$[{"key":"a","text":"1152 N/C"},{"key":"b","text":"4.5 N/C"},{"key":"c","text":"72 N/C"},{"key":"d","text":"18 N/C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E ∝ 1/r².
E′ = 72/16 = 4.5 N/C.

Why not the others:
- **A:** Farther away → weaker.
- **C:** E falls with distance.
- **D:** E = kQ/r²: inverse SQUARE.

> Point charge: E = kQ/r².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 10 V. What kinetic energy does it gain, in eV?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16 eV"},{"key":"b","text":"20 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"5 eV"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 10 V. What kinetic energy does it gain, in eV?$j$ and x.options = $j$[{"key":"a","text":"16 eV"},{"key":"b","text":"20 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"5 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E_k = eU.
= 10 eV (= 10 × 1.6×10⁻¹⁹ J).

Why not the others:
- **A:** In eV the energy equals the voltage for a charge e.
- **B:** eU = 10 eV.
- **D:** E_k = eU, no ½.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 50 V. What kinetic energy does it gain, in eV?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"25 eV"},{"key":"b","text":"50 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"80 eV"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 50 V. What kinetic energy does it gain, in eV?$j$ and x.options = $j$[{"key":"a","text":"25 eV"},{"key":"b","text":"50 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"80 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E_k = eU.
= 50 eV (= 50 × 1.6×10⁻¹⁹ J).

Why not the others:
- **A:** E_k = eU, no ½.
- **C:** eU = 50 eV.
- **D:** In eV the energy equals the voltage for a charge e.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"600 J"},{"key":"b","text":"−0.6 J"},{"key":"c","text":"1.2 J"},{"key":"d","text":"0.6 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"600 J"},{"key":"b","text":"−0.6 J"},{"key":"c","text":"1.2 J"},{"key":"d","text":"0.6 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qU_AB = 3×10⁻³ × 200.
= 0.6 J (potential energy falls by this much).

Why not the others:
- **A:** q = 3×10⁻³ C.
- **B:** Positive charge, positive U_AB: W = qU > 0.
- **C:** A common slip value — recheck each step.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.25 J"},{"key":"b","text":"0.25 J"},{"key":"c","text":"10000 J"},{"key":"d","text":"250 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.25 J"},{"key":"b","text":"0.25 J"},{"key":"c","text":"10000 J"},{"key":"d","text":"250 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qU_AB = 5×10⁻³ × 50.
= 0.25 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **C:** W = qU, multiply.
- **D:** q = 5×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 J"},{"key":"b","text":"$2\\times10^{5}$ J"},{"key":"c","text":"−0.2 J"},{"key":"d","text":"200 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.2 J"},{"key":"b","text":"$2\\times10^{5}$ J"},{"key":"c","text":"−0.2 J"},{"key":"d","text":"200 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU_AB = 1×10⁻³ × 200.
= 0.2 J (potential energy falls by this much).

Why not the others:
- **B:** W = qU, multiply.
- **C:** Positive charge, positive U_AB: W = qU > 0.
- **D:** q = 1×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"30 J"},{"key":"b","text":"−0.03 J"},{"key":"c","text":"0.03 J"},{"key":"d","text":"$\\frac{10000}{3}$ J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"30 J"},{"key":"b","text":"−0.03 J"},{"key":"c","text":"0.03 J"},{"key":"d","text":"$\\frac{10000}{3}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 3×10⁻³ × 10.
= 0.03 J (potential energy falls by this much).

Why not the others:
- **A:** q = 3×10⁻³ C.
- **B:** Positive charge, positive U_AB: W = qU > 0.
- **D:** W = qU, multiply.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.1 J"},{"key":"b","text":"0.1 J"},{"key":"c","text":"$1\\times10^{5}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.1 J"},{"key":"b","text":"0.1 J"},{"key":"c","text":"$1\\times10^{5}$ J"},{"key":"d","text":"100 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qU_AB = 1×10⁻³ × 100.
= 0.1 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **C:** W = qU, multiply.
- **D:** q = 1×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 J"},{"key":"b","text":"$5\\times10^{4}$ J"},{"key":"c","text":"−0.2 J"},{"key":"d","text":"200 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.2 J"},{"key":"b","text":"$5\\times10^{4}$ J"},{"key":"c","text":"−0.2 J"},{"key":"d","text":"200 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU_AB = 2×10⁻³ × 100.
= 0.2 J (potential energy falls by this much).

Why not the others:
- **B:** W = qU, multiply.
- **C:** Positive charge, positive U_AB: W = qU > 0.
- **D:** q = 2×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 20 V. What kinetic energy does it gain, in eV?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"20 eV"},{"key":"b","text":"32 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"40 eV"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 20 V. What kinetic energy does it gain, in eV?$j$ and x.options = $j$[{"key":"a","text":"20 eV"},{"key":"b","text":"32 eV"},{"key":"c","text":"10 eV"},{"key":"d","text":"40 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E_k = eU.
= 20 eV (= 20 × 1.6×10⁻¹⁹ J).

Why not the others:
- **B:** In eV the energy equals the voltage for a charge e.
- **C:** E_k = eU, no ½.
- **D:** eU = 20 eV.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 200 V. What kinetic energy does it gain, in eV?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"320 eV"},{"key":"b","text":"400 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"200 eV"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 200 V. What kinetic energy does it gain, in eV?$j$ and x.options = $j$[{"key":"a","text":"320 eV"},{"key":"b","text":"400 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"200 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E_k = eU.
= 200 eV (= 200 × 1.6×10⁻¹⁹ J).

Why not the others:
- **A:** In eV the energy equals the voltage for a charge e.
- **B:** eU = 200 eV.
- **C:** E_k = eU, no ½.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 100 V. What kinetic energy does it gain, in eV?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 eV"},{"key":"b","text":"160 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"50 eV"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An electron (e = 1.6×10⁻¹⁹ C) is accelerated from rest through 100 V. What kinetic energy does it gain, in eV?$j$ and x.options = $j$[{"key":"a","text":"200 eV"},{"key":"b","text":"160 eV"},{"key":"c","text":"100 eV"},{"key":"d","text":"50 eV"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E_k = eU.
= 100 eV (= 100 × 1.6×10⁻¹⁹ J).

Why not the others:
- **A:** eU = 100 eV.
- **B:** In eV the energy equals the voltage for a charge e.
- **D:** E_k = eU, no ½.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"$2.5\\times10^{4}$ J"},{"key":"c","text":"0.1 J"},{"key":"d","text":"−0.1 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"100 J"},{"key":"b","text":"$2.5\\times10^{4}$ J"},{"key":"c","text":"0.1 J"},{"key":"d","text":"−0.1 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 2×10⁻³ × 50.
= 0.1 J (potential energy falls by this much).

Why not the others:
- **A:** q = 2×10⁻³ C.
- **B:** W = qU, multiply.
- **D:** Positive charge, positive U_AB: W = qU > 0.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.12 J"},{"key":"b","text":"−0.06 J"},{"key":"c","text":"60 J"},{"key":"d","text":"0.06 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.12 J"},{"key":"b","text":"−0.06 J"},{"key":"c","text":"60 J"},{"key":"d","text":"0.06 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qU_AB = 3×10⁻³ × 20.
= 0.06 J (potential energy falls by this much).

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Positive charge, positive U_AB: W = qU > 0.
- **C:** q = 3×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 J"},{"key":"b","text":"$4\\times10^{4}$ J"},{"key":"c","text":"1000 J"},{"key":"d","text":"−1 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"1 J"},{"key":"b","text":"$4\\times10^{4}$ J"},{"key":"c","text":"1000 J"},{"key":"d","text":"−1 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU_AB = 5×10⁻³ × 200.
= 1 J (potential energy falls by this much).

Why not the others:
- **B:** W = qU, multiply.
- **C:** q = 5×10⁻³ C.
- **D:** Positive charge, positive U_AB: W = qU > 0.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.3 J"},{"key":"b","text":"−0.15 J"},{"key":"c","text":"150 J"},{"key":"d","text":"0.15 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.3 J"},{"key":"b","text":"−0.15 J"},{"key":"c","text":"150 J"},{"key":"d","text":"0.15 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qU_AB = 3×10⁻³ × 50.
= 0.15 J (potential energy falls by this much).

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Positive charge, positive U_AB: W = qU > 0.
- **C:** q = 3×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.01 J"},{"key":"b","text":"10000 J"},{"key":"c","text":"0.01 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.01 J"},{"key":"b","text":"10000 J"},{"key":"c","text":"0.01 J"},{"key":"d","text":"10 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 1×10⁻³ × 10.
= 0.01 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **B:** W = qU, multiply.
- **D:** q = 1×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.1 J"},{"key":"b","text":"100 J"},{"key":"c","text":"0.1 J"},{"key":"d","text":"4000 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.1 J"},{"key":"b","text":"100 J"},{"key":"c","text":"0.1 J"},{"key":"d","text":"4000 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 5×10⁻³ × 20.
= 0.1 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **B:** q = 5×10⁻³ C.
- **D:** W = qU, multiply.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.02 J"},{"key":"b","text":"20 J"},{"key":"c","text":"0.02 J"},{"key":"d","text":"$2\\times10^{4}$ J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.02 J"},{"key":"b","text":"20 J"},{"key":"c","text":"0.02 J"},{"key":"d","text":"$2\\times10^{4}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 1×10⁻³ × 20.
= 0.02 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **B:** q = 1×10⁻³ C.
- **D:** W = qU, multiply.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.05 J"},{"key":"b","text":"$5\\times10^{4}$ J"},{"key":"c","text":"50 J"},{"key":"d","text":"−0.05 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +1×10⁻³ C moves from A to B, where $U_{AB}$ = 50 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.05 J"},{"key":"b","text":"$5\\times10^{4}$ J"},{"key":"c","text":"50 J"},{"key":"d","text":"−0.05 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU_AB = 1×10⁻³ × 50.
= 0.05 J (potential energy falls by this much).

Why not the others:
- **B:** W = qU, multiply.
- **C:** q = 1×10⁻³ C.
- **D:** Positive charge, positive U_AB: W = qU > 0.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\times10^{4}$ J"},{"key":"b","text":"−0.5 J"},{"key":"c","text":"500 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +5×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"$2\\times10^{4}$ J"},{"key":"b","text":"−0.5 J"},{"key":"c","text":"500 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qU_AB = 5×10⁻³ × 100.
= 0.5 J (potential energy falls by this much).

Why not the others:
- **A:** W = qU, multiply.
- **B:** Positive charge, positive U_AB: W = qU > 0.
- **C:** q = 5×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.02 J"},{"key":"b","text":"20 J"},{"key":"c","text":"−0.02 J"},{"key":"d","text":"5000 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 10 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"0.02 J"},{"key":"b","text":"20 J"},{"key":"c","text":"−0.02 J"},{"key":"d","text":"5000 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU_AB = 2×10⁻³ × 10.
= 0.02 J (potential energy falls by this much).

Why not the others:
- **B:** q = 2×10⁻³ C.
- **C:** Positive charge, positive U_AB: W = qU > 0.
- **D:** W = qU, multiply.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 J"},{"key":"b","text":"0.4 J"},{"key":"c","text":"−0.4 J"},{"key":"d","text":"$1\\times10^{5}$ J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 200 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"400 J"},{"key":"b","text":"0.4 J"},{"key":"c","text":"−0.4 J"},{"key":"d","text":"$1\\times10^{5}$ J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qU_AB = 2×10⁻³ × 200.
= 0.4 J (potential energy falls by this much).

Why not the others:
- **A:** q = 2×10⁻³ C.
- **C:** Positive charge, positive U_AB: W = qU > 0.
- **D:** W = qU, multiply.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.04 J"},{"key":"b","text":"10000 J"},{"key":"c","text":"0.04 J"},{"key":"d","text":"40 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +2×10⁻³ C moves from A to B, where $U_{AB}$ = 20 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.04 J"},{"key":"b","text":"10000 J"},{"key":"c","text":"0.04 J"},{"key":"d","text":"40 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qU_AB = 2×10⁻³ × 20.
= 0.04 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **B:** W = qU, multiply.
- **D:** q = 2×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−0.3 J"},{"key":"b","text":"0.6 J"},{"key":"c","text":"300 J"},{"key":"d","text":"0.3 J"}]$j$::jsonb, 'engine:PD.P2.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A charge of +3×10⁻³ C moves from A to B, where $U_{AB}$ = 100 V. How much work does the electric field do?$j$ and x.options = $j$[{"key":"a","text":"−0.3 J"},{"key":"b","text":"0.6 J"},{"key":"c","text":"300 J"},{"key":"d","text":"0.3 J"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qU_AB = 3×10⁻³ × 100.
= 0.3 J (potential energy falls by this much).

Why not the others:
- **A:** Positive charge, positive U_AB: W = qU > 0.
- **B:** A common slip value — recheck each step.
- **C:** q = 3×10⁻³ C.

> W_AB = qU_AB; 1 eV = 1.6×10⁻¹⁹ J.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 A"},{"key":"b","text":"4 A"},{"key":"c","text":"28.8 A"},{"key":"d","text":"0.8 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 3 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"5 A"},{"key":"b","text":"4 A"},{"key":"c","text":"28.8 A"},{"key":"d","text":"0.8 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2.4 Ω.
I = 12/2.4 = 5 A.

Why not the others:
- **B:** That is only the current in 3 Ω.
- **C:** I = U/R.
- **D:** Parallel, not series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"12 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"12 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 36/12.
= 3 Ω (smaller than either).

Why not the others:
- **B:** Parallel: R = R₁R₂/(R₁ + R₂).
- **C:** Divide by (R₁ + R₂).
- **D:** That is series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 4 Ω and 4 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.5 A"},{"key":"b","text":"24 A"},{"key":"c","text":"6 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 4 Ω and 4 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"1.5 A"},{"key":"b","text":"24 A"},{"key":"c","text":"6 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 2 Ω.
I = 12/2 = 6 A.

Why not the others:
- **A:** Parallel, not series.
- **B:** I = U/R.
- **D:** That is only the current in 4 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 12 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7.5 Ω"},{"key":"b","text":"15 Ω"},{"key":"c","text":"2.4 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 12 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"7.5 Ω"},{"key":"b","text":"15 Ω"},{"key":"c","text":"2.4 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 36/15.
= 2.4 Ω (smaller than either).

Why not the others:
- **A:** Parallel: R = R₁R₂/(R₁ + R₂).
- **B:** That is series.
- **D:** Divide by (R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 12 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 12 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 72/18.
= 4 Ω (smaller than either).

Why not the others:
- **B:** Divide by (R₁ + R₂).
- **C:** That is series.
- **D:** Parallel: R = R₁R₂/(R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 A"},{"key":"b","text":"48 A"},{"key":"c","text":"2 A"},{"key":"d","text":"$\\frac{2}{3}$ A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"3 A"},{"key":"b","text":"48 A"},{"key":"c","text":"2 A"},{"key":"d","text":"$\\frac{2}{3}$ A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 4 Ω.
I = 12/4 = 3 A.

Why not the others:
- **B:** I = U/R.
- **C:** That is only the current in 6 Ω.
- **D:** Parallel, not series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"72 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"18 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 72/18.
= 4 Ω (smaller than either).

Why not the others:
- **B:** Divide by (R₁ + R₂).
- **C:** Parallel: R = R₁R₂/(R₁ + R₂).
- **D:** That is series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"15 Ω"},{"key":"c","text":"7.5 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 3 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"15 Ω"},{"key":"c","text":"7.5 Ω"},{"key":"d","text":"36 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 36/15.
= 2.4 Ω (smaller than either).

Why not the others:
- **B:** That is series.
- **C:** Parallel: R = R₁R₂/(R₁ + R₂).
- **D:** Divide by (R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 12 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"28.8 A"},{"key":"b","text":"0.8 A"},{"key":"c","text":"5 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 12 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"28.8 A"},{"key":"b","text":"0.8 A"},{"key":"c","text":"5 A"},{"key":"d","text":"1 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 2.4 Ω.
I = 12/2.4 = 5 A.

Why not the others:
- **A:** I = U/R.
- **B:** Parallel, not series.
- **D:** That is only the current in 12 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 12 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"12 Ω"},{"key":"d","text":"144 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 12 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"12 Ω"},{"key":"d","text":"144 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 144/24.
= 6 Ω (smaller than either).

Why not the others:
- **A:** That is series.
- **C:** Parallel: R = R₁R₂/(R₁ + R₂).
- **D:** Divide by (R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 4 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"5 Ω"},{"key":"c","text":"24 Ω"},{"key":"d","text":"10 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 4 Ω and 6 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"2.4 Ω"},{"key":"b","text":"5 Ω"},{"key":"c","text":"24 Ω"},{"key":"d","text":"10 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 24/10.
= 2.4 Ω (smaller than either).

Why not the others:
- **B:** Parallel: R = R₁R₂/(R₁ + R₂).
- **C:** Divide by (R₁ + R₂).
- **D:** That is series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 4 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.75 A"},{"key":"b","text":"4 A"},{"key":"c","text":"36 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 4 Ω and 12 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"0.75 A"},{"key":"b","text":"4 A"},{"key":"c","text":"36 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = 3 Ω.
I = 12/3 = 4 A.

Why not the others:
- **A:** Parallel, not series.
- **C:** I = U/R.
- **D:** That is only the current in 4 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 4 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 A"},{"key":"b","text":"5 A"},{"key":"c","text":"1.2 A"},{"key":"d","text":"28.8 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 4 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"2 A"},{"key":"b","text":"5 A"},{"key":"c","text":"1.2 A"},{"key":"d","text":"28.8 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = 2.4 Ω.
I = 12/2.4 = 5 A.

Why not the others:
- **A:** That is only the current in 6 Ω.
- **C:** Parallel, not series.
- **D:** I = U/R.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 4 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"2.4 Ω"},{"key":"c","text":"5 Ω"},{"key":"d","text":"10 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 4 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"2.4 Ω"},{"key":"c","text":"5 Ω"},{"key":"d","text":"10 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 24/10.
= 2.4 Ω (smaller than either).

Why not the others:
- **A:** Divide by (R₁ + R₂).
- **C:** Parallel: R = R₁R₂/(R₁ + R₂).
- **D:** That is series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"1.5 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 3 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"3 Ω"},{"key":"b","text":"6 Ω"},{"key":"c","text":"9 Ω"},{"key":"d","text":"1.5 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 9/6.
= 1.5 Ω (smaller than either).

Why not the others:
- **A:** Parallel: R = R₁R₂/(R₁ + R₂).
- **B:** That is series.
- **C:** Divide by (R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 2 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"18 A"},{"key":"c","text":"8 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 2 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"6 A"},{"key":"b","text":"18 A"},{"key":"c","text":"8 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 1.5 Ω.
I = 12/1.5 = 8 A.

Why not the others:
- **A:** That is only the current in 2 Ω.
- **B:** I = U/R.
- **D:** Parallel, not series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 2 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.4 A"},{"key":"b","text":"14.4 A"},{"key":"c","text":"10 A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 2 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"2.4 A"},{"key":"b","text":"14.4 A"},{"key":"c","text":"10 A"},{"key":"d","text":"6 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 1.2 Ω.
I = 12/1.2 = 10 A.

Why not the others:
- **A:** Parallel, not series.
- **B:** I = U/R.
- **D:** That is only the current in 2 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 A"},{"key":"b","text":"24 A"},{"key":"c","text":"$\\frac{4}{3}$ A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 3 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"2 A"},{"key":"b","text":"24 A"},{"key":"c","text":"$\\frac{4}{3}$ A"},{"key":"d","text":"6 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 2 Ω.
I = 12/2 = 6 A.

Why not the others:
- **A:** That is only the current in 6 Ω.
- **B:** I = U/R.
- **C:** Parallel, not series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 4 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 4 Ω and 12 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"48 Ω"},{"key":"b","text":"16 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"8 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 48/16.
= 3 Ω (smaller than either).

Why not the others:
- **A:** Divide by (R₁ + R₂).
- **B:** That is series.
- **D:** Parallel: R = R₁R₂/(R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 4 Ω and 4 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 4 Ω and 4 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"8 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"16 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 16/8.
= 2 Ω (smaller than either).

Why not the others:
- **A:** That is series.
- **B:** Parallel: R = R₁R₂/(R₁ + R₂).
- **D:** Divide by (R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"18 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"4.5 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 3 Ω are connected in parallel. What is the total resistance?$j$ and x.options = $j$[{"key":"a","text":"18 Ω"},{"key":"b","text":"9 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"4.5 Ω"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = R₁R₂/(R₁ + R₂) = 18/9.
= 2 Ω (smaller than either).

Why not the others:
- **A:** Divide by (R₁ + R₂).
- **B:** That is series.
- **D:** Parallel: R = R₁R₂/(R₁ + R₂).

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 A"},{"key":"b","text":"36 A"},{"key":"c","text":"2 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 6 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"4 A"},{"key":"b","text":"36 A"},{"key":"c","text":"2 A"},{"key":"d","text":"1 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 3 Ω.
I = 12/3 = 4 A.

Why not the others:
- **B:** I = U/R.
- **C:** That is only the current in 6 Ω.
- **D:** Parallel, not series.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 12 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48 A"},{"key":"b","text":"$\\frac{2}{3}$ A"},{"key":"c","text":"1 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 12 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"48 A"},{"key":"b","text":"$\\frac{2}{3}$ A"},{"key":"c","text":"1 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 4 Ω.
I = 12/4 = 3 A.

Why not the others:
- **A:** I = U/R.
- **B:** Parallel, not series.
- **C:** That is only the current in 12 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"24 A"},{"key":"c","text":"$\\frac{4}{3}$ A"},{"key":"d","text":"4 A"}]$j$::jsonb, 'engine:PD.P2.5.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Resistors of 3 Ω and 6 Ω are in parallel across 12 V. What is the total current?$j$ and x.options = $j$[{"key":"a","text":"6 A"},{"key":"b","text":"24 A"},{"key":"c","text":"$\\frac{4}{3}$ A"},{"key":"d","text":"4 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2 Ω.
I = 12/2 = 6 A.

Why not the others:
- **B:** I = U/R.
- **C:** Parallel, not series.
- **D:** That is only the current in 3 Ω.

> Parallel: 1/R = 1/R₁ + 1/R₂; same voltage across each branch.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 3 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.3 A"},{"key":"b","text":"36 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"0.25 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 3 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"0.3 A"},{"key":"b","text":"36 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"0.25 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 3/(10 + 2).
= 0.25 A.

Why not the others:
- **A:** Include the internal resistance: I = E/(R + r).
- **B:** Divide.
- **C:** That is the short-circuit current.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 6 V, internal resistance 1 Ω) drives a 1 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"3 A"},{"key":"d","text":"12 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 6 V, internal resistance 1 Ω) drives a 1 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"6 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"3 A"},{"key":"d","text":"12 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 6/(1 + 1).
= 3 A.

Why not the others:
- **A:** Include the internal resistance: I = E/(R + r).
- **B:** A common slip value — recheck each step.
- **D:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 3 V, internal resistance 1 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"4.5 V"},{"key":"c","text":"0.75 V"},{"key":"d","text":"1.5 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 3 V, internal resistance 1 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"3 V"},{"key":"b","text":"4.5 V"},{"key":"c","text":"0.75 V"},{"key":"d","text":"1.5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 1.5 A.
U = IR = 1.5 V (= E − Ir).

Why not the others:
- **A:** Some voltage is lost inside: U = E − Ir.
- **B:** U = E − Ir.
- **C:** A common slip value — recheck each step.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.9 A"},{"key":"b","text":"108 A"},{"key":"c","text":"4.5 A"},{"key":"d","text":"0.75 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"0.9 A"},{"key":"b","text":"108 A"},{"key":"c","text":"4.5 A"},{"key":"d","text":"0.75 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 9/(10 + 2).
= 0.75 A.

Why not the others:
- **A:** Include the internal resistance: I = E/(R + r).
- **B:** Divide.
- **C:** That is the short-circuit current.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"2.25 A"},{"key":"c","text":"54 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"2.25 A"},{"key":"c","text":"54 A"},{"key":"d","text":"1.5 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 9/(4 + 2).
= 1.5 A.

Why not the others:
- **A:** That is the short-circuit current.
- **B:** Include the internal resistance: I = E/(R + r).
- **C:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 V"},{"key":"b","text":"3 V"},{"key":"c","text":"9 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"12 V"},{"key":"b","text":"3 V"},{"key":"c","text":"9 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 6 A.
U = IR = 6 V (= E − Ir).

Why not the others:
- **A:** U = E − Ir.
- **B:** That is the lost voltage.
- **C:** Some voltage is lost inside: U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 2 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3.6 A"},{"key":"b","text":"4.5 A"},{"key":"c","text":"22.5 A"},{"key":"d","text":"18 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 2 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"3.6 A"},{"key":"b","text":"4.5 A"},{"key":"c","text":"22.5 A"},{"key":"d","text":"18 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = E/(R + r) = 9/(2 + 0.5).
= 3.6 A.

Why not the others:
- **B:** Include the internal resistance: I = E/(R + r).
- **C:** Divide.
- **D:** That is the short-circuit current.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 3 V, internal resistance 0.5 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2.4 V"},{"key":"b","text":"3.6 V"},{"key":"c","text":"3 V"},{"key":"d","text":"0.6 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 3 V, internal resistance 0.5 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"2.4 V"},{"key":"b","text":"3.6 V"},{"key":"c","text":"3 V"},{"key":"d","text":"0.6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = 1.2 A.
U = IR = 2.4 V (= E − Ir).

Why not the others:
- **B:** U = E − Ir.
- **C:** Some voltage is lost inside: U = E − Ir.
- **D:** That is the lost voltage.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 2 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.75 A"},{"key":"b","text":"24 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 2 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"0.75 A"},{"key":"b","text":"24 A"},{"key":"c","text":"1.5 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 6/(2 + 2).
= 1.5 A.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide.
- **D:** Include the internal resistance: I = E/(R + r).

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 12 V, internal resistance 2 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"18 V"},{"key":"b","text":"12 V"},{"key":"c","text":"3 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 12 V, internal resistance 2 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"18 V"},{"key":"b","text":"12 V"},{"key":"c","text":"3 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 3 A.
U = IR = 6 V (= E − Ir).

Why not the others:
- **A:** U = E − Ir.
- **B:** Some voltage is lost inside: U = E − Ir.
- **C:** A common slip value — recheck each step.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 12 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"16 V"},{"key":"b","text":"8 V"},{"key":"c","text":"12 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 12 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"16 V"},{"key":"b","text":"8 V"},{"key":"c","text":"12 V"},{"key":"d","text":"4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 8 A.
U = IR = 8 V (= E − Ir).

Why not the others:
- **A:** U = E − Ir.
- **C:** Some voltage is lost inside: U = E − Ir.
- **D:** That is the lost voltage.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 3 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"2 A"},{"key":"c","text":"6 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 3 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"4.5 A"},{"key":"b","text":"2 A"},{"key":"c","text":"6 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = E/(R + r) = 3/(1 + 0.5).
= 2 A.

Why not the others:
- **A:** Divide.
- **C:** That is the short-circuit current.
- **D:** Include the internal resistance: I = E/(R + r).

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"36 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"1 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"36 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"1 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 6/(4 + 2).
= 1 A.

Why not the others:
- **A:** Divide.
- **B:** Include the internal resistance: I = E/(R + r).
- **D:** That is the short-circuit current.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 A"},{"key":"b","text":"6 A"},{"key":"c","text":"18 A"},{"key":"d","text":"13.5 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 0.5 Ω) drives a 1 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"9 A"},{"key":"b","text":"6 A"},{"key":"c","text":"18 A"},{"key":"d","text":"13.5 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = E/(R + r) = 9/(1 + 0.5).
= 6 A.

Why not the others:
- **A:** Include the internal resistance: I = E/(R + r).
- **C:** That is the short-circuit current.
- **D:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 12 V, internal resistance 1 Ω) drives a 4 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14.4 V"},{"key":"b","text":"12 V"},{"key":"c","text":"9.6 V"},{"key":"d","text":"2.4 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 12 V, internal resistance 1 Ω) drives a 4 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"14.4 V"},{"key":"b","text":"12 V"},{"key":"c","text":"9.6 V"},{"key":"d","text":"2.4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 2.4 A.
U = IR = 9.6 V (= E − Ir).

Why not the others:
- **A:** U = E − Ir.
- **B:** Some voltage is lost inside: U = E − Ir.
- **D:** That is the lost voltage.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 1 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"3 A"},{"key":"c","text":"2 A"},{"key":"d","text":"18 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 6 V, internal resistance 2 Ω) drives a 1 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"6 A"},{"key":"b","text":"3 A"},{"key":"c","text":"2 A"},{"key":"d","text":"18 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 6/(1 + 2).
= 2 A.

Why not the others:
- **A:** Include the internal resistance: I = E/(R + r).
- **B:** That is the short-circuit current.
- **D:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 1 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 A"},{"key":"b","text":"9 A"},{"key":"c","text":"27 A"},{"key":"d","text":"4.5 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 1 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"3 A"},{"key":"b","text":"9 A"},{"key":"c","text":"27 A"},{"key":"d","text":"4.5 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = E/(R + r) = 9/(1 + 2).
= 3 A.

Why not the others:
- **B:** Include the internal resistance: I = E/(R + r).
- **C:** Divide.
- **D:** That is the short-circuit current.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 V"},{"key":"b","text":"3 V"},{"key":"c","text":"12 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 4 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"9 V"},{"key":"b","text":"3 V"},{"key":"c","text":"12 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 1.5 A.
U = IR = 6 V (= E − Ir).

Why not the others:
- **A:** Some voltage is lost inside: U = E − Ir.
- **B:** That is the lost voltage.
- **C:** U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 1 Ω) drives a 4 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.8 A"},{"key":"b","text":"9 A"},{"key":"c","text":"2.25 A"},{"key":"d","text":"45 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 1 Ω) drives a 4 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"1.8 A"},{"key":"b","text":"9 A"},{"key":"c","text":"2.25 A"},{"key":"d","text":"45 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = E/(R + r) = 9/(4 + 1).
= 1.8 A.

Why not the others:
- **B:** That is the short-circuit current.
- **C:** Include the internal resistance: I = E/(R + r).
- **D:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 3 V, internal resistance 1 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"1 V"},{"key":"c","text":"2 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 3 V, internal resistance 1 Ω) drives a 2 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"3 V"},{"key":"b","text":"1 V"},{"key":"c","text":"2 V"},{"key":"d","text":"4 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 1 A.
U = IR = 2 V (= E − Ir).

Why not the others:
- **A:** Some voltage is lost inside: U = E − Ir.
- **B:** That is the lost voltage.
- **D:** U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 1 Ω) drives a 2 Ω resistor. What is the current?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 A"},{"key":"b","text":"4.5 A"},{"key":"c","text":"27 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 1 Ω) drives a 2 Ω resistor. What is the current?$j$ and x.options = $j$[{"key":"a","text":"9 A"},{"key":"b","text":"4.5 A"},{"key":"c","text":"27 A"},{"key":"d","text":"3 A"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 9/(2 + 1).
= 3 A.

Why not the others:
- **A:** That is the short-circuit current.
- **B:** Include the internal resistance: I = E/(R + r).
- **C:** Divide.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 12 V, internal resistance 1 Ω) drives a 5 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14 V"},{"key":"b","text":"2 V"},{"key":"c","text":"12 V"},{"key":"d","text":"10 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 12 V, internal resistance 1 Ω) drives a 5 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"14 V"},{"key":"b","text":"2 V"},{"key":"c","text":"12 V"},{"key":"d","text":"10 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = 2 A.
U = IR = 10 V (= E − Ir).

Why not the others:
- **A:** U = E − Ir.
- **B:** That is the lost voltage.
- **C:** Some voltage is lost inside: U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 V"},{"key":"b","text":"7.5 V"},{"key":"c","text":"1.5 V"},{"key":"d","text":"10.5 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 9 V, internal resistance 2 Ω) drives a 10 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"9 V"},{"key":"b","text":"7.5 V"},{"key":"c","text":"1.5 V"},{"key":"d","text":"10.5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = 0.75 A.
U = IR = 7.5 V (= E − Ir).

Why not the others:
- **A:** Some voltage is lost inside: U = E − Ir.
- **C:** That is the lost voltage.
- **D:** U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery (EMF 6 V, internal resistance 1 Ω) drives a 5 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"7 V"},{"key":"c","text":"5 V"},{"key":"d","text":"6 V"}]$j$::jsonb, 'engine:PD.P2.6.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A battery (EMF 6 V, internal resistance 1 Ω) drives a 5 Ω resistor. What is the terminal voltage?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"7 V"},{"key":"c","text":"5 V"},{"key":"d","text":"6 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = 1 A.
U = IR = 5 V (= E − Ir).

Why not the others:
- **A:** That is the lost voltage.
- **B:** U = E − Ir.
- **D:** Some voltage is lost inside: U = E − Ir.

> Closed circuit: I = E/(R + r); terminal voltage U = E − Ir.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 5 A PARALLEL to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 5 A PARALLEL to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"10 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **B:** Parallel to B: sin 0° = 0.
- **C:** F = BIL sin θ, θ = 0°.
- **D:** No force when I ∥ B.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 4 A PARALLEL to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 N"},{"key":"b","text":"0.04 N"},{"key":"c","text":"0.08 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 4 A PARALLEL to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"8 N"},{"key":"b","text":"0.04 N"},{"key":"c","text":"0.08 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** No force when I ∥ B.
- **B:** F = BIL sin θ, θ = 0°.
- **C:** Parallel to B: sin 0° = 0.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 2 A perpendicular to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 2 A perpendicular to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"10 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL = 0.5 × 2 × 0.1.
= 0.1 N.

Why not the others:
- **A:** Change cm to m.
- **B:** F = BIL: include L.
- **D:** The wire is perpendicular: maximum force.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 5 A perpendicular to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"10 N"},{"key":"d","text":"1 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 5 A perpendicular to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"10 N"},{"key":"d","text":"1 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL = 0.2 × 5 × 0.1.
= 0.1 N.

Why not the others:
- **A:** The wire is perpendicular: maximum force.
- **C:** Change cm to m.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 10 A PARALLEL to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"0.5 N"},{"key":"c","text":"0 N"},{"key":"d","text":"50 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 10 A PARALLEL to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"0.5 N"},{"key":"c","text":"0 N"},{"key":"d","text":"50 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** F = BIL sin θ, θ = 0°.
- **B:** Parallel to B: sin 0° = 0.
- **D:** No force when I ∥ B.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.5 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL = 0.1 × 5 × 0.2.
= 0.1 N.

Why not the others:
- **A:** F = BIL: include L.
- **B:** Change cm to m.
- **D:** The wire is perpendicular: maximum force.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 4 A perpendicular to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"0 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 4 A perpendicular to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"40 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"0 N"},{"key":"d","text":"2 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL = 0.5 × 4 × 0.2.
= 0.4 N.

Why not the others:
- **A:** Change cm to m.
- **C:** The wire is perpendicular: maximum force.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 2 A perpendicular to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.08 N"},{"key":"b","text":"8 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 2 A perpendicular to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.08 N"},{"key":"b","text":"8 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL = 0.2 × 2 × 0.2.
= 0.08 N.

Why not the others:
- **B:** Change cm to m.
- **C:** The wire is perpendicular: maximum force.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 10 A perpendicular to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"2 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 10 A perpendicular to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"20 N"},{"key":"b","text":"2 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL = 0.2 × 10 × 0.1.
= 0.2 N.

Why not the others:
- **A:** Change cm to m.
- **B:** F = BIL: include L.
- **D:** The wire is perpendicular: maximum force.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 2 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"4 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.04 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 2 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"4 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.04 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL = 0.1 × 2 × 0.2.
= 0.04 N.

Why not the others:
- **A:** F = BIL: include L.
- **B:** Change cm to m.
- **C:** The wire is perpendicular: maximum force.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 10 A PARALLEL to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0.05 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 10 A PARALLEL to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"0.05 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **B:** No force when I ∥ B.
- **C:** Parallel to B: sin 0° = 0.
- **D:** F = BIL sin θ, θ = 0°.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 5 A perpendicular to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"2.5 N"},{"key":"c","text":"25 N"},{"key":"d","text":"0.25 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 5 A perpendicular to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"2.5 N"},{"key":"c","text":"25 N"},{"key":"d","text":"0.25 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL = 0.5 × 5 × 0.1.
= 0.25 N.

Why not the others:
- **A:** The wire is perpendicular: maximum force.
- **B:** F = BIL: include L.
- **C:** Change cm to m.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 4 A PARALLEL to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 4 A PARALLEL to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"20 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** Parallel to B: sin 0° = 0.
- **C:** F = BIL sin θ, θ = 0°.
- **D:** No force when I ∥ B.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"5 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = BIL = 0.1 × 5 × 0.1.
= 0.05 N.

Why not the others:
- **A:** Change cm to m.
- **B:** The wire is perpendicular: maximum force.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 2 A PARALLEL to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"10 N"},{"key":"d","text":"0.05 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 2 A PARALLEL to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"10 N"},{"key":"d","text":"0.05 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **B:** Parallel to B: sin 0° = 0.
- **C:** No force when I ∥ B.
- **D:** F = BIL sin θ, θ = 0°.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 4 A PARALLEL to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"0.5 N"},{"key":"c","text":"100 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 4 A PARALLEL to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"1 N"},{"key":"b","text":"0.5 N"},{"key":"c","text":"100 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** Parallel to B: sin 0° = 0.
- **B:** F = BIL sin θ, θ = 0°.
- **C:** No force when I ∥ B.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 5 A PARALLEL to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 N"},{"key":"b","text":"50 N"},{"key":"c","text":"0.25 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 5 A PARALLEL to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.5 N"},{"key":"b","text":"50 N"},{"key":"c","text":"0.25 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** Parallel to B: sin 0° = 0.
- **B:** No force when I ∥ B.
- **C:** F = BIL sin θ, θ = 0°.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 4 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"0.08 N"},{"key":"c","text":"8 N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 4 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"0.08 N"},{"key":"c","text":"8 N"},{"key":"d","text":"0 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL = 0.1 × 4 × 0.2.
= 0.08 N.

Why not the others:
- **A:** F = BIL: include L.
- **C:** Change cm to m.
- **D:** The wire is perpendicular: maximum force.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 4 A perpendicular to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"40 N"},{"key":"d","text":"0.8 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 4 A perpendicular to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"40 N"},{"key":"d","text":"0.8 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL = 0.2 × 4 × 0.5.
= 0.4 N.

Why not the others:
- **A:** The wire is perpendicular: maximum force.
- **C:** Change cm to m.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 20 cm long carries 5 A PARALLEL to a 0.2 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 20 cm long carries 5 A PARALLEL to a 0.2 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"20 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** No force when I ∥ B.
- **C:** Parallel to B: sin 0° = 0.
- **D:** F = BIL sin θ, θ = 0°.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 10 A PARALLEL to a 0.5 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.25 N"},{"key":"b","text":"0 N"},{"key":"c","text":"2.5 N"},{"key":"d","text":"250 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 10 A PARALLEL to a 0.5 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"1.25 N"},{"key":"b","text":"0 N"},{"key":"c","text":"2.5 N"},{"key":"d","text":"250 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** F = BIL sin θ, θ = 0°.
- **C:** Parallel to B: sin 0° = 0.
- **D:** No force when I ∥ B.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 2 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 2 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"10 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL = 0.1 × 2 × 0.5.
= 0.1 N.

Why not the others:
- **A:** Change cm to m.
- **C:** The wire is perpendicular: maximum force.
- **D:** F = BIL: include L.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 10 cm long carries 2 A PARALLEL to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.01 N"},{"key":"d","text":"0.02 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 10 cm long carries 2 A PARALLEL to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"2 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.01 N"},{"key":"d","text":"0.02 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = BIL sin θ with θ = 0°.
F = 0.

Why not the others:
- **A:** No force when I ∥ B.
- **C:** F = BIL sin θ, θ = 0°.
- **D:** Parallel to B: sin 0° = 0.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire 50 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"25 N"}]$j$::jsonb, 'engine:PD.P2.8.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A wire 50 cm long carries 5 A perpendicular to a 0.1 T field. What force acts on it?$j$ and x.options = $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.5 N"},{"key":"d","text":"25 N"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL = 0.1 × 5 × 0.5.
= 0.25 N.

Why not the others:
- **B:** The wire is perpendicular: maximum force.
- **C:** F = BIL: include L.
- **D:** Change cm to m.

> Ampère force F = BIL sin θ; direction by the left-hand rule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: F ⊥ v.

Why not the others:
- **B:** False: Parallel: zero force.
- **C:** False: They are closed loops.
- **D:** False: Only on moving charges.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"Magnetic field lines start at N and end at S."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"Magnetic field lines start at N and end at S."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: F ⊥ v.

Why not the others:
- **A:** False: It only changes direction.
- **B:** False: They are closed loops.
- **D:** False: Parallel: zero force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Inside, S to N.

Why not the others:
- **A:** False: It only changes direction.
- **B:** False: Only on moving charges.
- **D:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Inside, S to N.

Why not the others:
- **A:** False: Only on moving charges.
- **C:** False: Parallel: zero force.
- **D:** False: It only changes direction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Oersted.

Why not the others:
- **A:** False: Parallel: zero force.
- **B:** False: Only on moving charges.
- **C:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Parallel: zero force.

Why not the others:
- **A:** True: No magnetic monopoles.
- **B:** True: Inside, S to N.
- **D:** True: Oersted.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: They are closed loops.

Why not the others:
- **A:** True: Oersted.
- **B:** True: Inside, S to N.
- **D:** True: F ⊥ v.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines start at N and end at S."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines start at N and end at S."},{"key":"b","text":"Outside a magnet, field lines go from N to S."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Inside, S to N.

Why not the others:
- **A:** False: They are closed loops.
- **C:** False: Only on moving charges.
- **D:** False: Parallel: zero force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Parallel: zero force.

Why not the others:
- **A:** True: No magnetic monopoles.
- **B:** True: F ⊥ v.
- **D:** True: Oersted.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No magnetic monopoles.

Why not the others:
- **A:** False: Only on moving charges.
- **C:** False: It only changes direction.
- **D:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Only on moving charges.

Why not the others:
- **A:** True: Oersted.
- **B:** True: No magnetic monopoles.
- **C:** True: Inside, S to N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No magnetic monopoles.

Why not the others:
- **B:** False: Parallel: zero force.
- **C:** False: It only changes direction.
- **D:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No magnetic monopoles.

Why not the others:
- **A:** False: Only on moving charges.
- **B:** False: It only changes direction.
- **C:** False: Parallel: zero force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It only changes direction.

Why not the others:
- **A:** True: F ⊥ v.
- **C:** True: Oersted.
- **D:** True: Inside, S to N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Oersted.

Why not the others:
- **B:** False: It only changes direction.
- **C:** False: Parallel: zero force.
- **D:** False: Only on moving charges.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current-carrying wire produces a magnetic field around it."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current-carrying wire produces a magnetic field around it."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"A magnetic field exerts a force on a stationary charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Only on moving charges.

Why not the others:
- **A:** True: No magnetic monopoles.
- **B:** True: Oersted.
- **C:** True: F ⊥ v.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Magnetic field lines start at N and end at S."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"Magnetic field lines start at N and end at S."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: F ⊥ v.

Why not the others:
- **A:** False: Only on moving charges.
- **B:** False: They are closed loops.
- **D:** False: It only changes direction.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It only changes direction.

Why not the others:
- **A:** True: No magnetic monopoles.
- **C:** True: Inside, S to N.
- **D:** True: Oersted.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"The Lorentz force changes a particle's speed."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It only changes direction.

Why not the others:
- **A:** True: F ⊥ v.
- **B:** True: No magnetic monopoles.
- **C:** True: Inside, S to N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"A current-carrying wire produces a magnetic field around it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only on moving charges.

Why not the others:
- **A:** True: Inside, S to N.
- **B:** True: F ⊥ v.
- **D:** True: Oersted.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force changes a particle's speed."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It only changes direction.

Why not the others:
- **B:** True: No magnetic monopoles.
- **C:** True: Oersted.
- **D:** True: F ⊥ v.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The Lorentz force does no work on a moving charge."},{"key":"b","text":"A magnetic field exerts a force on a stationary charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only on moving charges.

Why not the others:
- **A:** True: F ⊥ v.
- **C:** True: Inside, S to N.
- **D:** True: No magnetic monopoles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A current-carrying wire produces a magnetic field around it."},{"key":"b","text":"A current parallel to B feels the maximum force."},{"key":"c","text":"The Lorentz force changes a particle's speed."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Oersted.

Why not the others:
- **B:** False: Parallel: zero force.
- **C:** False: It only changes direction.
- **D:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A magnetic field exerts a force on a stationary charge."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"The Lorentz force does no work on a moving charge."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: F ⊥ v.

Why not the others:
- **A:** False: Only on moving charges.
- **B:** False: It only changes direction.
- **C:** False: Parallel: zero force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"Outside a magnet, field lines go from N to S."},{"key":"d","text":"Magnetic field lines are closed loops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Parallel: zero force.

Why not the others:
- **B:** True: F ⊥ v.
- **C:** True: Inside, S to N.
- **D:** True: No magnetic monopoles.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current-carrying wire produces a magnetic field around it."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines are closed loops."},{"key":"b","text":"A current-carrying wire produces a magnetic field around it."},{"key":"c","text":"Magnetic field lines start at N and end at S."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: They are closed loops.

Why not the others:
- **A:** True: No magnetic monopoles.
- **B:** True: Oersted.
- **D:** True: Inside, S to N.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"A current parallel to B feels the maximum force."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"A magnetic field exerts a force on a stationary charge."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No magnetic monopoles.

Why not the others:
- **A:** False: Parallel: zero force.
- **C:** False: Only on moving charges.
- **D:** False: They are closed loops.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"The Lorentz force does no work on a moving charge."},{"key":"c","text":"A current-carrying wire produces a magnetic field around it."},{"key":"d","text":"A current parallel to B feels the maximum force."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Parallel: zero force.

Why not the others:
- **A:** True: Inside, S to N.
- **B:** True: F ⊥ v.
- **C:** True: Oersted.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Magnetic field lines start at N and end at S."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is correct?$j$ and x.options = $j$[{"key":"a","text":"Magnetic field lines start at N and end at S."},{"key":"b","text":"The Lorentz force changes a particle's speed."},{"key":"c","text":"A current parallel to B feels the maximum force."},{"key":"d","text":"Outside a magnet, field lines go from N to S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Inside, S to N.

Why not the others:
- **A:** False: They are closed loops.
- **B:** False: It only changes direction.
- **C:** False: Parallel: zero force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about magnetic fields is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb, 'engine:PD.P2.7.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about magnetic fields is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Outside a magnet, field lines go from N to S."},{"key":"b","text":"Magnetic field lines are closed loops."},{"key":"c","text":"The Lorentz force does no work on a moving charge."},{"key":"d","text":"Magnetic field lines start at N and end at S."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: They are closed loops.

Why not the others:
- **A:** True: Inside, S to N.
- **B:** True: No magnetic monopoles.
- **C:** True: F ⊥ v.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.4 m long moves at 5 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.5 V"},{"key":"b","text":"1 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.04 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.4 m long moves at 5 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"2.5 V"},{"key":"b","text":"1 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.04 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = BLv = 0.5 × 0.4 × 5.
= 1 V.

Why not the others:
- **A:** E = BLv: include L.
- **C:** A common slip value — recheck each step.
- **D:** Multiply by v.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.4 m long moves at 10 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"$8\\times10^{-3}$ V"},{"key":"c","text":"4 V"},{"key":"d","text":"0.8 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.4 m long moves at 10 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"2 V"},{"key":"b","text":"$8\\times10^{-3}$ V"},{"key":"c","text":"4 V"},{"key":"d","text":"0.8 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = BLv = 0.2 × 0.4 × 10.
= 0.8 V.

Why not the others:
- **A:** E = BLv: include L.
- **B:** Multiply by v.
- **C:** E = BLv.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.2 m long moves at 2 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.4 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.1 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.2 m long moves at 2 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"0.4 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.1 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = BLv = 1 × 0.2 × 2.
= 0.4 V.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** E = BLv: include L.
- **D:** Multiply by v.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.2 m long moves at 5 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$8\\times10^{-3}$ V"},{"key":"b","text":"0.2 V"},{"key":"c","text":"1 V"},{"key":"d","text":"0.5 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.2 m long moves at 5 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"$8\\times10^{-3}$ V"},{"key":"b","text":"0.2 V"},{"key":"c","text":"1 V"},{"key":"d","text":"0.5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = BLv = 0.2 × 0.2 × 5.
= 0.2 V.

Why not the others:
- **A:** Multiply by v.
- **C:** E = BLv: include L.
- **D:** E = BLv.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.2 m long moves at 4 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"1.6 V"},{"key":"d","text":"0.05 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.2 m long moves at 4 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"4 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"1.6 V"},{"key":"d","text":"0.05 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = BLv = 1 × 0.2 × 4.
= 0.8 V.

Why not the others:
- **A:** E = BLv: include L.
- **C:** E = BLv.
- **D:** Multiply by v.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.5 m long moves at 5 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.25 V"},{"key":"b","text":"$\\frac{25}{8}$ V"},{"key":"c","text":"0.05 V"},{"key":"d","text":"2.5 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.5 m long moves at 5 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"1.25 V"},{"key":"b","text":"$\\frac{25}{8}$ V"},{"key":"c","text":"0.05 V"},{"key":"d","text":"2.5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = BLv = 0.5 × 0.5 × 5.
= 1.25 V.

Why not the others:
- **B:** E = BLv.
- **C:** Multiply by v.
- **D:** E = BLv: include L.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.4 m long moves at 2 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.6 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.4 m long moves at 2 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"1.6 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = BLv = 1 × 0.4 × 2.
= 0.8 V.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Multiply by v.
- **D:** E = BLv: include L.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.2 m long moves at 10 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"4 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.02 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.2 m long moves at 10 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"10 V"},{"key":"b","text":"4 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.02 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = BLv = 1 × 0.2 × 10.
= 2 V.

Why not the others:
- **A:** E = BLv: include L.
- **B:** A common slip value — recheck each step.
- **D:** Multiply by v.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.5 m long moves at 10 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.01 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.5 m long moves at 10 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"5 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.01 V"},{"key":"d","text":"2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = BLv = 0.2 × 0.5 × 10.
= 1 V.

Why not the others:
- **A:** E = BLv.
- **C:** Multiply by v.
- **D:** E = BLv: include L.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.5 m long moves at 4 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.5 m long moves at 4 m/s perpendicular to a 0.5 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"2 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = BLv = 0.5 × 0.5 × 4.
= 1 V.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** E = BLv: include L.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.4 m long moves at 4 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.64 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"0.02 V"},{"key":"d","text":"0.32 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.4 m long moves at 4 m/s perpendicular to a 0.2 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"0.64 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"0.02 V"},{"key":"d","text":"0.32 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = BLv = 0.2 × 0.4 × 4.
= 0.32 V.

Why not the others:
- **A:** E = BLv.
- **B:** E = BLv: include L.
- **C:** Multiply by v.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod 0.5 m long moves at 10 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.05 V"},{"key":"b","text":"25 V"},{"key":"c","text":"10 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:PD.P2.10.t011', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A rod 0.5 m long moves at 10 m/s perpendicular to a 1 T field. What EMF is induced across it?$j$ and x.options = $j$[{"key":"a","text":"0.05 V"},{"key":"b","text":"25 V"},{"key":"c","text":"10 V"},{"key":"d","text":"5 V"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = BLv = 1 × 0.5 × 10.
= 5 V.

Why not the others:
- **A:** Multiply by v.
- **B:** E = BLv.
- **C:** E = BLv: include L.

> Moving conductor: E = BLv.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 127 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"927 °C"},{"key":"b","text":"946 °C"},{"key":"c","text":"381 °C"},{"key":"d","text":"1200 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 127 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$ and x.options = $j$[{"key":"a","text":"927 °C"},{"key":"b","text":"946 °C"},{"key":"c","text":"381 °C"},{"key":"d","text":"1200 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 3 × 400 = 1200 K.
t₂ = 1200 − 273 = 927 °C.

Why not the others:
- **B:** T₂ = 3 × 400 K.
- **C:** Use kelvin: T = t + 273.
- **D:** That is in K; convert back to °C.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 227 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"773 °C"},{"key":"b","text":"1000 °C"},{"key":"c","text":"727 °C"},{"key":"d","text":"454 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 227 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$ and x.options = $j$[{"key":"a","text":"773 °C"},{"key":"b","text":"1000 °C"},{"key":"c","text":"727 °C"},{"key":"d","text":"454 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 2 × 500 = 1000 K.
t₂ = 1000 − 273 = 727 °C.

Why not the others:
- **A:** T₂ = 2 × 500 K.
- **B:** That is in K; convert back to °C.
- **D:** Use kelvin: T = t + 273.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 27 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"600 °C"},{"key":"b","text":"327 °C"},{"key":"c","text":"573 °C"},{"key":"d","text":"54 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 27 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$ and x.options = $j$[{"key":"a","text":"600 °C"},{"key":"b","text":"327 °C"},{"key":"c","text":"573 °C"},{"key":"d","text":"54 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 2 × 300 = 600 K.
t₂ = 600 − 273 = 327 °C.

Why not the others:
- **A:** That is in K; convert back to °C.
- **C:** T₂ = 2 × 300 K.
- **D:** Use kelvin: T = t + 273.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 27 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"627 °C"},{"key":"b","text":"900 °C"},{"key":"c","text":"846 °C"},{"key":"d","text":"81 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 27 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$ and x.options = $j$[{"key":"a","text":"627 °C"},{"key":"b","text":"900 °C"},{"key":"c","text":"846 °C"},{"key":"d","text":"81 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 3 × 300 = 900 K.
t₂ = 900 − 273 = 627 °C.

Why not the others:
- **B:** That is in K; convert back to °C.
- **C:** T₂ = 3 × 300 K.
- **D:** Use kelvin: T = t + 273.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 227 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1046 °C"},{"key":"b","text":"1227 °C"},{"key":"c","text":"681 °C"},{"key":"d","text":"1500 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 227 °C. To what temperature (°C) must it be heated to make the pressure 3 times as large?$j$ and x.options = $j$[{"key":"a","text":"1046 °C"},{"key":"b","text":"1227 °C"},{"key":"c","text":"681 °C"},{"key":"d","text":"1500 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 3 × 500 = 1500 K.
t₂ = 1500 − 273 = 1227 °C.

Why not the others:
- **A:** T₂ = 3 × 500 K.
- **C:** Use kelvin: T = t + 273.
- **D:** That is in K; convert back to °C.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas is at 127 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"527 °C"},{"key":"b","text":"673 °C"},{"key":"c","text":"800 °C"},{"key":"d","text":"254 °C"}]$j$::jsonb, 'engine:PD.P3.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas is at 127 °C. To what temperature (°C) must it be heated to make the pressure 2 times as large?$j$ and x.options = $j$[{"key":"a","text":"527 °C"},{"key":"b","text":"673 °C"},{"key":"c","text":"800 °C"},{"key":"d","text":"254 °C"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P ∝ T (kelvin): T₂ = 2 × 400 = 800 K.
t₂ = 800 − 273 = 527 °C.

Why not the others:
- **B:** T₂ = 2 × 400 K.
- **C:** That is in K; convert back to °C.
- **D:** Use kelvin: T = t + 273.

> Gas laws use kelvin.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 30°. The refractive index of the glass is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$\\dfrac{\\sqrt{3}}{3}$"},{"key":"d","text":"$\\dfrac{60}{30}$"}]$j$::jsonb, 'engine:PD.P4.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 30°. The refractive index of the glass is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"b","text":"$\\sqrt{3}$"},{"key":"c","text":"$\\dfrac{\\sqrt{3}}{3}$"},{"key":"d","text":"$\\dfrac{60}{30}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = sin 60° / sin 30°.
= $\sqrt{3}$.

Why not the others:
- **A:** Divide two sines: n = sin i / sin r.
- **C:** Air → glass: n = sin i / sin r > 1.
- **D:** Use sines, not angles: n = sin i / sin r.

> Snell: n = sin i / sin r (from air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 90° and angle of refraction 45°. The refractive index of the glass is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\sqrt{2}$"},{"key":"d","text":"$\\dfrac{90}{45}$"}]$j$::jsonb, 'engine:PD.P4.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light goes from air into glass with angle of incidence 90° and angle of refraction 45°. The refractive index of the glass is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{2}}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\sqrt{2}$"},{"key":"d","text":"$\\dfrac{90}{45}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = sin 90° / sin 45°.
= $\sqrt{2}$.

Why not the others:
- **A:** Air → glass: n = sin i / sin r > 1.
- **B:** Divide two sines: n = sin i / sin r.
- **D:** Use sines, not angles: n = sin i / sin r.

> Snell: n = sin i / sin r (from air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 45° and angle of refraction 30°. The refractive index of the glass is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"$\\dfrac{45}{30}$"},{"key":"d","text":"$\\dfrac{\\sqrt{2}}{2}$"}]$j$::jsonb, 'engine:PD.P4.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light goes from air into glass with angle of incidence 45° and angle of refraction 30°. The refractive index of the glass is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"$\\dfrac{45}{30}$"},{"key":"d","text":"$\\dfrac{\\sqrt{2}}{2}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = sin 45° / sin 30°.
= $\sqrt{2}$.

Why not the others:
- **A:** Divide two sines: n = sin i / sin r.
- **C:** Use sines, not angles: n = sin i / sin r.
- **D:** Air → glass: n = sin i / sin r > 1.

> Snell: n = sin i / sin r (from air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 45°. The refractive index of the glass is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{\\sqrt{6}}{2}$"},{"key":"b","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}}{3}$"},{"key":"d","text":"$\\dfrac{60}{45}$"}]$j$::jsonb, 'engine:PD.P4.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 45°. The refractive index of the glass is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{\\sqrt{6}}{2}$"},{"key":"b","text":"$\\dfrac{\\sqrt{3}}{2}$"},{"key":"c","text":"$\\dfrac{\\sqrt{6}}{3}$"},{"key":"d","text":"$\\dfrac{60}{45}$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = sin 60° / sin 45°.
= $\dfrac{\sqrt{6}}{2}$.

Why not the others:
- **B:** Divide two sines: n = sin i / sin r.
- **C:** Air → glass: n = sin i / sin r > 1.
- **D:** Use sines, not angles: n = sin i / sin r.

> Snell: n = sin i / sin r (from air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 90° and angle of refraction 30°. The refractive index of the glass is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\dfrac{90}{30}$"},{"key":"d","text":"$2$"}]$j$::jsonb, 'engine:PD.P4.2.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Light goes from air into glass with angle of incidence 90° and angle of refraction 30°. The refractive index of the glass is:$j$ and x.options = $j$[{"key":"a","text":"$\\dfrac{1}{2}$"},{"key":"b","text":"$1$"},{"key":"c","text":"$\\dfrac{90}{30}$"},{"key":"d","text":"$2$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = sin 90° / sin 30°.
= $2$.

Why not the others:
- **A:** Air → glass: n = sin i / sin r > 1.
- **B:** Divide two sines: n = sin i / sin r.
- **C:** Use sines, not angles: n = sin i / sin r.

> Snell: n = sin i / sin r (from air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"Optical fibres work by total internal reflection."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"Optical fibres work by total internal reflection."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Violet bends most.

Why not the others:
- **B:** True: Different colours refract differently.
- **C:** True: v = c/n.
- **D:** True: Core denser than cladding.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Core denser than cladding.

Why not the others:
- **B:** False: It slows down.
- **C:** False: Needs dense → less dense.
- **D:** False: Violet bends most.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Law of reflection.

Why not the others:
- **B:** False: It cannot be formed on a screen.
- **C:** False: Violet bends most.
- **D:** False: Needs dense → less dense.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Light speeds up when it enters glass."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Light speeds up when it enters glass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Different colours refract differently.

Why not the others:
- **A:** False: It cannot be formed on a screen.
- **C:** False: Needs dense → less dense.
- **D:** False: It slows down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It slows down.

Why not the others:
- **A:** True: Core denser than cladding.
- **B:** True: v = c/n.
- **D:** True: Different colours refract differently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Image behind the mirror.

Why not the others:
- **B:** False: It slows down.
- **C:** False: Violet bends most.
- **D:** False: Needs dense → less dense.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Image behind the mirror.

Why not the others:
- **A:** False: It cannot be formed on a screen.
- **C:** False: It slows down.
- **D:** False: Violet bends most.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Law of reflection.

Why not the others:
- **A:** False: It slows down.
- **B:** False: It cannot be formed on a screen.
- **D:** False: Needs dense → less dense.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"Total internal reflection happens when light goes from air into water."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"Total internal reflection happens when light goes from air into water."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Image behind the mirror.

Why not the others:
- **A:** False: It cannot be formed on a screen.
- **B:** False: Needs dense → less dense.
- **C:** False: It slows down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Different colours refract differently.

Why not the others:
- **A:** False: Needs dense → less dense.
- **B:** False: Violet bends most.
- **C:** False: It slows down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Core denser than cladding.

Why not the others:
- **B:** False: Violet bends most.
- **C:** False: It cannot be formed on a screen.
- **D:** False: Needs dense → less dense.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It slows down.

Why not the others:
- **A:** True: Law of reflection.
- **B:** True: Core denser than cladding.
- **D:** True: Different colours refract differently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs dense → less dense.

Why not the others:
- **A:** True: v = c/n.
- **B:** True: Different colours refract differently.
- **D:** True: Image behind the mirror.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Light speeds up when it enters glass."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"Light speeds up when it enters glass."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: v = c/n.

Why not the others:
- **B:** False: It cannot be formed on a screen.
- **C:** False: Violet bends most.
- **D:** False: It slows down.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Core denser than cladding.

Why not the others:
- **A:** False: Needs dense → less dense.
- **C:** False: It slows down.
- **D:** False: It cannot be formed on a screen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Optical fibres work by total internal reflection."},{"key":"b","text":"A rainbow is caused by dispersion."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It cannot be formed on a screen.

Why not the others:
- **A:** True: Core denser than cladding.
- **B:** True: Different colours refract differently.
- **D:** True: Image behind the mirror.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror image is real."},{"key":"b","text":"Red light bends more than violet in a prism."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Different colours refract differently.

Why not the others:
- **A:** False: It cannot be formed on a screen.
- **B:** False: Violet bends most.
- **C:** False: Needs dense → less dense.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Violet bends most.

Why not the others:
- **B:** True: Core denser than cladding.
- **C:** True: v = c/n.
- **D:** True: Image behind the mirror.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"A rainbow is caused by dispersion."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"A rainbow is caused by dispersion."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It cannot be formed on a screen.

Why not the others:
- **A:** True: Image behind the mirror.
- **C:** True: Different colours refract differently.
- **D:** True: v = c/n.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"Red light bends more than violet in a prism."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Image behind the mirror.

Why not the others:
- **B:** False: It cannot be formed on a screen.
- **C:** False: Needs dense → less dense.
- **D:** False: Violet bends most.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"The angle of reflection equals the angle of incidence."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"The angle of reflection equals the angle of incidence."},{"key":"c","text":"Red light bends more than violet in a prism."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Law of reflection.

Why not the others:
- **A:** False: It slows down.
- **C:** False: Violet bends most.
- **D:** False: It cannot be formed on a screen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"d","text":"The angle of reflection equals the angle of incidence."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Light speeds up when it enters glass."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"d","text":"The angle of reflection equals the angle of incidence."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It slows down.

Why not the others:
- **B:** True: v = c/n.
- **C:** True: Image behind the mirror.
- **D:** True: Law of reflection.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"Total internal reflection happens when light goes from air into water."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Red light bends more than violet in a prism."},{"key":"b","text":"Total internal reflection happens when light goes from air into water."},{"key":"c","text":"A plane mirror image is real."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: v = c/n.

Why not the others:
- **A:** False: Violet bends most.
- **B:** False: Needs dense → less dense.
- **C:** False: It cannot be formed on a screen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is correct?$j$ and x.options = $j$[{"key":"a","text":"Light slows down when it enters glass from air."},{"key":"b","text":"Light speeds up when it enters glass."},{"key":"c","text":"Total internal reflection happens when light goes from air into water."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: v = c/n.

Why not the others:
- **B:** False: It slows down.
- **C:** False: Needs dense → less dense.
- **D:** False: It cannot be formed on a screen.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"Optical fibres work by total internal reflection."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The angle of reflection equals the angle of incidence."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"Optical fibres work by total internal reflection."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It cannot be formed on a screen.

Why not the others:
- **A:** True: Law of reflection.
- **C:** True: v = c/n.
- **D:** True: Core denser than cladding.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Total internal reflection happens when light goes from air into water."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light slows down when it enters glass from air."},{"key":"d","text":"A plane mirror forms a virtual image the same size as the object."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Needs dense → less dense.

Why not the others:
- **B:** True: Core denser than cladding.
- **C:** True: v = c/n.
- **D:** True: Image behind the mirror.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A rainbow is caused by dispersion."},{"key":"b","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A rainbow is caused by dispersion."},{"key":"b","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"Total internal reflection happens when light goes from air into water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Needs dense → less dense.

Why not the others:
- **A:** True: Different colours refract differently.
- **B:** True: Image behind the mirror.
- **C:** True: Law of reflection.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"A plane mirror image is real."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"A rainbow is caused by dispersion."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It cannot be formed on a screen.

Why not the others:
- **A:** True: Image behind the mirror.
- **C:** True: Law of reflection.
- **D:** True: Different colours refract differently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Optical fibres work by total internal reflection."},{"key":"c","text":"Light speeds up when it enters glass."},{"key":"d","text":"Light slows down when it enters glass from air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It slows down.

Why not the others:
- **A:** True: Image behind the mirror.
- **B:** True: Core denser than cladding.
- **D:** True: v = c/n.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about light is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb, 'engine:PD.P4.1.p010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about light is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A plane mirror forms a virtual image the same size as the object."},{"key":"b","text":"Light slows down when it enters glass from air."},{"key":"c","text":"The angle of reflection equals the angle of incidence."},{"key":"d","text":"A plane mirror image is real."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It cannot be formed on a screen.

Why not the others:
- **A:** True: Image behind the mirror.
- **B:** True: v = c/n.
- **C:** True: Law of reflection.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 128 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 g"},{"key":"b","text":"16 g"},{"key":"c","text":"32 g"},{"key":"d","text":"112 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 128 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$ and x.options = $j$[{"key":"a","text":"8 g"},{"key":"b","text":"16 g"},{"key":"c","text":"32 g"},{"key":"d","text":"112 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$15/5 = 3 half-lives.
m = 128 ÷ 8 = 16 g.

Why not the others:
- **A:** 15 days = 3 half-lives.
- **C:** 15 days is 3 half-lives: halve 3 times.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 64 g of the isotope; its half-life is 8 days. How much is left after 16 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"48 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 64 g of the isotope; its half-life is 8 days. How much is left after 16 days?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"48 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$16/8 = 2 half-lives.
m = 64 ÷ 4 = 16 g.

Why not the others:
- **A:** 16 days is 2 half-lives: halve 2 times.
- **C:** 16 days = 2 half-lives.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 128 g of the isotope; its half-life is 8 days. How much is left after 24 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"112 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 128 g of the isotope; its half-life is 8 days. How much is left after 24 days?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"8 g"},{"key":"d","text":"112 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$24/8 = 3 half-lives.
m = 128 ÷ 8 = 16 g.

Why not the others:
- **A:** 24 days is 3 half-lives: halve 3 times.
- **C:** 24 days = 3 half-lives.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 128 g of the isotope; its half-life is 5 days. How much is left after 10 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"96 g"},{"key":"d","text":"64 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 128 g of the isotope; its half-life is 5 days. How much is left after 10 days?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"16 g"},{"key":"c","text":"96 g"},{"key":"d","text":"64 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$10/5 = 2 half-lives.
m = 128 ÷ 4 = 32 g.

Why not the others:
- **B:** 10 days = 2 half-lives.
- **C:** That is the amount DECAYED.
- **D:** 10 days is 2 half-lives: halve 2 times.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 256 g of the isotope; its half-life is 5 days. How much is left after 10 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"64 g"},{"key":"c","text":"192 g"},{"key":"d","text":"128 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 256 g of the isotope; its half-life is 5 days. How much is left after 10 days?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"64 g"},{"key":"c","text":"192 g"},{"key":"d","text":"128 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$10/5 = 2 half-lives.
m = 256 ÷ 4 = 64 g.

Why not the others:
- **A:** 10 days = 2 half-lives.
- **C:** That is the amount DECAYED.
- **D:** 10 days is 2 half-lives: halve 2 times.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 256 g of the isotope; its half-life is 8 days. How much is left after 32 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"240 g"},{"key":"c","text":"32 g"},{"key":"d","text":"8 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 256 g of the isotope; its half-life is 8 days. How much is left after 32 days?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"240 g"},{"key":"c","text":"32 g"},{"key":"d","text":"8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$32/8 = 4 half-lives.
m = 256 ÷ 16 = 16 g.

Why not the others:
- **B:** That is the amount DECAYED.
- **C:** 32 days is 4 half-lives: halve 4 times.
- **D:** 32 days = 4 half-lives.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 128 g of the isotope; its half-life is 2 days. How much is left after 6 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 g"},{"key":"b","text":"8 g"},{"key":"c","text":"32 g"},{"key":"d","text":"112 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 128 g of the isotope; its half-life is 2 days. How much is left after 6 days?$j$ and x.options = $j$[{"key":"a","text":"16 g"},{"key":"b","text":"8 g"},{"key":"c","text":"32 g"},{"key":"d","text":"112 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$6/2 = 3 half-lives.
m = 128 ÷ 8 = 16 g.

Why not the others:
- **B:** 6 days = 3 half-lives.
- **C:** 6 days is 3 half-lives: halve 3 times.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 256 g of the isotope; its half-life is 2 days. How much is left after 8 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"32 g"},{"key":"b","text":"240 g"},{"key":"c","text":"16 g"},{"key":"d","text":"8 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 256 g of the isotope; its half-life is 2 days. How much is left after 8 days?$j$ and x.options = $j$[{"key":"a","text":"32 g"},{"key":"b","text":"240 g"},{"key":"c","text":"16 g"},{"key":"d","text":"8 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$8/2 = 4 half-lives.
m = 256 ÷ 16 = 16 g.

Why not the others:
- **A:** 8 days is 4 half-lives: halve 4 times.
- **B:** That is the amount DECAYED.
- **D:** 8 days = 4 half-lives.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 256 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"64 g"},{"key":"b","text":"32 g"},{"key":"c","text":"224 g"},{"key":"d","text":"16 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 256 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$ and x.options = $j$[{"key":"a","text":"64 g"},{"key":"b","text":"32 g"},{"key":"c","text":"224 g"},{"key":"d","text":"16 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$15/5 = 3 half-lives.
m = 256 ÷ 8 = 32 g.

Why not the others:
- **A:** 15 days is 3 half-lives: halve 3 times.
- **C:** That is the amount DECAYED.
- **D:** 15 days = 3 half-lives.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 1024 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"256 g"},{"key":"b","text":"128 g"},{"key":"c","text":"896 g"},{"key":"d","text":"64 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 1024 g of the isotope; its half-life is 5 days. How much is left after 15 days?$j$ and x.options = $j$[{"key":"a","text":"256 g"},{"key":"b","text":"128 g"},{"key":"c","text":"896 g"},{"key":"d","text":"64 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$15/5 = 3 half-lives.
m = 1024 ÷ 8 = 128 g.

Why not the others:
- **A:** 15 days is 3 half-lives: halve 3 times.
- **C:** That is the amount DECAYED.
- **D:** 15 days = 3 half-lives.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 64 g of the isotope; its half-life is 10 days. How much is left after 20 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 g"},{"key":"b","text":"32 g"},{"key":"c","text":"16 g"},{"key":"d","text":"48 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 64 g of the isotope; its half-life is 10 days. How much is left after 20 days?$j$ and x.options = $j$[{"key":"a","text":"8 g"},{"key":"b","text":"32 g"},{"key":"c","text":"16 g"},{"key":"d","text":"48 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$20/10 = 2 half-lives.
m = 64 ÷ 4 = 16 g.

Why not the others:
- **A:** 20 days = 2 half-lives.
- **B:** 20 days is 2 half-lives: halve 2 times.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has 256 g of the isotope; its half-life is 8 days. How much is left after 16 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"128 g"},{"key":"b","text":"32 g"},{"key":"c","text":"64 g"},{"key":"d","text":"192 g"}]$j$::jsonb, 'engine:PD.P5.3.t010', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A radioactive sample has 256 g of the isotope; its half-life is 8 days. How much is left after 16 days?$j$ and x.options = $j$[{"key":"a","text":"128 g"},{"key":"b","text":"32 g"},{"key":"c","text":"64 g"},{"key":"d","text":"192 g"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$16/8 = 2 half-lives.
m = 256 ÷ 4 = 64 g.

Why not the others:
- **A:** 16 days is 2 half-lives: halve 2 times.
- **B:** 16 days = 2 half-lives.
- **D:** That is the amount DECAYED.

> m = m₀(½)^(t/T).$j$ from q;
