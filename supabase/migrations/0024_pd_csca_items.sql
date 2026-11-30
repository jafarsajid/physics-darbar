-- Engine items written for Physics Darbar (CSCA topics csca-prep did not cover) + bank snapshots of them for quizzes.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.t001', pg_temp.tid('csca_phy', 2, 1), 'template', 1, $j${"kind":"template","id":"PD.P2.1.t001","topic":"P2.1","level":1,"vars":{"a":{"set":[2,3,4]},"b":{"set":[1,2,3,4]},"F":{"set":[8,12,16,24,36,48]}},"derived":{"ans":"F*a/b^2"},"constraints":["a != b"],"variants":[{"stems":["Two point charges repel with a force of {F} N. One charge is made {a} times larger and the distance between them is made {b} times larger. What is the new force?","The force between two point charges is {F} N. If one charge is multiplied by {a} and the separation by {b}, the force becomes:"],"answer":"ans","unit":"N","format":"auto","distractors":[{"expr":"F*a/b","why":"The distance is squared in Coulomb's law: F ∝ 1/r²."},{"expr":"F*a*b^2","why":"A larger distance makes the force SMALLER: divide by b²."},{"expr":"F*a^2/b^2","why":"Only ONE charge changed, so the force changes by a, not a²."}],"solution":["F = kq₁q₂/r².","One charge × {a} → F × {a}; distance × {b} → F ÷ {b}² = F ÷ {=b^2}.","New force = {F} × {a} ÷ {=b^2} = {ans} N."]}],"concept":["Coulomb's law: force ∝ product of the charges, ∝ 1/(distance)²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two point charges repel with a force of 36 N. One charge is made 3 times larger and the distance between them is made 1 times larger. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"108 N"},{"key":"b","text":"216 N"},{"key":"c","text":"54 N"},{"key":"d","text":"324 N"}]$j$::jsonb, 'engine:PD.P2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two point charges repel with a force of 36 N. One charge is made 3 times larger and the distance between them is made 1 times larger. What is the new force?$j$ and x.source_note = 'engine:PD.P2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r².
One charge × 3 → F × 3; distance × 1 → F ÷ 1² = F ÷ 1.
New force = 36 × 3 ÷ 1 = 108 N.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Only ONE charge changed, so the force changes by a, not a².

> Coulomb's law: force ∝ product of the charges, ∝ 1/(distance)².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The force between two point charges is 8 N. If one charge is multiplied by 2 and the separation by 4, the force becomes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"256 N"},{"key":"b","text":"4 N"},{"key":"c","text":"1 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:PD.P2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$The force between two point charges is 8 N. If one charge is multiplied by 2 and the separation by 4, the force becomes:$j$ and x.source_note = 'engine:PD.P2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = kq₁q₂/r².
One charge × 2 → F × 2; distance × 4 → F ÷ 4² = F ÷ 16.
New force = 8 × 2 ÷ 16 = 1 N.

Why not the others:
- **A:** A larger distance makes the force SMALLER: divide by b².
- **B:** The distance is squared in Coulomb's law: F ∝ 1/r².
- **D:** Only ONE charge changed, so the force changes by a, not a².

> Coulomb's law: force ∝ product of the charges, ∝ 1/(distance)².$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.t002', pg_temp.tid('csca_phy', 2, 1), 'template', 2, $j${"kind":"template","id":"PD.P2.1.t002","topic":"P2.1","level":2,"vars":{"q1":{"set":[1,2,3,4,5,6]},"q2":{"set":[1,2,3,4,5,6]},"r":{"set":[0.1,0.2,0.3,0.5,1,2,3]}},"derived":{"F":"k*q1*q2*1e-12/r^2"},"constraints":["nice(F, 'sci')"],"variants":[{"stems":["Two point charges of {q1} μC and {q2} μC are {r} m apart in vacuum. What is the size of the force between them? ($k = 9.0\\times10^{9}$ N·m²/C²)"],"answer":"F","unit":"N","format":"sci","distractors":[{"expr":"k*q1*q2*1e-12/r","why":"Divide by r², not r."},{"expr":"k*q1*q2*1e-6/r^2","why":"Both charges are in μC: that is 10⁻⁶ × 10⁻⁶ = 10⁻¹²."},{"expr":"k*q1*q2/r^2","why":"μC must be changed to C (× 10⁻⁶ each)."}],"solution":["F = kq₁q₂/r².","q₁q₂ = {q1}×10⁻⁶ × {q2}×10⁻⁶ = {=q1*q2}×10⁻¹² C².","F = 9×10⁹ × {=q1*q2}×10⁻¹² / {r}² = {F} N."]}],"concept":["Change μC to coulombs before using k = 9×10⁹."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two point charges of 3 μC and 2 μC are 1 m apart in vacuum. What is the size of the force between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$5.4\\times10^{10}$ N"},{"key":"b","text":"$5.4\\times10^{-2}$ N"},{"key":"c","text":"$2.7\\times10^{-2}$ N"},{"key":"d","text":"$5.4\\times10^{4}$ N"}]$j$::jsonb, 'engine:PD.P2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two point charges of 3 μC and 2 μC are 1 m apart in vacuum. What is the size of the force between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$ and x.source_note = 'engine:PD.P2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = kq₁q₂/r².
q₁q₂ = 3×10⁻⁶ × 2×10⁻⁶ = 6×10⁻¹² C².
F = 9×10⁹ × 6×10⁻¹² / 1² = $5.4\times10^{-2}$ N.

Why not the others:
- **A:** μC must be changed to C (× 10⁻⁶ each).
- **C:** A common slip value — recheck each step.
- **D:** Both charges are in μC: that is 10⁻⁶ × 10⁻⁶ = 10⁻¹².

> Change μC to coulombs before using k = 9×10⁹.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two point charges of 3 μC and 3 μC are 0.1 m apart in vacuum. What is the size of the force between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$8.1\\times10^{6}$ N"},{"key":"b","text":"$8.1\\times10^{-1}$ N"},{"key":"c","text":"$8.1\\times10^{12}$ N"},{"key":"d","text":"8.1 N"}]$j$::jsonb, 'engine:PD.P2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two point charges of 3 μC and 3 μC are 0.1 m apart in vacuum. What is the size of the force between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$ and x.source_note = 'engine:PD.P2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r².
q₁q₂ = 3×10⁻⁶ × 3×10⁻⁶ = 9×10⁻¹² C².
F = 9×10⁹ × 9×10⁻¹² / 0.1² = 8.1 N.

Why not the others:
- **A:** Both charges are in μC: that is 10⁻⁶ × 10⁻⁶ = 10⁻¹².
- **B:** Divide by r², not r.
- **C:** μC must be changed to C (× 10⁻⁶ each).

> Change μC to coulombs before using k = 9×10⁹.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.t003', pg_temp.tid('csca_phy', 2, 1), 'template', 2, $j${"kind":"template","id":"PD.P2.1.t003","topic":"P2.1","level":2,"vars":{"qa":{"int":[-8,12]},"qb":{"int":[-8,12]}},"derived":{"s":"(qa+qb)/2"},"constraints":["qa != qb","qa != 0","qb != 0","isInt(s)","s != 0"],"variants":[{"stems":["Two identical small metal spheres carry charges of {qa} μC and {qb} μC. They are touched together and then separated. What is the charge on each sphere now?"],"answer":"s","unit":"μC","format":"int","distractors":[{"expr":"qa+qb","why":"The total is SHARED equally between two identical spheres: divide by 2."},{"expr":"(abs(qa)+abs(qb))/2","why":"Add the charges WITH their signs: + and − cancel."},{"expr":"(qa-qb)/2","why":"Charge is conserved: add the two charges, then halve."}],"solution":["Total charge is conserved: {qa} + ({qb}) = {=qa+qb} μC.","Identical spheres share it equally: {=qa+qb} ÷ 2 = {s} μC each."]}],"concept":["Identical conductors in contact end with equal charges: (q₁ + q₂)/2 each."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges of −1 μC and −3 μC. They are touched together and then separated. What is the charge on each sphere now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−2 μC"},{"key":"b","text":"−4 μC"},{"key":"c","text":"2 μC"},{"key":"d","text":"1 μC"}]$j$::jsonb, 'engine:PD.P2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two identical small metal spheres carry charges of −1 μC and −3 μC. They are touched together and then separated. What is the charge on each sphere now?$j$ and x.source_note = 'engine:PD.P2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Total charge is conserved: −1 + (−3) = −4 μC.
Identical spheres share it equally: −4 ÷ 2 = −2 μC each.

Why not the others:
- **B:** The total is SHARED equally between two identical spheres: divide by 2.
- **C:** Add the charges WITH their signs: + and − cancel.
- **D:** Charge is conserved: add the two charges, then halve.

> Identical conductors in contact end with equal charges: (q₁ + q₂)/2 each.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two identical small metal spheres carry charges of 9 μC and −1 μC. They are touched together and then separated. What is the charge on each sphere now?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 μC"},{"key":"b","text":"2 μC"},{"key":"c","text":"8 μC"},{"key":"d","text":"5 μC"}]$j$::jsonb, 'engine:PD.P2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two identical small metal spheres carry charges of 9 μC and −1 μC. They are touched together and then separated. What is the charge on each sphere now?$j$ and x.source_note = 'engine:PD.P2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Total charge is conserved: 9 + (−1) = 8 μC.
Identical spheres share it equally: 8 ÷ 2 = 4 μC each.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** The total is SHARED equally between two identical spheres: divide by 2.
- **D:** Add the charges WITH their signs: + and − cancel.

> Identical conductors in contact end with equal charges: (q₁ + q₂)/2 each.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.t004', pg_temp.tid('csca_phy', 2, 1), 'template', 3, $j${"kind":"template","id":"PD.P2.1.t004","topic":"P2.1","level":3,"vars":{"n":{"set":[2,3,4]},"F":{"set":[9,12,18,36]}},"derived":{"ans":"F/n^2"},"variants":[{"stems":["Two point charges exert a force F = {F} N on each other. Both charges are kept the same and the distance is made {n} times larger. What is the new force?"],"answer":"ans","unit":"N","format":"auto","distractors":[{"expr":"F/n","why":"Coulomb's law has r²: the force falls by n², not n."},{"expr":"F*n^2","why":"Farther apart means weaker, not stronger."},{"expr":"F","why":"The distance changed, so the force must change."}],"solution":["F ∝ 1/r².","r × {n} → F ÷ {=n^2}.","{F} ÷ {=n^2} = {ans} N."]},{"stems":["The force between two point charges is {F} N. The distance between them is made 1/{n} of its value. What is the new force?"],"answer":"F*n^2","unit":"N","format":"auto","distractors":[{"expr":"F*n","why":"F ∝ 1/r²: making r {n} times smaller makes F {=n^2} times bigger."},{"expr":"F/n^2","why":"Closer charges push/pull HARDER."},{"expr":"F/n","why":"Closer means stronger, and by the square of the factor."}],"solution":["F ∝ 1/r².","r ÷ {n} → F × {=n^2}.","{F} × {=n^2} = {=F*n^2} N."]}],"concept":["Halve the distance → 4 × the force; triple it → 1/9 of the force."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two point charges exert a force F = 36 N on each other. Both charges are kept the same and the distance is made 3 times larger. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"12 N"},{"key":"b","text":"4 N"},{"key":"c","text":"324 N"},{"key":"d","text":"36 N"}]$j$::jsonb, 'engine:PD.P2.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two point charges exert a force F = 36 N on each other. Both charges are kept the same and the distance is made 3 times larger. What is the new force?$j$ and x.source_note = 'engine:PD.P2.1.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r².
r × 3 → F ÷ 9.
36 ÷ 9 = 4 N.

Why not the others:
- **A:** Coulomb's law has r²: the force falls by n², not n.
- **C:** Farther apart means weaker, not stronger.
- **D:** The distance changed, so the force must change.

> Halve the distance → 4 × the force; triple it → 1/9 of the force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two point charges exert a force F = 18 N on each other. Both charges are kept the same and the distance is made 2 times larger. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"72 N"},{"key":"b","text":"4.5 N"},{"key":"c","text":"18 N"},{"key":"d","text":"9 N"}]$j$::jsonb, 'engine:PD.P2.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two point charges exert a force F = 18 N on each other. Both charges are kept the same and the distance is made 2 times larger. What is the new force?$j$ and x.source_note = 'engine:PD.P2.1.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r².
r × 2 → F ÷ 4.
18 ÷ 4 = 4.5 N.

Why not the others:
- **A:** Farther apart means weaker, not stronger.
- **C:** The distance changed, so the force must change.
- **D:** Coulomb's law has r²: the force falls by n², not n.

> Halve the distance → 4 × the force; triple it → 1/9 of the force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The force between two point charges is 18 N. The distance between them is made 1/4 of its value. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"$\\frac{9}{8}$ N"},{"key":"b","text":"4.5 N"},{"key":"c","text":"72 N"},{"key":"d","text":"288 N"}]$j$::jsonb, 'engine:PD.P2.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$The force between two point charges is 18 N. The distance between them is made 1/4 of its value. What is the new force?$j$ and x.source_note = 'engine:PD.P2.1.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r².
r ÷ 4 → F × 16.
18 × 16 = 288 N.

Why not the others:
- **A:** Closer charges push/pull HARDER.
- **B:** Closer means stronger, and by the square of the factor.
- **C:** F ∝ 1/r²: making r 4 times smaller makes F 16 times bigger.

> Halve the distance → 4 × the force; triple it → 1/9 of the force.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The force between two point charges is 9 N. The distance between them is made 1/3 of its value. What is the new force?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"27 N"},{"key":"b","text":"81 N"},{"key":"c","text":"3 N"},{"key":"d","text":"1 N"}]$j$::jsonb, 'engine:PD.P2.1.t004', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$The force between two point charges is 9 N. The distance between them is made 1/3 of its value. What is the new force?$j$ and x.source_note = 'engine:PD.P2.1.t004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r².
r ÷ 3 → F × 9.
9 × 9 = 81 N.

Why not the others:
- **A:** F ∝ 1/r²: making r 3 times smaller makes F 9 times bigger.
- **C:** Closer means stronger, and by the square of the factor.
- **D:** Closer charges push/pull HARDER.

> Halve the distance → 4 × the force; triple it → 1/9 of the force.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.q001', pg_temp.tid('csca_phy', 2, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P2.1.q001","topic":"P2.1","level":1,"stems":["Two negative charges are brought close together. The force between them is:"],"options":["repulsive","attractive","zero","attractive only if they are equal"],"answer":0,"why_wrong":{"1":"Unlike charges attract; like charges (both −) repel.","2":"Charges always exert a force on each other.","3":"The sizes don't decide the direction; the signs do."},"explanation":["Like charges repel, unlike charges attract."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two negative charges are brought close together. The force between them is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"zero"},{"key":"b","text":"repulsive"},{"key":"c","text":"attractive"},{"key":"d","text":"attractive only if they are equal"}]$j$::jsonb, 'engine:PD.P2.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$Two negative charges are brought close together. The force between them is:$j$ and x.source_note = 'engine:PD.P2.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Like charges repel, unlike charges attract.

Why not the others:
- **A:** Charges always exert a force on each other.
- **C:** Unlike charges attract; like charges (both −) repel.
- **D:** The sizes don't decide the direction; the signs do.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.q002', pg_temp.tid('csca_phy', 2, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P2.1.q002","topic":"P2.1","level":1,"stems":["A glass rod rubbed with silk becomes positive because:"],"options":["electrons move from the glass to the silk","protons move from the silk to the glass","positive charge is created by friction","electrons move from the silk to the glass"],"answer":0,"why_wrong":{"1":"Protons are fixed in the nuclei; only electrons move.","2":"Charge is never created, only moved (conservation of charge).","3":"Gaining electrons would make the glass negative."},"explanation":["Rubbing only transfers electrons. The side that loses electrons is positive."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A glass rod rubbed with silk becomes positive because:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"positive charge is created by friction"},{"key":"b","text":"electrons move from the glass to the silk"},{"key":"c","text":"protons move from the silk to the glass"},{"key":"d","text":"electrons move from the silk to the glass"}]$j$::jsonb, 'engine:PD.P2.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$A glass rod rubbed with silk becomes positive because:$j$ and x.source_note = 'engine:PD.P2.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Rubbing only transfers electrons. The side that loses electrons is positive.

Why not the others:
- **A:** Charge is never created, only moved (conservation of charge).
- **C:** Protons are fixed in the nuclei; only electrons move.
- **D:** Gaining electrons would make the glass negative.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.1.q003', pg_temp.tid('csca_phy', 2, 1), 'theory', 2, $j${"kind":"theory","id":"PD.P2.1.q003","topic":"P2.1","level":2,"stems":["The smallest amount of charge an object can carry (the elementary charge) is:"],"options":["$1.6\\times10^{-19}$ C","$1$ C","$9.0\\times10^{9}$ C","$6.25\\times10^{18}$ C"],"answer":0,"why_wrong":{"1":"1 C is about 6×10¹⁸ electron charges.","2":"9×10⁹ is Coulomb's constant k (N·m²/C²).","3":"That is the number of electrons in 1 C."},"explanation":["Every charge is a whole-number multiple of e = 1.6×10⁻¹⁹ C."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The smallest amount of charge an object can carry (the elementary charge) is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$6.25\\times10^{18}$ C"},{"key":"b","text":"$9.0\\times10^{9}$ C"},{"key":"c","text":"$1$ C"},{"key":"d","text":"$1.6\\times10^{-19}$ C"}]$j$::jsonb, 'engine:PD.P2.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 1) and not exists (select 1 from questions x where x.body = $j$The smallest amount of charge an object can carry (the elementary charge) is:$j$ and x.source_note = 'engine:PD.P2.1.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Every charge is a whole-number multiple of e = 1.6×10⁻¹⁹ C.

Why not the others:
- **A:** That is the number of electrons in 1 C.
- **B:** 9×10⁹ is Coulomb's constant k (N·m²/C²).
- **C:** 1 C is about 6×10¹⁸ electron charges.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.2.t001', pg_temp.tid('csca_phy', 2, 2), 'template', 1, $j${"kind":"template","id":"PD.P2.2.t001","topic":"P2.2","level":1,"vars":{"q":{"set":[1,2,3,4,5,6,8]},"E":{"set":[1,2,3,4,5]},"x":{"set":[3,4]}},"derived":{"F":"q*1e-6*E*10^x"},"variants":[{"stems":["A charge of {q} μC sits in an electric field of strength {=E*10^x|sci} N/C. What force acts on it?","A {q} μC point charge is placed where the electric field is {=E*10^x|sci} N/C. Find the electric force on it."],"answer":"F","unit":"N","format":"sci","distractors":[{"expr":"q*E*10^x","why":"μC must be changed to C (× 10⁻⁶)."},{"expr":"E*10^x/(q*1e-6)","why":"F = qE: multiply, don't divide."},{"expr":"q*1e-9*E*10^x","why":"μ (micro) is 10⁻⁶, not 10⁻⁹ (that is nano)."}],"solution":["F = qE.","F = {q}×10⁻⁶ × {=E*10^x|sci}.","F = {F} N."]},{"stems":["A force of {=q*E*10^(x-6)|sci} N acts on a {q} μC charge in a uniform field. What is the field strength?"],"answer":"E*10^x","unit":"N/C","format":"sci","distractors":[{"expr":"E*10^(x-6)","why":"Divide by the charge in coulombs (q = {q}×10⁻⁶ C)."},{"expr":"q*E*10^x*q","why":"E = F/q, so divide by q."},{"expr":"E*10^(x+6)","why":"Exponent slip: dividing by 10⁻⁶ multiplies by 10⁶."}],"solution":["E = F/q.","E = {=q*E*10^(x-6)|sci} ÷ ({q}×10⁻⁶).","E = {=E*10^x|sci} N/C."]}],"concept":["Electric field E = force per coulomb: F = qE."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A force of $1\times10^{-2}$ N acts on a 1 μC charge in a uniform field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$1\\times10^{-2}$ N/C"},{"key":"b","text":"$1\\times10^{4}$ N/C"},{"key":"c","text":"$1\\times10^{10}$ N/C"},{"key":"d","text":"$2\\times10^{4}$ N/C"}]$j$::jsonb, 'engine:PD.P2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$A force of $1\times10^{-2}$ N acts on a 1 μC charge in a uniform field. What is the field strength?$j$ and x.source_note = 'engine:PD.P2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q.
E = $1\times10^{-2}$ ÷ (1×10⁻⁶).
E = $1\times10^{4}$ N/C.

Why not the others:
- **A:** Divide by the charge in coulombs (q = 1×10⁻⁶ C).
- **C:** Exponent slip: dividing by 10⁻⁶ multiplies by 10⁶.
- **D:** A common slip value — recheck each step.

> Electric field E = force per coulomb: F = qE.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A force of $1.6\times10^{-1}$ N acts on an 8 μC charge in a uniform field. What is the field strength?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$2\\times10^{4}$ N/C"},{"key":"b","text":"$4\\times10^{4}$ N/C"},{"key":"c","text":"$2\\times10^{-2}$ N/C"},{"key":"d","text":"$2\\times10^{10}$ N/C"}]$j$::jsonb, 'engine:PD.P2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$A force of $1.6\times10^{-1}$ N acts on an 8 μC charge in a uniform field. What is the field strength?$j$ and x.source_note = 'engine:PD.P2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = F/q.
E = $1.6\times10^{-1}$ ÷ (8×10⁻⁶).
E = $2\times10^{4}$ N/C.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Divide by the charge in coulombs (q = 8×10⁻⁶ C).
- **D:** Exponent slip: dividing by 10⁻⁶ multiplies by 10⁶.

> Electric field E = force per coulomb: F = qE.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 4 μC point charge is placed where the electric field is 2000 N/C. Find the electric force on it.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$5\\times10^{8}$ N"},{"key":"b","text":"$8\\times10^{-3}$ N"},{"key":"c","text":"8000 N"},{"key":"d","text":"$8\\times10^{-6}$ N"}]$j$::jsonb, 'engine:PD.P2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$A 4 μC point charge is placed where the electric field is 2000 N/C. Find the electric force on it.$j$ and x.source_note = 'engine:PD.P2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qE.
F = 4×10⁻⁶ × 2000.
F = $8\times10^{-3}$ N.

Why not the others:
- **A:** F = qE: multiply, don't divide.
- **C:** μC must be changed to C (× 10⁻⁶).
- **D:** μ (micro) is 10⁻⁶, not 10⁻⁹ (that is nano).

> Electric field E = force per coulomb: F = qE.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 1 μC point charge is placed where the electric field is $3\times10^{4}$ N/C. Find the electric force on it.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$3\\times10^{-5}$ N"},{"key":"b","text":"$3\\times10^{-2}$ N"},{"key":"c","text":"$3\\times10^{10}$ N"},{"key":"d","text":"$3\\times10^{4}$ N"}]$j$::jsonb, 'engine:PD.P2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$A 1 μC point charge is placed where the electric field is $3\times10^{4}$ N/C. Find the electric force on it.$j$ and x.source_note = 'engine:PD.P2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qE.
F = 1×10⁻⁶ × $3\times10^{4}$.
F = $3\times10^{-2}$ N.

Why not the others:
- **A:** μ (micro) is 10⁻⁶, not 10⁻⁹ (that is nano).
- **C:** F = qE: multiply, don't divide.
- **D:** μC must be changed to C (× 10⁻⁶).

> Electric field E = force per coulomb: F = qE.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.2.t002', pg_temp.tid('csca_phy', 2, 2), 'template', 3, $j${"kind":"template","id":"PD.P2.2.t002","topic":"P2.2","level":3,"vars":{"q":{"set":[1,2,3,4]},"d":{"set":[0.2,0.4,0.6]}},"derived":{"E1":"k*q*1e-6/(d/2)^2"},"constraints":["nice(E1, 'sci')","nice(2*E1, 'sci')"],"variants":[{"stems":["Charges +{q} μC and −{q} μC are {d} m apart. What is the electric field strength at the midpoint between them? ($k = 9.0\\times10^{9}$ N·m²/C²)"],"answer":"2*E1","unit":"N/C","format":"sci","distractors":[{"expr":"0","why":"For OPPOSITE charges both fields at the midpoint point the same way (towards −): they add."},{"expr":"E1","why":"There are two charges: each gives this field, and they add."},{"expr":"2*k*q*1e-6/d^2","why":"The midpoint is d/2 from each charge, not d."}],"solution":["Each charge is d/2 = {=d/2} m from the midpoint.","One charge: E = kq/r² = 9×10⁹ × {q}×10⁻⁶ / {=d/2}² = {E1} N/C.","The fields point the same way (from + towards −), so E = 2 × {E1} = {=2*E1} N/C."]},{"stems":["Two equal charges +{q} μC are {d} m apart. What is the electric field strength at the midpoint between them?"],"answer_text":"0 N/C","distractors":[{"text":"{=2*E1|sci} N/C","why":"Equal LIKE charges push in opposite directions at the midpoint: the fields cancel."},{"text":"{E1|sci} N/C","why":"That is one charge alone; the other cancels it."},{"text":"{=E1/4|sci} N/C","why":"By symmetry the two fields are equal and opposite: total 0."}],"solution":["At the midpoint each charge gives the same size of field.","For two + charges the fields point AWAY from each charge, i.e. in opposite directions.","They cancel: E = 0."]}],"concept":["Add field VECTORS. Opposite charges: fields add between them. Equal like charges: they cancel at the midpoint."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Charges +2 μC and −2 μC are 0.6 m apart. What is the electric field strength at the midpoint between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"$1\\times10^{5}$ N/C"},{"key":"b","text":"$4\\times10^{5}$ N/C"},{"key":"c","text":"$2\\times10^{5}$ N/C"},{"key":"d","text":"0 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$Charges +2 μC and −2 μC are 0.6 m apart. What is the electric field strength at the midpoint between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$ and x.source_note = 'engine:PD.P2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each charge is d/2 = 0.3 m from the midpoint.
One charge: E = kq/r² = 9×10⁹ × 2×10⁻⁶ / 0.3² = $2\times10^{5}$ N/C.
The fields point the same way (from + towards −), so E = 2 × $2\times10^{5}$ = $4\times10^{5}$ N/C.

Why not the others:
- **A:** The midpoint is d/2 from each charge, not d.
- **C:** There are two charges: each gives this field, and they add.
- **D:** For OPPOSITE charges both fields at the midpoint point the same way (towards −): they add.

> Add field VECTORS. Opposite charges: fields add between them. Equal like charges: they cancel at the midpoint.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two equal charges +1 μC are 0.6 m apart. What is the electric field strength at the midpoint between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"$2\\times10^{5}$ N/C"},{"key":"b","text":"$1\\times10^{5}$ N/C"},{"key":"c","text":"$2.5\\times10^{4}$ N/C"},{"key":"d","text":"0 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$Two equal charges +1 μC are 0.6 m apart. What is the electric field strength at the midpoint between them?$j$ and x.source_note = 'engine:PD.P2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$At the midpoint each charge gives the same size of field.
For two + charges the fields point AWAY from each charge, i.e. in opposite directions.
They cancel: E = 0.

Why not the others:
- **A:** Equal LIKE charges push in opposite directions at the midpoint: the fields cancel.
- **B:** That is one charge alone; the other cancels it.
- **C:** By symmetry the two fields are equal and opposite: total 0.

> Add field VECTORS. Opposite charges: fields add between them. Equal like charges: they cancel at the midpoint.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two equal charges +4 μC are 0.6 m apart. What is the electric field strength at the midpoint between them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"0 N/C"},{"key":"b","text":"$1\\times10^{5}$ N/C"},{"key":"c","text":"$4\\times10^{5}$ N/C"},{"key":"d","text":"$8\\times10^{5}$ N/C"}]$j$::jsonb, 'engine:PD.P2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$Two equal charges +4 μC are 0.6 m apart. What is the electric field strength at the midpoint between them?$j$ and x.source_note = 'engine:PD.P2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$At the midpoint each charge gives the same size of field.
For two + charges the fields point AWAY from each charge, i.e. in opposite directions.
They cancel: E = 0.

Why not the others:
- **B:** By symmetry the two fields are equal and opposite: total 0.
- **C:** That is one charge alone; the other cancels it.
- **D:** Equal LIKE charges push in opposite directions at the midpoint: the fields cancel.

> Add field VECTORS. Opposite charges: fields add between them. Equal like charges: they cancel at the midpoint.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Charges +3 μC and −3 μC are 0.2 m apart. What is the electric field strength at the midpoint between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"$2.7\\times10^{6}$ N/C"},{"key":"b","text":"$5.4\\times10^{7}$ N/C"},{"key":"c","text":"$5.4\\times10^{6}$ N/C"},{"key":"d","text":"0 N/C"}]$j$::jsonb, 'engine:PD.P2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$Charges +3 μC and −3 μC are 0.2 m apart. What is the electric field strength at the midpoint between them? ($k = 9.0\times10^{9}$ N·m²/C²)$j$ and x.source_note = 'engine:PD.P2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each charge is d/2 = 0.1 m from the midpoint.
One charge: E = kq/r² = 9×10⁹ × 3×10⁻⁶ / 0.1² = $2.7\times10^{6}$ N/C.
The fields point the same way (from + towards −), so E = 2 × $2.7\times10^{6}$ = $5.4\times10^{6}$ N/C.

Why not the others:
- **A:** There are two charges: each gives this field, and they add.
- **B:** A common slip value — recheck each step.
- **D:** For OPPOSITE charges both fields at the midpoint point the same way (towards −): they add.

> Add field VECTORS. Opposite charges: fields add between them. Equal like charges: they cancel at the midpoint.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.2.q001', pg_temp.tid('csca_phy', 2, 2), 'theory', 1, $j${"kind":"theory","id":"PD.P2.2.q001","topic":"P2.2","level":1,"stems":["The direction of the electric field at a point is the direction of the force on:"],"options":["a small positive test charge","a small negative test charge","an electron","any charge, whatever its sign"],"answer":0,"why_wrong":{"1":"A negative charge feels a force OPPOSITE to the field.","2":"An electron is negative: its force is opposite to E.","3":"The sign matters: + along E, − against E."},"explanation":["E points the way a + test charge is pushed: away from +, towards −."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The direction of the electric field at a point is the direction of the force on:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"a small negative test charge"},{"key":"b","text":"a small positive test charge"},{"key":"c","text":"any charge, whatever its sign"},{"key":"d","text":"an electron"}]$j$::jsonb, 'engine:PD.P2.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$The direction of the electric field at a point is the direction of the force on:$j$ and x.source_note = 'engine:PD.P2.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E points the way a + test charge is pushed: away from +, towards −.

Why not the others:
- **A:** A negative charge feels a force OPPOSITE to the field.
- **C:** The sign matters: + along E, − against E.
- **D:** An electron is negative: its force is opposite to E.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.2.q002', pg_temp.tid('csca_phy', 2, 2), 'theory', 2, $j${"kind":"theory","id":"PD.P2.2.q002","topic":"P2.2","level":2,"stems":["In a diagram of electric field lines, the field is strongest where:"],"options":["the lines are closest together","the lines are farthest apart","the lines are straight","the lines end"],"answer":0,"why_wrong":{"1":"Spread-out lines mean a WEAK field.","2":"Straightness shows direction, not strength.","3":"Lines end on negative charges; that says nothing about strength in general."},"explanation":["Line density shows field strength: crowded lines = strong field."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a diagram of electric field lines, the field is strongest where:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"the lines end"},{"key":"b","text":"the lines are closest together"},{"key":"c","text":"the lines are straight"},{"key":"d","text":"the lines are farthest apart"}]$j$::jsonb, 'engine:PD.P2.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$In a diagram of electric field lines, the field is strongest where:$j$ and x.source_note = 'engine:PD.P2.2.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Line density shows field strength: crowded lines = strong field.

Why not the others:
- **A:** Lines end on negative charges; that says nothing about strength in general.
- **C:** Straightness shows direction, not strength.
- **D:** Spread-out lines mean a WEAK field.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.2.q003', pg_temp.tid('csca_phy', 2, 2), 'theory', 2, $j${"kind":"theory","id":"PD.P2.2.q003","topic":"P2.2","level":2,"stems":["The SI unit of electric field strength is:"],"options":["N/C (= V/m)","C/N","N·C","J/C"],"answer":0,"why_wrong":{"1":"E = F/q: newtons per coulomb, not the other way round.","2":"E is force divided by charge.","3":"J/C is the volt (potential), not field strength."},"explanation":["E = F/q → N/C. The same unit is V/m (from E = U/d)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The SI unit of electric field strength is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"J/C"},{"key":"b","text":"N/C (= V/m)"},{"key":"c","text":"C/N"},{"key":"d","text":"N·C"}]$j$::jsonb, 'engine:PD.P2.2.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 2) and not exists (select 1 from questions x where x.body = $j$The SI unit of electric field strength is:$j$ and x.source_note = 'engine:PD.P2.2.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = F/q → N/C. The same unit is V/m (from E = U/d).

Why not the others:
- **A:** J/C is the volt (potential), not field strength.
- **C:** E = F/q: newtons per coulomb, not the other way round.
- **D:** E is force divided by charge.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.3.t001', pg_temp.tid('csca_phy', 2, 3), 'template', 1, $j${"kind":"template","id":"PD.P2.3.t001","topic":"P2.3","level":1,"vars":{"q":{"set":[1,2,4,5,8]},"U":{"set":[50,100,200,250,400,500]}},"derived":{"W":"q*1e-6*U"},"variants":[{"stems":["A charge of +{q} μC moves through a potential difference of {U} V. How much work does the electric field do on it?"],"answer":"W","unit":"J","format":"sci","distractors":[{"expr":"q*U","why":"Change μC to C first."},{"expr":"U/(q*1e-6)","why":"W = qU: multiply."},{"expr":"q*1e-6/U","why":"Work = charge × potential difference."}],"solution":["W = qU.","W = {q}×10⁻⁶ × {U}.","W = {W} J."]},{"stems":["The field does {=q*U}×10⁻⁶ J of work moving a +{q} μC charge from A to B. What is the potential difference between A and B?"],"answer":"U","unit":"V","format":"int","distractors":[{"expr":"U*q*q","why":"U = W/q: divide the work by the charge."},{"expr":"U/q","why":"Divide the WHOLE work ({=q*U}×10⁻⁶ J) by q, not U by q."},{"expr":"q*U","why":"That is the work in μJ, not the voltage."}],"solution":["U = W/q.","U = {=q*U}×10⁻⁶ ÷ ({q}×10⁻⁶).","U = {U} V."]}],"concept":["1 volt = 1 joule per coulomb: W = qU."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field does 200×10⁻⁶ J of work moving a +1 μC charge from A to B. What is the potential difference between A and B?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"201 V"},{"key":"b","text":"100 V"},{"key":"c","text":"200 V"},{"key":"d","text":"400 V"}]$j$::jsonb, 'engine:PD.P2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$The field does 200×10⁻⁶ J of work moving a +1 μC charge from A to B. What is the potential difference between A and B?$j$ and x.source_note = 'engine:PD.P2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$U = W/q.
U = 200×10⁻⁶ ÷ (1×10⁻⁶).
U = 200 V.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> 1 volt = 1 joule per coulomb: W = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of +1 μC moves through a potential difference of 400 V. How much work does the electric field do on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$4\\times10^{-4}$ J"},{"key":"b","text":"$2.5\\times10^{-9}$ J"},{"key":"c","text":"400 J"},{"key":"d","text":"$4\\times10^{8}$ J"}]$j$::jsonb, 'engine:PD.P2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$A charge of +1 μC moves through a potential difference of 400 V. How much work does the electric field do on it?$j$ and x.source_note = 'engine:PD.P2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = qU.
W = 1×10⁻⁶ × 400.
W = $4\times10^{-4}$ J.

Why not the others:
- **B:** Work = charge × potential difference.
- **C:** Change μC to C first.
- **D:** W = qU: multiply.

> 1 volt = 1 joule per coulomb: W = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field does 2500×10⁻⁶ J of work moving a +5 μC charge from A to B. What is the potential difference between A and B?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2500 V"},{"key":"b","text":"500 V"},{"key":"c","text":"100 V"},{"key":"d","text":"1000 V"}]$j$::jsonb, 'engine:PD.P2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$The field does 2500×10⁻⁶ J of work moving a +5 μC charge from A to B. What is the potential difference between A and B?$j$ and x.source_note = 'engine:PD.P2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = W/q.
U = 2500×10⁻⁶ ÷ (5×10⁻⁶).
U = 500 V.

Why not the others:
- **A:** That is the work in μJ, not the voltage.
- **C:** Divide the WHOLE work (2500×10⁻⁶ J) by q, not U by q.
- **D:** A common slip value — recheck each step.

> 1 volt = 1 joule per coulomb: W = qU.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The field does 800×10⁻⁶ J of work moving a +8 μC charge from A to B. What is the potential difference between A and B?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"200 V"},{"key":"b","text":"6400 V"},{"key":"c","text":"100 V"},{"key":"d","text":"800 V"}]$j$::jsonb, 'engine:PD.P2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$The field does 800×10⁻⁶ J of work moving a +8 μC charge from A to B. What is the potential difference between A and B?$j$ and x.source_note = 'engine:PD.P2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$U = W/q.
U = 800×10⁻⁶ ÷ (8×10⁻⁶).
U = 100 V.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** U = W/q: divide the work by the charge.
- **D:** That is the work in μJ, not the voltage.

> 1 volt = 1 joule per coulomb: W = qU.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.3.t002', pg_temp.tid('csca_phy', 2, 3), 'template', 3, $j${"kind":"template","id":"PD.P2.3.t002","topic":"P2.3","level":3,"vars":{"q":{"set":[2,4,5]},"W":{"set":[2,4,6,8,10]}},"derived":{"U":"-W*1e-6/(q*1e-9)"},"constraints":["isInt(U)"],"variants":[{"stems":["Moving a +{q} nC charge from point A to point B, the electric field does −{W}×10⁻⁶ J of work. What is $U_{AB} = V_A - V_B$?"],"answer":"U","unit":"V","format":"int","distractors":[{"expr":"-U","why":"Negative work by the field on a + charge means it moved UP in potential: V_A < V_B, so U_AB is negative."},{"expr":"U/1000","why":"n (nano) is 10⁻⁹: {W}×10⁻⁶ ÷ {q}×10⁻⁹."},{"expr":"-U*1000","why":"Exponent slip: 10⁻⁶ ÷ 10⁻⁹ = 10³."}],"solution":["W_AB = qU_AB, so U_AB = W_AB / q.","U_AB = (−{W}×10⁻⁶) ÷ ({q}×10⁻⁹).","U_AB = {U} V (A is at the LOWER potential)."]}],"concept":["Keep the signs: W_AB = q(V_A − V_B). Negative work on a + charge → it went to higher potential."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Moving a +5 nC charge from point A to point B, the electric field does −8×10⁻⁶ J of work. What is $U_{AB} = V_A - V_B$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"−1600 V"},{"key":"b","text":"1600 V"},{"key":"c","text":"−3200 V"},{"key":"d","text":"−800 V"}]$j$::jsonb, 'engine:PD.P2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$Moving a +5 nC charge from point A to point B, the electric field does −8×10⁻⁶ J of work. What is $U_{AB} = V_A - V_B$?$j$ and x.source_note = 'engine:PD.P2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W_AB = qU_AB, so U_AB = W_AB / q.
U_AB = (−8×10⁻⁶) ÷ (5×10⁻⁹).
U_AB = −1600 V (A is at the LOWER potential).

Why not the others:
- **B:** Negative work by the field on a + charge means it moved UP in potential: V_A < V_B, so U_AB is negative.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Keep the signs: W_AB = q(V_A − V_B). Negative work on a + charge → it went to higher potential.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Moving a +4 nC charge from point A to point B, the electric field does −4×10⁻⁶ J of work. What is $U_{AB} = V_A - V_B$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"−1000 V"},{"key":"b","text":"1000 V"},{"key":"c","text":"−1 V"},{"key":"d","text":"−2000 V"}]$j$::jsonb, 'engine:PD.P2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$Moving a +4 nC charge from point A to point B, the electric field does −4×10⁻⁶ J of work. What is $U_{AB} = V_A - V_B$?$j$ and x.source_note = 'engine:PD.P2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W_AB = qU_AB, so U_AB = W_AB / q.
U_AB = (−4×10⁻⁶) ÷ (4×10⁻⁹).
U_AB = −1000 V (A is at the LOWER potential).

Why not the others:
- **B:** Negative work by the field on a + charge means it moved UP in potential: V_A < V_B, so U_AB is negative.
- **C:** n (nano) is 10⁻⁹: 4×10⁻⁶ ÷ 4×10⁻⁹.
- **D:** A common slip value — recheck each step.

> Keep the signs: W_AB = q(V_A − V_B). Negative work on a + charge → it went to higher potential.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.3.q001', pg_temp.tid('csca_phy', 2, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P2.3.q001","topic":"P2.3","level":2,"stems":["Moving along the direction of an electric field line, the electric potential:"],"options":["decreases","increases","stays the same","first increases then decreases"],"answer":0,"why_wrong":{"1":"Field lines point from high to low potential.","2":"Potential changes along a field line (it is constant only ACROSS the lines, on an equipotential).","3":"In a uniform field it falls steadily."},"explanation":["E points 'downhill' in potential: V drops along the field."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Moving along the direction of an electric field line, the electric potential:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"first increases then decreases"},{"key":"b","text":"decreases"},{"key":"c","text":"increases"},{"key":"d","text":"stays the same"}]$j$::jsonb, 'engine:PD.P2.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$Moving along the direction of an electric field line, the electric potential:$j$ and x.source_note = 'engine:PD.P2.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E points 'downhill' in potential: V drops along the field.

Why not the others:
- **A:** In a uniform field it falls steadily.
- **C:** Field lines point from high to low potential.
- **D:** Potential changes along a field line (it is constant only ACROSS the lines, on an equipotential).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.3.q002', pg_temp.tid('csca_phy', 2, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P2.3.q002","topic":"P2.3","level":2,"stems":["A positive charge is released from rest in an electric field. It moves:"],"options":["towards lower potential, and its potential energy decreases","towards higher potential, and its potential energy increases","towards lower potential, and its potential energy increases","along an equipotential surface"],"answer":0,"why_wrong":{"1":"A + charge is pushed along E, i.e. to LOWER potential.","2":"The field does positive work, so the potential energy falls.","3":"On an equipotential no work is done; a released charge accelerates along E."},"explanation":["Released charges turn potential energy into kinetic energy."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A positive charge is released from rest in an electric field. It moves:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"towards lower potential, and its potential energy increases"},{"key":"b","text":"towards higher potential, and its potential energy increases"},{"key":"c","text":"along an equipotential surface"},{"key":"d","text":"towards lower potential, and its potential energy decreases"}]$j$::jsonb, 'engine:PD.P2.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 3) and not exists (select 1 from questions x where x.body = $j$A positive charge is released from rest in an electric field. It moves:$j$ and x.source_note = 'engine:PD.P2.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Released charges turn potential energy into kinetic energy.

Why not the others:
- **A:** The field does positive work, so the potential energy falls.
- **B:** A + charge is pushed along E, i.e. to LOWER potential.
- **C:** On an equipotential no work is done; a released charge accelerates along E.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.4.t001', pg_temp.tid('csca_phy', 2, 4), 'template', 1, $j${"kind":"template","id":"PD.P2.4.t001","topic":"P2.4","level":1,"vars":{"I":{"int":[1,6]},"t":{"set":[2,3,4,5,10]},"R":{"set":[2,3,4,5,6,8,10,12,15,20]}},"derived":{"q":"I*t","U":"I*R"},"variants":[{"stems":["A charge of {q} C passes through a {R} Ω resistor in {t} s. What is the voltage across the resistor?"],"answer":"U","unit":"V","format":"int","distractors":[{"expr":"q*R","why":"Find the current first: I = q/t, then U = IR."},{"expr":"I","why":"That is the current in A, not the voltage."},{"expr":"q/(t*R)","why":"U = IR: multiply the current by the resistance."}],"solution":["I = q/t = {q}/{t} = {I} A.","U = IR = {I} × {R}.","U = {U} V."]},{"stems":["A {U} V supply drives a current through a {R} Ω resistor. How much charge flows in {t} s?"],"answer":"q","unit":"C","format":"int","distractors":[{"expr":"U*t","why":"q = It: find I = U/R first."},{"expr":"I","why":"That is the current; multiply by the time."},{"expr":"U*R*t","why":"I = U/R, divide by R."}],"solution":["I = U/R = {U}/{R} = {I} A.","q = It = {I} × {t}.","q = {q} C."]}],"concept":["I = q/t and U = IR."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 24 V supply drives a current through an 8 Ω resistor. How much charge flows in 4 s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"768 C"},{"key":"b","text":"12 C"},{"key":"c","text":"96 C"},{"key":"d","text":"3 C"}]$j$::jsonb, 'engine:PD.P2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A 24 V supply drives a current through an 8 Ω resistor. How much charge flows in 4 s?$j$ and x.source_note = 'engine:PD.P2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = U/R = 24/8 = 3 A.
q = It = 3 × 4.
q = 12 C.

Why not the others:
- **A:** I = U/R, divide by R.
- **C:** q = It: find I = U/R first.
- **D:** That is the current; multiply by the time.

> I = q/t and U = IR.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 30 C passes through a 12 Ω resistor in 10 s. What is the voltage across the resistor?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"360 V"},{"key":"c","text":"36 V"},{"key":"d","text":"72 V"}]$j$::jsonb, 'engine:PD.P2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A charge of 30 C passes through a 12 Ω resistor in 10 s. What is the voltage across the resistor?$j$ and x.source_note = 'engine:PD.P2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = q/t = 30/10 = 3 A.
U = IR = 3 × 12.
U = 36 V.

Why not the others:
- **A:** That is the current in A, not the voltage.
- **B:** Find the current first: I = q/t, then U = IR.
- **D:** A common slip value — recheck each step.

> I = q/t and U = IR.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 100 V supply drives a current through a 20 Ω resistor. How much charge flows in 3 s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"300 C"},{"key":"b","text":"5 C"},{"key":"c","text":"6000 C"},{"key":"d","text":"15 C"}]$j$::jsonb, 'engine:PD.P2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A 100 V supply drives a current through a 20 Ω resistor. How much charge flows in 3 s?$j$ and x.source_note = 'engine:PD.P2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = U/R = 100/20 = 5 A.
q = It = 5 × 3.
q = 15 C.

Why not the others:
- **A:** q = It: find I = U/R first.
- **B:** That is the current; multiply by the time.
- **C:** I = U/R, divide by R.

> I = q/t and U = IR.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 30 V supply drives a current through a 5 Ω resistor. How much charge flows in 3 s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 C"},{"key":"b","text":"18 C"},{"key":"c","text":"450 C"},{"key":"d","text":"90 C"}]$j$::jsonb, 'engine:PD.P2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A 30 V supply drives a current through a 5 Ω resistor. How much charge flows in 3 s?$j$ and x.source_note = 'engine:PD.P2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = U/R = 30/5 = 6 A.
q = It = 6 × 3.
q = 18 C.

Why not the others:
- **A:** That is the current; multiply by the time.
- **C:** I = U/R, divide by R.
- **D:** q = It: find I = U/R first.

> I = q/t and U = IR.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.4.t002', pg_temp.tid('csca_phy', 2, 4), 'template', 2, $j${"kind":"template","id":"PD.P2.4.t002","topic":"P2.4","level":2,"vars":{"R":{"set":[4,6,8,9,12,16,18]},"a":{"set":[2,3]},"b":{"set":[2,3]}},"variants":[{"stems":["A wire has resistance {R} Ω. It is stretched uniformly to {a} times its length (its volume stays the same). What is its new resistance?"],"answer":"R*a^2","unit":"Ω","format":"auto","distractors":[{"expr":"R*a","why":"Stretching also makes the wire thinner: area ÷ {a}, so R × {a} × {a}."},{"expr":"R/a","why":"Longer and thinner: the resistance goes UP."},{"expr":"R","why":"R = ρL/A changes when L and A change."}],"solution":["R = ρL/A. Same volume: L × {a} → A ÷ {a}.","R × {a} × {a} = R × {=a^2}.","New R = {=R*a^2} Ω."]},{"stems":["A wire of resistance {R} Ω is cut into {b} equal pieces. What is the resistance of ONE piece?"],"answer":"R/b","unit":"Ω","format":"auto","distractors":[{"expr":"R*b","why":"A shorter piece has LESS resistance: R ∝ L."},{"expr":"R/b^2","why":"Same thickness, 1/{b} the length → 1/{b} the resistance."},{"expr":"R","why":"R = ρL/A: L is smaller now."}],"solution":["R ∝ L (same material, same area).","Each piece is 1/{b} of the length.","R = {R} ÷ {b} = {=R/b} Ω."]}],"concept":["R = ρL/A: longer → more resistance, thicker → less."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire has resistance 6 Ω. It is stretched uniformly to 2 times its length (its volume stays the same). What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"24 Ω"},{"key":"b","text":"3 Ω"},{"key":"c","text":"6 Ω"},{"key":"d","text":"12 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A wire has resistance 6 Ω. It is stretched uniformly to 2 times its length (its volume stays the same). What is its new resistance?$j$ and x.source_note = 'engine:PD.P2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = ρL/A. Same volume: L × 2 → A ÷ 2.
R × 2 × 2 = R × 4.
New R = 24 Ω.

Why not the others:
- **B:** Longer and thinner: the resistance goes UP.
- **C:** R = ρL/A changes when L and A change.
- **D:** Stretching also makes the wire thinner: area ÷ 2, so R × 2 × 2.

> R = ρL/A: longer → more resistance, thicker → less.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire has resistance 6 Ω. It is stretched uniformly to 2 times its length (its volume stays the same). What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 Ω"},{"key":"b","text":"24 Ω"},{"key":"c","text":"3 Ω"},{"key":"d","text":"6 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A wire has resistance 6 Ω. It is stretched uniformly to 2 times its length (its volume stays the same). What is its new resistance?$j$ and x.source_note = 'engine:PD.P2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = ρL/A. Same volume: L × 2 → A ÷ 2.
R × 2 × 2 = R × 4.
New R = 24 Ω.

Why not the others:
- **A:** Stretching also makes the wire thinner: area ÷ 2, so R × 2 × 2.
- **C:** Longer and thinner: the resistance goes UP.
- **D:** R = ρL/A changes when L and A change.

> R = ρL/A: longer → more resistance, thicker → less.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of resistance 6 Ω is cut into 3 equal pieces. What is the resistance of ONE piece?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 Ω"},{"key":"b","text":"$\\frac{2}{3}$ Ω"},{"key":"c","text":"18 Ω"},{"key":"d","text":"2 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A wire of resistance 6 Ω is cut into 3 equal pieces. What is the resistance of ONE piece?$j$ and x.source_note = 'engine:PD.P2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R ∝ L (same material, same area).
Each piece is 1/3 of the length.
R = 6 ÷ 3 = 2 Ω.

Why not the others:
- **A:** R = ρL/A: L is smaller now.
- **B:** Same thickness, 1/3 the length → 1/3 the resistance.
- **C:** A shorter piece has LESS resistance: R ∝ L.

> R = ρL/A: longer → more resistance, thicker → less.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire has resistance 4 Ω. It is stretched uniformly to 3 times its length (its volume stays the same). What is its new resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"$\\frac{4}{3}$ Ω"},{"key":"c","text":"36 Ω"},{"key":"d","text":"12 Ω"}]$j$::jsonb, 'engine:PD.P2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$A wire has resistance 4 Ω. It is stretched uniformly to 3 times its length (its volume stays the same). What is its new resistance?$j$ and x.source_note = 'engine:PD.P2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = ρL/A. Same volume: L × 3 → A ÷ 3.
R × 3 × 3 = R × 9.
New R = 36 Ω.

Why not the others:
- **A:** R = ρL/A changes when L and A change.
- **B:** Longer and thinner: the resistance goes UP.
- **D:** Stretching also makes the wire thinner: area ÷ 3, so R × 3 × 3.

> R = ρL/A: longer → more resistance, thicker → less.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.4.q001', pg_temp.tid('csca_phy', 2, 4), 'theory', 1, $j${"kind":"theory","id":"PD.P2.4.q001","topic":"P2.4","level":1,"stems":["The resistance of a metal wire does NOT depend on:"],"options":["the current through it","its length","its cross-sectional area","the material it is made of"],"answer":0,"why_wrong":{"1":"R = ρL/A: longer wire, more resistance.","2":"R = ρL/A: thicker wire, less resistance.","3":"ρ (resistivity) depends on the material."},"explanation":["R = ρL/A — the current and voltage don't change R (at a fixed temperature)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The resistance of a metal wire does NOT depend on:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the material it is made of"},{"key":"b","text":"its length"},{"key":"c","text":"its cross-sectional area"},{"key":"d","text":"the current through it"}]$j$::jsonb, 'engine:PD.P2.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$The resistance of a metal wire does NOT depend on:$j$ and x.source_note = 'engine:PD.P2.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = ρL/A — the current and voltage don't change R (at a fixed temperature).

Why not the others:
- **A:** ρ (resistivity) depends on the material.
- **B:** R = ρL/A: longer wire, more resistance.
- **C:** R = ρL/A: thicker wire, less resistance.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.4.q002', pg_temp.tid('csca_phy', 2, 4), 'theory', 1, $j${"kind":"theory","id":"PD.P2.4.q002","topic":"P2.4","level":1,"stems":["The direction of conventional current in a metal wire is:"],"options":["opposite to the motion of the electrons","the same as the motion of the electrons","from − terminal to + terminal outside the cell","the direction protons move"],"answer":0,"why_wrong":{"1":"Electrons are negative; conventional current is defined for + charge.","2":"Outside the cell current flows from + to −.","3":"Protons don't move in a metal wire."},"explanation":["Conventional current = direction a + charge would move."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The direction of conventional current in a metal wire is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the direction protons move"},{"key":"b","text":"opposite to the motion of the electrons"},{"key":"c","text":"from − terminal to + terminal outside the cell"},{"key":"d","text":"the same as the motion of the electrons"}]$j$::jsonb, 'engine:PD.P2.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 4) and not exists (select 1 from questions x where x.body = $j$The direction of conventional current in a metal wire is:$j$ and x.source_note = 'engine:PD.P2.4.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Conventional current = direction a + charge would move.

Why not the others:
- **A:** Protons don't move in a metal wire.
- **C:** Outside the cell current flows from + to −.
- **D:** Electrons are negative; conventional current is defined for + charge.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.5.t001', pg_temp.tid('csca_phy', 2, 5), 'template', 2, $j${"kind":"template","id":"PD.P2.5.t001","topic":"P2.5","level":2,"vars":{"R1":{"set":[2,3,4,6,12,20,30,60]},"R2":{"set":[3,4,6,12,20,30,60]},"U":{"set":[6,12,24,36,60]}},"derived":{"Rp":"R1*R2/(R1+R2)"},"constraints":["R1 < R2","isInt(Rp)","isInt(U/Rp)"],"variants":[{"stems":["Resistors of {R1} Ω and {R2} Ω are connected in parallel. What is their combined resistance?"],"answer":"Rp","unit":"Ω","format":"int","distractors":[{"expr":"R1+R2","why":"Adding is for SERIES. In parallel the total is smaller than either resistor."},{"expr":"(R1+R2)/2","why":"Not the average: 1/R = 1/R₁ + 1/R₂."},{"expr":"(R1+R2)/(R1*R2)","why":"That is 1/R; turn it upside down."}],"solution":["Two in parallel: R = R₁R₂/(R₁ + R₂).","R = {R1} × {R2} / ({R1} + {R2}) = {=R1*R2}/{=R1+R2}.","R = {Rp} Ω."]},{"stems":["Resistors of {R1} Ω and {R2} Ω are connected in parallel across a {U} V supply. What is the total current from the supply?"],"answer":"U/Rp","unit":"A","format":"auto","distractors":[{"expr":"U/(R1+R2)","why":"That treats them as series. In parallel R = R₁R₂/(R₁+R₂)."},{"expr":"U/R1","why":"That is only the current in the {R1} Ω branch; add the other branch."},{"expr":"U/R2","why":"That is only one branch."}],"solution":["R = {R1}×{R2}/({R1}+{R2}) = {Rp} Ω.","I = U/R = {U}/{Rp}.","I = {=U/Rp} A. (Check: {=U/R1} + {=U/R2} A.)"]},{"stems":["Resistors of {R1} Ω and {R2} Ω are in parallel. What is the ratio of the currents $I_1 : I_2$ through them?"],"answer_text":"{=R2/gcd(R1,R2)|int} : {=R1/gcd(R1,R2)|int}","distractors":[{"text":"{=R1/gcd(R1,R2)|int} : {=R2/gcd(R1,R2)|int}","why":"Parallel branches share the SAME voltage, so I ∝ 1/R: the smaller resistor takes MORE current."},{"text":"1 : 1","why":"Equal currents only when the resistors are equal."},{"text":"{=R1^2/gcd(R1,R2)^2|int} : {=R2^2/gcd(R1,R2)^2|int}","why":"I = U/R, nothing is squared."}],"solution":["Same voltage U across both: I = U/R.","I₁ : I₂ = 1/R₁ : 1/R₂ = R₂ : R₁ = {R2} : {R1}."]}],"concept":["Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Two in parallel: R = R₁R₂/(R₁ + R₂).
R = 3 × 6 / (3 + 6) = 18/9.
R = 2 Ω.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **D:** Adding is for SERIES. In parallel the total is smaller than either resistor.

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are connected in parallel across a 6 V supply. What is the total current from the supply?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 A"},{"key":"b","text":"1 A"},{"key":"c","text":"2 A"},{"key":"d","text":"$\\frac{2}{3}$ A"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 3 Ω and 6 Ω are connected in parallel across a 6 V supply. What is the total current from the supply?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 3×6/(3+6) = 2 Ω.
I = U/R = 6/2.
I = 3 A. (Check: 2 + 1 A.)

Why not the others:
- **B:** That is only one branch.
- **C:** That is only the current in the 3 Ω branch; add the other branch.
- **D:** That treats them as series. In parallel R = R₁R₂/(R₁+R₂).

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"1 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Two in parallel: R = R₁R₂/(R₁ + R₂).
R = 3 × 6 / (3 + 6) = 18/9.
R = 2 Ω.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Adding is for SERIES. In parallel the total is smaller than either resistor.

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 6 Ω and 12 Ω are in parallel. What is the ratio of the currents $I_1 : I_2$ through them?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 : 4"},{"key":"b","text":"1 : 2"},{"key":"c","text":"2 : 1"},{"key":"d","text":"1 : 1"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 6 Ω and 12 Ω are in parallel. What is the ratio of the currents $I_1 : I_2$ through them?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same voltage U across both: I = U/R.
I₁ : I₂ = 1/R₁ : 1/R₂ = R₂ : R₁ = 12 : 6.

Why not the others:
- **A:** I = U/R, nothing is squared.
- **B:** Parallel branches share the SAME voltage, so I ∝ 1/R: the smaller resistor takes MORE current.
- **D:** Equal currents only when the resistors are equal.

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"2 Ω"},{"key":"c","text":"4 Ω"},{"key":"d","text":"9 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Two in parallel: R = R₁R₂/(R₁ + R₂).
R = 3 × 6 / (3 + 6) = 18/9.
R = 2 Ω.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** Adding is for SERIES. In parallel the total is smaller than either resistor.

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9 Ω"},{"key":"b","text":"1 Ω"},{"key":"c","text":"2 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:PD.P2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Resistors of 3 Ω and 6 Ω are connected in parallel. What is their combined resistance?$j$ and x.source_note = 'engine:PD.P2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Two in parallel: R = R₁R₂/(R₁ + R₂).
R = 3 × 6 / (3 + 6) = 18/9.
R = 2 Ω.

Why not the others:
- **A:** Adding is for SERIES. In parallel the total is smaller than either resistor.
- **B:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.5.t002', pg_temp.tid('csca_phy', 2, 5), 'template', 3, $j${"kind":"template","id":"PD.P2.5.t002","topic":"P2.5","level":3,"vars":{"Ra":{"set":[4,6,12,3]},"Rb":{"set":[12,6,4,6]},"Rs":{"set":[1,2,3,4,5]},"U":{"set":[6,12,18,24]}},"derived":{"Rp":"Ra*Rb/(Ra+Rb)","Rt":"Rp+Rs","I":"U/Rt"},"constraints":["Ra <= Rb","isInt(Rp)","nice(I, 'dec1')"],"variants":[{"stems":["A {Ra} Ω and a {Rb} Ω resistor are in parallel, and this pair is in series with a {Rs} Ω resistor. The whole circuit is connected to {U} V. What current flows from the supply?"],"answer":"I","unit":"A","format":"dec1","distractors":[{"expr":"U/(Ra+Rb+Rs)","why":"Only the {Rs} Ω is in series; the pair is in PARALLEL ({Rp} Ω)."},{"expr":"U/Rp","why":"Add the {Rs} Ω series resistor: total {Rt} Ω."},{"expr":"U/Rs","why":"The current goes through the parallel pair too."}],"solution":["Parallel pair: {Ra}×{Rb}/({Ra}+{Rb}) = {Rp} Ω.","Total: {Rp} + {Rs} = {Rt} Ω.","I = {U}/{Rt} = {I} A."]}],"concept":["Simplify step by step: parallel pair first, then add the series part."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 6 Ω and a 6 Ω resistor are in parallel, and this pair is in series with a 5 Ω resistor. The whole circuit is connected to 24 V. What current flows from the supply?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3 A"},{"key":"b","text":"8 A"},{"key":"c","text":"4.8 A"},{"key":"d","text":"6 A"}]$j$::jsonb, 'engine:PD.P2.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$A 6 Ω and a 6 Ω resistor are in parallel, and this pair is in series with a 5 Ω resistor. The whole circuit is connected to 24 V. What current flows from the supply?$j$ and x.source_note = 'engine:PD.P2.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Parallel pair: 6×6/(6+6) = 3 Ω.
Total: 3 + 5 = 8 Ω.
I = 24/8 = 3 A.

Why not the others:
- **B:** Add the 5 Ω series resistor: total 8 Ω.
- **C:** The current goes through the parallel pair too.
- **D:** A common slip value — recheck each step.

> Simplify step by step: parallel pair first, then add the series part.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 6 Ω and a 6 Ω resistor are in parallel, and this pair is in series with a 5 Ω resistor. The whole circuit is connected to 24 V. What current flows from the supply?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"3 A"},{"key":"c","text":"4.8 A"},{"key":"d","text":"8 A"}]$j$::jsonb, 'engine:PD.P2.5.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$A 6 Ω and a 6 Ω resistor are in parallel, and this pair is in series with a 5 Ω resistor. The whole circuit is connected to 24 V. What current flows from the supply?$j$ and x.source_note = 'engine:PD.P2.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Parallel pair: 6×6/(6+6) = 3 Ω.
Total: 3 + 5 = 8 Ω.
I = 24/8 = 3 A.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** The current goes through the parallel pair too.
- **D:** Add the 5 Ω series resistor: total 8 Ω.

> Simplify step by step: parallel pair first, then add the series part.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.5.q001', pg_temp.tid('csca_phy', 2, 5), 'theory', 1, $j${"kind":"theory","id":"PD.P2.5.q001","topic":"P2.5","level":1,"stems":["Two different resistors are connected in series. Which quantity is the SAME for both?"],"options":["the current","the voltage","the power","the energy used per second"],"answer":0,"why_wrong":{"1":"In series the voltage is SHARED in proportion to R.","2":"P = I²R differs when R differs.","3":"That is the power again."},"explanation":["Series: one path, so the same current; the voltages add."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two different resistors are connected in series. Which quantity is the SAME for both?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the energy used per second"},{"key":"b","text":"the voltage"},{"key":"c","text":"the current"},{"key":"d","text":"the power"}]$j$::jsonb, 'engine:PD.P2.5.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Two different resistors are connected in series. Which quantity is the SAME for both?$j$ and x.source_note = 'engine:PD.P2.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Series: one path, so the same current; the voltages add.

Why not the others:
- **A:** That is the power again.
- **B:** In series the voltage is SHARED in proportion to R.
- **D:** P = I²R differs when R differs.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.5.q002', pg_temp.tid('csca_phy', 2, 5), 'theory', 2, $j${"kind":"theory","id":"PD.P2.5.q002","topic":"P2.5","level":2,"stems":["Adding another resistor IN PARALLEL to a circuit makes the total resistance:"],"options":["smaller","larger","unchanged","zero"],"answer":0,"why_wrong":{"1":"Each new parallel path lets MORE current flow: less resistance.","2":"A new path always changes the total.","3":"Only a wire with no resistance makes it zero (a short circuit)."},"explanation":["More parallel paths → smaller total resistance (smaller than the smallest branch)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Adding another resistor IN PARALLEL to a circuit makes the total resistance:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"smaller"},{"key":"b","text":"larger"},{"key":"c","text":"unchanged"},{"key":"d","text":"zero"}]$j$::jsonb, 'engine:PD.P2.5.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 5) and not exists (select 1 from questions x where x.body = $j$Adding another resistor IN PARALLEL to a circuit makes the total resistance:$j$ and x.source_note = 'engine:PD.P2.5.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$More parallel paths → smaller total resistance (smaller than the smallest branch).

Why not the others:
- **B:** Each new parallel path lets MORE current flow: less resistance.
- **C:** A new path always changes the total.
- **D:** Only a wire with no resistance makes it zero (a short circuit).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.6.t001', pg_temp.tid('csca_phy', 2, 6), 'template', 2, $j${"kind":"template","id":"PD.P2.6.t001","topic":"P2.6","level":2,"vars":{"E":{"set":[3,6,9,12,24]},"r":{"set":[0.5,1,2]},"R":{"set":[1,2,3,4,5,7,10,11]}},"derived":{"I":"E/(R+r)"},"constraints":["nice(I, 'dec1')"],"variants":[{"stems":["A battery of EMF {E} V and internal resistance {r} Ω is connected to a {R} Ω resistor. What current flows?"],"answer":"I","unit":"A","format":"dec1","distractors":[{"expr":"E/R","why":"The internal resistance is in series too: I = E/(R + r)."},{"expr":"E/r","why":"That is the short-circuit current (R = 0)."},{"expr":"E*(R+r)","why":"I = E ÷ (R + r)."}],"solution":["Closed-circuit Ohm's law: I = E/(R + r).","I = {E}/({R} + {r}) = {E}/{=R+r}.","I = {I} A."]},{"stems":["A cell of EMF {E} V and internal resistance {r} Ω is connected to a {R} Ω resistor. What is the terminal voltage?"],"answer":"I*R","unit":"V","format":"dec1","distractors":[{"expr":"E","why":"Some voltage is 'lost' inside the cell: U = E − Ir."},{"expr":"I*r","why":"That is the voltage lost INSIDE the cell."},{"expr":"E+I*r","why":"The internal drop is subtracted, not added."}],"solution":["I = E/(R + r) = {I} A.","U = IR = {I} × {R} (or E − Ir).","U = {=I*R} V."]}],"concept":["E = I(R + r): part of the EMF is used up inside the battery."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cell of EMF 24 V and internal resistance 2 Ω is connected to a 4 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"24 V"},{"key":"b","text":"8 V"},{"key":"c","text":"32 V"},{"key":"d","text":"16 V"}]$j$::jsonb, 'engine:PD.P2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A cell of EMF 24 V and internal resistance 2 Ω is connected to a 4 Ω resistor. What is the terminal voltage?$j$ and x.source_note = 'engine:PD.P2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = E/(R + r) = 4 A.
U = IR = 4 × 4 (or E − Ir).
U = 16 V.

Why not the others:
- **A:** Some voltage is 'lost' inside the cell: U = E − Ir.
- **B:** That is the voltage lost INSIDE the cell.
- **C:** The internal drop is subtracted, not added.

> E = I(R + r): part of the EMF is used up inside the battery.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery of EMF 12 V and internal resistance 1 Ω is connected to a 3 Ω resistor. What current flows?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 A"},{"key":"b","text":"4 A"},{"key":"c","text":"12 A"},{"key":"d","text":"48 A"}]$j$::jsonb, 'engine:PD.P2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A battery of EMF 12 V and internal resistance 1 Ω is connected to a 3 Ω resistor. What current flows?$j$ and x.source_note = 'engine:PD.P2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Closed-circuit Ohm's law: I = E/(R + r).
I = 12/(3 + 1) = 12/4.
I = 3 A.

Why not the others:
- **B:** The internal resistance is in series too: I = E/(R + r).
- **C:** That is the short-circuit current (R = 0).
- **D:** I = E ÷ (R + r).

> E = I(R + r): part of the EMF is used up inside the battery.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A battery of EMF 24 V and internal resistance 2 Ω is connected to a 4 Ω resistor. What current flows?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 A"},{"key":"b","text":"4 A"},{"key":"c","text":"12 A"},{"key":"d","text":"144 A"}]$j$::jsonb, 'engine:PD.P2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A battery of EMF 24 V and internal resistance 2 Ω is connected to a 4 Ω resistor. What current flows?$j$ and x.source_note = 'engine:PD.P2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Closed-circuit Ohm's law: I = E/(R + r).
I = 24/(4 + 2) = 24/6.
I = 4 A.

Why not the others:
- **A:** The internal resistance is in series too: I = E/(R + r).
- **C:** That is the short-circuit current (R = 0).
- **D:** I = E ÷ (R + r).

> E = I(R + r): part of the EMF is used up inside the battery.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cell of EMF 24 V and internal resistance 1 Ω is connected to a 4 Ω resistor. What is the terminal voltage?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"28.8 V"},{"key":"b","text":"4.8 V"},{"key":"c","text":"19.2 V"},{"key":"d","text":"24 V"}]$j$::jsonb, 'engine:PD.P2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A cell of EMF 24 V and internal resistance 1 Ω is connected to a 4 Ω resistor. What is the terminal voltage?$j$ and x.source_note = 'engine:PD.P2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = E/(R + r) = 4.8 A.
U = IR = 4.8 × 4 (or E − Ir).
U = 19.2 V.

Why not the others:
- **A:** The internal drop is subtracted, not added.
- **B:** That is the voltage lost INSIDE the cell.
- **D:** Some voltage is 'lost' inside the cell: U = E − Ir.

> E = I(R + r): part of the EMF is used up inside the battery.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.6.t002', pg_temp.tid('csca_phy', 2, 6), 'template', 1, $j${"kind":"template","id":"PD.P2.6.t002","topic":"P2.6","level":1,"vars":{"U":{"set":[6,12,24,220]},"R":{"set":[2,3,4,6,10,11,12,20,44,55]}},"derived":{"P":"U^2/R"},"constraints":["isInt(P)","isInt(U/R)"],"variants":[{"stems":["A {R} Ω resistor is connected to a {U} V supply. What power does it use?"],"answer":"P","unit":"W","format":"int","distractors":[{"expr":"U*R","why":"P = U²/R (or UI with I = U/R)."},{"expr":"U/R","why":"That is the current I in A."},{"expr":"U^2*R","why":"Divide by R: P = U²/R."}],"solution":["P = U²/R.","P = {U}² / {R}.","P = {P} W."]},{"stems":["A current of {=U/R} A flows through a {R} Ω resistor. What power does it use?"],"answer":"P","unit":"W","format":"int","distractors":[{"expr":"U/R*R","why":"That is the voltage; P = I²R."},{"expr":"(U/R)^2/R","why":"P = I²R: multiply by R."},{"expr":"2*U","why":"P = I²R."}],"solution":["P = I²R.","P = {=U/R}² × {R}.","P = {P} W."]}],"concept":["P = UI = I²R = U²/R."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 2 Ω resistor is connected to a 12 V supply. What power does it use?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"72 W"},{"key":"b","text":"6 W"},{"key":"c","text":"24 W"},{"key":"d","text":"288 W"}]$j$::jsonb, 'engine:PD.P2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A 2 Ω resistor is connected to a 12 V supply. What power does it use?$j$ and x.source_note = 'engine:PD.P2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = U²/R.
P = 12² / 2.
P = 72 W.

Why not the others:
- **B:** That is the current I in A.
- **C:** P = U²/R (or UI with I = U/R).
- **D:** Divide by R: P = U²/R.

> P = UI = I²R = U²/R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 12 Ω resistor is connected to a 12 V supply. What power does it use?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1728 W"},{"key":"b","text":"12 W"},{"key":"c","text":"1 W"},{"key":"d","text":"144 W"}]$j$::jsonb, 'engine:PD.P2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A 12 Ω resistor is connected to a 12 V supply. What power does it use?$j$ and x.source_note = 'engine:PD.P2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = U²/R.
P = 12² / 12.
P = 12 W.

Why not the others:
- **A:** Divide by R: P = U²/R.
- **C:** That is the current I in A.
- **D:** P = U²/R (or UI with I = U/R).

> P = UI = I²R = U²/R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 6 Ω resistor is connected to a 24 V supply. What power does it use?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3456 W"},{"key":"b","text":"4 W"},{"key":"c","text":"96 W"},{"key":"d","text":"144 W"}]$j$::jsonb, 'engine:PD.P2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A 6 Ω resistor is connected to a 24 V supply. What power does it use?$j$ and x.source_note = 'engine:PD.P2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = U²/R.
P = 24² / 6.
P = 96 W.

Why not the others:
- **A:** Divide by R: P = U²/R.
- **B:** That is the current I in A.
- **D:** P = U²/R (or UI with I = U/R).

> P = UI = I²R = U²/R.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A current of 6 A flows through a 4 Ω resistor. What power does it use?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9 W"},{"key":"b","text":"144 W"},{"key":"c","text":"24 W"},{"key":"d","text":"48 W"}]$j$::jsonb, 'engine:PD.P2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 6) and not exists (select 1 from questions x where x.body = $j$A current of 6 A flows through a 4 Ω resistor. What power does it use?$j$ and x.source_note = 'engine:PD.P2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = I²R.
P = 6² × 4.
P = 144 W.

Why not the others:
- **A:** P = I²R: multiply by R.
- **C:** That is the voltage; P = I²R.
- **D:** P = I²R.

> P = UI = I²R = U²/R.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.7.t001', pg_temp.tid('csca_phy', 2, 7), 'template', 1, $j${"kind":"template","id":"PD.P2.7.t001","topic":"P2.7","level":1,"vars":{"I":{"set":[2,4,5,8,10]},"L":{"set":[0.2,0.25,0.4,0.5]},"B":{"set":[0.1,0.2,0.3,0.4,0.5,0.6,0.8]}},"derived":{"F":"B*I*L"},"constraints":["nice(F, 'dec2')"],"variants":[{"stems":["A {L} m straight wire carrying {I} A lies perpendicular to a uniform magnetic field and feels a force of {F} N. What is the magnetic field strength B?"],"answer":"B","unit":"T","format":"dec2","distractors":[{"expr":"F*I*L","why":"B = F/(IL): divide by I and L."},{"expr":"F*I/L","why":"Both I and L go in the denominator."},{"expr":"F/I","why":"Divide by L as well."}],"solution":["B = F/(IL).","B = {F} / ({I} × {L}).","B = {B} T."]}],"concept":["Magnetic field strength: B = F/(IL), unit tesla (T = N/(A·m))."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 0.2 m straight wire carrying 4 A lies perpendicular to a uniform magnetic field and feels a force of 0.16 N. What is the magnetic field strength B?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.04 T"},{"key":"b","text":"3.2 T"},{"key":"c","text":"0.4 T"},{"key":"d","text":"0.2 T"}]$j$::jsonb, 'engine:PD.P2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$A 0.2 m straight wire carrying 4 A lies perpendicular to a uniform magnetic field and feels a force of 0.16 N. What is the magnetic field strength B?$j$ and x.source_note = 'engine:PD.P2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$B = F/(IL).
B = 0.16 / (4 × 0.2).
B = 0.2 T.

Why not the others:
- **A:** Divide by L as well.
- **B:** Both I and L go in the denominator.
- **C:** A common slip value — recheck each step.

> Magnetic field strength: B = F/(IL), unit tesla (T = N/(A·m)).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A 0.5 m straight wire carrying 5 A lies perpendicular to a uniform magnetic field and feels a force of 1.5 N. What is the magnetic field strength B?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.6 T"},{"key":"b","text":"15 T"},{"key":"c","text":"3.75 T"},{"key":"d","text":"0.3 T"}]$j$::jsonb, 'engine:PD.P2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$A 0.5 m straight wire carrying 5 A lies perpendicular to a uniform magnetic field and feels a force of 1.5 N. What is the magnetic field strength B?$j$ and x.source_note = 'engine:PD.P2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$B = F/(IL).
B = 1.5 / (5 × 0.5).
B = 0.6 T.

Why not the others:
- **B:** Both I and L go in the denominator.
- **C:** B = F/(IL): divide by I and L.
- **D:** Divide by L as well.

> Magnetic field strength: B = F/(IL), unit tesla (T = N/(A·m)).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.7.t002', pg_temp.tid('csca_phy', 2, 7), 'template', 2, $j${"kind":"template","id":"PD.P2.7.t002","topic":"P2.7","level":2,"vars":{"B":{"set":[0.2,0.4,0.5,0.8,1.2]},"S":{"set":[0.01,0.02,0.05,0.1,0.2]},"th":{"set":[0,30,60,90]}},"derived":{"P":"B*S"},"constraints":["nice(P, 'dec2') || nice(P, 'sci')"],"variants":[{"stems":["A coil of area {S} m² is placed perpendicular to a uniform field of {B} T. What is the magnetic flux through it?"],"answer":"P","unit":"Wb","format":"auto","distractors":[{"expr":"B/S","why":"Φ = BS: multiply."},{"expr":"S/B","why":"Flux = field × area."},{"expr":"0","why":"When the coil FACES the field (perpendicular to B) the flux is the largest, BS."}],"solution":["Φ = BS (coil plane ⟂ B).","Φ = {B} × {S}.","Φ = {P} Wb."]}],"concept":["Flux Φ = BS when the area is perpendicular to B; 1 T = 1 Wb/m²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A coil of area 0.2 m² is placed perpendicular to a uniform field of 0.4 T. What is the magnetic flux through it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.08 Wb"},{"key":"b","text":"0 Wb"},{"key":"c","text":"2 Wb"},{"key":"d","text":"0.5 Wb"}]$j$::jsonb, 'engine:PD.P2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$A coil of area 0.2 m² is placed perpendicular to a uniform field of 0.4 T. What is the magnetic flux through it?$j$ and x.source_note = 'engine:PD.P2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Φ = BS (coil plane ⟂ B).
Φ = 0.4 × 0.2.
Φ = 0.08 Wb.

Why not the others:
- **B:** When the coil FACES the field (perpendicular to B) the flux is the largest, BS.
- **C:** Φ = BS: multiply.
- **D:** Flux = field × area.

> Flux Φ = BS when the area is perpendicular to B; 1 T = 1 Wb/m².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A coil of area 0.1 m² is placed perpendicular to a uniform field of 1.2 T. What is the magnetic flux through it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.12 Wb"},{"key":"b","text":"0 Wb"},{"key":"c","text":"$\\frac{1}{12}$ Wb"},{"key":"d","text":"12 Wb"}]$j$::jsonb, 'engine:PD.P2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$A coil of area 0.1 m² is placed perpendicular to a uniform field of 1.2 T. What is the magnetic flux through it?$j$ and x.source_note = 'engine:PD.P2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Φ = BS (coil plane ⟂ B).
Φ = 1.2 × 0.1.
Φ = 0.12 Wb.

Why not the others:
- **B:** When the coil FACES the field (perpendicular to B) the flux is the largest, BS.
- **C:** Flux = field × area.
- **D:** Φ = BS: multiply.

> Flux Φ = BS when the area is perpendicular to B; 1 T = 1 Wb/m².$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.7.q001', pg_temp.tid('csca_phy', 2, 7), 'theory', 1, $j${"kind":"theory","id":"PD.P2.7.q001","topic":"P2.7","level":1,"stems":["Outside a bar magnet, magnetic field lines run:"],"options":["from the N pole to the S pole","from the S pole to the N pole","from N to N","in straight lines only"],"answer":0,"why_wrong":{"1":"Outside the magnet they leave N and enter S (inside they go S → N).","2":"Lines join N to S.","3":"They curve around the magnet."},"explanation":["Field lines are closed loops: N → S outside, S → N inside."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Outside a bar magnet, magnetic field lines run:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"from the S pole to the N pole"},{"key":"b","text":"from N to N"},{"key":"c","text":"from the N pole to the S pole"},{"key":"d","text":"in straight lines only"}]$j$::jsonb, 'engine:PD.P2.7.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$Outside a bar magnet, magnetic field lines run:$j$ and x.source_note = 'engine:PD.P2.7.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Field lines are closed loops: N → S outside, S → N inside.

Why not the others:
- **A:** Outside the magnet they leave N and enter S (inside they go S → N).
- **B:** Lines join N to S.
- **D:** They curve around the magnet.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.7.q002', pg_temp.tid('csca_phy', 2, 7), 'theory', 2, $j${"kind":"theory","id":"PD.P2.7.q002","topic":"P2.7","level":2,"stems":["Which unit is equal to the tesla?"],"options":["Wb/m²","Wb·m²","N·A/m","V/m"],"answer":0,"why_wrong":{"1":"Φ = BS, so B = Φ/S: weber per square metre.","2":"B = F/(IL): N/(A·m), not N·A/m.","3":"V/m is a unit of electric field."},"explanation":["1 T = 1 Wb/m² = 1 N/(A·m)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which unit is equal to the tesla?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Wb/m²"},{"key":"b","text":"Wb·m²"},{"key":"c","text":"V/m"},{"key":"d","text":"N·A/m"}]$j$::jsonb, 'engine:PD.P2.7.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$Which unit is equal to the tesla?$j$ and x.source_note = 'engine:PD.P2.7.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 T = 1 Wb/m² = 1 N/(A·m).

Why not the others:
- **B:** Φ = BS, so B = Φ/S: weber per square metre.
- **C:** V/m is a unit of electric field.
- **D:** B = F/(IL): N/(A·m), not N·A/m.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.7.q003', pg_temp.tid('csca_phy', 2, 7), 'theory', 2, $j${"kind":"theory","id":"PD.P2.7.q003","topic":"P2.7","level":2,"stems":["The magnetic field lines around a long straight current-carrying wire are:"],"options":["circles around the wire","straight lines parallel to the wire","straight lines pointing away from the wire","absent if the current is steady"],"answer":0,"why_wrong":{"1":"They loop AROUND the wire (right-hand grip rule).","2":"They don't start or end on the wire.","3":"Any current, steady or not, makes a magnetic field."},"explanation":["Right-hand grip: thumb along I, fingers curl the way B goes."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The magnetic field lines around a long straight current-carrying wire are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"straight lines pointing away from the wire"},{"key":"b","text":"straight lines parallel to the wire"},{"key":"c","text":"circles around the wire"},{"key":"d","text":"absent if the current is steady"}]$j$::jsonb, 'engine:PD.P2.7.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 7) and not exists (select 1 from questions x where x.body = $j$The magnetic field lines around a long straight current-carrying wire are:$j$ and x.source_note = 'engine:PD.P2.7.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Right-hand grip: thumb along I, fingers curl the way B goes.

Why not the others:
- **A:** They don't start or end on the wire.
- **B:** They loop AROUND the wire (right-hand grip rule).
- **D:** Any current, steady or not, makes a magnetic field.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.8.t001', pg_temp.tid('csca_phy', 2, 8), 'template', 1, $j${"kind":"template","id":"PD.P2.8.t001","topic":"P2.8","level":1,"vars":{"B":{"set":[0.2,0.4,0.5,0.6,0.8]},"I":{"set":[2,4,5,8,10]},"L":{"set":[0.1,0.2,0.25,0.4,0.5]},"th":{"set":[30,37,53,90]}},"derived":{"F":"B*I*L*sin(th)"},"constraints":["nice(F, 'dec2')"],"variants":[{"stems":["A wire of length {L} m carries {I} A perpendicular to a {B} T magnetic field. What force acts on it?"],"answer":"B*I*L","unit":"N","format":"dec2","distractors":[{"expr":"B*I/L","why":"F = BIL: multiply by L."},{"expr":"B*I*L/10","why":"Decimal slip: {B} × {I} × {L} = {=B*I*L}."},{"expr":"0","why":"A wire PERPENDICULAR to B feels the biggest force, not zero."}],"solution":["F = BIL (wire ⟂ B).","F = {B} × {I} × {L}.","F = {=B*I*L} N."]},{"stems":["A wire of length {L} m carrying {I} A makes an angle of {th}° with a {B} T uniform field. What force acts on it? (sin 37° = 0.6, sin 53° = 0.8)"],"answer":"F","unit":"N","format":"dec2","distractors":[{"expr":"B*I*L","why":"Only the part of the wire PERPENDICULAR to B counts: F = BIL sin θ."},{"expr":"B*I*L*cos(th)","why":"Use sin θ (θ is the angle between the wire and B)."},{"expr":"B*I*L*sin(th)*2","why":"F = BIL sin θ, no factor 2."}],"solution":["F = BIL sin θ.","F = {B} × {I} × {L} × sin {th}°.","F = {F} N."]}],"concept":["Ampère force F = BIL sin θ: biggest when the wire ⟂ B, zero when parallel."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of length 0.4 m carries 4 A perpendicular to a 0.8 T magnetic field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.28 N"},{"key":"b","text":"2.56 N"},{"key":"c","text":"0 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:PD.P2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$A wire of length 0.4 m carries 4 A perpendicular to a 0.8 T magnetic field. What force acts on it?$j$ and x.source_note = 'engine:PD.P2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL (wire ⟂ B).
F = 0.8 × 4 × 0.4.
F = 1.28 N.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A wire PERPENDICULAR to B feels the biggest force, not zero.
- **D:** F = BIL: multiply by L.

> Ampère force F = BIL sin θ: biggest when the wire ⟂ B, zero when parallel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of length 0.1 m carrying 10 A makes an angle of 90° with a 0.5 T uniform field. What force acts on it? (sin 37° = 0.6, sin 53° = 0.8)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb, 'engine:PD.P2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$A wire of length 0.1 m carrying 10 A makes an angle of 90° with a 0.5 T uniform field. What force acts on it? (sin 37° = 0.6, sin 53° = 0.8)$j$ and x.source_note = 'engine:PD.P2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ.
F = 0.5 × 10 × 0.1 × sin 90°.
F = 0.5 N.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** F = BIL sin θ, no factor 2.
- **C:** Use sin θ (θ is the angle between the wire and B).

> Ampère force F = BIL sin θ: biggest when the wire ⟂ B, zero when parallel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of length 0.1 m carrying 2 A makes an angle of 90° with a 0.5 T uniform field. What force acts on it? (sin 37° = 0.6, sin 53° = 0.8)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.05 N"},{"key":"b","text":"0.2 N"},{"key":"c","text":"0 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:PD.P2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$A wire of length 0.1 m carrying 2 A makes an angle of 90° with a 0.5 T uniform field. What force acts on it? (sin 37° = 0.6, sin 53° = 0.8)$j$ and x.source_note = 'engine:PD.P2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ.
F = 0.5 × 2 × 0.1 × sin 90°.
F = 0.1 N.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** F = BIL sin θ, no factor 2.
- **C:** Use sin θ (θ is the angle between the wire and B).

> Ampère force F = BIL sin θ: biggest when the wire ⟂ B, zero when parallel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A wire of length 0.25 m carries 10 A perpendicular to a 0.5 T magnetic field. What force acts on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.25 N"},{"key":"b","text":"2.5 N"},{"key":"c","text":"0 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:PD.P2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$A wire of length 0.25 m carries 10 A perpendicular to a 0.5 T magnetic field. What force acts on it?$j$ and x.source_note = 'engine:PD.P2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = BIL (wire ⟂ B).
F = 0.5 × 10 × 0.25.
F = 1.25 N.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A wire PERPENDICULAR to B feels the biggest force, not zero.
- **D:** F = BIL: multiply by L.

> Ampère force F = BIL sin θ: biggest when the wire ⟂ B, zero when parallel.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.8.q001', pg_temp.tid('csca_phy', 2, 8), 'theory', 2, $j${"kind":"theory","id":"PD.P2.8.q001","topic":"P2.8","level":2,"stems":["A current-carrying wire lies PARALLEL to a uniform magnetic field. The magnetic force on it is:"],"options":["zero","maximum","along the wire","BIL"],"answer":0,"why_wrong":{"1":"Maximum is when the wire is perpendicular to B.","2":"The force is always perpendicular to both the wire and B.","3":"BIL is only for θ = 90°; here sin 0° = 0."},"explanation":["F = BIL sin θ, and sin 0° = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A current-carrying wire lies PARALLEL to a uniform magnetic field. The magnetic force on it is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"maximum"},{"key":"b","text":"BIL"},{"key":"c","text":"along the wire"},{"key":"d","text":"zero"}]$j$::jsonb, 'engine:PD.P2.8.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$A current-carrying wire lies PARALLEL to a uniform magnetic field. The magnetic force on it is:$j$ and x.source_note = 'engine:PD.P2.8.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = BIL sin θ, and sin 0° = 0.

Why not the others:
- **A:** Maximum is when the wire is perpendicular to B.
- **B:** BIL is only for θ = 90°; here sin 0° = 0.
- **C:** The force is always perpendicular to both the wire and B.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.8.q002', pg_temp.tid('csca_phy', 2, 8), 'theory', 2, $j${"kind":"theory","id":"PD.P2.8.q002","topic":"P2.8","level":2,"stems":["The direction of the force on a current-carrying wire in a magnetic field is given by:"],"options":["the left-hand rule (it is perpendicular to both I and B)","the direction of B","the direction of the current","the right-hand grip rule"],"answer":0,"why_wrong":{"1":"The force is at 90° to B.","2":"The force is at 90° to the current.","3":"The grip rule gives the field AROUND a wire, not the force on it."},"explanation":["Left hand: First finger = Field, seCond finger = Current, thuMb = Motion (force)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The direction of the force on a current-carrying wire in a magnetic field is given by:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"the direction of the current"},{"key":"b","text":"the direction of B"},{"key":"c","text":"the right-hand grip rule"},{"key":"d","text":"the left-hand rule (it is perpendicular to both I and B)"}]$j$::jsonb, 'engine:PD.P2.8.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 8) and not exists (select 1 from questions x where x.body = $j$The direction of the force on a current-carrying wire in a magnetic field is given by:$j$ and x.source_note = 'engine:PD.P2.8.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Left hand: First finger = Field, seCond finger = Current, thuMb = Motion (force).

Why not the others:
- **A:** The force is at 90° to the current.
- **B:** The force is at 90° to B.
- **C:** The grip rule gives the field AROUND a wire, not the force on it.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.9.t001', pg_temp.tid('csca_phy', 2, 9), 'template', 2, $j${"kind":"template","id":"PD.P2.9.t001","topic":"P2.9","level":2,"vars":{"q":{"set":[1,2,3,4,5]},"v":{"set":[2,3,4,5]},"B":{"set":[0.2,0.5,1,2]}},"derived":{"F":"q*1e-6*v*1e3*B"},"constraints":["nice(F, 'sci')"],"variants":[{"stems":["A charge of {q}×10⁻⁶ C moves at {v}×10³ m/s perpendicular to a {B} T magnetic field. What is the magnetic force on it?"],"answer":"F","unit":"N","format":"sci","distractors":[{"expr":"0","why":"The force is zero only when v ∥ B. Here v ⟂ B: F = qvB."},{"expr":"q*v*B","why":"Keep the powers of ten: 10⁻⁶ × 10³ = 10⁻³."},{"expr":"q*1e-6*v*1e3/B","why":"F = qvB: multiply by B."}],"solution":["F = qvB (v ⟂ B).","F = {q}×10⁻⁶ × {v}×10³ × {B}.","F = {F} N."]}],"concept":["Lorentz force F = qvB sin θ; zero when the charge moves along B."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 1×10⁻⁶ C moves at 5×10³ m/s perpendicular to a 2 T magnetic field. What is the magnetic force on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2.5\\times10^{-3}$ N"},{"key":"b","text":"10 N"},{"key":"c","text":"$1\\times10^{-2}$ N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.body = $j$A charge of 1×10⁻⁶ C moves at 5×10³ m/s perpendicular to a 2 T magnetic field. What is the magnetic force on it?$j$ and x.source_note = 'engine:PD.P2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = qvB (v ⟂ B).
F = 1×10⁻⁶ × 5×10³ × 2.
F = $1\times10^{-2}$ N.

Why not the others:
- **A:** F = qvB: multiply by B.
- **B:** Keep the powers of ten: 10⁻⁶ × 10³ = 10⁻³.
- **D:** The force is zero only when v ∥ B. Here v ⟂ B: F = qvB.

> Lorentz force F = qvB sin θ; zero when the charge moves along B.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charge of 3×10⁻⁶ C moves at 4×10³ m/s perpendicular to a 1 T magnetic field. What is the magnetic force on it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1.2\\times10^{-2}$ N"},{"key":"b","text":"12 N"},{"key":"c","text":"$2.4\\times10^{-2}$ N"},{"key":"d","text":"0 N"}]$j$::jsonb, 'engine:PD.P2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.body = $j$A charge of 3×10⁻⁶ C moves at 4×10³ m/s perpendicular to a 1 T magnetic field. What is the magnetic force on it?$j$ and x.source_note = 'engine:PD.P2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = qvB (v ⟂ B).
F = 3×10⁻⁶ × 4×10³ × 1.
F = $1.2\times10^{-2}$ N.

Why not the others:
- **B:** Keep the powers of ten: 10⁻⁶ × 10³ = 10⁻³.
- **C:** A common slip value — recheck each step.
- **D:** The force is zero only when v ∥ B. Here v ⟂ B: F = qvB.

> Lorentz force F = qvB sin θ; zero when the charge moves along B.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.9.q001', pg_temp.tid('csca_phy', 2, 9), 'theory', 2, $j${"kind":"theory","id":"PD.P2.9.q001","topic":"P2.9","level":2,"stems":["A charged particle moves in a uniform magnetic field with its velocity perpendicular to B. Its speed:"],"options":["stays the same (it moves in a circle)","increases","decreases","becomes zero"],"answer":0,"why_wrong":{"1":"The magnetic force is always ⟂ to v, so it does no work.","2":"No work → no change in kinetic energy.","3":"It keeps moving, turning in a circle."},"explanation":["The Lorentz force only changes the DIRECTION of motion: uniform circular motion."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves in a uniform magnetic field with its velocity perpendicular to B. Its speed:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"decreases"},{"key":"b","text":"stays the same (it moves in a circle)"},{"key":"c","text":"becomes zero"},{"key":"d","text":"increases"}]$j$::jsonb, 'engine:PD.P2.9.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.body = $j$A charged particle moves in a uniform magnetic field with its velocity perpendicular to B. Its speed:$j$ and x.source_note = 'engine:PD.P2.9.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$The Lorentz force only changes the DIRECTION of motion: uniform circular motion.

Why not the others:
- **A:** No work → no change in kinetic energy.
- **C:** It keeps moving, turning in a circle.
- **D:** The magnetic force is always ⟂ to v, so it does no work.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.9.q002', pg_temp.tid('csca_phy', 2, 9), 'theory', 1, $j${"kind":"theory","id":"PD.P2.9.q002","topic":"P2.9","level":1,"stems":["A charged particle moves PARALLEL to a uniform magnetic field. The magnetic force on it:"],"options":["is zero","is qvB","makes it move in a circle","speeds it up"],"answer":0,"why_wrong":{"1":"qvB is for v ⟂ B; here sin 0° = 0.","2":"No force, so it keeps going straight.","3":"Magnetic forces never do work."},"explanation":["F = qvB sin θ and θ = 0°."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A charged particle moves PARALLEL to a uniform magnetic field. The magnetic force on it:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"speeds it up"},{"key":"b","text":"is zero"},{"key":"c","text":"makes it move in a circle"},{"key":"d","text":"is qvB"}]$j$::jsonb, 'engine:PD.P2.9.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 9) and not exists (select 1 from questions x where x.body = $j$A charged particle moves PARALLEL to a uniform magnetic field. The magnetic force on it:$j$ and x.source_note = 'engine:PD.P2.9.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = qvB sin θ and θ = 0°.

Why not the others:
- **A:** Magnetic forces never do work.
- **C:** No force, so it keeps going straight.
- **D:** qvB is for v ⟂ B; here sin 0° = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.10.t001', pg_temp.tid('csca_phy', 2, 10), 'template', 2, $j${"kind":"template","id":"PD.P2.10.t001","topic":"P2.10","level":2,"vars":{"B":{"set":[0.2,0.4,0.5]},"L":{"set":[0.2,0.4,0.5]},"v":{"set":[2,4,5,10]},"R":{"set":[0.5,1,2,4]}},"derived":{"e":"B*L*v","I":"B*L*v/R","F":"B*(B*L*v/R)*L"},"constraints":["nice(e, 'dec2')","nice(I, 'dec2')","nice(F, 'dec2')"],"variants":[{"stems":["A rod of length {L} m moves at {v} m/s perpendicular to a {B} T magnetic field. What emf is induced across it?"],"answer":"e","unit":"V","format":"dec2","distractors":[{"expr":"B*L/v","why":"ε = BLv: multiply by the speed."},{"expr":"B*v","why":"Include the length: ε = BLv."},{"expr":"B*L*v^2","why":"v is not squared."}],"solution":["ε = BLv.","ε = {B} × {L} × {v}.","ε = {e} V."]},{"stems":["A rod (length {L} m) slides on rails at a steady {v} m/s through a {B} T field. The circuit's total resistance is {R} Ω. What force is needed to keep the rod moving at constant speed?"],"answer":"F","unit":"N","format":"dec2","distractors":[{"expr":"0","why":"The induced current feels a magnetic force that OPPOSES the motion; it must be balanced."},{"expr":"B*L*v/R","why":"That is the current I; the force is F = BIL."},{"expr":"B*L*v","why":"That is the emf; find I = ε/R, then F = BIL."}],"solution":["ε = BLv = {e} V.","I = ε/R = {I} A.","Opposing force F = BIL = {B} × {I} × {L} = {F} N, so the pull must also be {F} N."]}],"concept":["A moving rod is a generator: ε = BLv, and the induced current brakes the rod (Lenz)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod (length 0.4 m) slides on rails at a steady 4 m/s through a 0.5 T field. The circuit's total resistance is 4 Ω. What force is needed to keep the rod moving at constant speed?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 N"},{"key":"b","text":"0 N"},{"key":"c","text":"0.04 N"},{"key":"d","text":"0.8 N"}]$j$::jsonb, 'engine:PD.P2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$A rod (length 0.4 m) slides on rails at a steady 4 m/s through a 0.5 T field. The circuit's total resistance is 4 Ω. What force is needed to keep the rod moving at constant speed?$j$ and x.source_note = 'engine:PD.P2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = BLv = 0.8 V.
I = ε/R = 0.2 A.
Opposing force F = BIL = 0.5 × 0.2 × 0.4 = 0.04 N, so the pull must also be 0.04 N.

Why not the others:
- **A:** That is the current I; the force is F = BIL.
- **B:** The induced current feels a magnetic force that OPPOSES the motion; it must be balanced.
- **D:** That is the emf; find I = ε/R, then F = BIL.

> A moving rod is a generator: ε = BLv, and the induced current brakes the rod (Lenz).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod of length 0.5 m moves at 2 m/s perpendicular to a 0.2 T magnetic field. What emf is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2 V"},{"key":"b","text":"0.4 V"},{"key":"c","text":"0.05 V"},{"key":"d","text":"0.1 V"}]$j$::jsonb, 'engine:PD.P2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$A rod of length 0.5 m moves at 2 m/s perpendicular to a 0.2 T magnetic field. What emf is induced across it?$j$ and x.source_note = 'engine:PD.P2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = BLv.
ε = 0.2 × 0.5 × 2.
ε = 0.2 V.

Why not the others:
- **B:** Include the length: ε = BLv.
- **C:** ε = BLv: multiply by the speed.
- **D:** A common slip value — recheck each step.

> A moving rod is a generator: ε = BLv, and the induced current brakes the rod (Lenz).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod (length 0.2 m) slides on rails at a steady 10 m/s through a 0.5 T field. The circuit's total resistance is 1 Ω. What force is needed to keep the rod moving at constant speed?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:PD.P2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$A rod (length 0.2 m) slides on rails at a steady 10 m/s through a 0.5 T field. The circuit's total resistance is 1 Ω. What force is needed to keep the rod moving at constant speed?$j$ and x.source_note = 'engine:PD.P2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = BLv = 1 V.
I = ε/R = 1 A.
Opposing force F = BIL = 0.5 × 1 × 0.2 = 0.1 N, so the pull must also be 0.1 N.

Why not the others:
- **A:** The induced current feels a magnetic force that OPPOSES the motion; it must be balanced.
- **B:** That is the current I; the force is F = BIL.
- **C:** A common slip value — recheck each step.

> A moving rod is a generator: ε = BLv, and the induced current brakes the rod (Lenz).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A rod of length 0.4 m moves at 2 m/s perpendicular to a 0.5 T magnetic field. What emf is induced across it?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.1 V"},{"key":"c","text":"0.8 V"},{"key":"d","text":"0.4 V"}]$j$::jsonb, 'engine:PD.P2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$A rod of length 0.4 m moves at 2 m/s perpendicular to a 0.5 T magnetic field. What emf is induced across it?$j$ and x.source_note = 'engine:PD.P2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = BLv.
ε = 0.5 × 0.4 × 2.
ε = 0.4 V.

Why not the others:
- **A:** Include the length: ε = BLv.
- **B:** ε = BLv: multiply by the speed.
- **C:** v is not squared.

> A moving rod is a generator: ε = BLv, and the induced current brakes the rod (Lenz).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.10.t002', pg_temp.tid('csca_phy', 2, 10), 'template', 2, $j${"kind":"template","id":"PD.P2.10.t002","topic":"P2.10","level":2,"vars":{"N":{"set":[10,20,50,100,200]},"dP":{"set":[0.01,0.02,0.04,0.05,0.1]},"t":{"set":[0.1,0.2,0.5,1]}},"derived":{"e":"N*dP/t"},"constraints":["nice(e, 'dec1')"],"variants":[{"stems":["The flux through a {N}-turn coil changes by {dP} Wb in {t} s. What average emf is induced?"],"answer":"e","unit":"V","format":"dec1","distractors":[{"expr":"dP/t","why":"Multiply by the number of turns N."},{"expr":"N*dP*t","why":"ε = NΔΦ/Δt: divide by the time."},{"expr":"N*t/dP","why":"ε = N × ΔΦ ÷ Δt."}],"solution":["ε = N ΔΦ/Δt.","ε = {N} × {dP} / {t}.","ε = {e} V."]}],"concept":["Faraday: emf = rate of change of flux linkage, ε = NΔΦ/Δt."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 20-turn coil changes by 0.05 Wb in 1 s. What average emf is induced?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"400 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.5 V"}]$j$::jsonb, 'engine:PD.P2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$The flux through a 20-turn coil changes by 0.05 Wb in 1 s. What average emf is induced?$j$ and x.source_note = 'engine:PD.P2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = N ΔΦ/Δt.
ε = 20 × 0.05 / 1.
ε = 1 V.

Why not the others:
- **B:** ε = N × ΔΦ ÷ Δt.
- **C:** A common slip value — recheck each step.
- **D:** A common slip value — recheck each step.

> Faraday: emf = rate of change of flux linkage, ε = NΔΦ/Δt.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The flux through a 100-turn coil changes by 0.1 Wb in 0.2 s. What average emf is induced?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 V"},{"key":"b","text":"50 V"},{"key":"c","text":"2 V"},{"key":"d","text":"0.5 V"}]$j$::jsonb, 'engine:PD.P2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$The flux through a 100-turn coil changes by 0.1 Wb in 0.2 s. What average emf is induced?$j$ and x.source_note = 'engine:PD.P2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N ΔΦ/Δt.
ε = 100 × 0.1 / 0.2.
ε = 50 V.

Why not the others:
- **A:** ε = N × ΔΦ ÷ Δt.
- **C:** ε = NΔΦ/Δt: divide by the time.
- **D:** Multiply by the number of turns N.

> Faraday: emf = rate of change of flux linkage, ε = NΔΦ/Δt.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.10.q001', pg_temp.tid('csca_phy', 2, 10), 'theory', 2, $j${"kind":"theory","id":"PD.P2.10.q001","topic":"P2.10","level":2,"stems":["An emf is induced in a closed coil when:"],"options":["the magnetic flux through it changes","there is a strong steady magnetic field through it","a steady current flows in it","it is made of iron"],"answer":0,"why_wrong":{"1":"A STEADY field gives no change in flux, so no emf.","2":"A steady current is not induction.","3":"The material doesn't matter; changing flux does."},"explanation":["No change of flux → no induced emf."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An emf is induced in a closed coil when:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"it is made of iron"},{"key":"b","text":"there is a strong steady magnetic field through it"},{"key":"c","text":"a steady current flows in it"},{"key":"d","text":"the magnetic flux through it changes"}]$j$::jsonb, 'engine:PD.P2.10.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 10) and not exists (select 1 from questions x where x.body = $j$An emf is induced in a closed coil when:$j$ and x.source_note = 'engine:PD.P2.10.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$No change of flux → no induced emf.

Why not the others:
- **A:** The material doesn't matter; changing flux does.
- **B:** A STEADY field gives no change in flux, so no emf.
- **C:** A steady current is not induction.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.11.q001', pg_temp.tid('csca_phy', 2, 11), 'theory', 2, $j${"kind":"theory","id":"PD.P2.11.q001","topic":"P2.11","level":2,"stems":["The N pole of a magnet is pushed towards a coil. The induced current in the coil makes:"],"options":["an N pole facing the magnet, opposing its approach","an S pole facing the magnet, pulling it in","no magnetic field","a field that helps the magnet move faster"],"answer":0,"why_wrong":{"1":"That would help the change — energy for free. Lenz: oppose the change.","2":"The induced current always makes a field.","3":"Lenz's law: the induced effect OPPOSES its cause."},"explanation":["Approaching N → coil face becomes N to push back."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The N pole of a magnet is pushed towards a coil. The induced current in the coil makes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"no magnetic field"},{"key":"b","text":"an N pole facing the magnet, opposing its approach"},{"key":"c","text":"a field that helps the magnet move faster"},{"key":"d","text":"an S pole facing the magnet, pulling it in"}]$j$::jsonb, 'engine:PD.P2.11.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 11) and not exists (select 1 from questions x where x.body = $j$The N pole of a magnet is pushed towards a coil. The induced current in the coil makes:$j$ and x.source_note = 'engine:PD.P2.11.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Approaching N → coil face becomes N to push back.

Why not the others:
- **A:** The induced current always makes a field.
- **C:** Lenz's law: the induced effect OPPOSES its cause.
- **D:** That would help the change — energy for free. Lenz: oppose the change.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.11.q002', pg_temp.tid('csca_phy', 2, 11), 'theory', 3, $j${"kind":"theory","id":"PD.P2.11.q002","topic":"P2.11","level":3,"stems":["The N pole of a magnet is pulled AWAY from a coil. The induced current makes the near face of the coil:"],"options":["an S pole, attracting the magnet (opposing its departure)","an N pole, repelling the magnet","no pole at all","an N pole, attracting the magnet"],"answer":0,"why_wrong":{"1":"Repelling would help it leave; the induced field opposes the CHANGE (the decrease).","2":"Changing flux always induces a current.","3":"An N pole cannot attract an N pole."},"explanation":["Lenz opposes the CHANGE: when flux decreases, the induced field points the same way to keep it."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The N pole of a magnet is pulled AWAY from a coil. The induced current makes the near face of the coil:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"an N pole, repelling the magnet"},{"key":"b","text":"no pole at all"},{"key":"c","text":"an N pole, attracting the magnet"},{"key":"d","text":"an S pole, attracting the magnet (opposing its departure)"}]$j$::jsonb, 'engine:PD.P2.11.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 11) and not exists (select 1 from questions x where x.body = $j$The N pole of a magnet is pulled AWAY from a coil. The induced current makes the near face of the coil:$j$ and x.source_note = 'engine:PD.P2.11.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Lenz opposes the CHANGE: when flux decreases, the induced field points the same way to keep it.

Why not the others:
- **A:** Repelling would help it leave; the induced field opposes the CHANGE (the decrease).
- **B:** Changing flux always induces a current.
- **C:** An N pole cannot attract an N pole.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.11.q003', pg_temp.tid('csca_phy', 2, 11), 'theory', 2, $j${"kind":"theory","id":"PD.P2.11.q003","topic":"P2.11","level":2,"stems":["Lenz's law is a consequence of the conservation of:"],"options":["energy","charge","momentum","mass"],"answer":0,"why_wrong":{"1":"Charge conservation gives Kirchhoff's current rule.","2":"Not momentum.","3":"Not mass."},"explanation":["If the induced current helped the change, we'd get energy from nothing."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Lenz's law is a consequence of the conservation of:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"momentum"},{"key":"b","text":"energy"},{"key":"c","text":"mass"},{"key":"d","text":"charge"}]$j$::jsonb, 'engine:PD.P2.11.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 11) and not exists (select 1 from questions x where x.body = $j$Lenz's law is a consequence of the conservation of:$j$ and x.source_note = 'engine:PD.P2.11.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$If the induced current helped the change, we'd get energy from nothing.

Why not the others:
- **A:** Not momentum.
- **C:** Not mass.
- **D:** Charge conservation gives Kirchhoff's current rule.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P2.11.q004', pg_temp.tid('csca_phy', 2, 11), 'theory', 3, $j${"kind":"theory","id":"PD.P2.11.q004","topic":"P2.11","level":3,"stems":["A metal rod slides along rails in a magnetic field and an induced current flows. The magnetic force on the rod:"],"options":["opposes its motion","pushes it forward","is zero","acts along the rod"],"answer":0,"why_wrong":{"1":"That would break energy conservation (Lenz).","2":"A current in a field feels F = BIL.","3":"The force is ⟂ to the rod (and to B)."},"explanation":["Lenz: the force on the induced current brakes the motion — an external force is needed to keep a constant speed."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A metal rod slides along rails in a magnetic field and an induced current flows. The magnetic force on the rod:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"pushes it forward"},{"key":"b","text":"opposes its motion"},{"key":"c","text":"is zero"},{"key":"d","text":"acts along the rod"}]$j$::jsonb, 'engine:PD.P2.11.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 2, 11) and not exists (select 1 from questions x where x.body = $j$A metal rod slides along rails in a magnetic field and an induced current flows. The magnetic force on the rod:$j$ and x.source_note = 'engine:PD.P2.11.q004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Lenz: the force on the induced current brakes the motion — an external force is needed to keep a constant speed.

Why not the others:
- **A:** That would break energy conservation (Lenz).
- **C:** A current in a field feels F = BIL.
- **D:** The force is ⟂ to the rod (and to B).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.1.t001', pg_temp.tid('csca_phy', 0, 1), 'template', 1, $j${"kind":"template","id":"PD.P0.1.t001","topic":"P0.1","level":1,"vars":{"v":{"set":[18,36,54,72,90,108,144]}},"derived":{"ms":"v/3.6"},"variants":[{"stems":["A car moves at {v} km/h. What is its speed in m/s?"],"answer":"ms","unit":"m/s","format":"int","distractors":[{"expr":"v*3.6","why":"km/h → m/s: DIVIDE by 3.6 (×1000 m ÷ 3600 s)."},{"expr":"v/36","why":"Divide by 3.6, not 36."},{"expr":"v*1000/60","why":"An hour has 3600 s, not 60."}],"solution":["1 km/h = 1000 m / 3600 s = 1/3.6 m/s.","{v} ÷ 3.6 = {ms} m/s."]},{"stems":["A train moves at {ms} m/s. What is its speed in km/h?"],"answer":"v","unit":"km/h","format":"int","distractors":[{"expr":"ms/3.6","why":"m/s → km/h: MULTIPLY by 3.6."},{"expr":"ms*36","why":"Multiply by 3.6, not 36."},{"expr":"ms*60","why":"× 3600 s ÷ 1000 m = × 3.6."}],"solution":["1 m/s = 3.6 km/h.","{ms} × 3.6 = {v} km/h."]}],"concept":["km/h ÷ 3.6 = m/s; m/s × 3.6 = km/h (36 km/h = 10 m/s)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A car moves at 18 km/h. What is its speed in m/s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 m/s"},{"key":"b","text":"5 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:PD.P0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$A car moves at 18 km/h. What is its speed in m/s?$j$ and x.source_note = 'engine:PD.P0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1 km/h = 1000 m / 3600 s = 1/3.6 m/s.
18 ÷ 3.6 = 5 m/s.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** An hour has 3600 s, not 60.
- **D:** A common slip value — recheck each step.

> km/h ÷ 3.6 = m/s; m/s × 3.6 = km/h (36 km/h = 10 m/s).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A train moves at 40 m/s. What is its speed in km/h?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2400 km/h"},{"key":"b","text":"288 km/h"},{"key":"c","text":"1440 km/h"},{"key":"d","text":"144 km/h"}]$j$::jsonb, 'engine:PD.P0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$A train moves at 40 m/s. What is its speed in km/h?$j$ and x.source_note = 'engine:PD.P0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1 m/s = 3.6 km/h.
40 × 3.6 = 144 km/h.

Why not the others:
- **A:** × 3600 s ÷ 1000 m = × 3.6.
- **B:** A common slip value — recheck each step.
- **C:** Multiply by 3.6, not 36.

> km/h ÷ 3.6 = m/s; m/s × 3.6 = km/h (36 km/h = 10 m/s).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A car moves at 108 km/h. What is its speed in m/s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"30 m/s"},{"key":"b","text":"3 m/s"},{"key":"c","text":"60 m/s"},{"key":"d","text":"1800 m/s"}]$j$::jsonb, 'engine:PD.P0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$A car moves at 108 km/h. What is its speed in m/s?$j$ and x.source_note = 'engine:PD.P0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1 km/h = 1000 m / 3600 s = 1/3.6 m/s.
108 ÷ 3.6 = 30 m/s.

Why not the others:
- **B:** Divide by 3.6, not 36.
- **C:** A common slip value — recheck each step.
- **D:** An hour has 3600 s, not 60.

> km/h ÷ 3.6 = m/s; m/s × 3.6 = km/h (36 km/h = 10 m/s).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A car moves at 18 km/h. What is its speed in m/s?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"10 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"5 m/s"}]$j$::jsonb, 'engine:PD.P0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$A car moves at 18 km/h. What is its speed in m/s?$j$ and x.source_note = 'engine:PD.P0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1 km/h = 1000 m / 3600 s = 1/3.6 m/s.
18 ÷ 3.6 = 5 m/s.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** An hour has 3600 s, not 60.

> km/h ÷ 3.6 = m/s; m/s × 3.6 = km/h (36 km/h = 10 m/s).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.1.q001', pg_temp.tid('csca_phy', 0, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P0.1.q001","topic":"P0.1","level":1,"stems":["Which of these is a BASE SI unit?"],"options":["kilogram","newton","joule","watt"],"answer":0,"why_wrong":{"1":"N = kg·m/s² is derived.","2":"J = N·m is derived.","3":"W = J/s is derived."},"explanation":["The 7 base units: m, kg, s, A, K, mol, cd. Everything else is built from them."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of these is a BASE SI unit?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"newton"},{"key":"b","text":"watt"},{"key":"c","text":"joule"},{"key":"d","text":"kilogram"}]$j$::jsonb, 'engine:PD.P0.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$Which of these is a BASE SI unit?$j$ and x.source_note = 'engine:PD.P0.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$The 7 base units: m, kg, s, A, K, mol, cd. Everything else is built from them.

Why not the others:
- **A:** N = kg·m/s² is derived.
- **B:** W = J/s is derived.
- **C:** J = N·m is derived.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.1.q002', pg_temp.tid('csca_phy', 0, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P0.1.q002","topic":"P0.1","level":1,"stems":["The newton (N) in base SI units is:"],"options":["kg·m/s²","kg·m/s","kg·m²/s²","kg/(m·s²)"],"answer":0,"why_wrong":{"1":"kg·m/s is momentum.","2":"kg·m²/s² is the joule.","3":"That is the pascal (N/m²)."},"explanation":["F = ma → kg × m/s²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The newton (N) in base SI units is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"kg·m/s²"},{"key":"b","text":"kg/(m·s²)"},{"key":"c","text":"kg·m/s"},{"key":"d","text":"kg·m²/s²"}]$j$::jsonb, 'engine:PD.P0.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$The newton (N) in base SI units is:$j$ and x.source_note = 'engine:PD.P0.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = ma → kg × m/s².

Why not the others:
- **B:** That is the pascal (N/m²).
- **C:** kg·m/s is momentum.
- **D:** kg·m²/s² is the joule.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.1.q003', pg_temp.tid('csca_phy', 0, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P0.1.q003","topic":"P0.1","level":1,"stems":["5 mA written in amperes is:"],"options":["$5\\times10^{-3}$ A","$5\\times10^{-6}$ A","$5\\times10^{3}$ A","$5\\times10^{-2}$ A"],"answer":0,"why_wrong":{"1":"μ (micro) is 10⁻⁶; m (milli) is 10⁻³.","2":"k (kilo) is 10³.","3":"c (centi) is 10⁻²."},"explanation":["Prefixes: k 10³, m 10⁻³, μ 10⁻⁶, n 10⁻⁹."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 mA written in amperes is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$5\\times10^{-6}$ A"},{"key":"b","text":"$5\\times10^{-2}$ A"},{"key":"c","text":"$5\\times10^{-3}$ A"},{"key":"d","text":"$5\\times10^{3}$ A"}]$j$::jsonb, 'engine:PD.P0.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 1) and not exists (select 1 from questions x where x.body = $j$5 mA written in amperes is:$j$ and x.source_note = 'engine:PD.P0.1.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Prefixes: k 10³, m 10⁻³, μ 10⁻⁶, n 10⁻⁹.

Why not the others:
- **A:** μ (micro) is 10⁻⁶; m (milli) is 10⁻³.
- **B:** c (centi) is 10⁻².
- **D:** k (kilo) is 10³.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.2.t001', pg_temp.tid('csca_phy', 0, 2), 'template', 1, $j${"kind":"template","id":"PD.P0.2.t001","topic":"P0.2","level":1,"vars":{"k":{"set":[2,3,4,5,6,10]},"th":{"set":[37,53]}},"derived":{"F":"5*k","Fx":"5*k*cos(th)","Fy":"5*k*sin(th)"},"variants":[{"stems":["A force of {F} N acts at {th}° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)"],"answer":"Fx","unit":"N","format":"int","distractors":[{"expr":"Fy","why":"The horizontal part uses cos θ (θ measured from the horizontal)."},{"expr":"F","why":"Only part of the force acts sideways: F cos θ."},{"expr":"Fx+Fy","why":"Components are not added like that."}],"solution":["F_x = F cos θ.","F_x = {F} × cos {th}°.","F_x = {Fx} N."]},{"stems":["Two perpendicular forces of {Fx} N and {Fy} N act on a point. What is the size of their resultant?"],"answer":"F","unit":"N","format":"int","distractors":[{"expr":"Fx+Fy","why":"Perpendicular vectors add by Pythagoras, not by adding sizes."},{"expr":"abs(Fx-Fy)","why":"That is for OPPOSITE forces."},{"expr":"Fx^2+Fy^2","why":"Take the square root."}],"solution":["R = √(F₁² + F₂²).","R = √({Fx}² + {Fy}²) = √{=Fx^2+Fy^2}.","R = {F} N."]}],"concept":["Resolve: F cos θ along the angle's side, F sin θ across. Perpendicular parts combine by Pythagoras."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A force of 50 N acts at 37° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"70 N"},{"key":"b","text":"30 N"},{"key":"c","text":"40 N"},{"key":"d","text":"50 N"}]$j$::jsonb, 'engine:PD.P0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$A force of 50 N acts at 37° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$ and x.source_note = 'engine:PD.P0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F_x = F cos θ.
F_x = 50 × cos 37°.
F_x = 40 N.

Why not the others:
- **A:** Components are not added like that.
- **B:** The horizontal part uses cos θ (θ measured from the horizontal).
- **D:** Only part of the force acts sideways: F cos θ.

> Resolve: F cos θ along the angle's side, F sin θ across. Perpendicular parts combine by Pythagoras.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two perpendicular forces of 12 N and 9 N act on a point. What is the size of their resultant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"225 N"},{"key":"b","text":"15 N"},{"key":"c","text":"21 N"},{"key":"d","text":"3 N"}]$j$::jsonb, 'engine:PD.P0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$Two perpendicular forces of 12 N and 9 N act on a point. What is the size of their resultant?$j$ and x.source_note = 'engine:PD.P0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(F₁² + F₂²).
R = √(12² + 9²) = √225.
R = 15 N.

Why not the others:
- **A:** Take the square root.
- **C:** Perpendicular vectors add by Pythagoras, not by adding sizes.
- **D:** That is for OPPOSITE forces.

> Resolve: F cos θ along the angle's side, F sin θ across. Perpendicular parts combine by Pythagoras.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A force of 15 N acts at 53° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"21 N"},{"key":"b","text":"9 N"},{"key":"c","text":"15 N"},{"key":"d","text":"12 N"}]$j$::jsonb, 'engine:PD.P0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$A force of 15 N acts at 53° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$ and x.source_note = 'engine:PD.P0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F_x = F cos θ.
F_x = 15 × cos 53°.
F_x = 9 N.

Why not the others:
- **A:** Components are not added like that.
- **C:** Only part of the force acts sideways: F cos θ.
- **D:** The horizontal part uses cos θ (θ measured from the horizontal).

> Resolve: F cos θ along the angle's side, F sin θ across. Perpendicular parts combine by Pythagoras.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A force of 25 N acts at 37° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15 N"},{"key":"b","text":"25 N"},{"key":"c","text":"20 N"},{"key":"d","text":"35 N"}]$j$::jsonb, 'engine:PD.P0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$A force of 25 N acts at 37° above the horizontal. What is its horizontal component? (sin 37° = 0.6, cos 37° = 0.8)$j$ and x.source_note = 'engine:PD.P0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F_x = F cos θ.
F_x = 25 × cos 37°.
F_x = 20 N.

Why not the others:
- **A:** The horizontal part uses cos θ (θ measured from the horizontal).
- **B:** Only part of the force acts sideways: F cos θ.
- **D:** Components are not added like that.

> Resolve: F cos θ along the angle's side, F sin θ across. Perpendicular parts combine by Pythagoras.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.2.t002', pg_temp.tid('csca_phy', 0, 2), 'template', 2, $j${"kind":"template","id":"PD.P0.2.t002","topic":"P0.2","level":2,"vars":{"A":{"int":[2,12]},"B":{"int":[2,12]}},"variants":[{"stems":["Two forces of {A} N and {B} N act on the same point. Which value could NOT be the size of their resultant?"],"answer":"A+B+1","unit":"N","format":"int","distractors":[{"expr":"A+B","why":"A + B is possible: both in the same direction (the maximum)."},{"expr":"abs(A-B)+1","why":"Anything from |A − B| to A + B is possible."},{"expr":"max(A,B)","why":"It lies between |A − B| and A + B, so it is possible."}],"solution":["The resultant lies between |A − B| = {=abs(A-B)} N and A + B = {=A+B} N.","{=A+B+1} N is above the maximum, so it is impossible."]}],"constraints":["A != B","abs(A-B)+1 < max(A,B)"],"concept":["|A − B| ≤ R ≤ A + B."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two forces of 2 N and 9 N act on the same point. Which value could NOT be the size of their resultant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 N"},{"key":"b","text":"8 N"},{"key":"c","text":"9 N"},{"key":"d","text":"11 N"}]$j$::jsonb, 'engine:PD.P0.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$Two forces of 2 N and 9 N act on the same point. Which value could NOT be the size of their resultant?$j$ and x.source_note = 'engine:PD.P0.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$The resultant lies between |A − B| = 7 N and A + B = 11 N.
12 N is above the maximum, so it is impossible.

Why not the others:
- **B:** Anything from |A − B| to A + B is possible.
- **C:** It lies between |A − B| and A + B, so it is possible.
- **D:** A + B is possible: both in the same direction (the maximum).

> |A − B| ≤ R ≤ A + B.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two forces of 7 N and 3 N act on the same point. Which value could NOT be the size of their resultant?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"11 N"},{"key":"c","text":"10 N"},{"key":"d","text":"7 N"}]$j$::jsonb, 'engine:PD.P0.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 2) and not exists (select 1 from questions x where x.body = $j$Two forces of 7 N and 3 N act on the same point. Which value could NOT be the size of their resultant?$j$ and x.source_note = 'engine:PD.P0.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$The resultant lies between |A − B| = 4 N and A + B = 10 N.
11 N is above the maximum, so it is impossible.

Why not the others:
- **A:** Anything from |A − B| to A + B is possible.
- **C:** A + B is possible: both in the same direction (the maximum).
- **D:** It lies between |A − B| and A + B, so it is possible.

> |A − B| ≤ R ≤ A + B.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.3.q001', pg_temp.tid('csca_phy', 0, 3), 'theory', 1, $j${"kind":"theory","id":"PD.P0.3.q001","topic":"P0.3","level":1,"stems":["On a velocity–time graph, the AREA under the line gives:"],"options":["the displacement","the acceleration","the velocity","the force"],"answer":0,"why_wrong":{"1":"Acceleration is the SLOPE of v–t.","2":"Velocity is read straight off the axis.","3":"Force is not on this graph."},"explanation":["v–t: slope = a, area = displacement."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On a velocity–time graph, the AREA under the line gives:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the velocity"},{"key":"b","text":"the acceleration"},{"key":"c","text":"the displacement"},{"key":"d","text":"the force"}]$j$::jsonb, 'engine:PD.P0.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 3) and not exists (select 1 from questions x where x.body = $j$On a velocity–time graph, the AREA under the line gives:$j$ and x.source_note = 'engine:PD.P0.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v–t: slope = a, area = displacement.

Why not the others:
- **A:** Velocity is read straight off the axis.
- **B:** Acceleration is the SLOPE of v–t.
- **D:** Force is not on this graph.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.3.q002', pg_temp.tid('csca_phy', 0, 3), 'theory', 1, $j${"kind":"theory","id":"PD.P0.3.q002","topic":"P0.3","level":1,"stems":["On a displacement–time graph, the SLOPE gives:"],"options":["the velocity","the acceleration","the distance","the time"],"answer":0,"why_wrong":{"1":"Acceleration is the slope of a v–t graph.","2":"Distance is read from the axis.","3":"Time is the horizontal axis."},"explanation":["Slope = rise ÷ run = Δx/Δt = velocity."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On a displacement–time graph, the SLOPE gives:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"the velocity"},{"key":"b","text":"the time"},{"key":"c","text":"the distance"},{"key":"d","text":"the acceleration"}]$j$::jsonb, 'engine:PD.P0.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 3) and not exists (select 1 from questions x where x.body = $j$On a displacement–time graph, the SLOPE gives:$j$ and x.source_note = 'engine:PD.P0.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Slope = rise ÷ run = Δx/Δt = velocity.

Why not the others:
- **B:** Time is the horizontal axis.
- **C:** Distance is read from the axis.
- **D:** Acceleration is the slope of a v–t graph.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P0.3.q003', pg_temp.tid('csca_phy', 0, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P0.3.q003","topic":"P0.3","level":2,"stems":["On a force–time graph, the area under the line gives:"],"options":["the impulse (change of momentum)","the work done","the power","the acceleration"],"answer":0,"why_wrong":{"1":"Work is the area under a force–DISTANCE graph.","2":"Power is energy per second.","3":"Not an area here."},"explanation":["Area of F–t = Ft = impulse = Δp."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On a force–time graph, the area under the line gives:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"the work done"},{"key":"b","text":"the impulse (change of momentum)"},{"key":"c","text":"the acceleration"},{"key":"d","text":"the power"}]$j$::jsonb, 'engine:PD.P0.3.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 0, 3) and not exists (select 1 from questions x where x.body = $j$On a force–time graph, the area under the line gives:$j$ and x.source_note = 'engine:PD.P0.3.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Area of F–t = Ft = impulse = Δp.

Why not the others:
- **A:** Work is the area under a force–DISTANCE graph.
- **C:** Not an area here.
- **D:** Power is energy per second.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.1.q001', pg_temp.tid('csca_phy', 3, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P3.1.q001","topic":"P3.1","level":1,"stems":["When the temperature of an ideal gas rises, the average kinetic energy of its molecules:"],"options":["increases","decreases","stays the same","depends on the kind of gas"],"answer":0,"why_wrong":{"1":"Hotter → faster on average.","2":"Temperature MEASURES the average KE.","3":"At the same T every ideal gas has the same average KE."},"explanation":["Temperature is a measure of the average kinetic energy of the molecules."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$When the temperature of an ideal gas rises, the average kinetic energy of its molecules:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"decreases"},{"key":"b","text":"stays the same"},{"key":"c","text":"depends on the kind of gas"},{"key":"d","text":"increases"}]$j$::jsonb, 'engine:PD.P3.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 1) and not exists (select 1 from questions x where x.body = $j$When the temperature of an ideal gas rises, the average kinetic energy of its molecules:$j$ and x.source_note = 'engine:PD.P3.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Temperature is a measure of the average kinetic energy of the molecules.

Why not the others:
- **A:** Hotter → faster on average.
- **B:** Temperature MEASURES the average KE.
- **C:** At the same T every ideal gas has the same average KE.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.1.q002', pg_temp.tid('csca_phy', 3, 1), 'theory', 2, $j${"kind":"theory","id":"PD.P3.1.q002","topic":"P3.1","level":2,"stems":["Brownian motion of pollen grains in water shows that:"],"options":["water molecules move randomly and never stop","pollen grains are alive","water molecules are at rest","gravity acts on the pollen"],"answer":0,"why_wrong":{"1":"Dead dust shows the same motion.","2":"Then the grains would not jiggle.","3":"Gravity can't make random zig-zags."},"explanation":["Unequal hits from moving molecules push the grain around: evidence for molecular motion."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Brownian motion of pollen grains in water shows that:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"water molecules are at rest"},{"key":"b","text":"gravity acts on the pollen"},{"key":"c","text":"water molecules move randomly and never stop"},{"key":"d","text":"pollen grains are alive"}]$j$::jsonb, 'engine:PD.P3.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 1) and not exists (select 1 from questions x where x.body = $j$Brownian motion of pollen grains in water shows that:$j$ and x.source_note = 'engine:PD.P3.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Unequal hits from moving molecules push the grain around: evidence for molecular motion.

Why not the others:
- **A:** Then the grains would not jiggle.
- **B:** Gravity can't make random zig-zags.
- **D:** Dead dust shows the same motion.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.1.q003', pg_temp.tid('csca_phy', 3, 1), 'theory', 2, $j${"kind":"theory","id":"PD.P3.1.q003","topic":"P3.1","level":2,"stems":["Which statement about the molecules of a gas at a fixed temperature is correct?"],"options":["they have a range of speeds; only the AVERAGE kinetic energy is fixed","all have exactly the same speed","they stop moving at 0 °C","heavier molecules have larger average kinetic energy"],"answer":0,"why_wrong":{"1":"Collisions give a spread of speeds.","2":"Motion stops only towards absolute zero (−273 °C), and even then not completely.","3":"Same T → same average KE for any gas (heavier ones move slower)."},"explanation":["T fixes the AVERAGE KE, not every molecule's speed."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the molecules of a gas at a fixed temperature is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"heavier molecules have larger average kinetic energy"},{"key":"b","text":"all have exactly the same speed"},{"key":"c","text":"they have a range of speeds; only the AVERAGE kinetic energy is fixed"},{"key":"d","text":"they stop moving at 0 °C"}]$j$::jsonb, 'engine:PD.P3.1.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 1) and not exists (select 1 from questions x where x.body = $j$Which statement about the molecules of a gas at a fixed temperature is correct?$j$ and x.source_note = 'engine:PD.P3.1.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T fixes the AVERAGE KE, not every molecule's speed.

Why not the others:
- **A:** Same T → same average KE for any gas (heavier ones move slower).
- **B:** Collisions give a spread of speeds.
- **D:** Motion stops only towards absolute zero (−273 °C), and even then not completely.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.2.t001', pg_temp.tid('csca_phy', 3, 2), 'template', 1, $j${"kind":"template","id":"PD.P3.2.t001","topic":"P3.2","level":1,"vars":{"V":{"set":[1,2,3,4,6]},"T1":{"set":[200,250,300,400]},"T2":{"set":[300,400,450,500,600,800]}},"derived":{"V2":"V*T2/T1"},"constraints":["T1 != T2","nice(V2, 'dec1')"],"variants":[{"stems":["A gas at constant pressure has a volume of {V} L at {T1} K. What is its volume at {T2} K?"],"answer":"V2","unit":"L","format":"dec1","distractors":[{"expr":"V*T1/T2","why":"V/T is constant: V₂ = V₁ × T₂/T₁ (the ratio is upside down)."},{"expr":"V*(T2-T1)/T1","why":"That is only the CHANGE in volume."},{"expr":"V*(T2-273)/(T1-273)","why":"Temperatures are already in kelvin — use them as they are."}],"solution":["Isobaric: V₁/T₁ = V₂/T₂.","V₂ = {V} × {T2}/{T1}.","V₂ = {V2} L."]}],"concept":["Constant pressure: V ∝ T (in kelvin)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas at constant pressure has a volume of 1 L at 250 K. What is its volume at 450 K?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3.6 L"},{"key":"b","text":"1.8 L"},{"key":"c","text":"0.8 L"},{"key":"d","text":"0.9 L"}]$j$::jsonb, 'engine:PD.P3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$A gas at constant pressure has a volume of 1 L at 250 K. What is its volume at 450 K?$j$ and x.source_note = 'engine:PD.P3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Isobaric: V₁/T₁ = V₂/T₂.
V₂ = 1 × 450/250.
V₂ = 1.8 L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** That is only the CHANGE in volume.
- **D:** A common slip value — recheck each step.

> Constant pressure: V ∝ T (in kelvin).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas at constant pressure has a volume of 6 L at 200 K. What is its volume at 400 K?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"12 L"},{"key":"c","text":"3 L"},{"key":"d","text":"24 L"}]$j$::jsonb, 'engine:PD.P3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$A gas at constant pressure has a volume of 6 L at 200 K. What is its volume at 400 K?$j$ and x.source_note = 'engine:PD.P3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Isobaric: V₁/T₁ = V₂/T₂.
V₂ = 6 × 400/200.
V₂ = 12 L.

Why not the others:
- **A:** That is only the CHANGE in volume.
- **C:** V/T is constant: V₂ = V₁ × T₂/T₁ (the ratio is upside down).
- **D:** A common slip value — recheck each step.

> Constant pressure: V ∝ T (in kelvin).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.2.t002', pg_temp.tid('csca_phy', 3, 2), 'template', 1, $j${"kind":"template","id":"PD.P3.2.t002","topic":"P3.2","level":1,"vars":{"P":{"set":[1,2,3,4]},"V1":{"set":[2,4,6,8,12]},"V2":{"set":[1,2,3,4,6,8,16]}},"derived":{"P2":"P*V1/V2"},"constraints":["V1 != V2","nice(P2, 'dec1')"],"variants":[{"stems":["At constant temperature the volume of a gas at {P}×10⁵ Pa goes from {V1} L to {V2} L. What is its new pressure?","A gas at {P}×10⁵ Pa has its volume changed from {V1} L to {V2} L without changing its temperature. Find the new pressure."],"answer":"P2","unit":"×10⁵ Pa","format":"dec1","distractors":[{"expr":"P*V2/V1","why":"PV is constant: smaller volume → BIGGER pressure. P₂ = P₁V₁/V₂."},{"expr":"P","why":"At constant T the pressure changes when the volume changes."},{"expr":"P*V1*V2","why":"P₁V₁ = P₂V₂ → P₂ = P₁V₁/V₂."}],"solution":["Isothermal: P₁V₁ = P₂V₂.","P₂ = {P} × {V1}/{V2}.","P₂ = {P2}×10⁵ Pa."]}],"concept":["Constant T: PV = const (Boyle)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At constant temperature the volume of a gas at 4×10⁵ Pa goes from 6 L to 4 L. What is its new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"96 ×10⁵ Pa"},{"key":"b","text":"12 ×10⁵ Pa"},{"key":"c","text":"6 ×10⁵ Pa"},{"key":"d","text":"4 ×10⁵ Pa"}]$j$::jsonb, 'engine:PD.P3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$At constant temperature the volume of a gas at 4×10⁵ Pa goes from 6 L to 4 L. What is its new pressure?$j$ and x.source_note = 'engine:PD.P3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Isothermal: P₁V₁ = P₂V₂.
P₂ = 4 × 6/4.
P₂ = 6×10⁵ Pa.

Why not the others:
- **A:** P₁V₁ = P₂V₂ → P₂ = P₁V₁/V₂.
- **B:** A common slip value — recheck each step.
- **D:** At constant T the pressure changes when the volume changes.

> Constant T: PV = const (Boyle).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At constant temperature the volume of a gas at 1×10⁵ Pa goes from 4 L to 1 L. What is its new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"1 ×10⁵ Pa"}]$j$::jsonb, 'engine:PD.P3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$At constant temperature the volume of a gas at 1×10⁵ Pa goes from 4 L to 1 L. What is its new pressure?$j$ and x.source_note = 'engine:PD.P3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Isothermal: P₁V₁ = P₂V₂.
P₂ = 1 × 4/1.
P₂ = 4×10⁵ Pa.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **D:** At constant T the pressure changes when the volume changes.

> Constant T: PV = const (Boyle).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.2.t003', pg_temp.tid('csca_phy', 3, 2), 'template', 2, $j${"kind":"template","id":"PD.P3.2.t003","topic":"P3.2","level":2,"vars":{"P":{"set":[1,1.5,2,3]},"c1":{"set":[27,127,-73]},"c2":{"set":[127,327,227,27]}},"derived":{"T1":"c1+273","T2":"c2+273","P2":"P*(c2+273)/(c1+273)"},"constraints":["c2 > c1","nice(P2, 'dec2')"],"variants":[{"stems":["A sealed rigid container holds gas at {P}×10⁵ Pa and {c1} °C. It is heated to {c2} °C. What is the new pressure?"],"answer":"P2","unit":"×10⁵ Pa","format":"dec2","distractors":[{"expr":"P*c2/c1","why":"Change °C to kelvin first (+273)."},{"expr":"P*(c1+273)/(c2+273)","why":"P/T is constant: hotter → higher pressure."},{"expr":"P","why":"A rigid container keeps V fixed, so P rises with T."}],"solution":["Constant volume: P₁/T₁ = P₂/T₂ (in K).","T₁ = {T1} K, T₂ = {T2} K.","P₂ = {P} × {T2}/{T1} = {P2}×10⁵ Pa."]}],"concept":["Always use kelvin in gas laws: T = t + 273."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container holds gas at 1×10⁵ Pa and 27 °C. It is heated to 327 °C. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 ×10⁵ Pa"},{"key":"b","text":"4 ×10⁵ Pa"},{"key":"c","text":"2 ×10⁵ Pa"},{"key":"d","text":"1 ×10⁵ Pa"}]$j$::jsonb, 'engine:PD.P3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$A sealed rigid container holds gas at 1×10⁵ Pa and 27 °C. It is heated to 327 °C. What is the new pressure?$j$ and x.source_note = 'engine:PD.P3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Constant volume: P₁/T₁ = P₂/T₂ (in K).
T₁ = 300 K, T₂ = 600 K.
P₂ = 1 × 600/300 = 2×10⁵ Pa.

Why not the others:
- **A:** P/T is constant: hotter → higher pressure.
- **B:** A common slip value — recheck each step.
- **D:** A rigid container keeps V fixed, so P rises with T.

> Always use kelvin in gas laws: T = t + 273.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container holds gas at 2×10⁵ Pa and −73 °C. It is heated to 27 °C. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1.5 ×10⁵ Pa"},{"key":"b","text":"3 ×10⁵ Pa"},{"key":"c","text":"6 ×10⁵ Pa"},{"key":"d","text":"2 ×10⁵ Pa"}]$j$::jsonb, 'engine:PD.P3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$A sealed rigid container holds gas at 2×10⁵ Pa and −73 °C. It is heated to 27 °C. What is the new pressure?$j$ and x.source_note = 'engine:PD.P3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Constant volume: P₁/T₁ = P₂/T₂ (in K).
T₁ = 200 K, T₂ = 300 K.
P₂ = 2 × 300/200 = 3×10⁵ Pa.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** A rigid container keeps V fixed, so P rises with T.

> Always use kelvin in gas laws: T = t + 273.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.2.q001', pg_temp.tid('csca_phy', 3, 2), 'theory', 1, $j${"kind":"theory","id":"PD.P3.2.q001","topic":"P3.2","level":1,"stems":["In the gas laws, temperature must be measured in:"],"options":["kelvin","degrees Celsius","degrees Fahrenheit","any unit"],"answer":0,"why_wrong":{"1":"°C has a false zero: doubling °C does not double the energy.","2":"Never Fahrenheit here.","3":"Only the absolute scale works in the ratios."},"explanation":["T (K) = t (°C) + 273."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the gas laws, temperature must be measured in:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"kelvin"},{"key":"b","text":"degrees Celsius"},{"key":"c","text":"degrees Fahrenheit"},{"key":"d","text":"any unit"}]$j$::jsonb, 'engine:PD.P3.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 2) and not exists (select 1 from questions x where x.body = $j$In the gas laws, temperature must be measured in:$j$ and x.source_note = 'engine:PD.P3.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T (K) = t (°C) + 273.

Why not the others:
- **B:** °C has a false zero: doubling °C does not double the energy.
- **C:** Never Fahrenheit here.
- **D:** Only the absolute scale works in the ratios.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.3.t001', pg_temp.tid('csca_phy', 3, 3), 'template', 2, $j${"kind":"template","id":"PD.P3.3.t001","topic":"P3.3","level":2,"vars":{"Q":{"set":[200,300,400,500,600,800]},"W":{"set":[100,200,300,500,700]}},"constraints":["Q != W"],"variants":[{"stems":["A gas absorbs {Q} J of heat and does {W} J of work on its surroundings. What is the change in its internal energy?"],"answer":"Q-W","unit":"J","format":"int","distractors":[{"expr":"Q+W","why":"Work done BY the gas takes energy out: ΔU = Q − W_by."},{"expr":"W-Q","why":"Heat IN adds, work OUT subtracts: ΔU = {Q} − {W}."},{"expr":"-(Q+W)","why":"Heat absorbed is positive."}],"solution":["ΔU = (heat in) − (work done by the gas).","ΔU = {Q} − {W}.","ΔU = {=Q-W} J."]},{"stems":["{W} J of work is done ON a gas while it gives out {Q} J of heat. What is the change in its internal energy?"],"answer":"W-Q","unit":"J","format":"int","distractors":[{"expr":"W+Q","why":"Heat GIVEN OUT is a loss: subtract it."},{"expr":"Q-W","why":"Work ON the gas adds energy; heat out removes it."},{"expr":"-(W+Q)","why":"Work done on the gas is a gain."}],"solution":["ΔU = Q + W_on (Q in, W on the gas).","Q = −{Q} J (given out), W = +{W} J.","ΔU = {=W-Q} J."]}],"concept":["ΔU = Q + W with Q = heat IN and W = work done ON the gas. 'Does work' means W is negative."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 300 J of heat and does 700 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1000 J"},{"key":"b","text":"400 J"},{"key":"c","text":"−400 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:PD.P3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$A gas absorbs 300 J of heat and does 700 J of work on its surroundings. What is the change in its internal energy?$j$ and x.source_note = 'engine:PD.P3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = (heat in) − (work done by the gas).
ΔU = 300 − 700.
ΔU = −400 J.

Why not the others:
- **A:** Heat absorbed is positive.
- **B:** Heat IN adds, work OUT subtracts: ΔU = 300 − 700.
- **D:** Work done BY the gas takes energy out: ΔU = Q − W_by.

> ΔU = Q + W with Q = heat IN and W = work done ON the gas. 'Does work' means W is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 J of work is done ON a gas while it gives out 600 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−1100 J"},{"key":"b","text":"100 J"},{"key":"c","text":"−100 J"},{"key":"d","text":"1100 J"}]$j$::jsonb, 'engine:PD.P3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$500 J of work is done ON a gas while it gives out 600 J of heat. What is the change in its internal energy?$j$ and x.source_note = 'engine:PD.P3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = Q + W_on (Q in, W on the gas).
Q = −600 J (given out), W = +500 J.
ΔU = −100 J.

Why not the others:
- **A:** Work done on the gas is a gain.
- **B:** Work ON the gas adds energy; heat out removes it.
- **D:** Heat GIVEN OUT is a loss: subtract it.

> ΔU = Q + W with Q = heat IN and W = work done ON the gas. 'Does work' means W is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas absorbs 200 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"300 J"},{"key":"b","text":"−100 J"},{"key":"c","text":"−300 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$A gas absorbs 200 J of heat and does 100 J of work on its surroundings. What is the change in its internal energy?$j$ and x.source_note = 'engine:PD.P3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = (heat in) − (work done by the gas).
ΔU = 200 − 100.
ΔU = 100 J.

Why not the others:
- **A:** Work done BY the gas takes energy out: ΔU = Q − W_by.
- **B:** Heat IN adds, work OUT subtracts: ΔU = 200 − 100.
- **C:** Heat absorbed is positive.

> ΔU = Q + W with Q = heat IN and W = work done ON the gas. 'Does work' means W is negative.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 J of work is done ON a gas while it gives out 200 J of heat. What is the change in its internal energy?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−100 J"},{"key":"b","text":"300 J"},{"key":"c","text":"−300 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:PD.P3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$100 J of work is done ON a gas while it gives out 200 J of heat. What is the change in its internal energy?$j$ and x.source_note = 'engine:PD.P3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔU = Q + W_on (Q in, W on the gas).
Q = −200 J (given out), W = +100 J.
ΔU = −100 J.

Why not the others:
- **B:** Heat GIVEN OUT is a loss: subtract it.
- **C:** Work done on the gas is a gain.
- **D:** Work ON the gas adds energy; heat out removes it.

> ΔU = Q + W with Q = heat IN and W = work done ON the gas. 'Does work' means W is negative.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.3.q001', pg_temp.tid('csca_phy', 3, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P3.3.q001","topic":"P3.3","level":2,"stems":["A gas is compressed quickly so that no heat enters or leaves (adiabatic). Its temperature:"],"options":["rises","falls","stays the same","becomes zero"],"answer":0,"why_wrong":{"1":"Work is done ON the gas with Q = 0, so ΔU > 0.","2":"T falls when the gas expands adiabatically.","3":"Not possible."},"explanation":["Q = 0 → ΔU = W_on > 0 → hotter (like a bicycle pump)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas is compressed quickly so that no heat enters or leaves (adiabatic). Its temperature:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"becomes zero"},{"key":"b","text":"falls"},{"key":"c","text":"stays the same"},{"key":"d","text":"rises"}]$j$::jsonb, 'engine:PD.P3.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$A gas is compressed quickly so that no heat enters or leaves (adiabatic). Its temperature:$j$ and x.source_note = 'engine:PD.P3.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = 0 → ΔU = W_on > 0 → hotter (like a bicycle pump).

Why not the others:
- **A:** Not possible.
- **B:** Work is done ON the gas with Q = 0, so ΔU > 0.
- **C:** T falls when the gas expands adiabatically.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P3.3.q002', pg_temp.tid('csca_phy', 3, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P3.3.q002","topic":"P3.3","level":2,"stems":["An ideal gas expands at constant temperature. Which is true?"],"options":["it absorbs heat equal to the work it does","its internal energy increases","it gives out heat","no work is done"],"answer":0,"why_wrong":{"1":"Constant T → ΔU = 0 for an ideal gas.","2":"Expanding does work, so heat must come IN to keep ΔU = 0.","3":"Expanding against pressure does work."},"explanation":["Isothermal ideal gas: ΔU = 0, so Q_in = W_by."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An ideal gas expands at constant temperature. Which is true?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"no work is done"},{"key":"b","text":"its internal energy increases"},{"key":"c","text":"it absorbs heat equal to the work it does"},{"key":"d","text":"it gives out heat"}]$j$::jsonb, 'engine:PD.P3.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 3, 3) and not exists (select 1 from questions x where x.body = $j$An ideal gas expands at constant temperature. Which is true?$j$ and x.source_note = 'engine:PD.P3.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Isothermal ideal gas: ΔU = 0, so Q_in = W_by.

Why not the others:
- **A:** Expanding against pressure does work.
- **B:** Constant T → ΔU = 0 for an ideal gas.
- **D:** Expanding does work, so heat must come IN to keep ΔU = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.1.t001', pg_temp.tid('csca_phy', 4, 1), 'template', 1, $j${"kind":"template","id":"PD.P4.1.t001","topic":"P4.1","level":1,"vars":{"a":{"set":[20,25,30,35,40,50,60,70]}},"variants":[{"stems":["A ray of light makes an angle of {a}° with the SURFACE of a plane mirror. What is the angle between the incident and reflected rays?"],"answer":"180-2*a","format":"deg","distractors":[{"expr":"2*a","why":"Angles are measured from the NORMAL: i = 90° − {a}° = {=90-a}°."},{"expr":"90-a","why":"That is the angle of incidence; the angle between the rays is 2i."},{"expr":"a","why":"That is the angle with the surface, not between the rays."}],"solution":["Angle of incidence (from the normal): i = 90° − {a}° = {=90-a}°.","r = i, so the angle between the rays = 2i.","2 × {=90-a}° = {=180-2*a}°."]},{"stems":["A ray hits a plane mirror at an angle of incidence of {a}°. What is the angle between the incident and the reflected rays?"],"answer":"2*a","format":"deg","distractors":[{"expr":"a","why":"That is the reflection angle alone; between the rays it is i + r."},{"expr":"180-2*a","why":"The incidence angle is already from the normal."},{"expr":"90-a","why":"That is the angle with the mirror surface."}],"solution":["r = i = {a}°.","Angle between rays = i + r = {=2*a}°."]}],"concept":["Measure angles from the NORMAL; r = i."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ray hits a plane mirror at an angle of incidence of 25°. What is the angle between the incident and the reflected rays?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"65°"},{"key":"b","text":"130°"},{"key":"c","text":"25°"},{"key":"d","text":"50°"}]$j$::jsonb, 'engine:PD.P4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$A ray hits a plane mirror at an angle of incidence of 25°. What is the angle between the incident and the reflected rays?$j$ and x.source_note = 'engine:PD.P4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = i = 25°.
Angle between rays = i + r = 50°.

Why not the others:
- **A:** That is the angle with the mirror surface.
- **B:** The incidence angle is already from the normal.
- **C:** That is the reflection angle alone; between the rays it is i + r.

> Measure angles from the NORMAL; r = i.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ray hits a plane mirror at an angle of incidence of 20°. What is the angle between the incident and the reflected rays?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"70°"},{"key":"b","text":"140°"},{"key":"c","text":"20°"},{"key":"d","text":"40°"}]$j$::jsonb, 'engine:PD.P4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$A ray hits a plane mirror at an angle of incidence of 20°. What is the angle between the incident and the reflected rays?$j$ and x.source_note = 'engine:PD.P4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = i = 20°.
Angle between rays = i + r = 40°.

Why not the others:
- **A:** That is the angle with the mirror surface.
- **B:** The incidence angle is already from the normal.
- **C:** That is the reflection angle alone; between the rays it is i + r.

> Measure angles from the NORMAL; r = i.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ray hits a plane mirror at an angle of incidence of 60°. What is the angle between the incident and the reflected rays?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"120°"},{"key":"b","text":"240°"},{"key":"c","text":"30°"},{"key":"d","text":"60°"}]$j$::jsonb, 'engine:PD.P4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$A ray hits a plane mirror at an angle of incidence of 60°. What is the angle between the incident and the reflected rays?$j$ and x.source_note = 'engine:PD.P4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$r = i = 60°.
Angle between rays = i + r = 120°.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** That is the angle with the mirror surface.
- **D:** That is the reflection angle alone; between the rays it is i + r.

> Measure angles from the NORMAL; r = i.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ray hits a plane mirror at an angle of incidence of 40°. What is the angle between the incident and the reflected rays?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100°"},{"key":"b","text":"50°"},{"key":"c","text":"80°"},{"key":"d","text":"40°"}]$j$::jsonb, 'engine:PD.P4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$A ray hits a plane mirror at an angle of incidence of 40°. What is the angle between the incident and the reflected rays?$j$ and x.source_note = 'engine:PD.P4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = i = 40°.
Angle between rays = i + r = 80°.

Why not the others:
- **A:** The incidence angle is already from the normal.
- **B:** That is the angle with the mirror surface.
- **D:** That is the reflection angle alone; between the rays it is i + r.

> Measure angles from the NORMAL; r = i.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.1.q001', pg_temp.tid('csca_phy', 4, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P4.1.q001","topic":"P4.1","level":1,"stems":["You stand 2 m in front of a plane mirror. How far are you from your image?"],"options":["4 m","2 m","1 m","0 m"],"answer":0,"why_wrong":{"1":"That is the image's distance from the MIRROR.","2":"The image is as far behind as you are in front.","3":"The image is behind the mirror."},"explanation":["Plane mirror: image distance = object distance, so you–image = 2 × 2 = 4 m."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$You stand 2 m in front of a plane mirror. How far are you from your image?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"0 m"},{"key":"c","text":"2 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:PD.P4.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$You stand 2 m in front of a plane mirror. How far are you from your image?$j$ and x.source_note = 'engine:PD.P4.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Plane mirror: image distance = object distance, so you–image = 2 × 2 = 4 m.

Why not the others:
- **B:** The image is behind the mirror.
- **C:** That is the image's distance from the MIRROR.
- **D:** The image is as far behind as you are in front.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.1.q002', pg_temp.tid('csca_phy', 4, 1), 'theory', 2, $j${"kind":"theory","id":"PD.P4.1.q002","topic":"P4.1","level":2,"stems":["A plane mirror is turned through 10° while the incident ray stays fixed. The reflected ray turns through:"],"options":["20°","10°","5°","40°"],"answer":0,"why_wrong":{"1":"Both i and r change by 10°, so the reflected ray turns twice as much.","2":"It turns MORE than the mirror.","3":"2 × 10° = 20°."},"explanation":["Rotating a mirror by θ rotates the reflected ray by 2θ."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A plane mirror is turned through 10° while the incident ray stays fixed. The reflected ray turns through:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10°"},{"key":"b","text":"5°"},{"key":"c","text":"40°"},{"key":"d","text":"20°"}]$j$::jsonb, 'engine:PD.P4.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 1) and not exists (select 1 from questions x where x.body = $j$A plane mirror is turned through 10° while the incident ray stays fixed. The reflected ray turns through:$j$ and x.source_note = 'engine:PD.P4.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Rotating a mirror by θ rotates the reflected ray by 2θ.

Why not the others:
- **A:** Both i and r change by 10°, so the reflected ray turns twice as much.
- **B:** It turns MORE than the mirror.
- **C:** 2 × 10° = 20°.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.2.t001', pg_temp.tid('csca_phy', 4, 2), 'template', 2, $j${"kind":"template","id":"PD.P4.2.t001","topic":"P4.2","level":2,"vars":{"k":{"set":[0,1,2]}},"variants":[{"stems":["Light goes from air into glass with angle of incidence {=45+15*k}° and angle of refraction {=30+0*k}°. What is the refractive index of the glass?"],"answer":"sin(45+15*k)/sin(30)","format":"surd","distractors":[{"expr":"sin(30)/sin(45+15*k)","why":"n = sin i / sin r (air angle on top): the ratio is upside down."},{"expr":"(45+15*k)/30","why":"Use the SINES of the angles, not the angles."},{"expr":"cos(45+15*k)/cos(30)","why":"Snell's law uses sines."}],"solution":["n = sin i / sin r.","n = sin {=45+15*k}° / sin 30°.","n = {=sin(45+15*k)/sin(30)|surd}."]}],"concept":["Snell's law: n = sin i / sin r (i in air)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 45° and angle of refraction 30°. What is the refractive index of the glass?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{\\sqrt{6}}{3}$"},{"key":"b","text":"$\\frac{\\sqrt{2}}{2}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$\\sqrt{2}$"}]$j$::jsonb, 'engine:PD.P4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$Light goes from air into glass with angle of incidence 45° and angle of refraction 30°. What is the refractive index of the glass?$j$ and x.source_note = 'engine:PD.P4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = sin i / sin r.
n = sin 45° / sin 30°.
n = $\sqrt{2}$.

Why not the others:
- **A:** Snell's law uses sines.
- **B:** n = sin i / sin r (air angle on top): the ratio is upside down.
- **C:** Use the SINES of the angles, not the angles.

> Snell's law: n = sin i / sin r (i in air).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 30°. What is the refractive index of the glass?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\sqrt{3}$"},{"key":"b","text":"2"},{"key":"c","text":"$\\sqrt{3}$"},{"key":"d","text":"$\\frac{\\sqrt{3}}{3}$"}]$j$::jsonb, 'engine:PD.P4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$Light goes from air into glass with angle of incidence 60° and angle of refraction 30°. What is the refractive index of the glass?$j$ and x.source_note = 'engine:PD.P4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = sin i / sin r.
n = sin 60° / sin 30°.
n = $\sqrt{3}$.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use the SINES of the angles, not the angles.
- **D:** n = sin i / sin r (air angle on top): the ratio is upside down.

> Snell's law: n = sin i / sin r (i in air).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.2.t002', pg_temp.tid('csca_phy', 4, 2), 'template', 1, $j${"kind":"template","id":"PD.P4.2.t002","topic":"P4.2","level":1,"vars":{"n":{"set":[1.2,1.25,1.5,2,2.4]}},"derived":{"v":"3/n"},"constraints":["nice(v, 'dec2')"],"variants":[{"stems":["A medium has refractive index {n}. What is the speed of light in it? ($c = 3\\times10^{8}$ m/s)"],"answer":"v","unit":"×10⁸ m/s","format":"dec2","distractors":[{"expr":"3*n","why":"Light SLOWS DOWN in a medium: v = c/n."},{"expr":"3","why":"That is the speed in vacuum."},{"expr":"n/3","why":"v = c ÷ n."}],"solution":["n = c/v → v = c/n.","v = 3×10⁸ / {n}.","v = {v}×10⁸ m/s."]}],"concept":["n = c/v: the bigger n, the slower the light."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index 1.2. What is the speed of light in it? ($c = 3\times10^{8}$ m/s)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3.6 ×10⁸ m/s"},{"key":"b","text":"3 ×10⁸ m/s"},{"key":"c","text":"2.5 ×10⁸ m/s"},{"key":"d","text":"0.4 ×10⁸ m/s"}]$j$::jsonb, 'engine:PD.P4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$A medium has refractive index 1.2. What is the speed of light in it? ($c = 3\times10^{8}$ m/s)$j$ and x.source_note = 'engine:PD.P4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = c/v → v = c/n.
v = 3×10⁸ / 1.2.
v = 2.5×10⁸ m/s.

Why not the others:
- **A:** Light SLOWS DOWN in a medium: v = c/n.
- **B:** That is the speed in vacuum.
- **D:** v = c ÷ n.

> n = c/v: the bigger n, the slower the light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index 2. What is the speed of light in it? ($c = 3\times10^{8}$ m/s)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 ×10⁸ m/s"},{"key":"b","text":"3 ×10⁸ m/s"},{"key":"c","text":"0.75 ×10⁸ m/s"},{"key":"d","text":"1.5 ×10⁸ m/s"}]$j$::jsonb, 'engine:PD.P4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$A medium has refractive index 2. What is the speed of light in it? ($c = 3\times10^{8}$ m/s)$j$ and x.source_note = 'engine:PD.P4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = c/v → v = c/n.
v = 3×10⁸ / 2.
v = 1.5×10⁸ m/s.

Why not the others:
- **A:** Light SLOWS DOWN in a medium: v = c/n.
- **B:** That is the speed in vacuum.
- **C:** A common slip value — recheck each step.

> n = c/v: the bigger n, the slower the light.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.2.q001', pg_temp.tid('csca_phy', 4, 2), 'theory', 1, $j${"kind":"theory","id":"PD.P4.2.q001","topic":"P4.2","level":1,"stems":["When light passes from air into water, which quantity does NOT change?"],"options":["its frequency","its speed","its wavelength","its direction (for an oblique ray)"],"answer":0,"why_wrong":{"1":"Light slows down in water.","2":"λ = v/f gets smaller as v falls.","3":"An oblique ray bends towards the normal."},"explanation":["The source sets the frequency; v and λ change together."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$When light passes from air into water, which quantity does NOT change?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"its direction (for an oblique ray)"},{"key":"b","text":"its wavelength"},{"key":"c","text":"its frequency"},{"key":"d","text":"its speed"}]$j$::jsonb, 'engine:PD.P4.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$When light passes from air into water, which quantity does NOT change?$j$ and x.source_note = 'engine:PD.P4.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$The source sets the frequency; v and λ change together.

Why not the others:
- **A:** An oblique ray bends towards the normal.
- **B:** λ = v/f gets smaller as v falls.
- **D:** Light slows down in water.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.2.q002', pg_temp.tid('csca_phy', 4, 2), 'theory', 2, $j${"kind":"theory","id":"PD.P4.2.q002","topic":"P4.2","level":2,"stems":["A ray passes from air into glass at an angle. It bends:"],"options":["towards the normal","away from the normal","along the surface","not at all"],"answer":0,"why_wrong":{"1":"Away from the normal happens going from glass INTO air.","2":"Only at the critical angle does a ray graze the surface (from glass).","3":"An oblique ray changes direction."},"explanation":["Into a denser (higher n) medium: slower, bends towards the normal."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A ray passes from air into glass at an angle. It bends:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"not at all"},{"key":"b","text":"away from the normal"},{"key":"c","text":"along the surface"},{"key":"d","text":"towards the normal"}]$j$::jsonb, 'engine:PD.P4.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 2) and not exists (select 1 from questions x where x.body = $j$A ray passes from air into glass at an angle. It bends:$j$ and x.source_note = 'engine:PD.P4.2.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Into a denser (higher n) medium: slower, bends towards the normal.

Why not the others:
- **A:** An oblique ray changes direction.
- **B:** Away from the normal happens going from glass INTO air.
- **C:** Only at the critical angle does a ray graze the surface (from glass).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.3.t001', pg_temp.tid('csca_phy', 4, 3), 'template', 2, $j${"kind":"template","id":"PD.P4.3.t001","topic":"P4.3","level":2,"vars":{"k":{"set":[0,1,2]}},"variants":[{"stems":["A medium has refractive index {=1/sin(30+15*k)|surd} (relative to air). What is its critical angle?"],"answer":"30+15*k","unit":"","format":"deg","distractors":[{"expr":"90-(30+15*k)","why":"sin C = 1/n, so C = {=30+15*k}°."},{"expr":"90","why":"90° is the refraction angle AT the critical angle, not C itself."},{"expr":"2*(30+15*k)","why":"sin C = 1/n, no factor 2."}],"solution":["sin C = 1/n = {=sin(30+15*k)|surd}.","C = {=30+15*k}°."]}],"concept":["sin C = 1/n. TIR needs: denser → rarer, and i > C."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index 2 (relative to air). What is its critical angle?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"30°"},{"key":"b","text":"60°"},{"key":"c","text":"15°"},{"key":"d","text":"90°"}]$j$::jsonb, 'engine:PD.P4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.body = $j$A medium has refractive index 2 (relative to air). What is its critical angle?$j$ and x.source_note = 'engine:PD.P4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin C = 1/n = $\frac{1}{2}$.
C = 30°.

Why not the others:
- **B:** sin C = 1/n, so C = 30°.
- **C:** A common slip value — recheck each step.
- **D:** 90° is the refraction angle AT the critical angle, not C itself.

> sin C = 1/n. TIR needs: denser → rarer, and i > C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A medium has refractive index 2 (relative to air). What is its critical angle?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"90°"},{"key":"b","text":"30°"},{"key":"c","text":"15°"},{"key":"d","text":"60°"}]$j$::jsonb, 'engine:PD.P4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.body = $j$A medium has refractive index 2 (relative to air). What is its critical angle?$j$ and x.source_note = 'engine:PD.P4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin C = 1/n = $\frac{1}{2}$.
C = 30°.

Why not the others:
- **A:** 90° is the refraction angle AT the critical angle, not C itself.
- **C:** A common slip value — recheck each step.
- **D:** sin C = 1/n, so C = 30°.

> sin C = 1/n. TIR needs: denser → rarer, and i > C.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.3.q001', pg_temp.tid('csca_phy', 4, 3), 'theory', 1, $j${"kind":"theory","id":"PD.P4.3.q001","topic":"P4.3","level":1,"stems":["Total internal reflection can happen when light goes:"],"options":["from glass to air at an angle larger than the critical angle","from air to glass at any angle","from glass to air at a small angle","from air to water at a large angle"],"answer":0,"why_wrong":{"1":"From rarer to denser it always refracts in.","2":"The angle must EXCEED the critical angle.","3":"Air → water is rarer → denser."},"explanation":["Two conditions: denser → rarer, and i > C."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Total internal reflection can happen when light goes:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"from air to water at a large angle"},{"key":"b","text":"from glass to air at an angle larger than the critical angle"},{"key":"c","text":"from glass to air at a small angle"},{"key":"d","text":"from air to glass at any angle"}]$j$::jsonb, 'engine:PD.P4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.body = $j$Total internal reflection can happen when light goes:$j$ and x.source_note = 'engine:PD.P4.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Two conditions: denser → rarer, and i > C.

Why not the others:
- **A:** Air → water is rarer → denser.
- **C:** The angle must EXCEED the critical angle.
- **D:** From rarer to denser it always refracts in.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.3.q002', pg_temp.tid('csca_phy', 4, 3), 'theory', 1, $j${"kind":"theory","id":"PD.P4.3.q002","topic":"P4.3","level":1,"stems":["Optical fibres carry light along a bent path by:"],"options":["total internal reflection","refraction only","diffraction","absorption"],"answer":0,"why_wrong":{"1":"Refraction would let the light escape.","2":"Diffraction spreads light; it doesn't guide it.","3":"Absorption loses the light."},"explanation":["Light keeps hitting the core wall above C and is totally reflected."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Optical fibres carry light along a bent path by:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"total internal reflection"},{"key":"b","text":"absorption"},{"key":"c","text":"refraction only"},{"key":"d","text":"diffraction"}]$j$::jsonb, 'engine:PD.P4.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 3) and not exists (select 1 from questions x where x.body = $j$Optical fibres carry light along a bent path by:$j$ and x.source_note = 'engine:PD.P4.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Light keeps hitting the core wall above C and is totally reflected.

Why not the others:
- **B:** Absorption loses the light.
- **C:** Refraction would let the light escape.
- **D:** Diffraction spreads light; it doesn't guide it.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.4.t001', pg_temp.tid('csca_phy', 4, 4), 'template', 2, $j${"kind":"template","id":"PD.P4.4.t001","topic":"P4.4","level":2,"vars":{"L":{"set":[1,1.5,2]},"lam":{"set":[400,500,600]},"d":{"set":[0.2,0.25,0.3,0.5]}},"derived":{"dx":"L*lam*1e-9/(d*1e-3)*1e3"},"constraints":["nice(dx, 'dec1')"],"variants":[{"stems":["In a double-slit experiment the slits are {d} mm apart, the screen is {L} m away and the wavelength is {lam} nm. What is the fringe spacing?"],"answer":"dx","unit":"mm","format":"dec1","distractors":[{"expr":"dx*1000","why":"Unit slip: work in metres, then convert to mm."},{"expr":"d*1e-3*lam*1e-9/L*1e3*1e6","why":"Δx = Lλ/d: d is in the denominator."},{"expr":"dx/2","why":"Δx = Lλ/d, no ½."}],"solution":["Δx = Lλ/d.","Δx = {L} × {lam}×10⁻⁹ / ({d}×10⁻³) m.","Δx = {dx} mm."]}],"concept":["Δx = Lλ/d: farther screen or longer λ → wider fringes; wider slit separation → narrower."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a double-slit experiment the slits are 0.2 mm apart, the screen is 1 m away and the wavelength is 500 nm. What is the fringe spacing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5 mm"},{"key":"b","text":"0.1 mm"},{"key":"c","text":"2.5 mm"},{"key":"d","text":"2500 mm"}]$j$::jsonb, 'engine:PD.P4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$In a double-slit experiment the slits are 0.2 mm apart, the screen is 1 m away and the wavelength is 500 nm. What is the fringe spacing?$j$ and x.source_note = 'engine:PD.P4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = Lλ/d.
Δx = 1 × 500×10⁻⁹ / (0.2×10⁻³) m.
Δx = 2.5 mm.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Δx = Lλ/d: d is in the denominator.
- **D:** Unit slip: work in metres, then convert to mm.

> Δx = Lλ/d: farther screen or longer λ → wider fringes; wider slit separation → narrower.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a double-slit experiment the slits are 0.2 mm apart, the screen is 1.5 m away and the wavelength is 400 nm. What is the fringe spacing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 mm"},{"key":"b","text":"3000 mm"},{"key":"c","text":"3 mm"},{"key":"d","text":"1.5 mm"}]$j$::jsonb, 'engine:PD.P4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$In a double-slit experiment the slits are 0.2 mm apart, the screen is 1.5 m away and the wavelength is 400 nm. What is the fringe spacing?$j$ and x.source_note = 'engine:PD.P4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δx = Lλ/d.
Δx = 1.5 × 400×10⁻⁹ / (0.2×10⁻³) m.
Δx = 3 mm.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Unit slip: work in metres, then convert to mm.
- **D:** Δx = Lλ/d, no ½.

> Δx = Lλ/d: farther screen or longer λ → wider fringes; wider slit separation → narrower.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.4.q001', pg_temp.tid('csca_phy', 4, 4), 'theory', 1, $j${"kind":"theory","id":"PD.P4.4.q001","topic":"P4.4","level":1,"stems":["In a double-slit experiment, a BRIGHT fringe forms where the path difference is:"],"options":["$n\\lambda$","$(n + \\tfrac12)\\lambda$","$\\lambda/2$ only","$\\lambda/n$"],"answer":0,"why_wrong":{"1":"Half-wavelength differences give DARK fringes.","2":"λ/2 is the first dark fringe.","3":"Not a condition."},"explanation":["Waves in step (whole wavelengths) add up: bright."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a double-slit experiment, a BRIGHT fringe forms where the path difference is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$n\\lambda$"},{"key":"b","text":"$\\lambda/2$ only"},{"key":"c","text":"$(n + \\tfrac12)\\lambda$"},{"key":"d","text":"$\\lambda/n$"}]$j$::jsonb, 'engine:PD.P4.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$In a double-slit experiment, a BRIGHT fringe forms where the path difference is:$j$ and x.source_note = 'engine:PD.P4.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Waves in step (whole wavelengths) add up: bright.

Why not the others:
- **B:** λ/2 is the first dark fringe.
- **C:** Half-wavelength differences give DARK fringes.
- **D:** Not a condition.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.4.q002', pg_temp.tid('csca_phy', 4, 4), 'theory', 2, $j${"kind":"theory","id":"PD.P4.4.q002","topic":"P4.4","level":2,"stems":["To see a steady interference pattern the two sources must be:"],"options":["coherent (same frequency, constant phase difference)","of different colours","very bright","far apart"],"answer":0,"why_wrong":{"1":"Different frequencies give a pattern that keeps moving.","2":"Brightness doesn't make the pattern steady.","3":"Farther apart slits give narrower fringes."},"explanation":["Coherent sources — usually one source split by two slits."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$To see a steady interference pattern the two sources must be:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"very bright"},{"key":"b","text":"coherent (same frequency, constant phase difference)"},{"key":"c","text":"far apart"},{"key":"d","text":"of different colours"}]$j$::jsonb, 'engine:PD.P4.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 4) and not exists (select 1 from questions x where x.body = $j$To see a steady interference pattern the two sources must be:$j$ and x.source_note = 'engine:PD.P4.4.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Coherent sources — usually one source split by two slits.

Why not the others:
- **A:** Brightness doesn't make the pattern steady.
- **C:** Farther apart slits give narrower fringes.
- **D:** Different frequencies give a pattern that keeps moving.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.5.q001', pg_temp.tid('csca_phy', 4, 5), 'theory', 1, $j${"kind":"theory","id":"PD.P4.5.q001","topic":"P4.5","level":1,"stems":["Diffraction through a slit is most noticeable when the slit width is:"],"options":["about the same as the wavelength","much larger than the wavelength","1000 times the wavelength","any size"],"answer":0,"why_wrong":{"1":"Wide gaps let waves pass almost straight.","2":"Far too wide for noticeable spreading.","3":"The size compared with λ is what matters."},"explanation":["Spreading is greatest when gap ≈ λ."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Diffraction through a slit is most noticeable when the slit width is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"about the same as the wavelength"},{"key":"b","text":"much larger than the wavelength"},{"key":"c","text":"1000 times the wavelength"},{"key":"d","text":"any size"}]$j$::jsonb, 'engine:PD.P4.5.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 5) and not exists (select 1 from questions x where x.body = $j$Diffraction through a slit is most noticeable when the slit width is:$j$ and x.source_note = 'engine:PD.P4.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Spreading is greatest when gap ≈ λ.

Why not the others:
- **B:** Wide gaps let waves pass almost straight.
- **C:** Far too wide for noticeable spreading.
- **D:** The size compared with λ is what matters.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.5.q002', pg_temp.tid('csca_phy', 4, 5), 'theory', 2, $j${"kind":"theory","id":"PD.P4.5.q002","topic":"P4.5","level":2,"stems":["We hear sound round a corner but cannot see round it, because:"],"options":["sound wavelengths are similar to doorway sizes; light's are far smaller","sound is faster than light","light cannot diffract","sound is a transverse wave"],"answer":0,"why_wrong":{"1":"Light is much faster.","2":"Light does diffract, but only through tiny gaps.","3":"Sound is longitudinal."},"explanation":["Diffraction is big when the gap ≈ wavelength (sound ~1 m, light ~500 nm)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$We hear sound round a corner but cannot see round it, because:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"sound wavelengths are similar to doorway sizes; light's are far smaller"},{"key":"b","text":"light cannot diffract"},{"key":"c","text":"sound is a transverse wave"},{"key":"d","text":"sound is faster than light"}]$j$::jsonb, 'engine:PD.P4.5.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 5) and not exists (select 1 from questions x where x.body = $j$We hear sound round a corner but cannot see round it, because:$j$ and x.source_note = 'engine:PD.P4.5.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Diffraction is big when the gap ≈ wavelength (sound ~1 m, light ~500 nm).

Why not the others:
- **B:** Light does diffract, but only through tiny gaps.
- **C:** Sound is longitudinal.
- **D:** Light is much faster.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P4.5.q003', pg_temp.tid('csca_phy', 4, 5), 'theory', 2, $j${"kind":"theory","id":"PD.P4.5.q003","topic":"P4.5","level":2,"stems":["Interference and diffraction of light show that light behaves as:"],"options":["a wave","a stream of particles only","a magnetic field only","sound"],"answer":0,"why_wrong":{"1":"Particles alone can't make interference fringes.","2":"Light is an electromagnetic wave.","3":"Light is not sound."},"explanation":["Fringes are the signature of waves."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Interference and diffraction of light show that light behaves as:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"a stream of particles only"},{"key":"b","text":"sound"},{"key":"c","text":"a magnetic field only"},{"key":"d","text":"a wave"}]$j$::jsonb, 'engine:PD.P4.5.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 4, 5) and not exists (select 1 from questions x where x.body = $j$Interference and diffraction of light show that light behaves as:$j$ and x.source_note = 'engine:PD.P4.5.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Fringes are the signature of waves.

Why not the others:
- **A:** Particles alone can't make interference fringes.
- **B:** Light is not sound.
- **C:** Light is an electromagnetic wave.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.1.t001', pg_temp.tid('csca_phy', 5, 1), 'template', 1, $j${"kind":"template","id":"PD.P5.1.t001","topic":"P5.1","level":1,"vars":{"E":{"set":[3,3.5,4,4.5,5,6]},"W":{"set":[1.5,2,2.2,2.5,3]}},"derived":{"K":"E-W"},"constraints":["E > W"],"variants":[{"stems":["Photons of energy {E} eV hit a metal whose work function is {W} eV. What is the maximum kinetic energy of the photoelectrons?"],"answer":"K","unit":"eV","format":"dec1","distractors":[{"expr":"E+W","why":"The work function is the energy NEEDED to escape: subtract it."},{"expr":"E","why":"Part of the photon energy is used to escape (W)."},{"expr":"W","why":"That is the escape energy, not what is left over."}],"solution":["Einstein: KE_max = hf − W.","KE_max = {E} − {W}.","KE_max = {K} eV."]},{"stems":["Photons of energy {E} eV hit a metal of work function {W} eV. What stopping voltage stops all the photoelectrons?"],"answer":"K","unit":"V","format":"dec1","distractors":[{"expr":"E","why":"The stopping voltage matches KE_max = hf − W, not hf."},{"expr":"E+W","why":"Subtract the work function."},{"expr":"W","why":"eU_s = hf − W."}],"solution":["eU_s = KE_max = hf − W.","KE_max = {E} − {W} = {K} eV.","U_s = {K} V."]}],"concept":["hf = W + KE_max. Brighter light → more electrons, not faster ones."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Photons of energy 6 eV hit a metal whose work function is 1.5 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7.5 eV"},{"key":"b","text":"4.5 eV"},{"key":"c","text":"6 eV"},{"key":"d","text":"1.5 eV"}]$j$::jsonb, 'engine:PD.P5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Photons of energy 6 eV hit a metal whose work function is 1.5 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.source_note = 'engine:PD.P5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Einstein: KE_max = hf − W.
KE_max = 6 − 1.5.
KE_max = 4.5 eV.

Why not the others:
- **A:** The work function is the energy NEEDED to escape: subtract it.
- **C:** Part of the photon energy is used to escape (W).
- **D:** That is the escape energy, not what is left over.

> hf = W + KE_max. Brighter light → more electrons, not faster ones.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Photons of energy 3 eV hit a metal whose work function is 2.2 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 eV"},{"key":"b","text":"5.2 eV"},{"key":"c","text":"0.8 eV"},{"key":"d","text":"2.2 eV"}]$j$::jsonb, 'engine:PD.P5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Photons of energy 3 eV hit a metal whose work function is 2.2 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.source_note = 'engine:PD.P5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Einstein: KE_max = hf − W.
KE_max = 3 − 2.2.
KE_max = 0.8 eV.

Why not the others:
- **A:** Part of the photon energy is used to escape (W).
- **B:** The work function is the energy NEEDED to escape: subtract it.
- **D:** That is the escape energy, not what is left over.

> hf = W + KE_max. Brighter light → more electrons, not faster ones.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Photons of energy 6 eV hit a metal whose work function is 2.5 eV. What is the maximum kinetic energy of the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.5 eV"},{"key":"b","text":"8.5 eV"},{"key":"c","text":"6 eV"},{"key":"d","text":"3.5 eV"}]$j$::jsonb, 'engine:PD.P5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Photons of energy 6 eV hit a metal whose work function is 2.5 eV. What is the maximum kinetic energy of the photoelectrons?$j$ and x.source_note = 'engine:PD.P5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Einstein: KE_max = hf − W.
KE_max = 6 − 2.5.
KE_max = 3.5 eV.

Why not the others:
- **A:** That is the escape energy, not what is left over.
- **B:** The work function is the energy NEEDED to escape: subtract it.
- **C:** Part of the photon energy is used to escape (W).

> hf = W + KE_max. Brighter light → more electrons, not faster ones.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Photons of energy 5 eV hit a metal of work function 3 eV. What stopping voltage stops all the photoelectrons?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"5 V"},{"key":"c","text":"2 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:PD.P5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Photons of energy 5 eV hit a metal of work function 3 eV. What stopping voltage stops all the photoelectrons?$j$ and x.source_note = 'engine:PD.P5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$eU_s = KE_max = hf − W.
KE_max = 5 − 3 = 2 eV.
U_s = 2 V.

Why not the others:
- **A:** eU_s = hf − W.
- **B:** The stopping voltage matches KE_max = hf − W, not hf.
- **D:** Subtract the work function.

> hf = W + KE_max. Brighter light → more electrons, not faster ones.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.1.q001', pg_temp.tid('csca_phy', 5, 1), 'theory', 1, $j${"kind":"theory","id":"PD.P5.1.q001","topic":"P5.1","level":1,"stems":["Light shines on a metal but no electrons come out. To get photoelectrons you should:"],"options":["use light of higher frequency","use brighter light of the same colour","shine the light for longer","heat the light source"],"answer":0,"why_wrong":{"1":"Intensity gives more photons, but each still has too little energy.","2":"Waiting doesn't add energy to one photon.","3":"That doesn't raise the photon energy."},"explanation":["Each photon must have hf ≥ W: frequency, not brightness."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Light shines on a metal but no electrons come out. To get photoelectrons you should:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"use brighter light of the same colour"},{"key":"b","text":"heat the light source"},{"key":"c","text":"shine the light for longer"},{"key":"d","text":"use light of higher frequency"}]$j$::jsonb, 'engine:PD.P5.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Light shines on a metal but no electrons come out. To get photoelectrons you should:$j$ and x.source_note = 'engine:PD.P5.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each photon must have hf ≥ W: frequency, not brightness.

Why not the others:
- **A:** Intensity gives more photons, but each still has too little energy.
- **B:** That doesn't raise the photon energy.
- **C:** Waiting doesn't add energy to one photon.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.1.q002', pg_temp.tid('csca_phy', 5, 1), 'theory', 2, $j${"kind":"theory","id":"PD.P5.1.q002","topic":"P5.1","level":2,"stems":["Increasing the INTENSITY of light above the threshold frequency:"],"options":["increases the number of photoelectrons per second","increases their maximum kinetic energy","changes the work function","stops the emission"],"answer":0,"why_wrong":{"1":"KE_max depends on frequency only.","2":"W belongs to the metal.","3":"More light, more electrons."},"explanation":["Intensity → number of photons → number of electrons."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Increasing the INTENSITY of light above the threshold frequency:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"increases the number of photoelectrons per second"},{"key":"b","text":"changes the work function"},{"key":"c","text":"stops the emission"},{"key":"d","text":"increases their maximum kinetic energy"}]$j$::jsonb, 'engine:PD.P5.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 1) and not exists (select 1 from questions x where x.body = $j$Increasing the INTENSITY of light above the threshold frequency:$j$ and x.source_note = 'engine:PD.P5.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Intensity → number of photons → number of electrons.

Why not the others:
- **B:** W belongs to the metal.
- **C:** More light, more electrons.
- **D:** KE_max depends on frequency only.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.2.t001', pg_temp.tid('csca_phy', 5, 2), 'template', 2, $j${"kind":"template","id":"PD.P5.2.t001","topic":"P5.2","level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[1,2]}},"derived":{"E":"13.6*(1/b^2-1/a^2)"},"constraints":["a > b","nice(E, 'dec2')"],"variants":[{"stems":["In hydrogen, $E_n = -\\dfrac{13.6}{n^2}$ eV. What is the energy of the photon emitted when the electron falls from n = {a} to n = {b}?"],"answer":"E","unit":"eV","format":"dec2","distractors":[{"expr":"13.6/a^2","why":"That is one level's energy; the photon carries the DIFFERENCE."},{"expr":"13.6/b^2","why":"The photon energy is the DIFFERENCE of the two levels."},{"expr":"13.6*(1/b^2+1/a^2)","why":"Subtract the levels: both are negative."}],"solution":["E({a}) = −13.6/{=a^2} eV, E({b}) = −13.6/{=b^2} eV.","hf = E({a}) − E({b}).","hf = {E} eV."]}],"concept":["A photon carries the energy difference between two levels."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In hydrogen, $E_n = -\dfrac{13.6}{n^2}$ eV. What is the energy of the photon emitted when the electron falls from n = 4 to n = 2?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4.25 eV"},{"key":"b","text":"2.55 eV"},{"key":"c","text":"0.85 eV"},{"key":"d","text":"3.4 eV"}]$j$::jsonb, 'engine:PD.P5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$In hydrogen, $E_n = -\dfrac{13.6}{n^2}$ eV. What is the energy of the photon emitted when the electron falls from n = 4 to n = 2?$j$ and x.source_note = 'engine:PD.P5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E(4) = −13.6/16 eV, E(2) = −13.6/4 eV.
hf = E(4) − E(2).
hf = 2.55 eV.

Why not the others:
- **A:** Subtract the levels: both are negative.
- **C:** That is one level's energy; the photon carries the DIFFERENCE.
- **D:** The photon energy is the DIFFERENCE of the two levels.

> A photon carries the energy difference between two levels.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In hydrogen, $E_n = -\dfrac{13.6}{n^2}$ eV. What is the energy of the photon emitted when the electron falls from n = 4 to n = 1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12.75 eV"},{"key":"b","text":"14.45 eV"},{"key":"c","text":"0.85 eV"},{"key":"d","text":"13.6 eV"}]$j$::jsonb, 'engine:PD.P5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$In hydrogen, $E_n = -\dfrac{13.6}{n^2}$ eV. What is the energy of the photon emitted when the electron falls from n = 4 to n = 1?$j$ and x.source_note = 'engine:PD.P5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E(4) = −13.6/16 eV, E(1) = −13.6/1 eV.
hf = E(4) − E(1).
hf = 12.75 eV.

Why not the others:
- **B:** Subtract the levels: both are negative.
- **C:** That is one level's energy; the photon carries the DIFFERENCE.
- **D:** The photon energy is the DIFFERENCE of the two levels.

> A photon carries the energy difference between two levels.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.2.q001', pg_temp.tid('csca_phy', 5, 2), 'theory', 1, $j${"kind":"theory","id":"PD.P5.2.q001","topic":"P5.2","level":1,"stems":["Rutherford's gold-foil experiment showed that:"],"options":["the atom's positive charge and mass are in a tiny nucleus","electrons orbit in fixed energy levels","atoms are solid spheres","the electron has negative charge"],"answer":0,"why_wrong":{"1":"Energy levels came from Bohr.","2":"Most alpha particles went straight through: mostly empty space.","3":"That was Thomson's discovery."},"explanation":["Most alphas passed; a few bounced back → small, heavy, positive nucleus."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Rutherford's gold-foil experiment showed that:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"atoms are solid spheres"},{"key":"b","text":"the atom's positive charge and mass are in a tiny nucleus"},{"key":"c","text":"the electron has negative charge"},{"key":"d","text":"electrons orbit in fixed energy levels"}]$j$::jsonb, 'engine:PD.P5.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 2) and not exists (select 1 from questions x where x.body = $j$Rutherford's gold-foil experiment showed that:$j$ and x.source_note = 'engine:PD.P5.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Most alphas passed; a few bounced back → small, heavy, positive nucleus.

Why not the others:
- **A:** Most alpha particles went straight through: mostly empty space.
- **C:** That was Thomson's discovery.
- **D:** Energy levels came from Bohr.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.3.t001', pg_temp.tid('csca_phy', 5, 3), 'template', 1, $j${"kind":"template","id":"PD.P5.3.t001","topic":"P5.3","level":1,"vars":{"m":{"set":[40,80,160,320]},"T":{"set":[2,3,4,5,8]},"n":{"set":[1,2,3,4]}},"derived":{"t":"n*T","left":"m/2^n"},"variants":[{"stems":["A radioactive sample has a half-life of {T} days. How much of a {m} g sample is left after {t} days?"],"answer":"left","unit":"g","format":"auto","distractors":[{"expr":"m/(2*n)","why":"Each half-life HALVES what is left: m/2ⁿ, not m/2n."},{"expr":"m-m*n/4","why":"Decay is not linear."},{"expr":"m/2","why":"{t} days is {n} half-lives, not one."},{"expr":"m/2^(n+1)","why":"Count the half-lives: {t} ÷ {T} = {n}."},{"expr":"m*(1-1/2^n)","why":"That is the amount that DECAYED; the question asks what is left."}],"solution":["Number of half-lives: {t} ÷ {T} = {n}.","Halve {n} times: {m} ÷ {=2^n}.","m = {left} g."]}],"concept":["After n half-lives, (½)ⁿ of the original remains."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has a half-life of 3 days. How much of a 160 g sample is left after 3 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"40 g"},{"key":"b","text":"160 g"},{"key":"c","text":"120 g"},{"key":"d","text":"80 g"}]$j$::jsonb, 'engine:PD.P5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$A radioactive sample has a half-life of 3 days. How much of a 160 g sample is left after 3 days?$j$ and x.source_note = 'engine:PD.P5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Number of half-lives: 3 ÷ 3 = 1.
Halve 1 times: 160 ÷ 2.
m = 80 g.

Why not the others:
- **A:** Count the half-lives: 3 ÷ 3 = 1.
- **B:** A common slip value — recheck each step.
- **C:** Decay is not linear.

> After n half-lives, (½)ⁿ of the original remains.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A radioactive sample has a half-life of 4 days. How much of a 40 g sample is left after 12 days?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10 g"},{"key":"b","text":"$\\frac{20}{3}$ g"},{"key":"c","text":"5 g"},{"key":"d","text":"20 g"}]$j$::jsonb, 'engine:PD.P5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$A radioactive sample has a half-life of 4 days. How much of a 40 g sample is left after 12 days?$j$ and x.source_note = 'engine:PD.P5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Number of half-lives: 12 ÷ 4 = 3.
Halve 3 times: 40 ÷ 8.
m = 5 g.

Why not the others:
- **A:** Decay is not linear.
- **B:** Each half-life HALVES what is left: m/2ⁿ, not m/2n.
- **D:** 12 days is 3 half-lives, not one.

> After n half-lives, (½)ⁿ of the original remains.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.3.q001', pg_temp.tid('csca_phy', 5, 3), 'theory', 2, $j${"kind":"theory","id":"PD.P5.3.q001","topic":"P5.3","level":2,"stems":["In beta (β⁻) decay, the nucleus:"],"options":["keeps its mass number; the atomic number goes up by 1","loses 4 from the mass number and 2 from the atomic number","keeps both numbers","gains 1 in mass number"],"answer":0,"why_wrong":{"1":"That is alpha decay.","2":"That would be gamma (energy only).","3":"The electron has almost no mass."},"explanation":["A neutron becomes a proton + electron: A same, Z + 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In beta (β⁻) decay, the nucleus:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"keeps its mass number; the atomic number goes up by 1"},{"key":"b","text":"loses 4 from the mass number and 2 from the atomic number"},{"key":"c","text":"keeps both numbers"},{"key":"d","text":"gains 1 in mass number"}]$j$::jsonb, 'engine:PD.P5.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$In beta (β⁻) decay, the nucleus:$j$ and x.source_note = 'engine:PD.P5.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A neutron becomes a proton + electron: A same, Z + 1.

Why not the others:
- **B:** That is alpha decay.
- **C:** That would be gamma (energy only).
- **D:** The electron has almost no mass.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.3.q002', pg_temp.tid('csca_phy', 5, 3), 'theory', 1, $j${"kind":"theory","id":"PD.P5.3.q002","topic":"P5.3","level":1,"stems":["Which radiation is stopped by a sheet of paper?"],"options":["alpha","beta","gamma","X-rays"],"answer":0,"why_wrong":{"1":"Beta needs a few mm of aluminium.","2":"Gamma needs thick lead.","3":"X-rays pass through paper."},"explanation":["α: paper · β: aluminium · γ: lead/concrete."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which radiation is stopped by a sheet of paper?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"beta"},{"key":"b","text":"gamma"},{"key":"c","text":"alpha"},{"key":"d","text":"X-rays"}]$j$::jsonb, 'engine:PD.P5.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 3) and not exists (select 1 from questions x where x.body = $j$Which radiation is stopped by a sheet of paper?$j$ and x.source_note = 'engine:PD.P5.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$α: paper · β: aluminium · γ: lead/concrete.

Why not the others:
- **A:** Beta needs a few mm of aluminium.
- **B:** Gamma needs thick lead.
- **D:** X-rays pass through paper.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.4.t001', pg_temp.tid('csca_phy', 5, 4), 'template', 2, $j${"kind":"template","id":"PD.P5.4.t001","topic":"P5.4","level":2,"vars":{"m":{"set":[1,2,3,4,5]},"x":{"set":[27,28,29,30]}},"derived":{"E":"m*10^(-x)*9e16"},"variants":[{"stems":["A nuclear reaction has a mass defect of {=m*10^(-x)|sci} kg. How much energy is released? ($c = 3\\times10^{8}$ m/s)"],"answer":"E","unit":"J","format":"sci","distractors":[{"expr":"m*10^(-x)*3e8","why":"E = mc²: square the speed of light."},{"expr":"m*10^(-x)*9e8","why":"c² = 9×10¹⁶, not 9×10⁸."},{"expr":"m*10^(-x)*6e8","why":"c² means c × c, not 2c."}],"solution":["E = Δm c².","E = {=m*10^(-x)|sci} × 9×10¹⁶.","E = {E} J."]}],"concept":["Mass defect turns into energy: E = Δmc²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A nuclear reaction has a mass defect of $3\times10^{-30}$ kg. How much energy is released? ($c = 3\times10^{8}$ m/s)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2.7\\times10^{-13}$ J"},{"key":"b","text":"$2.7\\times10^{-21}$ J"},{"key":"c","text":"$1.8\\times10^{-21}$ J"},{"key":"d","text":"$9\\times10^{-22}$ J"}]$j$::jsonb, 'engine:PD.P5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$A nuclear reaction has a mass defect of $3\times10^{-30}$ kg. How much energy is released? ($c = 3\times10^{8}$ m/s)$j$ and x.source_note = 'engine:PD.P5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = Δm c².
E = $3\times10^{-30}$ × 9×10¹⁶.
E = $2.7\times10^{-13}$ J.

Why not the others:
- **B:** c² = 9×10¹⁶, not 9×10⁸.
- **C:** c² means c × c, not 2c.
- **D:** E = mc²: square the speed of light.

> Mass defect turns into energy: E = Δmc².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A nuclear reaction has a mass defect of $2\times10^{-28}$ kg. How much energy is released? ($c = 3\times10^{8}$ m/s)$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1.8\\times10^{-11}$ J"},{"key":"b","text":"$1.8\\times10^{-19}$ J"},{"key":"c","text":"$1.2\\times10^{-19}$ J"},{"key":"d","text":"$6\\times10^{-20}$ J"}]$j$::jsonb, 'engine:PD.P5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$A nuclear reaction has a mass defect of $2\times10^{-28}$ kg. How much energy is released? ($c = 3\times10^{8}$ m/s)$j$ and x.source_note = 'engine:PD.P5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = Δm c².
E = $2\times10^{-28}$ × 9×10¹⁶.
E = $1.8\times10^{-11}$ J.

Why not the others:
- **B:** c² = 9×10¹⁶, not 9×10⁸.
- **C:** c² means c × c, not 2c.
- **D:** E = mc²: square the speed of light.

> Mass defect turns into energy: E = Δmc².$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.4.q001', pg_temp.tid('csca_phy', 5, 4), 'theory', 1, $j${"kind":"theory","id":"PD.P5.4.q001","topic":"P5.4","level":1,"stems":["The Sun's energy comes mainly from:"],"options":["nuclear fusion of hydrogen into helium","nuclear fission of uranium","burning (chemical reactions)","radioactive decay of carbon"],"answer":0,"why_wrong":{"1":"Fission splits heavy nuclei (power stations).","2":"Chemical burning gives far too little energy.","3":"Not the main source."},"explanation":["Fusion: light nuclei join; mass defect → energy."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The Sun's energy comes mainly from:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"nuclear fission of uranium"},{"key":"b","text":"burning (chemical reactions)"},{"key":"c","text":"nuclear fusion of hydrogen into helium"},{"key":"d","text":"radioactive decay of carbon"}]$j$::jsonb, 'engine:PD.P5.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$The Sun's energy comes mainly from:$j$ and x.source_note = 'engine:PD.P5.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Fusion: light nuclei join; mass defect → energy.

Why not the others:
- **A:** Fission splits heavy nuclei (power stations).
- **B:** Chemical burning gives far too little energy.
- **D:** Not the main source.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.P5.4.q002', pg_temp.tid('csca_phy', 5, 4), 'theory', 2, $j${"kind":"theory","id":"PD.P5.4.q002","topic":"P5.4","level":2,"stems":["In a nuclear reaction, which quantities are conserved?"],"options":["mass number and charge (atomic number)","only mass","the number of neutrons only","nothing"],"answer":0,"why_wrong":{"1":"Some mass becomes energy; the NUMBERS are conserved.","2":"Neutrons can turn into protons.","3":"A and Z always balance."},"explanation":["Balance the top (A) and bottom (Z) numbers on both sides."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a nuclear reaction, which quantities are conserved?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"nothing"},{"key":"b","text":"the number of neutrons only"},{"key":"c","text":"mass number and charge (atomic number)"},{"key":"d","text":"only mass"}]$j$::jsonb, 'engine:PD.P5.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_phy', 5, 4) and not exists (select 1 from questions x where x.body = $j$In a nuclear reaction, which quantities are conserved?$j$ and x.source_note = 'engine:PD.P5.4.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Balance the top (A) and bottom (Z) numbers on both sides.

Why not the others:
- **A:** A and Z always balance.
- **B:** Neutrons can turn into protons.
- **D:** Some mass becomes energy; the NUMBERS are conserved.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.1.t001', pg_temp.tid('csca_math', 0, 1), 'template', 1, $j${"kind":"template","id":"PD.M0.1.t001","topic":"M0.1","level":1,"vars":{"a":{"set":[12,18,24,30,36,42,48,60]},"b":{"set":[8,16,20,27,45,54,72,90]}},"constraints":["a != b","gcd(a,b) > 1"],"variants":[{"stems":["What is the highest common factor (HCF) of {a} and {b}?"],"answer":"gcd(a,b)","format":"int","distractors":[{"expr":"lcm(a,b)","why":"That is the LCM (lowest common multiple)."},{"expr":"a*b","why":"The HCF divides both numbers; it is never bigger than them."},{"expr":"gcd(a,b)/2","why":"Check: {=gcd(a,b)} also divides both, so it is bigger."}],"solution":["{a} and {b} share the factor {=gcd(a,b)} and no bigger one.","HCF = {=gcd(a,b)}."]},{"stems":["What is the lowest common multiple (LCM) of {a} and {b}?"],"answer":"lcm(a,b)","format":"int","distractors":[{"expr":"gcd(a,b)","why":"That is the HCF."},{"expr":"a*b","why":"a × b is a common multiple but not the LOWEST one (divide by the HCF)."},{"expr":"a+b","why":"Not a multiple of both."}],"solution":["LCM = a × b ÷ HCF.","= {a} × {b} ÷ {=gcd(a,b)} = {=lcm(a,b)}."]}],"concept":["HCF × LCM = a × b."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the highest common factor (HCF) of 36 and 8?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"288"},{"key":"b","text":"72"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 1) and not exists (select 1 from questions x where x.body = $j$What is the highest common factor (HCF) of 36 and 8?$j$ and x.source_note = 'engine:PD.M0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$36 and 8 share the factor 4 and no bigger one.
HCF = 4.

Why not the others:
- **A:** The HCF divides both numbers; it is never bigger than them.
- **B:** That is the LCM (lowest common multiple).
- **D:** Check: 4 also divides both, so it is bigger.

> HCF × LCM = a × b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the lowest common multiple (LCM) of 60 and 45?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"15"},{"key":"b","text":"2700"},{"key":"c","text":"180"},{"key":"d","text":"105"}]$j$::jsonb, 'engine:PD.M0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 1) and not exists (select 1 from questions x where x.body = $j$What is the lowest common multiple (LCM) of 60 and 45?$j$ and x.source_note = 'engine:PD.M0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$LCM = a × b ÷ HCF.
= 60 × 45 ÷ 15 = 180.

Why not the others:
- **A:** That is the HCF.
- **B:** a × b is a common multiple but not the LOWEST one (divide by the HCF).
- **D:** Not a multiple of both.

> HCF × LCM = a × b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the lowest common multiple (LCM) of 48 and 27?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"1296"},{"key":"c","text":"75"},{"key":"d","text":"432"}]$j$::jsonb, 'engine:PD.M0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 1) and not exists (select 1 from questions x where x.body = $j$What is the lowest common multiple (LCM) of 48 and 27?$j$ and x.source_note = 'engine:PD.M0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$LCM = a × b ÷ HCF.
= 48 × 27 ÷ 3 = 432.

Why not the others:
- **A:** That is the HCF.
- **B:** a × b is a common multiple but not the LOWEST one (divide by the HCF).
- **C:** Not a multiple of both.

> HCF × LCM = a × b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the highest common factor (HCF) of 12 and 16?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"48"},{"key":"d","text":"192"}]$j$::jsonb, 'engine:PD.M0.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 1) and not exists (select 1 from questions x where x.body = $j$What is the highest common factor (HCF) of 12 and 16?$j$ and x.source_note = 'engine:PD.M0.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$12 and 16 share the factor 4 and no bigger one.
HCF = 4.

Why not the others:
- **B:** Check: 4 also divides both, so it is bigger.
- **C:** That is the LCM (lowest common multiple).
- **D:** The HCF divides both numbers; it is never bigger than them.

> HCF × LCM = a × b.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.1.q001', pg_temp.tid('csca_math', 0, 1), 'theory', 1, $j${"kind":"theory","id":"PD.M0.1.q001","topic":"M0.1","level":1,"stems":["Which of these numbers is irrational?"],"options":["$\\sqrt{2}$","$\\sqrt{9}$","$0.\\overline{3}$","$\\frac{22}{7}$"],"answer":0,"why_wrong":{"1":"√9 = 3, an integer.","2":"0.333… = 1/3.","3":"22/7 is a fraction (π is irrational, 22/7 is not)."},"explanation":["Irrational: cannot be written as p/q. √2, √3, π are irrational."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of these numbers is irrational?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$0.\\overline{3}$"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"$\\frac{22}{7}$"},{"key":"d","text":"$\\sqrt{9}$"}]$j$::jsonb, 'engine:PD.M0.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 1) and not exists (select 1 from questions x where x.body = $j$Which of these numbers is irrational?$j$ and x.source_note = 'engine:PD.M0.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Irrational: cannot be written as p/q. √2, √3, π are irrational.

Why not the others:
- **A:** 0.333… = 1/3.
- **C:** 22/7 is a fraction (π is irrational, 22/7 is not).
- **D:** √9 = 3, an integer.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.2.t001', pg_temp.tid('csca_math', 0, 2), 'template', 1, $j${"kind":"template","id":"PD.M0.2.t001","topic":"M0.2","level":1,"vars":{"b":{"set":[2,3,5]},"m":{"int":[2,6]},"n":{"int":[2,5]}},"constraints":["b^(m+n) <= 3125"],"variants":[{"stems":["Simplify $\\dfrac{{b}^{{=m+n}}}{{b}^{{n}}}$."],"answer":"b^m","format":"int","distractors":[{"expr":"b^(m+2*n)","why":"Dividing powers SUBTRACTS the indices."},{"expr":"b^((m+n)/n)","why":"Subtract the indices, don't divide them."},{"expr":"1","why":"{=m+n} − {n} = {m}, not 0."}],"solution":["aᵐ ÷ aⁿ = aᵐ⁻ⁿ.","${b}^{{=m+n}-{n}} = {b}^{{m}}$ = {=b^m}."]}],"concept":["aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ ÷ aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Simplify $\dfrac{2^{8}}{2^{5}}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8192"},{"key":"b","text":"8"},{"key":"c","text":"1"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Simplify $\dfrac{2^{8}}{2^{5}}$.$j$ and x.source_note = 'engine:PD.M0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aᵐ ÷ aⁿ = aᵐ⁻ⁿ.
$2^{8-5} = 2^{3}$ = 8.

Why not the others:
- **A:** Dividing powers SUBTRACTS the indices.
- **C:** 8 − 5 = 3, not 0.
- **D:** A common slip value — recheck each step.

> aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ ÷ aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Simplify $\dfrac{2^{5}}{2^{2}}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"1"},{"key":"d","text":"128"}]$j$::jsonb, 'engine:PD.M0.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Simplify $\dfrac{2^{5}}{2^{2}}$.$j$ and x.source_note = 'engine:PD.M0.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aᵐ ÷ aⁿ = aᵐ⁻ⁿ.
$2^{5-2} = 2^{3}$ = 8.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** 5 − 2 = 3, not 0.
- **D:** Dividing powers SUBTRACTS the indices.

> aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ ÷ aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.2.t002', pg_temp.tid('csca_math', 0, 2), 'template', 2, $j${"kind":"template","id":"PD.M0.2.t002","topic":"M0.2","level":2,"vars":{"k":{"set":[8,27,64,125]},"p":{"set":[1,2]}},"derived":{"r":"round(k^(1/3))"},"variants":[{"stems":["Evaluate ${k}^{\\frac{{p}}{3}}$."],"answer":"r^p","format":"int","distractors":[{"expr":"k*p/3","why":"A fractional index is a ROOT then a power, not a multiplication."},{"expr":"r^(p+1)","why":"Cube root of {k} = {r}, then raise to the power {p}."},{"expr":"k^p/3","why":"a^(p/q) = (q-th root of a)^p."}],"solution":["a^(p/q) = (ᵠ√a)^p.","∛{k} = {r}.","${r}^{{p}}$ = {=r^p}."]}],"concept":["Denominator of the index = root; numerator = power."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $125^{\frac{1}{3}}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"25"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M0.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Evaluate $125^{\frac{1}{3}}$.$j$ and x.source_note = 'engine:PD.M0.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a^(p/q) = (ᵠ√a)^p.
∛125 = 5.
$5^{1}$ = 5.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Cube root of 125 = 5, then raise to the power 1.
- **D:** A common slip value — recheck each step.

> Denominator of the index = root; numerator = power.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $64^{\frac{1}{3}}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M0.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Evaluate $64^{\frac{1}{3}}$.$j$ and x.source_note = 'engine:PD.M0.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a^(p/q) = (ᵠ√a)^p.
∛64 = 4.
$4^{1}$ = 4.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Cube root of 64 = 4, then raise to the power 1.
- **D:** A common slip value — recheck each step.

> Denominator of the index = root; numerator = power.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.2.t003', pg_temp.tid('csca_math', 0, 2), 'template', 2, $j${"kind":"template","id":"PD.M0.2.t003","topic":"M0.2","level":2,"vars":{"a":{"set":[2,3,4,5]},"b":{"set":[2,3,5,6]}},"variants":[{"stems":["Simplify $\\sqrt{{=a^2*b}}$."],"answer":"a*sqrt(b)","format":"surd","distractors":[{"expr":"a^2*sqrt(b)","why":"√(a²b) = a√b: the square root of a² is a."},{"expr":"b*sqrt(a)","why":"Take out the PERFECT SQUARE factor {=a^2}."},{"expr":"sqrt(a)*b","why":"√{=a^2} = {a}, and {b} stays under the root."}],"solution":["{=a^2*b} = {=a^2} × {b}.","√({=a^2} × {b}) = {a}√{b}."]}],"concept":["√(a²b) = a√b: pull out perfect squares."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Simplify $\sqrt{80}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"$4\\sqrt{5}$"},{"key":"c","text":"$16\\sqrt{5}$"},{"key":"d","text":"$8\\sqrt{5}$"}]$j$::jsonb, 'engine:PD.M0.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Simplify $\sqrt{80}$.$j$ and x.source_note = 'engine:PD.M0.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$80 = 16 × 5.
√(16 × 5) = 4√5.

Why not the others:
- **A:** Take out the PERFECT SQUARE factor 16.
- **C:** √(a²b) = a√b: the square root of a² is a.
- **D:** A common slip value — recheck each step.

> √(a²b) = a√b: pull out perfect squares.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Simplify $\sqrt{18}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$2\\sqrt{3}$"},{"key":"b","text":"$3\\sqrt{2}$"},{"key":"c","text":"$6\\sqrt{2}$"},{"key":"d","text":"$9\\sqrt{2}$"}]$j$::jsonb, 'engine:PD.M0.2.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 2) and not exists (select 1 from questions x where x.body = $j$Simplify $\sqrt{18}$.$j$ and x.source_note = 'engine:PD.M0.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$18 = 9 × 2.
√(9 × 2) = 3√2.

Why not the others:
- **A:** Take out the PERFECT SQUARE factor 9.
- **C:** A common slip value — recheck each step.
- **D:** √(a²b) = a√b: the square root of a² is a.

> √(a²b) = a√b: pull out perfect squares.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.3.t001', pg_temp.tid('csca_math', 0, 3), 'template', 1, $j${"kind":"template","id":"PD.M0.3.t001","topic":"M0.3","level":1,"vars":{"a":{"int":[1,9]},"b":{"int":[1,9]}},"variants":[{"stems":["Expand $(x + {a})(x - {b})$."],"answer_text":"${poly(1, a-b, -a*b)}$","distractors":[{"text":"${poly(1, b-a, -a*b)}$","why":"The x-term is (+{a}) + (−{b}) = {=a-b}."},{"text":"${poly(1, a-b, a*b)}$","why":"(+{a}) × (−{b}) is NEGATIVE."},{"text":"${poly(1, 0, -a*b)}$","why":"Don't forget the middle term {=a-b}x."}],"solution":["(x + p)(x + q) = x² + (p + q)x + pq with p = {a}, q = −{b}.","= {poly(1, a-b, -a*b)}."]}],"constraints":["a != b"],"concept":["(x + p)(x + q) = x² + (p + q)x + pq."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Expand $(x + 9)(x - 5)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x^{2}-4x-45$"},{"key":"b","text":"$x^{2}+4x+45$"},{"key":"c","text":"$x^{2}+4x-45$"},{"key":"d","text":"$x^{2}-45$"}]$j$::jsonb, 'engine:PD.M0.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 3) and not exists (select 1 from questions x where x.body = $j$Expand $(x + 9)(x - 5)$.$j$ and x.source_note = 'engine:PD.M0.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(x + p)(x + q) = x² + (p + q)x + pq with p = 9, q = −5.
= $x^{2}+4x-45$.

Why not the others:
- **A:** The x-term is (+9) + (−5) = 4.
- **B:** (+9) × (−5) is NEGATIVE.
- **D:** Don't forget the middle term 4x.

> (x + p)(x + q) = x² + (p + q)x + pq.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Expand $(x + 5)(x - 8)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x^{2}-40$"},{"key":"b","text":"$x^{2}-3x-40$"},{"key":"c","text":"$x^{2}+3x-40$"},{"key":"d","text":"$x^{2}-3x+40$"}]$j$::jsonb, 'engine:PD.M0.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 3) and not exists (select 1 from questions x where x.body = $j$Expand $(x + 5)(x - 8)$.$j$ and x.source_note = 'engine:PD.M0.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(x + p)(x + q) = x² + (p + q)x + pq with p = 5, q = −8.
= $x^{2}-3x-40$.

Why not the others:
- **A:** Don't forget the middle term −3x.
- **C:** The x-term is (+5) + (−8) = −3.
- **D:** (+5) × (−8) is NEGATIVE.

> (x + p)(x + q) = x² + (p + q)x + pq.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.3.t002', pg_temp.tid('csca_math', 0, 3), 'template', 2, $j${"kind":"template","id":"PD.M0.3.t002","topic":"M0.3","level":2,"vars":{"s":{"int":[3,9]},"p":{"int":[1,12]}},"variants":[{"stems":["If $a + b = {s}$ and $ab = {p}$, find $a^2 + b^2$."],"answer":"s^2-2*p","format":"int","distractors":[{"expr":"s^2","why":"(a + b)² = a² + 2ab + b²: subtract 2ab."},{"expr":"s^2+2*p","why":"Subtract 2ab, don't add it."},{"expr":"s^2-p","why":"The middle term is 2ab = {=2*p}."}],"solution":["a² + b² = (a + b)² − 2ab.","= {s}² − 2 × {p} = {=s^2-2*p}."]}],"concept":["a² + b² = (a + b)² − 2ab; (a − b)² = (a + b)² − 4ab."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$If $a + b = 6$ and $ab = 3$, find $a^2 + b^2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"33"},{"key":"b","text":"36"},{"key":"c","text":"42"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:PD.M0.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 3) and not exists (select 1 from questions x where x.body = $j$If $a + b = 6$ and $ab = 3$, find $a^2 + b^2$.$j$ and x.source_note = 'engine:PD.M0.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² + b² = (a + b)² − 2ab.
= 6² − 2 × 3 = 30.

Why not the others:
- **A:** The middle term is 2ab = 6.
- **B:** (a + b)² = a² + 2ab + b²: subtract 2ab.
- **C:** Subtract 2ab, don't add it.

> a² + b² = (a + b)² − 2ab; (a − b)² = (a + b)² − 4ab.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$If $a + b = 9$ and $ab = 10$, find $a^2 + b^2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"61"},{"key":"b","text":"81"},{"key":"c","text":"101"},{"key":"d","text":"71"}]$j$::jsonb, 'engine:PD.M0.3.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 3) and not exists (select 1 from questions x where x.body = $j$If $a + b = 9$ and $ab = 10$, find $a^2 + b^2$.$j$ and x.source_note = 'engine:PD.M0.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a² + b² = (a + b)² − 2ab.
= 9² − 2 × 10 = 61.

Why not the others:
- **B:** (a + b)² = a² + 2ab + b²: subtract 2ab.
- **C:** Subtract 2ab, don't add it.
- **D:** The middle term is 2ab = 20.

> a² + b² = (a + b)² − 2ab; (a − b)² = (a + b)² − 4ab.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.4.t001', pg_temp.tid('csca_math', 0, 4), 'template', 1, $j${"kind":"template","id":"PD.M0.4.t001","topic":"M0.4","level":1,"vars":{"x":{"int":[-5,6]},"y":{"int":[-5,6]},"a":{"int":[1,4]},"b":{"int":[1,3]}},"derived":{"s":"x+y","t":"a*x-b*y"},"variants":[{"stems":["Solve: $x + y = {s}$ and ${a}x - {b}y = {t}$. What is x?"],"answer":"x","format":"int","distractors":[{"expr":"y","why":"That is y; the question asks for x."},{"expr":"-x","why":"Sign slip when eliminating."},{"expr":"(t+b*s)/(a-b)","why":"Multiply the first equation by {b} and ADD: ({a} + {b})x = {=t+b*s}."}],"solution":["×{b} first equation: {b}x + {b}y = {=b*s}.","Add: {=a+b}x = {=t+b*s}.","x = {x} (then y = {y})."]}],"constraints":["x != y","a != b"],"concept":["Eliminate one letter by matching its coefficients."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve: $x + y = -3$ and $4x - 1y = 8$. What is x?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"−4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M0.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 4) and not exists (select 1 from questions x where x.body = $j$Solve: $x + y = -3$ and $4x - 1y = 8$. What is x?$j$ and x.source_note = 'engine:PD.M0.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$×1 first equation: 1x + 1y = −3.
Add: 5x = 5.
x = 1 (then y = −4).

Why not the others:
- **A:** Sign slip when eliminating.
- **C:** That is y; the question asks for x.
- **D:** A common slip value — recheck each step.

> Eliminate one letter by matching its coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve: $x + y = 8$ and $2x - 3y = 6$. What is x?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−30"},{"key":"b","text":"−6"},{"key":"c","text":"2"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M0.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 4) and not exists (select 1 from questions x where x.body = $j$Solve: $x + y = 8$ and $2x - 3y = 6$. What is x?$j$ and x.source_note = 'engine:PD.M0.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$×3 first equation: 3x + 3y = 24.
Add: 5x = 30.
x = 6 (then y = 2).

Why not the others:
- **A:** Multiply the first equation by 3 and ADD: (2 + 3)x = 30.
- **B:** Sign slip when eliminating.
- **C:** That is y; the question asks for x.

> Eliminate one letter by matching its coefficients.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.5.t001', pg_temp.tid('csca_math', 0, 5), 'template', 1, $j${"kind":"template","id":"PD.M0.5.t001","topic":"M0.5","level":1,"vars":{"r1":{"int":[-6,6]},"r2":{"int":[-6,6]}},"constraints":["r1 < r2","r1 != 0","r2 != 0"],"variants":[{"stems":["Solve ${poly(1, -(r1+r2), r1*r2)} = 0$."],"answer_text":"x = {r1} or x = {r2}","distractors":[{"text":"x = {=-r1} or x = {=-r2}","why":"(x − p)(x − q) = 0 gives x = p, q — watch the signs."},{"text":"x = {=r1*r2} or x = 1","why":"Find two numbers that ADD to {=r1+r2} and MULTIPLY to {=r1*r2}."},{"text":"x = {r1} only","why":"A quadratic with two different factors has two roots."}],"solution":["Two numbers with sum {=r1+r2} and product {=r1*r2}: {r1} and {r2}.","(x − ({r1}))(x − ({r2})) = 0 → x = {r1} or {r2}."]},{"stems":["The roots of ${poly(1, -(r1+r2), r1*r2)} = 0$ are α and β. What is $\\alpha + \\beta$?"],"answer":"r1+r2","format":"int","distractors":[{"expr":"-(r1+r2)","why":"α + β = −b/a = −({=-(r1+r2)})."},{"expr":"r1*r2","why":"That is αβ = c/a."},{"expr":"r2-r1","why":"Sum, not difference."}],"solution":["Vieta: α + β = −b/a.","= {=r1+r2}."]}],"concept":["ax² + bx + c = 0: α + β = −b/a, αβ = c/a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The roots of $x^{2}+5x+6 = 0$ are α and β. What is $\alpha + \beta$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"5"},{"key":"c","text":"−5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M0.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 5) and not exists (select 1 from questions x where x.body = $j$The roots of $x^{2}+5x+6 = 0$ are α and β. What is $\alpha + \beta$?$j$ and x.source_note = 'engine:PD.M0.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vieta: α + β = −b/a.
= −5.

Why not the others:
- **A:** Sum, not difference.
- **B:** α + β = −b/a = −(5).
- **D:** That is αβ = c/a.

> ax² + bx + c = 0: α + β = −b/a, αβ = c/a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The roots of $x^{2}-2x-24 = 0$ are α and β. What is $\alpha + \beta$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"−24"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M0.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 5) and not exists (select 1 from questions x where x.body = $j$The roots of $x^{2}-2x-24 = 0$ are α and β. What is $\alpha + \beta$?$j$ and x.source_note = 'engine:PD.M0.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vieta: α + β = −b/a.
= 2.

Why not the others:
- **A:** Sum, not difference.
- **C:** That is αβ = c/a.
- **D:** α + β = −b/a = −(−2).

> ax² + bx + c = 0: α + β = −b/a, αβ = c/a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $x^{2}+x-30 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"x = −6 or x = 5"},{"key":"b","text":"x = 6 or x = −5"},{"key":"c","text":"x = −6 only"},{"key":"d","text":"x = −30 or x = 1"}]$j$::jsonb, 'engine:PD.M0.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 5) and not exists (select 1 from questions x where x.body = $j$Solve $x^{2}+x-30 = 0$.$j$ and x.source_note = 'engine:PD.M0.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Two numbers with sum −1 and product −30: −6 and 5.
(x − (−6))(x − (5)) = 0 → x = −6 or 5.

Why not the others:
- **B:** (x − p)(x − q) = 0 gives x = p, q — watch the signs.
- **C:** A quadratic with two different factors has two roots.
- **D:** Find two numbers that ADD to −1 and MULTIPLY to −30.

> ax² + bx + c = 0: α + β = −b/a, αβ = c/a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $x^{2}-6x+8 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"x = −2 or x = −4"},{"key":"b","text":"x = 2 only"},{"key":"c","text":"x = 8 or x = 1"},{"key":"d","text":"x = 2 or x = 4"}]$j$::jsonb, 'engine:PD.M0.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 5) and not exists (select 1 from questions x where x.body = $j$Solve $x^{2}-6x+8 = 0$.$j$ and x.source_note = 'engine:PD.M0.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Two numbers with sum 6 and product 8: 2 and 4.
(x − (2))(x − (4)) = 0 → x = 2 or 4.

Why not the others:
- **A:** (x − p)(x − q) = 0 gives x = p, q — watch the signs.
- **B:** A quadratic with two different factors has two roots.
- **C:** Find two numbers that ADD to 6 and MULTIPLY to 8.

> ax² + bx + c = 0: α + β = −b/a, αβ = c/a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.6.q001', pg_temp.tid('csca_math', 0, 6), 'theory', 1, $j${"kind":"theory","id":"PD.M0.6.q001","topic":"M0.6","level":1,"stems":["The interior angles of a regular hexagon are each:"],"options":["120°","108°","135°","60°"],"answer":0,"why_wrong":{"1":"108° is a regular pentagon.","2":"135° is a regular octagon.","3":"60° is the CENTRAL angle (or an equilateral triangle)."},"explanation":["Sum = (n − 2) × 180° = 720°; ÷ 6 = 120°."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The interior angles of a regular hexagon are each:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"60°"},{"key":"b","text":"135°"},{"key":"c","text":"108°"},{"key":"d","text":"120°"}]$j$::jsonb, 'engine:PD.M0.6.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 6) and not exists (select 1 from questions x where x.body = $j$The interior angles of a regular hexagon are each:$j$ and x.source_note = 'engine:PD.M0.6.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Sum = (n − 2) × 180° = 720°; ÷ 6 = 120°.

Why not the others:
- **A:** 60° is the CENTRAL angle (or an equilateral triangle).
- **B:** 135° is a regular octagon.
- **C:** 108° is a regular pentagon.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.6.t001', pg_temp.tid('csca_math', 0, 6), 'template', 1, $j${"kind":"template","id":"PD.M0.6.t001","topic":"M0.6","level":1,"vars":{"n":{"set":[5,6,8,9,10,12]}},"variants":[{"stems":["What is the sum of the interior angles of a {n}-sided polygon?"],"answer":"(n-2)*180","format":"deg","distractors":[{"expr":"n*180","why":"Sum = (n − 2) × 180°."},{"expr":"360","why":"360° is the sum of the EXTERIOR angles."},{"expr":"(n-1)*180","why":"Subtract 2, not 1."}],"solution":["Sum = (n − 2) × 180°.","= {=n-2} × 180° = {=(n-2)*180}°."]}],"concept":["Interior sum (n − 2)·180°; exterior angles always total 360°."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the sum of the interior angles of a 12-sided polygon?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2160°"},{"key":"b","text":"1980°"},{"key":"c","text":"1800°"},{"key":"d","text":"360°"}]$j$::jsonb, 'engine:PD.M0.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 6) and not exists (select 1 from questions x where x.body = $j$What is the sum of the interior angles of a 12-sided polygon?$j$ and x.source_note = 'engine:PD.M0.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Sum = (n − 2) × 180°.
= 10 × 180° = 1800°.

Why not the others:
- **A:** Sum = (n − 2) × 180°.
- **B:** Subtract 2, not 1.
- **D:** 360° is the sum of the EXTERIOR angles.

> Interior sum (n − 2)·180°; exterior angles always total 360°.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the sum of the interior angles of a 10-sided polygon?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1620°"},{"key":"b","text":"1440°"},{"key":"c","text":"360°"},{"key":"d","text":"1800°"}]$j$::jsonb, 'engine:PD.M0.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 6) and not exists (select 1 from questions x where x.body = $j$What is the sum of the interior angles of a 10-sided polygon?$j$ and x.source_note = 'engine:PD.M0.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Sum = (n − 2) × 180°.
= 8 × 180° = 1440°.

Why not the others:
- **A:** Subtract 2, not 1.
- **C:** 360° is the sum of the EXTERIOR angles.
- **D:** Sum = (n − 2) × 180°.

> Interior sum (n − 2)·180°; exterior angles always total 360°.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M0.6.q002', pg_temp.tid('csca_math', 0, 6), 'theory', 2, $j${"kind":"theory","id":"PD.M0.6.q002","topic":"M0.6","level":2,"stems":["Two similar triangles have sides in the ratio 1 : 3. The ratio of their areas is:"],"options":["1 : 9","1 : 3","1 : 6","1 : 27"],"answer":0,"why_wrong":{"1":"Lengths scale by k, areas by k².","2":"Not 2k.","3":"k³ is for volumes."},"explanation":["Areas scale by the square of the length ratio."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two similar triangles have sides in the ratio 1 : 3. The ratio of their areas is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 : 3"},{"key":"b","text":"1 : 6"},{"key":"c","text":"1 : 27"},{"key":"d","text":"1 : 9"}]$j$::jsonb, 'engine:PD.M0.6.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 0, 6) and not exists (select 1 from questions x where x.body = $j$Two similar triangles have sides in the ratio 1 : 3. The ratio of their areas is:$j$ and x.source_note = 'engine:PD.M0.6.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Areas scale by the square of the length ratio.

Why not the others:
- **A:** Lengths scale by k, areas by k².
- **B:** Not 2k.
- **C:** k³ is for volumes.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.1.t001', pg_temp.tid('csca_math', 1, 1), 'template', 1, $j${"kind":"template","id":"PD.M1.1.t001","topic":"M1.1","level":1,"vars":{"n":{"int":[2,6]}},"variants":[{"stems":["A set has {n} elements. How many subsets does it have?"],"answer":"2^n","format":"int","distractors":[{"expr":"2^n-1","why":"That leaves out one subset (the empty set or the set itself)."},{"expr":"2*n","why":"Each element is in or out: 2 × 2 × … = 2ⁿ."},{"expr":"n^2","why":"Number of subsets is 2ⁿ."}],"solution":["Each element: in or out → 2 choices.","$2^{{n}}$ = {=2^n} subsets (including ∅ and the set itself)."]},{"stems":["A set has {n} elements. How many PROPER subsets does it have?"],"answer":"2^n-1","format":"int","distractors":[{"expr":"2^n","why":"A proper subset cannot be the set itself: subtract 1."},{"expr":"2^n-2","why":"∅ IS a proper subset; only the set itself is excluded."},{"expr":"n","why":"Count all choices: 2ⁿ − 1."}],"solution":["All subsets: $2^{{n}}$ = {=2^n}.","Remove the set itself: {=2^n-1}."]}],"concept":["n elements → 2ⁿ subsets, 2ⁿ − 1 proper subsets."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 6 elements. How many PROPER subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"64"},{"key":"b","text":"6"},{"key":"c","text":"62"},{"key":"d","text":"63"}]$j$::jsonb, 'engine:PD.M1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$A set has 6 elements. How many PROPER subsets does it have?$j$ and x.source_note = 'engine:PD.M1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$All subsets: $2^{6}$ = 64.
Remove the set itself: 63.

Why not the others:
- **A:** A proper subset cannot be the set itself: subtract 1.
- **B:** Count all choices: 2ⁿ − 1.
- **C:** ∅ IS a proper subset; only the set itself is excluded.

> n elements → 2ⁿ subsets, 2ⁿ − 1 proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 3 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$A set has 3 elements. How many subsets does it have?$j$ and x.source_note = 'engine:PD.M1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each element: in or out → 2 choices.
$2^{3}$ = 8 subsets (including ∅ and the set itself).

Why not the others:
- **A:** That leaves out one subset (the empty set or the set itself).
- **B:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **C:** Number of subsets is 2ⁿ.

> n elements → 2ⁿ subsets, 2ⁿ − 1 proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 5 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"31"},{"key":"c","text":"25"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$A set has 5 elements. How many subsets does it have?$j$ and x.source_note = 'engine:PD.M1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Each element: in or out → 2 choices.
$2^{5}$ = 32 subsets (including ∅ and the set itself).

Why not the others:
- **A:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **B:** That leaves out one subset (the empty set or the set itself).
- **C:** Number of subsets is 2ⁿ.

> n elements → 2ⁿ subsets, 2ⁿ − 1 proper subsets.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A set has 4 elements. How many subsets does it have?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"15"},{"key":"c","text":"8"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:PD.M1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$A set has 4 elements. How many subsets does it have?$j$ and x.source_note = 'engine:PD.M1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Each element: in or out → 2 choices.
$2^{4}$ = 16 subsets (including ∅ and the set itself).

Why not the others:
- **B:** That leaves out one subset (the empty set or the set itself).
- **C:** Each element is in or out: 2 × 2 × … = 2ⁿ.
- **D:** A common slip value — recheck each step.

> n elements → 2ⁿ subsets, 2ⁿ − 1 proper subsets.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.1.q001', pg_temp.tid('csca_math', 1, 1), 'theory', 1, $j${"kind":"theory","id":"PD.M1.1.q001","topic":"M1.1","level":1,"stems":["Let A = {1, 2} and B = {1, 2, 3}. Which statement is correct?"],"options":["A ⊆ B","B ⊆ A","A = B","1 ⊆ A"],"answer":0,"why_wrong":{"1":"3 ∈ B but 3 ∉ A.","2":"They have different elements.","3":"1 is an element: write 1 ∈ A (⊆ is for sets)."},"explanation":["Every element of A is in B, so A ⊆ B (in fact A ⊊ B)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let A = {1, 2} and B = {1, 2, 3}. Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"A ⊆ B"},{"key":"b","text":"A = B"},{"key":"c","text":"1 ⊆ A"},{"key":"d","text":"B ⊆ A"}]$j$::jsonb, 'engine:PD.M1.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$Let A = {1, 2} and B = {1, 2, 3}. Which statement is correct?$j$ and x.source_note = 'engine:PD.M1.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Every element of A is in B, so A ⊆ B (in fact A ⊊ B).

Why not the others:
- **B:** They have different elements.
- **C:** 1 is an element: write 1 ∈ A (⊆ is for sets).
- **D:** 3 ∈ B but 3 ∉ A.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.1.q002', pg_temp.tid('csca_math', 1, 1), 'theory', 2, $j${"kind":"theory","id":"PD.M1.1.q002","topic":"M1.1","level":2,"stems":["A = {x | x² − 3x + 2 = 0}. Which is correct?"],"options":["A = {1, 2}","A = {−1, −2}","A = {3, 2}","A = ∅"],"answer":0,"why_wrong":{"1":"(x − 1)(x − 2) = 0 gives x = 1, 2 (sign slip).","2":"Those are coefficients, not roots.","3":"The equation has real roots."},"explanation":["Solve the equation; the set is its roots."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = {x | x² − 3x + 2 = 0}. Which is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A = {−1, −2}"},{"key":"b","text":"A = {3, 2}"},{"key":"c","text":"A = {1, 2}"},{"key":"d","text":"A = ∅"}]$j$::jsonb, 'engine:PD.M1.1.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 1) and not exists (select 1 from questions x where x.body = $j$A = {x | x² − 3x + 2 = 0}. Which is correct?$j$ and x.source_note = 'engine:PD.M1.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Solve the equation; the set is its roots.

Why not the others:
- **A:** (x − 1)(x − 2) = 0 gives x = 1, 2 (sign slip).
- **B:** Those are coefficients, not roots.
- **D:** The equation has real roots.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.2.t001', pg_temp.tid('csca_math', 1, 2), 'template', 2, $j${"kind":"template","id":"PD.M1.2.t001","topic":"M1.2","level":2,"vars":{"a":{"int":[-5,1]},"b":{"int":[2,7]},"c":{"int":[-3,5]}},"constraints":["c > a","c < b"],"variants":[{"stems":["A = $({a}, {b}]$ and B = {x | x > {c}}. Find A ∩ B."],"answer_text":"$({c}, {b}]$","distractors":[{"text":"$({a}, +\\infty)$","why":"That is A ∪ B. ∩ means numbers in BOTH sets."},{"text":"$[{c}, {b}]$","why":"x > {c} is strict: round bracket at {c}."},{"text":"$({a}, {c})$","why":"That part of A is NOT in B."}],"solution":["A ∩ B: x > {c} AND {a} < x ≤ {b}.","→ ({c}, {b}]."]},{"stems":["A = $({a}, {b}]$ and B = {x | x > {c}}. Find A ∪ B."],"answer_text":"$({a}, +\\infty)$","distractors":[{"text":"$({c}, {b}]$","why":"That is A ∩ B; ∪ takes everything in EITHER set."},{"text":"$[{a}, +\\infty)$","why":"{a} is not in A (round bracket)."},{"text":"$({a}, {b}]$","why":"B goes beyond {b} to +∞."}],"solution":["Everything in A or B: from {a} (not included) onwards.","→ ({a}, +∞)."]}],"concept":["Draw both on a number line: ∩ = overlap, ∪ = everything covered."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = $(-4, 7]$ and B = {x | x > 4}. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-4, +\\infty)$"},{"key":"b","text":"$[4, 7]$"},{"key":"c","text":"$(-4, 4)$"},{"key":"d","text":"$(4, 7]$"}]$j$::jsonb, 'engine:PD.M1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.body = $j$A = $(-4, 7]$ and B = {x | x > 4}. Find A ∩ B.$j$ and x.source_note = 'engine:PD.M1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A ∩ B: x > 4 AND −4 < x ≤ 7.
→ (4, 7].

Why not the others:
- **A:** That is A ∪ B. ∩ means numbers in BOTH sets.
- **B:** x > 4 is strict: round bracket at 4.
- **C:** That part of A is NOT in B.

> Draw both on a number line: ∩ = overlap, ∪ = everything covered.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = $(-5, 2]$ and B = {x | x > 1}. Find A ∪ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-5, +\\infty)$"},{"key":"b","text":"$(1, 2]$"},{"key":"c","text":"$(-5, 2]$"},{"key":"d","text":"$[-5, +\\infty)$"}]$j$::jsonb, 'engine:PD.M1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.body = $j$A = $(-5, 2]$ and B = {x | x > 1}. Find A ∪ B.$j$ and x.source_note = 'engine:PD.M1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Everything in A or B: from −5 (not included) onwards.
→ (−5, +∞).

Why not the others:
- **B:** That is A ∩ B; ∪ takes everything in EITHER set.
- **C:** B goes beyond 2 to +∞.
- **D:** −5 is not in A (round bracket).

> Draw both on a number line: ∩ = overlap, ∪ = everything covered.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = $(0, 4]$ and B = {x | x > 3}. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[3, 4]$"},{"key":"b","text":"$(0, +\\infty)$"},{"key":"c","text":"$(0, 3)$"},{"key":"d","text":"$(3, 4]$"}]$j$::jsonb, 'engine:PD.M1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.body = $j$A = $(0, 4]$ and B = {x | x > 3}. Find A ∩ B.$j$ and x.source_note = 'engine:PD.M1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A ∩ B: x > 3 AND 0 < x ≤ 4.
→ (3, 4].

Why not the others:
- **A:** x > 3 is strict: round bracket at 3.
- **B:** That is A ∪ B. ∩ means numbers in BOTH sets.
- **C:** That part of A is NOT in B.

> Draw both on a number line: ∩ = overlap, ∪ = everything covered.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A = $(-4, 2]$ and B = {x | x > −2}. Find A ∩ B.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-4, -2)$"},{"key":"b","text":"$(-4, +\\infty)$"},{"key":"c","text":"$[-2, 2]$"},{"key":"d","text":"$(-2, 2]$"}]$j$::jsonb, 'engine:PD.M1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.body = $j$A = $(-4, 2]$ and B = {x | x > −2}. Find A ∩ B.$j$ and x.source_note = 'engine:PD.M1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A ∩ B: x > −2 AND −4 < x ≤ 2.
→ (−2, 2].

Why not the others:
- **A:** That part of A is NOT in B.
- **B:** That is A ∪ B. ∩ means numbers in BOTH sets.
- **C:** x > −2 is strict: round bracket at −2.

> Draw both on a number line: ∩ = overlap, ∪ = everything covered.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.2.q001', pg_temp.tid('csca_math', 1, 2), 'theory', 1, $j${"kind":"theory","id":"PD.M1.2.q001","topic":"M1.2","level":1,"stems":["With U = ℝ and A = {x | x ≥ 2}, the complement of A is:"],"options":["{x | x < 2}","{x | x ≤ 2}","{x | x > 2}","{x | x ≤ −2}"],"answer":0,"why_wrong":{"1":"2 belongs to A, so it is NOT in the complement.","2":"That is part of A.","3":"The complement flips the inequality at 2."},"explanation":["Complement: everything not in A. ≥ becomes <."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$With U = ℝ and A = {x | x ≥ 2}, the complement of A is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"{x | x ≤ 2}"},{"key":"b","text":"{x | x ≤ −2}"},{"key":"c","text":"{x | x > 2}"},{"key":"d","text":"{x | x < 2}"}]$j$::jsonb, 'engine:PD.M1.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 2) and not exists (select 1 from questions x where x.body = $j$With U = ℝ and A = {x | x ≥ 2}, the complement of A is:$j$ and x.source_note = 'engine:PD.M1.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Complement: everything not in A. ≥ becomes <.

Why not the others:
- **A:** 2 belongs to A, so it is NOT in the complement.
- **B:** The complement flips the inequality at 2.
- **C:** That is part of A.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.3.q001', pg_temp.tid('csca_math', 1, 3), 'theory', 1, $j${"kind":"theory","id":"PD.M1.3.q001","topic":"M1.3","level":1,"stems":["If a > b and c < 0, which must be true?"],"options":["ac < bc","ac > bc","a + c < b + c","a/c > b/c"],"answer":0,"why_wrong":{"1":"Multiplying by a negative number FLIPS the inequality.","2":"Adding the same number keeps the order.","3":"Dividing by a negative flips it too."},"explanation":["× or ÷ by a negative → flip the sign."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$If a > b and c < 0, which must be true?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"ac > bc"},{"key":"b","text":"a + c < b + c"},{"key":"c","text":"ac < bc"},{"key":"d","text":"a/c > b/c"}]$j$::jsonb, 'engine:PD.M1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.body = $j$If a > b and c < 0, which must be true?$j$ and x.source_note = 'engine:PD.M1.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$× or ÷ by a negative → flip the sign.

Why not the others:
- **A:** Multiplying by a negative number FLIPS the inequality.
- **B:** Adding the same number keeps the order.
- **D:** Dividing by a negative flips it too.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.3.q002', pg_temp.tid('csca_math', 1, 3), 'theory', 2, $j${"kind":"theory","id":"PD.M1.3.q002","topic":"M1.3","level":2,"stems":["For x > 0, the minimum value of $x + \\dfrac{4}{x}$ is:"],"options":["4","2","5","8"],"answer":0,"why_wrong":{"1":"AM-GM gives 2√(x · 4/x) = 2√4 = 4.","2":"That is at x = 1 or 4, not the minimum.","3":"Twice too big."},"explanation":["AM-GM: x + k/x ≥ 2√k, equality when x = √k (here x = 2)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$For x > 0, the minimum value of $x + \dfrac{4}{x}$ is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:PD.M1.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.body = $j$For x > 0, the minimum value of $x + \dfrac{4}{x}$ is:$j$ and x.source_note = 'engine:PD.M1.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$AM-GM: x + k/x ≥ 2√k, equality when x = √k (here x = 2).

Why not the others:
- **B:** AM-GM gives 2√(x · 4/x) = 2√4 = 4.
- **C:** Twice too big.
- **D:** That is at x = 1 or 4, not the minimum.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.3.t001', pg_temp.tid('csca_math', 1, 3), 'template', 1, $j${"kind":"template","id":"PD.M1.3.t001","topic":"M1.3","level":1,"vars":{"a":{"int":[2,5]},"b":{"int":[-6,6]},"c":{"int":[-6,12]}},"derived":{"r":"(c-b)/a"},"constraints":["isInt(r)"],"variants":[{"stems":["Solve $-{a}x {signed(b)} > {c}$."],"answer_text":"$x < {=-r}$","distractors":[{"text":"$x > {=-r}$","why":"Dividing by −{a} FLIPS the inequality."},{"text":"$x < {r}$","why":"Sign slip: −{a}x > {=c-b} → x < {=-r}."},{"text":"$x > {r}$","why":"Two slips: the sign of the number and the direction."}],"solution":["$-{a}x > {c} {signed(-b)}$ = {=c-b}.","Divide by −{a} and FLIP: x < {=-r}."]}],"concept":["Dividing by a negative reverses the inequality."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $-5x + 3 > -2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x > -1$"},{"key":"b","text":"$x < -1$"},{"key":"c","text":"$x < 1$"},{"key":"d","text":"$x > 1$"}]$j$::jsonb, 'engine:PD.M1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.body = $j$Solve $-5x + 3 > -2$.$j$ and x.source_note = 'engine:PD.M1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$-5x > -2 - 3$ = −5.
Divide by −5 and FLIP: x < 1.

Why not the others:
- **A:** Two slips: the sign of the number and the direction.
- **B:** Sign slip: −5x > −5 → x < 1.
- **D:** Dividing by −5 FLIPS the inequality.

> Dividing by a negative reverses the inequality.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $-2x + 0 > 12$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x > -6$"},{"key":"b","text":"$x < -6$"},{"key":"c","text":"$x < 6$"},{"key":"d","text":"$x > 6$"}]$j$::jsonb, 'engine:PD.M1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 3) and not exists (select 1 from questions x where x.body = $j$Solve $-2x + 0 > 12$.$j$ and x.source_note = 'engine:PD.M1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$-2x > 12 + 0$ = 12.
Divide by −2 and FLIP: x < −6.

Why not the others:
- **A:** Dividing by −2 FLIPS the inequality.
- **C:** Sign slip: −2x > 12 → x < −6.
- **D:** Two slips: the sign of the number and the direction.

> Dividing by a negative reverses the inequality.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.5.t001', pg_temp.tid('csca_math', 1, 5), 'template', 2, $j${"kind":"template","id":"PD.M1.5.t001","topic":"M1.5","level":2,"vars":{"a":{"int":[-5,5]},"b":{"int":[-5,5]}},"constraints":["a < b"],"variants":[{"stems":["Solve $\\dfrac{x {signed(-a)}}{x {signed(-b)}} \\le 0$."],"answer_text":"$[{a}, {b})$","distractors":[{"text":"$[{a}, {b}]$","why":"x = {b} makes the denominator 0: it can never be included."},{"text":"$(-\\infty, {a}] \\cup ({b}, +\\infty)$","why":"≤ 0 means the fraction is negative or zero: BETWEEN the critical points."},{"text":"$({a}, {b})$","why":"x = {a} gives 0, and 0 ≤ 0 is true: include it."}],"solution":["Same as $(x {signed(-a)})(x {signed(-b)}) \\le 0$ with x ≠ {b}.","Between the roots: {a} ≤ x < {b}."]}],"concept":["Never include the zero of the denominator."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 2}{x - 4} \le 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2] \\cup (4, +\\infty)$"},{"key":"b","text":"$(-2, 4)$"},{"key":"c","text":"$[-2, 4]$"},{"key":"d","text":"$[-2, 4)$"}]$j$::jsonb, 'engine:PD.M1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.body = $j$Solve $\dfrac{x + 2}{x - 4} \le 0$.$j$ and x.source_note = 'engine:PD.M1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Same as $(x + 2)(x - 4) \le 0$ with x ≠ 4.
Between the roots: −2 ≤ x < 4.

Why not the others:
- **A:** ≤ 0 means the fraction is negative or zero: BETWEEN the critical points.
- **B:** x = −2 gives 0, and 0 ≤ 0 is true: include it.
- **C:** x = 4 makes the denominator 0: it can never be included.

> Never include the zero of the denominator.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $\dfrac{x + 2}{x - 3} \le 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2] \\cup (3, +\\infty)$"},{"key":"b","text":"$[-2, 3]$"},{"key":"c","text":"$[-2, 3)$"},{"key":"d","text":"$(-2, 3)$"}]$j$::jsonb, 'engine:PD.M1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 5) and not exists (select 1 from questions x where x.body = $j$Solve $\dfrac{x + 2}{x - 3} \le 0$.$j$ and x.source_note = 'engine:PD.M1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same as $(x + 2)(x - 3) \le 0$ with x ≠ 3.
Between the roots: −2 ≤ x < 3.

Why not the others:
- **A:** ≤ 0 means the fraction is negative or zero: BETWEEN the critical points.
- **B:** x = 3 makes the denominator 0: it can never be included.
- **D:** x = −2 gives 0, and 0 ≤ 0 is true: include it.

> Never include the zero of the denominator.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.6.t001', pg_temp.tid('csca_math', 1, 6), 'template', 1, $j${"kind":"template","id":"PD.M1.6.t001","topic":"M1.6","level":1,"vars":{"a":{"int":[-4,5]},"b":{"int":[1,6]}},"constraints":["a != 0"],"variants":[{"stems":["Solve $|x {signed(-a)}| < {b}$."],"answer_text":"$({=a-b}, {=a+b})$","distractors":[{"text":"$(-\\infty, {=a-b}) \\cup ({=a+b}, +\\infty)$","why":"|…| < b means CLOSE to {a}: between, not outside."},{"text":"$({=-b-a}, {=b-a})$","why":"Centre the interval at x = {a}: {a} ± {b}."},{"text":"$[{=a-b}, {=a+b}]$","why":"< is strict: round brackets."}],"solution":["$|x {signed(-a)}| < {b} \\iff -{b} < x {signed(-a)} < {b}$.","{=a-b} < x < {=a+b}."]}],"concept":["|x − a| < b: within b of a; |x − a| > b: farther than b."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 4| < 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$(-\\infty, 1) \\cup (7, +\\infty)$"},{"key":"b","text":"$(1, 7)$"},{"key":"c","text":"$(-7, -1)$"},{"key":"d","text":"$[1, 7]$"}]$j$::jsonb, 'engine:PD.M1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.body = $j$Solve $|x - 4| < 3$.$j$ and x.source_note = 'engine:PD.M1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|x - 4| < 3 \iff -3 < x - 4 < 3$.
1 < x < 7.

Why not the others:
- **A:** |…| < b means CLOSE to 4: between, not outside.
- **C:** Centre the interval at x = 4: 4 ± 3.
- **D:** < is strict: round brackets.

> |x − a| < b: within b of a; |x − a| > b: farther than b.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $|x - 5| < 2$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$(-7, -3)$"},{"key":"b","text":"$[3, 7]$"},{"key":"c","text":"$(3, 7)$"},{"key":"d","text":"$(-\\infty, 3) \\cup (7, +\\infty)$"}]$j$::jsonb, 'engine:PD.M1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.body = $j$Solve $|x - 5| < 2$.$j$ and x.source_note = 'engine:PD.M1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|x - 5| < 2 \iff -2 < x - 5 < 2$.
3 < x < 7.

Why not the others:
- **A:** Centre the interval at x = 5: 5 ± 2.
- **B:** < is strict: round brackets.
- **D:** |…| < b means CLOSE to 5: between, not outside.

> |x − a| < b: within b of a; |x − a| > b: farther than b.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M1.6.q001', pg_temp.tid('csca_math', 1, 6), 'theory', 2, $j${"kind":"theory","id":"PD.M1.6.q001","topic":"M1.6","level":2,"stems":["'x > 2' is a ___ condition for 'x > 1'."],"options":["sufficient but not necessary","necessary but not sufficient","necessary and sufficient","neither sufficient nor necessary"],"answer":0,"why_wrong":{"1":"x = 1.5 satisfies x > 1 without x > 2, so it is not necessary.","2":"x > 2 does not cover all of x > 1.","3":"It is sufficient: x > 2 always gives x > 1."},"explanation":["p ⇒ q: p is sufficient for q. Smaller set ⇒ bigger set."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$'x > 2' is a ___ condition for 'x > 1'.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"necessary but not sufficient"},{"key":"b","text":"sufficient but not necessary"},{"key":"c","text":"necessary and sufficient"},{"key":"d","text":"neither sufficient nor necessary"}]$j$::jsonb, 'engine:PD.M1.6.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 1, 6) and not exists (select 1 from questions x where x.body = $j$'x > 2' is a ___ condition for 'x > 1'.$j$ and x.source_note = 'engine:PD.M1.6.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p ⇒ q: p is sufficient for q. Smaller set ⇒ bigger set.

Why not the others:
- **A:** x = 1.5 satisfies x > 1 without x > 2, so it is not necessary.
- **C:** x > 2 does not cover all of x > 1.
- **D:** It is sufficient: x > 2 always gives x > 1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.1.t001', pg_temp.tid('csca_math', 2, 1), 'template', 2, $j${"kind":"template","id":"PD.M2.1.t001","topic":"M2.1","level":2,"vars":{"a":{"int":[1,5]},"b":{"int":[-3,6]}},"constraints":["b > -a","b != 0"],"variants":[{"stems":["Find the domain of $f(x) = \\dfrac{\\sqrt{x + {a}}}{x {signed(-b)}}$."],"answer_text":"$[{=-a}, {b}) \\cup ({b}, +\\infty)$","distractors":[{"text":"$[{=-a}, +\\infty)$","why":"The denominator can't be 0: remove x = {b}."},{"text":"$({=-a}, {b}) \\cup ({b}, +\\infty)$","why":"√0 is fine: include x = {=-a}."},{"text":"$(-\\infty, {=-a}]$","why":"Inside the root must be ≥ 0: x ≥ {=-a}."}],"solution":["Root: x + {a} ≥ 0 → x ≥ {=-a}.","Denominator: x ≠ {b}.","Domain: [{=-a}, {b}) ∪ ({b}, +∞)."]}],"concept":["Domain rules: inside √ ≥ 0, denominator ≠ 0, inside log > 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \dfrac{\sqrt{x + 3}}{x + 1}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -3]$"},{"key":"b","text":"$[-3, -1) \\cup (-1, +\\infty)$"},{"key":"c","text":"$(-3, -1) \\cup (-1, +\\infty)$"},{"key":"d","text":"$[-3, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.body = $j$Find the domain of $f(x) = \dfrac{\sqrt{x + 3}}{x + 1}$.$j$ and x.source_note = 'engine:PD.M2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Root: x + 3 ≥ 0 → x ≥ −3.
Denominator: x ≠ −1.
Domain: [−3, −1) ∪ (−1, +∞).

Why not the others:
- **A:** Inside the root must be ≥ 0: x ≥ −3.
- **C:** √0 is fine: include x = −3.
- **D:** The denominator can't be 0: remove x = −1.

> Domain rules: inside √ ≥ 0, denominator ≠ 0, inside log > 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the domain of $f(x) = \dfrac{\sqrt{x + 2}}{x + 1}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, -2]$"},{"key":"b","text":"$(-2, -1) \\cup (-1, +\\infty)$"},{"key":"c","text":"$[-2, -1) \\cup (-1, +\\infty)$"},{"key":"d","text":"$[-2, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.body = $j$Find the domain of $f(x) = \dfrac{\sqrt{x + 2}}{x + 1}$.$j$ and x.source_note = 'engine:PD.M2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Root: x + 2 ≥ 0 → x ≥ −2.
Denominator: x ≠ −1.
Domain: [−2, −1) ∪ (−1, +∞).

Why not the others:
- **A:** Inside the root must be ≥ 0: x ≥ −2.
- **B:** √0 is fine: include x = −2.
- **D:** The denominator can't be 0: remove x = −1.

> Domain rules: inside √ ≥ 0, denominator ≠ 0, inside log > 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.1.q001', pg_temp.tid('csca_math', 2, 1), 'theory', 2, $j${"kind":"theory","id":"PD.M2.1.q001","topic":"M2.1","level":2,"stems":["Which function is the SAME function as $y = x$?"],"options":["$y = \\sqrt[3]{x^3}$","$y = \\dfrac{x^2}{x}$","$y = \\sqrt{x^2}$","$y = (\\sqrt{x})^2$"],"answer":0,"why_wrong":{"1":"x²/x is not defined at x = 0: different domain.","2":"√(x²) = |x|, not x.","3":"(√x)² needs x ≥ 0: different domain."},"explanation":["Same function = same domain AND same rule."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is the SAME function as $y = x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = (\\sqrt{x})^2$"},{"key":"b","text":"$y = \\dfrac{x^2}{x}$"},{"key":"c","text":"$y = \\sqrt[3]{x^3}$"},{"key":"d","text":"$y = \\sqrt{x^2}$"}]$j$::jsonb, 'engine:PD.M2.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 1) and not exists (select 1 from questions x where x.body = $j$Which function is the SAME function as $y = x$?$j$ and x.source_note = 'engine:PD.M2.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Same function = same domain AND same rule.

Why not the others:
- **A:** (√x)² needs x ≥ 0: different domain.
- **B:** x²/x is not defined at x = 0: different domain.
- **D:** √(x²) = |x|, not x.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.2.q001', pg_temp.tid('csca_math', 2, 2), 'theory', 1, $j${"kind":"theory","id":"PD.M2.2.q001","topic":"M2.2","level":1,"stems":["Which function is increasing on (0, +∞)?"],"options":["$y = \\log_2 x$","$y = \\left(\\tfrac12\\right)^x$","$y = \\dfrac{1}{x}$","$y = -x^2$"],"answer":0,"why_wrong":{"1":"Base ½ < 1: decreasing.","2":"1/x falls as x grows.","3":"−x² falls for x > 0."},"explanation":["log with base > 1 increases."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is increasing on (0, +∞)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = \\log_2 x$"},{"key":"b","text":"$y = \\left(\\tfrac12\\right)^x$"},{"key":"c","text":"$y = \\dfrac{1}{x}$"},{"key":"d","text":"$y = -x^2$"}]$j$::jsonb, 'engine:PD.M2.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.body = $j$Which function is increasing on (0, +∞)?$j$ and x.source_note = 'engine:PD.M2.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$log with base > 1 increases.

Why not the others:
- **B:** Base ½ < 1: decreasing.
- **C:** 1/x falls as x grows.
- **D:** −x² falls for x > 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.2.t001', pg_temp.tid('csca_math', 2, 2), 'template', 2, $j${"kind":"template","id":"PD.M2.2.t001","topic":"M2.2","level":2,"vars":{"h":{"int":[-4,5]},"k":{"int":[-5,5]}},"variants":[{"stems":["On which interval is $f(x) = {poly(1, -2*h, h^2+k)}$ decreasing?"],"answer_text":"$(-\\infty, {h}]$","distractors":[{"text":"$[{h}, +\\infty)$","why":"An upward parabola INCREASES to the right of the vertex."},{"text":"$(-\\infty, {=-h}]$","why":"Vertex at x = −b/(2a) = {h}."},{"text":"$(-\\infty, +\\infty)$","why":"A parabola turns at its vertex."}],"solution":["Vertex x = −b/(2a) = {h}.","Opens upward → decreasing left of the vertex: (−∞, {h}]."]}],"concept":["Upward parabola: down until the vertex, then up."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = x^{2}+4x+9$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(-\\infty, +\\infty)$"},{"key":"b","text":"$(-\\infty, 2]$"},{"key":"c","text":"$[-2, +\\infty)$"},{"key":"d","text":"$(-\\infty, -2]$"}]$j$::jsonb, 'engine:PD.M2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.body = $j$On which interval is $f(x) = x^{2}+4x+9$ decreasing?$j$ and x.source_note = 'engine:PD.M2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vertex x = −b/(2a) = −2.
Opens upward → decreasing left of the vertex: (−∞, −2].

Why not the others:
- **A:** A parabola turns at its vertex.
- **B:** Vertex at x = −b/(2a) = −2.
- **C:** An upward parabola INCREASES to the right of the vertex.

> Upward parabola: down until the vertex, then up.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$On which interval is $f(x) = x^{2}+2x-3$ decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[-1, +\\infty)$"},{"key":"b","text":"$(-\\infty, -1]$"},{"key":"c","text":"$(-\\infty, 1]$"},{"key":"d","text":"$(-\\infty, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 2) and not exists (select 1 from questions x where x.body = $j$On which interval is $f(x) = x^{2}+2x-3$ decreasing?$j$ and x.source_note = 'engine:PD.M2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vertex x = −b/(2a) = −1.
Opens upward → decreasing left of the vertex: (−∞, −1].

Why not the others:
- **A:** An upward parabola INCREASES to the right of the vertex.
- **C:** Vertex at x = −b/(2a) = −1.
- **D:** A parabola turns at its vertex.

> Upward parabola: down until the vertex, then up.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.3.t001', pg_temp.tid('csca_math', 2, 3), 'template', 2, $j${"kind":"template","id":"PD.M2.3.t001","topic":"M2.3","level":2,"vars":{"c":{"int":[-9,9]},"x":{"int":[1,5]}},"constraints":["c != 0"],"variants":[{"stems":["f(x) is an odd function defined on ℝ and f({x}) = {c}. Find f(−{x}) + f(0)."],"answer":"-c","format":"int","distractors":[{"expr":"c","why":"Odd: f(−x) = −f(x)."},{"expr":"-c+1","why":"An odd function defined at 0 has f(0) = 0."},{"expr":"0","why":"f(−{x}) = −{c}, not 0."}],"solution":["Odd: f(−{x}) = −f({x}) = {=-c}.","Odd and defined at 0: f(0) = 0.","Sum = {=-c}."]}],"concept":["Odd: f(−x) = −f(x) (and f(0) = 0 if defined). Even: f(−x) = f(x)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is an odd function defined on ℝ and f(2) = −7. Find f(−2) + f(0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"7"},{"key":"c","text":"8"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:PD.M2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.body = $j$f(x) is an odd function defined on ℝ and f(2) = −7. Find f(−2) + f(0).$j$ and x.source_note = 'engine:PD.M2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Odd: f(−2) = −f(2) = 7.
Odd and defined at 0: f(0) = 0.
Sum = 7.

Why not the others:
- **A:** f(−2) = −−7, not 0.
- **C:** An odd function defined at 0 has f(0) = 0.
- **D:** Odd: f(−x) = −f(x).

> Odd: f(−x) = −f(x) (and f(0) = 0 if defined). Even: f(−x) = f(x).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) is an odd function defined on ℝ and f(4) = −8. Find f(−4) + f(0).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"8"},{"key":"c","text":"0"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:PD.M2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.body = $j$f(x) is an odd function defined on ℝ and f(4) = −8. Find f(−4) + f(0).$j$ and x.source_note = 'engine:PD.M2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Odd: f(−4) = −f(4) = 8.
Odd and defined at 0: f(0) = 0.
Sum = 8.

Why not the others:
- **A:** An odd function defined at 0 has f(0) = 0.
- **C:** f(−4) = −−8, not 0.
- **D:** Odd: f(−x) = −f(x).

> Odd: f(−x) = −f(x) (and f(0) = 0 if defined). Even: f(−x) = f(x).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.3.q001', pg_temp.tid('csca_math', 2, 3), 'theory', 1, $j${"kind":"theory","id":"PD.M2.3.q001","topic":"M2.3","level":1,"stems":["Which function is even?"],"options":["$y = x^2 + \\cos x$","$y = x^3$","$y = \\sin x$","$y = x + 1$"],"answer":0,"why_wrong":{"1":"x³ is odd.","2":"sin x is odd.","3":"x + 1 is neither."},"explanation":["x² and cos x are both even, so their sum is even."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which function is even?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = x^2 + \\cos x$"},{"key":"b","text":"$y = \\sin x$"},{"key":"c","text":"$y = x + 1$"},{"key":"d","text":"$y = x^3$"}]$j$::jsonb, 'engine:PD.M2.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 3) and not exists (select 1 from questions x where x.body = $j$Which function is even?$j$ and x.source_note = 'engine:PD.M2.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x² and cos x are both even, so their sum is even.

Why not the others:
- **B:** sin x is odd.
- **C:** x + 1 is neither.
- **D:** x³ is odd.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.4.t001', pg_temp.tid('csca_math', 2, 4), 'template', 1, $j${"kind":"template","id":"PD.M2.4.t001","topic":"M2.4","level":1,"vars":{"k":{"set":[4,9,16,25,36]}},"derived":{"r":"round(sqrt(k))"},"variants":[{"stems":["Evaluate ${k}^{-\\frac12}$."],"answer":"1/r","format":"frac","distractors":[{"expr":"-r","why":"A negative index means 'one over', not a negative number."},{"expr":"r","why":"The minus sign in the index gives 1/…"},{"expr":"-k/2","why":"a^(−1/2) = 1/√a."}],"solution":["a^(−1/2) = 1/√a.","1/√{k} = 1/{r}."]}],"concept":["a⁻ⁿ = 1/aⁿ; a^(1/2) = √a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $16^{-\frac12}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"−4"},{"key":"c","text":"−8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 4) and not exists (select 1 from questions x where x.body = $j$Evaluate $16^{-\frac12}$.$j$ and x.source_note = 'engine:PD.M2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a^(−1/2) = 1/√a.
1/√16 = 1/4.

Why not the others:
- **B:** A negative index means 'one over', not a negative number.
- **C:** a^(−1/2) = 1/√a.
- **D:** The minus sign in the index gives 1/…

> a⁻ⁿ = 1/aⁿ; a^(1/2) = √a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $36^{-\frac12}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−6"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"6"},{"key":"d","text":"−18"}]$j$::jsonb, 'engine:PD.M2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 4) and not exists (select 1 from questions x where x.body = $j$Evaluate $36^{-\frac12}$.$j$ and x.source_note = 'engine:PD.M2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a^(−1/2) = 1/√a.
1/√36 = 1/6.

Why not the others:
- **A:** A negative index means 'one over', not a negative number.
- **C:** The minus sign in the index gives 1/…
- **D:** a^(−1/2) = 1/√a.

> a⁻ⁿ = 1/aⁿ; a^(1/2) = √a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.4.q001', pg_temp.tid('csca_math', 2, 4), 'theory', 2, $j${"kind":"theory","id":"PD.M2.4.q001","topic":"M2.4","level":2,"stems":["The graph of the power function y = xᵃ passes through (2, 8). Then a ="],"options":["3","4","2","1/3"],"answer":0,"why_wrong":{"1":"2⁴ = 16.","2":"2² = 4.","3":"2^(1/3) ≈ 1.26."},"explanation":["8 = 2ᵃ → a = 3."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The graph of the power function y = xᵃ passes through (2, 8). Then a =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1/3"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M2.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 4) and not exists (select 1 from questions x where x.body = $j$The graph of the power function y = xᵃ passes through (2, 8). Then a =$j$ and x.source_note = 'engine:PD.M2.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$8 = 2ᵃ → a = 3.

Why not the others:
- **A:** 2^(1/3) ≈ 1.26.
- **C:** 2⁴ = 16.
- **D:** 2² = 4.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.5.q001', pg_temp.tid('csca_math', 2, 5), 'theory', 2, $j${"kind":"theory","id":"PD.M2.5.q001","topic":"M2.5","level":2,"stems":["Let a = 2^0.3, b = 0.3², c = log₂0.3. Which is correct?"],"options":["c < b < a","a < b < c","b < c < a","c < a < b"],"answer":0,"why_wrong":{"1":"2^0.3 > 1, so a is the largest.","2":"log₂0.3 < 0 is the smallest.","3":"b = 0.09 < 1 < a."},"explanation":["Compare with 0 and 1: c < 0 < b < 1 < a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let a = 2^0.3, b = 0.3², c = log₂0.3. Which is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"c < b < a"},{"key":"b","text":"b < c < a"},{"key":"c","text":"c < a < b"},{"key":"d","text":"a < b < c"}]$j$::jsonb, 'engine:PD.M2.5.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.body = $j$Let a = 2^0.3, b = 0.3², c = log₂0.3. Which is correct?$j$ and x.source_note = 'engine:PD.M2.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Compare with 0 and 1: c < 0 < b < 1 < a.

Why not the others:
- **B:** log₂0.3 < 0 is the smallest.
- **C:** b = 0.09 < 1 < a.
- **D:** 2^0.3 > 1, so a is the largest.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.5.t001', pg_temp.tid('csca_math', 2, 5), 'template', 1, $j${"kind":"template","id":"PD.M2.5.t001","topic":"M2.5","level":1,"vars":{"b":{"set":[2,3,5]},"n":{"int":[2,5]},"c":{"int":[-2,3]}},"constraints":["n - c != 0","b^n <= 625"],"variants":[{"stems":["Solve ${b}^{x + ({c})} = {=b^n}$."],"answer":"n-c","format":"int","distractors":[{"expr":"n","why":"x + ({c}) = {n}, so subtract {c}."},{"expr":"n+c","why":"Move {c} to the other side: x = {n} − ({c})."},{"expr":"b^n-c","why":"Write {=b^n} as ${b}^{{n}}$ first and compare the indices."}],"solution":["{=b^n} = ${b}^{{n}}$.","x + ({c}) = {n} → x = {=n-c}."]}],"concept":["Same base → compare the indices."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + (-2)} = 9$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:PD.M2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.body = $j$Solve $3^{x + (-2)} = 9$.$j$ and x.source_note = 'engine:PD.M2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$9 = $3^{2}$.
x + (−2) = 2 → x = 4.

Why not the others:
- **A:** Move −2 to the other side: x = 2 − (−2).
- **B:** x + (−2) = 2, so subtract −2.
- **D:** Write 9 as $3^{2}$ first and compare the indices.

> Same base → compare the indices.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Solve $3^{x + (-1)} = 81$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"82"}]$j$::jsonb, 'engine:PD.M2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 5) and not exists (select 1 from questions x where x.body = $j$Solve $3^{x + (-1)} = 81$.$j$ and x.source_note = 'engine:PD.M2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$81 = $3^{4}$.
x + (−1) = 4 → x = 5.

Why not the others:
- **A:** Move −1 to the other side: x = 4 − (−1).
- **C:** x + (−1) = 4, so subtract −1.
- **D:** Write 81 as $3^{4}$ first and compare the indices.

> Same base → compare the indices.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.6.t001', pg_temp.tid('csca_math', 2, 6), 'template', 1, $j${"kind":"template","id":"PD.M2.6.t001","topic":"M2.6","level":1,"vars":{"b":{"set":[2,3]},"p":{"int":[1,3]},"q":{"int":[1,3]}},"variants":[{"stems":["Evaluate $\\log_{{b}} {=b^(p+q)*3} - \\log_{{b}} 3$."],"answer":"p+q","format":"int","distractors":[{"expr":"(p+q)*3","why":"log A − log B = log(A/B): divide inside first."},{"expr":"p*q","why":"$\\log_{{b}} {b}^{{=p+q}}$ = {=p+q}."},{"expr":"b^(p+q)","why":"The log gives the INDEX, not the number."}],"solution":["log A − log B = log(A/B).","= $\\log_{{b}}$({=b^(p+q)*3} ÷ 3) = $\\log_{{b}} {=b^(p+q)}$ = {=p+q}."]}],"concept":["log_a M + log_a N = log_a MN; log_a M − log_a N = log_a (M/N); log_a aᵏ = k."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 48 - \log_{2} 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"12"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.body = $j$Evaluate $\log_{2} 48 - \log_{2} 3$.$j$ and x.source_note = 'engine:PD.M2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$log A − log B = log(A/B).
= $\log_{2}$(48 ÷ 3) = $\log_{2} 16$ = 4.

Why not the others:
- **A:** $\log_{2} 2^{4}$ = 4.
- **B:** log A − log B = log(A/B): divide inside first.
- **D:** The log gives the INDEX, not the number.

> log_a M + log_a N = log_a MN; log_a M − log_a N = log_a (M/N); log_a aᵏ = k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Evaluate $\log_{2} 24 - \log_{2} 3$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"9"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.body = $j$Evaluate $\log_{2} 24 - \log_{2} 3$.$j$ and x.source_note = 'engine:PD.M2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$log A − log B = log(A/B).
= $\log_{2}$(24 ÷ 3) = $\log_{2} 8$ = 3.

Why not the others:
- **B:** $\log_{2} 2^{3}$ = 3.
- **C:** log A − log B = log(A/B): divide inside first.
- **D:** The log gives the INDEX, not the number.

> log_a M + log_a N = log_a MN; log_a M − log_a N = log_a (M/N); log_a aᵏ = k.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.6.q001', pg_temp.tid('csca_math', 2, 6), 'theory', 2, $j${"kind":"theory","id":"PD.M2.6.q001","topic":"M2.6","level":2,"stems":["The domain of $y = \\lg(x^2 - 4)$ is:"],"options":["$(-\\infty, -2) \\cup (2, +\\infty)$","$(-2, 2)$","$[2, +\\infty)$","$(-\\infty, -2] \\cup [2, +\\infty)$"],"answer":0,"why_wrong":{"1":"Inside the log must be POSITIVE: outside ±2.","2":"x = −3 also works.","3":"x² − 4 = 0 at ±2: log 0 is undefined, so exclude them."},"explanation":["log needs its argument > 0: x² > 4."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The domain of $y = \lg(x^2 - 4)$ is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$[2, +\\infty)$"},{"key":"b","text":"$(-\\infty, -2] \\cup [2, +\\infty)$"},{"key":"c","text":"$(-2, 2)$"},{"key":"d","text":"$(-\\infty, -2) \\cup (2, +\\infty)$"}]$j$::jsonb, 'engine:PD.M2.6.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.body = $j$The domain of $y = \lg(x^2 - 4)$ is:$j$ and x.source_note = 'engine:PD.M2.6.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$log needs its argument > 0: x² > 4.

Why not the others:
- **A:** x = −3 also works.
- **B:** x² − 4 = 0 at ±2: log 0 is undefined, so exclude them.
- **C:** Inside the log must be POSITIVE: outside ±2.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.6.q002', pg_temp.tid('csca_math', 2, 6), 'theory', 1, $j${"kind":"theory","id":"PD.M2.6.q002","topic":"M2.6","level":1,"stems":["$\\log_2 8 + \\log_3 1$ ="],"options":["3","4","8","0"],"answer":0,"why_wrong":{"1":"log₃1 = 0, not 1.","2":"log₂8 = 3 (2³ = 8).","3":"log₂8 = 3."},"explanation":["log_a 1 = 0 for any base."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\log_2 8 + \log_3 1$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:PD.M2.6.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\log_2 8 + \log_3 1$ =$j$ and x.source_note = 'engine:PD.M2.6.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$log_a 1 = 0 for any base.

Why not the others:
- **A:** log₃1 = 0, not 1.
- **B:** log₂8 = 3 (2³ = 8).
- **D:** log₂8 = 3.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.10.t001', pg_temp.tid('csca_math', 2, 10), 'template', 1, $j${"kind":"template","id":"PD.M2.10.t001","topic":"M2.10","level":1,"vars":{"a":{"int":[-5,10]},"d":{"int":[-4,6]},"n":{"set":[10,12,15,20,25,30]}},"constraints":["d != 0"],"variants":[{"stems":["An arithmetic sequence has $a_1 = {a}$ and common difference d = {d}. Find $a_{{n}}$."],"answer":"a+(n-1)*d","format":"int","distractors":[{"expr":"a+n*d","why":"aₙ = a₁ + (n − 1)d: there are n − 1 steps from a₁ to aₙ."},{"expr":"n*d","why":"Start from a₁."},{"expr":"a+(n-1)*d+d","why":"Count the steps: n − 1 = {=n-1}."}],"solution":["aₙ = a₁ + (n − 1)d.","= {a} + {=n-1} × ({d}) = {=a+(n-1)*d}."]},{"stems":["An arithmetic sequence has $a_1 = {a}$ and d = {d}. Find the sum of the first {n} terms."],"answer":"n*a+n*(n-1)*d/2","format":"int","distractors":[{"expr":"n*(a+(n-1)*d)","why":"Sₙ = n(a₁ + aₙ)/2: average of first and last, times n."},{"expr":"n*a+n*n*d/2","why":"The d-part is n(n − 1)d/2."},{"expr":"(a+(n-1)*d)*n/2","why":"Add a₁ to aₙ before halving."}],"solution":["aₙ = {a} + {=n-1}×({d}) = {=a+(n-1)*d}.","Sₙ = n(a₁ + aₙ)/2 = {n} × ({a} + {=a+(n-1)*d}) / 2 = {=n*a+n*(n-1)*d/2}."]}],"concept":["aₙ = a₁ + (n − 1)d; Sₙ = n(a₁ + aₙ)/2."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 6$ and d = −3. Find the sum of the first 12 terms.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−162"},{"key":"b","text":"−126"},{"key":"c","text":"−144"},{"key":"d","text":"−324"}]$j$::jsonb, 'engine:PD.M2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$An arithmetic sequence has $a_1 = 6$ and d = −3. Find the sum of the first 12 terms.$j$ and x.source_note = 'engine:PD.M2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = 6 + 11×(−3) = −27.
Sₙ = n(a₁ + aₙ)/2 = 12 × (6 + −27) / 2 = −126.

Why not the others:
- **A:** Add a₁ to aₙ before halving.
- **C:** The d-part is n(n − 1)d/2.
- **D:** Sₙ = n(a₁ + aₙ)/2: average of first and last, times n.

> aₙ = a₁ + (n − 1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 7$ and common difference d = −2. Find $a_{25}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−82"},{"key":"b","text":"−50"},{"key":"c","text":"−43"},{"key":"d","text":"−41"}]$j$::jsonb, 'engine:PD.M2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$An arithmetic sequence has $a_1 = 7$ and common difference d = −2. Find $a_{25}$.$j$ and x.source_note = 'engine:PD.M2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = a₁ + (n − 1)d.
= 7 + 24 × (−2) = −41.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Start from a₁.
- **C:** aₙ = a₁ + (n − 1)d: there are n − 1 steps from a₁ to aₙ.

> aₙ = a₁ + (n − 1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = 1$ and common difference d = −3. Find $a_{30}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−86"},{"key":"b","text":"−172"},{"key":"c","text":"−89"},{"key":"d","text":"−90"}]$j$::jsonb, 'engine:PD.M2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$An arithmetic sequence has $a_1 = 1$ and common difference d = −3. Find $a_{30}$.$j$ and x.source_note = 'engine:PD.M2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁ + (n − 1)d.
= 1 + 29 × (−3) = −86.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** aₙ = a₁ + (n − 1)d: there are n − 1 steps from a₁ to aₙ.
- **D:** Start from a₁.

> aₙ = a₁ + (n − 1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An arithmetic sequence has $a_1 = -4$ and d = −1. Find the sum of the first 12 terms.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−120"},{"key":"b","text":"−180"},{"key":"c","text":"−114"},{"key":"d","text":"−90"}]$j$::jsonb, 'engine:PD.M2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$An arithmetic sequence has $a_1 = -4$ and d = −1. Find the sum of the first 12 terms.$j$ and x.source_note = 'engine:PD.M2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$aₙ = −4 + 11×(−1) = −15.
Sₙ = n(a₁ + aₙ)/2 = 12 × (−4 + −15) / 2 = −114.

Why not the others:
- **A:** The d-part is n(n − 1)d/2.
- **B:** Sₙ = n(a₁ + aₙ)/2: average of first and last, times n.
- **D:** Add a₁ to aₙ before halving.

> aₙ = a₁ + (n − 1)d; Sₙ = n(a₁ + aₙ)/2.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.10.t002', pg_temp.tid('csca_math', 2, 10), 'template', 2, $j${"kind":"template","id":"PD.M2.10.t002","topic":"M2.10","level":2,"vars":{"m":{"int":[-5,12]},"k":{"set":[3,4,5]}},"variants":[{"stems":["In an arithmetic sequence, $a_{{=6-k}} + a_{{=6+k}} = {=2*m}$. Find $S_{11}$."],"answer":"11*m","format":"int","distractors":[{"expr":"22*m","why":"S₁₁ = 11 × a₆, and a₆ = half of {=2*m}."},{"expr":"2*m","why":"That is a₁ + a₁₁; S₁₁ = 11(a₁ + a₁₁)/2."},{"expr":"11*m/2","why":"a₁ + a₁₁ = $a_{{=6-k}} + a_{{=6+k}}$ = {=2*m}, so S₁₁ = 11 × {=2*m} / 2."}],"solution":["Terms equally far from the middle add to the same total: a₁ + a₁₁ = {=2*m}.","S₁₁ = 11(a₁ + a₁₁)/2 = 11 × {m} = {=11*m}."]}],"concept":["If p + q = r + s then a_p + a_q = a_r + a_s."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence, $a_{2} + a_{10} = 22$. Find $S_{11}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"22"},{"key":"b","text":"122"},{"key":"c","text":"121"},{"key":"d","text":"242"}]$j$::jsonb, 'engine:PD.M2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$In an arithmetic sequence, $a_{2} + a_{10} = 22$. Find $S_{11}$.$j$ and x.source_note = 'engine:PD.M2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Terms equally far from the middle add to the same total: a₁ + a₁₁ = 22.
S₁₁ = 11(a₁ + a₁₁)/2 = 11 × 11 = 121.

Why not the others:
- **A:** That is a₁ + a₁₁; S₁₁ = 11(a₁ + a₁₁)/2.
- **B:** A common slip value — recheck each step.
- **D:** S₁₁ = 11 × a₆, and a₆ = half of 22.

> If p + q = r + s then a_p + a_q = a_r + a_s.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In an arithmetic sequence, $a_{1} + a_{11} = 24$. Find $S_{11}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"66"},{"key":"b","text":"264"},{"key":"c","text":"132"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:PD.M2.10.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 10) and not exists (select 1 from questions x where x.body = $j$In an arithmetic sequence, $a_{1} + a_{11} = 24$. Find $S_{11}$.$j$ and x.source_note = 'engine:PD.M2.10.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Terms equally far from the middle add to the same total: a₁ + a₁₁ = 24.
S₁₁ = 11(a₁ + a₁₁)/2 = 11 × 12 = 132.

Why not the others:
- **A:** a₁ + a₁₁ = $a_{1} + a_{11}$ = 24, so S₁₁ = 11 × 24 / 2.
- **B:** S₁₁ = 11 × a₆, and a₆ = half of 24.
- **D:** That is a₁ + a₁₁; S₁₁ = 11(a₁ + a₁₁)/2.

> If p + q = r + s then a_p + a_q = a_r + a_s.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.11.t001', pg_temp.tid('csca_math', 2, 11), 'template', 1, $j${"kind":"template","id":"PD.M2.11.t001","topic":"M2.11","level":1,"vars":{"a":{"set":[1,2,3]},"q":{"set":[2,3,-2]},"n":{"int":[4,6]}},"constraints":["abs(a*q^(n-1)) <= 1000"],"variants":[{"stems":["A geometric sequence has $a_1 = {a}$ and common ratio q = {q}. Find $a_{{n}}$."],"answer":"a*q^(n-1)","format":"int","distractors":[{"expr":"a*q^n","why":"aₙ = a₁qⁿ⁻¹ (n − 1 multiplications)."},{"expr":"a+(n-1)*q","why":"That is the ARITHMETIC formula."},{"expr":"(a*q)^(n-1)","why":"Only q is raised to the power."}],"solution":["aₙ = a₁qⁿ⁻¹.","= {a} × $({q})^{{=n-1}}$ = {=a*q^(n-1)}."]},{"stems":["A geometric sequence has $a_1 = {a}$ and q = {q}. Find the sum of its first {n} terms."],"answer":"a*(1-q^n)/(1-q)","format":"int","distractors":[{"expr":"a*(1-q^(n-1))/(1-q)","why":"Sₙ uses qⁿ."},{"expr":"a*q^(n-1)*n","why":"Add the terms: Sₙ = a₁(1 − qⁿ)/(1 − q)."},{"expr":"a*(1-q^n)","why":"Divide by (1 − q)."}],"solution":["Sₙ = a₁(1 − qⁿ)/(1 − q).","= {a}(1 − $({q})^{{n}}$)/(1 − ({q})) = {=a*(1-q^n)/(1-q)}."]}],"concept":["aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A geometric sequence has $a_1 = 1$ and common ratio q = −2. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−8"},{"key":"b","text":"−16"},{"key":"c","text":"−5"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:PD.M2.11.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.body = $j$A geometric sequence has $a_1 = 1$ and common ratio q = −2. Find $a_{4}$.$j$ and x.source_note = 'engine:PD.M2.11.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹.
= 1 × $(-2)^{3}$ = −8.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** That is the ARITHMETIC formula.
- **D:** aₙ = a₁qⁿ⁻¹ (n − 1 multiplications).

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A geometric sequence has $a_1 = 1$ and common ratio q = −2. Find $a_{4}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−16"},{"key":"b","text":"−8"},{"key":"c","text":"16"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:PD.M2.11.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.body = $j$A geometric sequence has $a_1 = 1$ and common ratio q = −2. Find $a_{4}$.$j$ and x.source_note = 'engine:PD.M2.11.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹.
= 1 × $(-2)^{3}$ = −8.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** aₙ = a₁qⁿ⁻¹ (n − 1 multiplications).
- **D:** That is the ARITHMETIC formula.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A geometric sequence has $a_1 = 2$ and q = 2. Find the sum of its first 6 terms.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"126"},{"key":"b","text":"−126"},{"key":"c","text":"62"},{"key":"d","text":"384"}]$j$::jsonb, 'engine:PD.M2.11.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.body = $j$A geometric sequence has $a_1 = 2$ and q = 2. Find the sum of its first 6 terms.$j$ and x.source_note = 'engine:PD.M2.11.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Sₙ = a₁(1 − qⁿ)/(1 − q).
= 2(1 − $(2)^{6}$)/(1 − (2)) = 126.

Why not the others:
- **B:** Divide by (1 − q).
- **C:** Sₙ uses qⁿ.
- **D:** Add the terms: Sₙ = a₁(1 − qⁿ)/(1 − q).

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A geometric sequence has $a_1 = 2$ and common ratio q = 3. Find $a_{5}$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1296"},{"key":"b","text":"486"},{"key":"c","text":"14"},{"key":"d","text":"162"}]$j$::jsonb, 'engine:PD.M2.11.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 11) and not exists (select 1 from questions x where x.body = $j$A geometric sequence has $a_1 = 2$ and common ratio q = 3. Find $a_{5}$.$j$ and x.source_note = 'engine:PD.M2.11.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$aₙ = a₁qⁿ⁻¹.
= 2 × $(3)^{4}$ = 162.

Why not the others:
- **A:** Only q is raised to the power.
- **B:** aₙ = a₁qⁿ⁻¹ (n − 1 multiplications).
- **C:** That is the ARITHMETIC formula.

> aₙ = a₁qⁿ⁻¹; Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.12.t001', pg_temp.tid('csca_math', 2, 12), 'template', 1, $j${"kind":"template","id":"PD.M2.12.t001","topic":"M2.12","level":1,"vars":{"a":{"int":[1,4]},"b":{"int":[-5,5]},"c":{"int":[-6,6]},"x":{"int":[-3,3]}},"derived":{"s":"3*a*x^2+2*b*x"},"variants":[{"stems":["Find the slope of the tangent to $y = {poly(a, b, 0, c)}$ at x = {x}."],"answer":"s","format":"int","distractors":[{"expr":"a*x^3+b*x^2+c","why":"That is y; the SLOPE is y′ at x = {x}."},{"expr":"3*a*x^2+2*b*x+c","why":"A constant term has derivative 0."},{"expr":"a*x^2+b*x","why":"(xⁿ)′ = nxⁿ⁻¹: bring the power down."}],"solution":["y′ = {poly(3*a, 2*b, 0)}.","At x = {x}: y′ = {s}."]}],"constraints":["b != 0"],"concept":["Slope of the tangent = f′(x₀). (xⁿ)′ = nxⁿ⁻¹, (c)′ = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = x^{3}+x^{2}-6$ at x = 0.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"−6"},{"key":"c","text":"0"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:PD.M2.12.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 12) and not exists (select 1 from questions x where x.body = $j$Find the slope of the tangent to $y = x^{3}+x^{2}-6$ at x = 0.$j$ and x.source_note = 'engine:PD.M2.12.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$y′ = $3x^{2}+2x$.
At x = 0: y′ = 0.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is y; the SLOPE is y′ at x = 0.
- **D:** A common slip value — recheck each step.

> Slope of the tangent = f′(x₀). (xⁿ)′ = nxⁿ⁻¹, (c)′ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the slope of the tangent to $y = 4x^{3}-5x^{2}+5$ at x = −1.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"22"},{"key":"c","text":"9"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:PD.M2.12.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 12) and not exists (select 1 from questions x where x.body = $j$Find the slope of the tangent to $y = 4x^{3}-5x^{2}+5$ at x = −1.$j$ and x.source_note = 'engine:PD.M2.12.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y′ = $12x^{2}-10x$.
At x = −1: y′ = 22.

Why not the others:
- **A:** That is y; the SLOPE is y′ at x = −1.
- **C:** (xⁿ)′ = nxⁿ⁻¹: bring the power down.
- **D:** A constant term has derivative 0.

> Slope of the tangent = f′(x₀). (xⁿ)′ = nxⁿ⁻¹, (c)′ = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.13.t001', pg_temp.tid('csca_math', 2, 13), 'template', 2, $j${"kind":"template","id":"PD.M2.13.t001","topic":"M2.13","level":2,"vars":{"a":{"int":[1,3]},"b":{"int":[-4,4]},"x":{"int":[-2,2]}},"derived":{"y0":"a*x^2+b*x","m":"2*a*x+b","c":"a*x^2+b*x-(2*a*x+b)*x"},"variants":[{"stems":["Find the equation of the tangent to $y = {poly(a, b, 0)}$ at x = {x}."],"answer_text":"$y = {poly(m, c)}$","distractors":[{"text":"$y = {poly(y0, c)}$","why":"The slope is f′({x}) = {m}, not f({x})."},{"text":"$y = {poly(m, y0)}$","why":"Use y − y₀ = m(x − x₀), not y = mx + y₀."},{"text":"$y = {poly(m, -c)}$","why":"Sign slip when expanding m(x − x₀)."}],"solution":["Point: ({x}, {y0}). Slope: y′ = {poly(2*a, b)} → m = {m}.","y − {y0} = {m}(x − ({x})) → y = {poly(m, c)}."]}],"constraints":["m != 0","c != 0","y0 != m","y0 != c"],"concept":["Tangent: y − f(x₀) = f′(x₀)(x − x₀)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the equation of the tangent to $y = 2x^{2}+2x$ at x = 2.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = 10x-8$"},{"key":"b","text":"$y = 10x+8$"},{"key":"c","text":"$y = 12x-8$"},{"key":"d","text":"$y = 10x+12$"}]$j$::jsonb, 'engine:PD.M2.13.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.body = $j$Find the equation of the tangent to $y = 2x^{2}+2x$ at x = 2.$j$ and x.source_note = 'engine:PD.M2.13.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Point: (2, 12). Slope: y′ = $4x+2$ → m = 10.
y − 12 = 10(x − (2)) → y = $10x-8$.

Why not the others:
- **B:** Sign slip when expanding m(x − x₀).
- **C:** The slope is f′(2) = 10, not f(2).
- **D:** Use y − y₀ = m(x − x₀), not y = mx + y₀.

> Tangent: y − f(x₀) = f′(x₀)(x − x₀).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the equation of the tangent to $y = 3x^{2}-4x$ at x = −2.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = 20x-12$"},{"key":"b","text":"$y = -16x+20$"},{"key":"c","text":"$y = -16x-12$"},{"key":"d","text":"$y = -16x+12$"}]$j$::jsonb, 'engine:PD.M2.13.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.body = $j$Find the equation of the tangent to $y = 3x^{2}-4x$ at x = −2.$j$ and x.source_note = 'engine:PD.M2.13.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Point: (−2, 20). Slope: y′ = $6x-4$ → m = −16.
y − 20 = −16(x − (−2)) → y = $-16x-12$.

Why not the others:
- **A:** The slope is f′(−2) = −16, not f(−2).
- **B:** Use y − y₀ = m(x − x₀), not y = mx + y₀.
- **D:** Sign slip when expanding m(x − x₀).

> Tangent: y − f(x₀) = f′(x₀)(x − x₀).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.13.q001', pg_temp.tid('csca_math', 2, 13), 'theory', 2, $j${"kind":"theory","id":"PD.M2.13.q001","topic":"M2.13","level":2,"stems":["f(x) = x³ − 3x. On which interval is f decreasing?"],"options":["(−1, 1)","(−∞, −1)","(1, +∞)","(−∞, +∞)"],"answer":0,"why_wrong":{"1":"f′ = 3x² − 3 > 0 there: increasing.","2":"f′ > 0 for x > 1.","3":"f′ changes sign at ±1."},"explanation":["f′(x) = 3(x − 1)(x + 1) < 0 between −1 and 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$f(x) = x³ − 3x. On which interval is f decreasing?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"(−∞, −1)"},{"key":"b","text":"(1, +∞)"},{"key":"c","text":"(−1, 1)"},{"key":"d","text":"(−∞, +∞)"}]$j$::jsonb, 'engine:PD.M2.13.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 13) and not exists (select 1 from questions x where x.body = $j$f(x) = x³ − 3x. On which interval is f decreasing?$j$ and x.source_note = 'engine:PD.M2.13.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f′(x) = 3(x − 1)(x + 1) < 0 between −1 and 1.

Why not the others:
- **A:** f′ = 3x² − 3 > 0 there: increasing.
- **B:** f′ > 0 for x > 1.
- **D:** f′ changes sign at ±1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M2.14.t001', pg_temp.tid('csca_math', 2, 14), 'template', 1, $j${"kind":"template","id":"PD.M2.14.t001","topic":"M2.14","level":1,"vars":{"a":{"int":[2,5]},"b":{"int":[-6,6]},"y":{"int":[-8,15]}},"derived":{"x":"(y-b)/a"},"constraints":["isInt(x)","b != 0"],"variants":[{"stems":["$f(x) = {a}x {signed(b)}$. Find $f^{-1}({y})$."],"answer":"x","format":"int","distractors":[{"expr":"a*y+b","why":"That is f({y}); the inverse UNDOES f."},{"expr":"1/(a*y+b)","why":"f⁻¹ is not 1/f."},{"expr":"(y+b)/a","why":"Undo + ({b}) by subtracting it."}],"solution":["f⁻¹({y}) is the x with f(x) = {y}.","${a}x {signed(b)} = {y}$ → x = {x}."]}],"concept":["f⁻¹(k): solve f(x) = k."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 3x - 5$. Find $f^{-1}(-8)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"0"},{"key":"d","text":"−29"}]$j$::jsonb, 'engine:PD.M2.14.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.body = $j$$f(x) = 3x - 5$. Find $f^{-1}(-8)$.$j$ and x.source_note = 'engine:PD.M2.14.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f⁻¹(−8) is the x with f(x) = −8.
$3x - 5 = -8$ → x = −1.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** A common slip value — recheck each step.
- **D:** That is f(−8); the inverse UNDOES f.

> f⁻¹(k): solve f(x) = k.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$f(x) = 2x + 6$. Find $f^{-1}(6)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"18"},{"key":"b","text":"6"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:PD.M2.14.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 2, 14) and not exists (select 1 from questions x where x.body = $j$$f(x) = 2x + 6$. Find $f^{-1}(6)$.$j$ and x.source_note = 'engine:PD.M2.14.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f⁻¹(6) is the x with f(x) = 6.
$2x + 6 = 6$ → x = 0.

Why not the others:
- **A:** That is f(6); the inverse UNDOES f.
- **B:** Undo + (6) by subtracting it.
- **D:** A common slip value — recheck each step.

> f⁻¹(k): solve f(x) = k.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.1.t001', pg_temp.tid('csca_math', 3, 1), 'template', 1, $j${"kind":"template","id":"PD.M3.1.t001","topic":"M3.1","level":1,"vars":{"x1":{"int":[-4,4]},"y1":{"int":[-4,4]},"k":{"set":[1,2]},"t":{"set":[0,1,2]}},"variants":[{"stems":["Find the distance between A({x1}, {y1}) and B({=x1+3*k}, {=y1+4*k})."],"answer":"5*k","format":"int","distractors":[{"expr":"25*k^2","why":"Take the square root: d = √(Δx² + Δy²)."},{"expr":"7*k","why":"Use Pythagoras, not Δx + Δy."},{"expr":"k","why":"Δx = {=3*k}, Δy = {=4*k}."}],"solution":["d = √((Δx)² + (Δy)²).","= √({=3*k}² + {=4*k}²) = {=5*k}."]}],"concept":["Distance √(Δx² + Δy²); midpoint ((x₁+x₂)/2, (y₁+y₂)/2)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(3, 3) and B(9, 11).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"100"},{"key":"b","text":"14"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:PD.M3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.body = $j$Find the distance between A(3, 3) and B(9, 11).$j$ and x.source_note = 'engine:PD.M3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √((Δx)² + (Δy)²).
= √(6² + 8²) = 10.

Why not the others:
- **A:** Take the square root: d = √(Δx² + Δy²).
- **B:** Use Pythagoras, not Δx + Δy.
- **D:** Δx = 6, Δy = 8.

> Distance √(Δx² + Δy²); midpoint ((x₁+x₂)/2, (y₁+y₂)/2).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(4, −2) and B(10, 6).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"100"},{"key":"c","text":"2"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:PD.M3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.body = $j$Find the distance between A(4, −2) and B(10, 6).$j$ and x.source_note = 'engine:PD.M3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = √((Δx)² + (Δy)²).
= √(6² + 8²) = 10.

Why not the others:
- **B:** Take the square root: d = √(Δx² + Δy²).
- **C:** Δx = 6, Δy = 8.
- **D:** Use Pythagoras, not Δx + Δy.

> Distance √(Δx² + Δy²); midpoint ((x₁+x₂)/2, (y₁+y₂)/2).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.1.t002', pg_temp.tid('csca_math', 3, 1), 'template', 2, $j${"kind":"template","id":"PD.M3.1.t002","topic":"M3.1","level":2,"vars":{"x":{"int":[-3,3]},"y":{"int":[-3,3]},"c":{"int":[-20,20]},"p":{"set":[0,1]}},"derived":{"A":"3+p","B":"4-p*1","num":"abs(3*x+4*y+c)"},"constraints":["isInt(num/5)","num != 0"],"variants":[{"stems":["Find the distance from the point ({x}, {y}) to the line $3x + 4y {signed(c)} = 0$."],"answer":"num/5","format":"int","distractors":[{"expr":"num","why":"Divide by √(A² + B²) = 5."},{"expr":"num/7","why":"Divide by √(3² + 4²) = 5, not 3 + 4."},{"expr":"num/25","why":"Divide by √25 = 5, not 25."}],"solution":["d = |Ax₀ + By₀ + C| / √(A² + B²).","= $|3\\cdot({x}) + 4\\cdot({y}) {signed(c)}|$ / 5 = {num}/5 = {=num/5}."]}],"concept":["Point–line distance |Ax₀ + By₀ + C|/√(A² + B²)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance from the point (1, 0) to the line $3x + 4y + 17 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"20"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:PD.M3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.body = $j$Find the distance from the point (1, 0) to the line $3x + 4y + 17 = 0$.$j$ and x.source_note = 'engine:PD.M3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |Ax₀ + By₀ + C| / √(A² + B²).
= $|3\cdot(1) + 4\cdot(0) + 17|$ / 5 = 20/5 = 4.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Divide by √(A² + B²) = 5.
- **D:** A common slip value — recheck each step.

> Point–line distance |Ax₀ + By₀ + C|/√(A² + B²).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance from the point (3, 2) to the line $3x + 4y + 18 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"14"},{"key":"c","text":"7"},{"key":"d","text":"35"}]$j$::jsonb, 'engine:PD.M3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.body = $j$Find the distance from the point (3, 2) to the line $3x + 4y + 18 = 0$.$j$ and x.source_note = 'engine:PD.M3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = |Ax₀ + By₀ + C| / √(A² + B²).
= $|3\cdot(3) + 4\cdot(2) + 18|$ / 5 = 35/5 = 7.

Why not the others:
- **A:** Divide by √(3² + 4²) = 5, not 3 + 4.
- **B:** A common slip value — recheck each step.
- **D:** Divide by √(A² + B²) = 5.

> Point–line distance |Ax₀ + By₀ + C|/√(A² + B²).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.1.q001', pg_temp.tid('csca_math', 3, 1), 'theory', 1, $j${"kind":"theory","id":"PD.M3.1.q001","topic":"M3.1","level":1,"stems":["Line l has slope 2. A line perpendicular to l has slope:"],"options":["−1/2","2","−2","1/2"],"answer":0,"why_wrong":{"1":"Same slope means PARALLEL.","2":"Perpendicular slopes multiply to −1.","3":"Flip AND change sign."},"explanation":["k₁ · k₂ = −1 for perpendicular lines."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Line l has slope 2. A line perpendicular to l has slope:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1/2"},{"key":"b","text":"−1/2"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:PD.M3.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 1) and not exists (select 1 from questions x where x.body = $j$Line l has slope 2. A line perpendicular to l has slope:$j$ and x.source_note = 'engine:PD.M3.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$k₁ · k₂ = −1 for perpendicular lines.

Why not the others:
- **A:** Flip AND change sign.
- **C:** Same slope means PARALLEL.
- **D:** Perpendicular slopes multiply to −1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.2.t001', pg_temp.tid('csca_math', 3, 2), 'template', 2, $j${"kind":"template","id":"PD.M3.2.t001","topic":"M3.2","level":2,"vars":{"h":{"int":[-4,4]},"k":{"int":[-4,4]},"r":{"int":[1,6]}},"constraints":["h != 0","k != 0","h^2+k^2-r^2 != 0"],"variants":[{"stems":["Find the centre and radius of $x^2 + y^2 {signed(-2*h)}x {signed(-2*k)}y {signed(h^2+k^2-r^2)} = 0$."],"answer_text":"centre ({h}, {k}), radius {r}","distractors":[{"text":"centre ({=-h}, {=-k}), radius {r}","why":"x² − 2hx: the centre's x is +h (half of the coefficient, sign flipped)."},{"text":"centre ({h}, {k}), radius {=r^2}","why":"That is r²; take the square root."},{"text":"centre ({=-2*h}, {=-2*k}), radius {r}","why":"Halve the coefficients."}],"solution":["Complete the squares: $(x {signed(-h)})^2 + (y {signed(-k)})^2 = {=r^2}$.","Centre ({h}, {k}), radius {r}."]}],"constraints2":[],"concept":["x² + y² + Dx + Ey + F = 0: centre (−D/2, −E/2), r² = D²/4 + E²/4 − F."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 - 2x - 6y + 1 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"centre (−2, −6), radius 3"},{"key":"b","text":"centre (1, 3), radius 9"},{"key":"c","text":"centre (−1, −3), radius 3"},{"key":"d","text":"centre (1, 3), radius 3"}]$j$::jsonb, 'engine:PD.M3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.body = $j$Find the centre and radius of $x^2 + y^2 - 2x - 6y + 1 = 0$.$j$ and x.source_note = 'engine:PD.M3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Complete the squares: $(x - 1)^2 + (y - 3)^2 = 9$.
Centre (1, 3), radius 3.

Why not the others:
- **A:** Halve the coefficients.
- **B:** That is r²; take the square root.
- **C:** x² − 2hx: the centre's x is +h (half of the coefficient, sign flipped).

> x² + y² + Dx + Ey + F = 0: centre (−D/2, −E/2), r² = D²/4 + E²/4 − F.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the centre and radius of $x^2 + y^2 + 8x - 4y + 4 = 0$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"centre (8, −4), radius 4"},{"key":"b","text":"centre (−4, 2), radius 4"},{"key":"c","text":"centre (−4, 2), radius 16"},{"key":"d","text":"centre (4, −2), radius 4"}]$j$::jsonb, 'engine:PD.M3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.body = $j$Find the centre and radius of $x^2 + y^2 + 8x - 4y + 4 = 0$.$j$ and x.source_note = 'engine:PD.M3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Complete the squares: $(x + 4)^2 + (y - 2)^2 = 16$.
Centre (−4, 2), radius 4.

Why not the others:
- **A:** Halve the coefficients.
- **C:** That is r²; take the square root.
- **D:** x² − 2hx: the centre's x is +h (half of the coefficient, sign flipped).

> x² + y² + Dx + Ey + F = 0: centre (−D/2, −E/2), r² = D²/4 + E²/4 − F.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.2.q001', pg_temp.tid('csca_math', 3, 2), 'theory', 2, $j${"kind":"theory","id":"PD.M3.2.q001","topic":"M3.2","level":2,"stems":["A line is 3 units from the centre of a circle of radius 5. The line is:"],"options":["a secant (cuts the circle at two points)","a tangent","outside the circle","through the centre"],"answer":0,"why_wrong":{"1":"Tangent needs d = r.","2":"Outside needs d > r.","3":"Through the centre needs d = 0."},"explanation":["d < r: two intersection points."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A line is 3 units from the centre of a circle of radius 5. The line is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"through the centre"},{"key":"b","text":"outside the circle"},{"key":"c","text":"a secant (cuts the circle at two points)"},{"key":"d","text":"a tangent"}]$j$::jsonb, 'engine:PD.M3.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 2) and not exists (select 1 from questions x where x.body = $j$A line is 3 units from the centre of a circle of radius 5. The line is:$j$ and x.source_note = 'engine:PD.M3.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d < r: two intersection points.

Why not the others:
- **A:** Through the centre needs d = 0.
- **B:** Outside needs d > r.
- **D:** Tangent needs d = r.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.3.t001', pg_temp.tid('csca_math', 3, 3), 'template', 2, $j${"kind":"template","id":"PD.M3.3.t001","topic":"M3.3","level":2,"vars":{"t":{"set":[0,1,2]},"s":{"set":[1,2]}},"derived":{"a":"(t==0)*5+(t==1)*13+(t==2)*10","b":"(t==0)*4+(t==1)*12+(t==2)*6","c":"(t==0)*3+(t==1)*5+(t==2)*8"},"variants":[{"stems":["Find the foci of the ellipse $\\dfrac{x^2}{{=a^2}} + \\dfrac{y^2}{{=b^2}} = 1$."],"answer_text":"$(\\pm {c}, 0)$","distractors":[{"text":"$(0, \\pm {c})$","why":"The bigger denominator is under x²: foci on the x-axis."},{"text":"$(\\pm {a}, 0)$","why":"Those are the vertices; c² = a² − b²."},{"text":"$(\\pm \\sqrt{{=a^2+b^2}}, 0)$","why":"Ellipse: c² = a² − b² (plus is for a hyperbola)."}],"solution":["a² = {=a^2}, b² = {=b^2}, on the x-axis.","c² = a² − b² = {=c^2} → c = {c}.","Foci (±{c}, 0)."]},{"stems":["What is the eccentricity of $\\dfrac{x^2}{{=a^2}} + \\dfrac{y^2}{{=b^2}} = 1$?"],"answer":"c/a","format":"frac","distractors":[{"expr":"b/a","why":"e = c/a with c² = a² − b²."},{"expr":"a/c","why":"An ellipse has e < 1: e = c/a."},{"expr":"c/b","why":"Divide by a (the semi-major axis)."}],"solution":["c = √({=a^2} − {=b^2}) = {c}.","e = c/a = {c}/{a}."]}],"concept":["Ellipse: c² = a² − b², e = c/a < 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the eccentricity of $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{5}$"}]$j$::jsonb, 'engine:PD.M3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.body = $j$What is the eccentricity of $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$?$j$ and x.source_note = 'engine:PD.M3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(100 − 36) = 8.
e = c/a = 8/10.

Why not the others:
- **A:** An ellipse has e < 1: e = c/a.
- **B:** Divide by a (the semi-major axis).
- **D:** e = c/a with c² = a² − b².

> Ellipse: c² = a² − b², e = c/a < 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the eccentricity of $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{5}{3}$"},{"key":"b","text":"$\\frac{3}{5}$"},{"key":"c","text":"$\\frac{4}{5}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:PD.M3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.body = $j$What is the eccentricity of $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$?$j$ and x.source_note = 'engine:PD.M3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(25 − 16) = 3.
e = c/a = 3/5.

Why not the others:
- **A:** An ellipse has e < 1: e = c/a.
- **C:** e = c/a with c² = a² − b².
- **D:** Divide by a (the semi-major axis).

> Ellipse: c² = a² − b², e = c/a < 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the foci of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(\\pm \\sqrt{136}, 0)$"},{"key":"b","text":"$(\\pm 10, 0)$"},{"key":"c","text":"$(0, \\pm 8)$"},{"key":"d","text":"$(\\pm 8, 0)$"}]$j$::jsonb, 'engine:PD.M3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.body = $j$Find the foci of the ellipse $\dfrac{x^2}{100} + \dfrac{y^2}{36} = 1$.$j$ and x.source_note = 'engine:PD.M3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = 100, b² = 36, on the x-axis.
c² = a² − b² = 64 → c = 8.
Foci (±8, 0).

Why not the others:
- **A:** Ellipse: c² = a² − b² (plus is for a hyperbola).
- **B:** Those are the vertices; c² = a² − b².
- **C:** The bigger denominator is under x²: foci on the x-axis.

> Ellipse: c² = a² − b², e = c/a < 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the foci of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(0, \\pm 3)$"},{"key":"b","text":"$(\\pm \\sqrt{41}, 0)$"},{"key":"c","text":"$(\\pm 5, 0)$"},{"key":"d","text":"$(\\pm 3, 0)$"}]$j$::jsonb, 'engine:PD.M3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 3) and not exists (select 1 from questions x where x.body = $j$Find the foci of the ellipse $\dfrac{x^2}{25} + \dfrac{y^2}{16} = 1$.$j$ and x.source_note = 'engine:PD.M3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a² = 25, b² = 16, on the x-axis.
c² = a² − b² = 9 → c = 3.
Foci (±3, 0).

Why not the others:
- **A:** The bigger denominator is under x²: foci on the x-axis.
- **B:** Ellipse: c² = a² − b² (plus is for a hyperbola).
- **C:** Those are the vertices; c² = a² − b².

> Ellipse: c² = a² − b², e = c/a < 1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.4.q001', pg_temp.tid('csca_math', 3, 4), 'theory', 2, $j${"kind":"theory","id":"PD.M3.4.q001","topic":"M3.4","level":2,"stems":["The asymptotes of $\\dfrac{x^2}{9} - \\dfrac{y^2}{16} = 1$ are:"],"options":["$y = \\pm\\tfrac43 x$","$y = \\pm\\tfrac34 x$","$y = \\pm\\tfrac{16}{9} x$","$y = \\pm\\tfrac53 x$"],"answer":0,"why_wrong":{"1":"Slope is b/a = 4/3 for x²/a² − y²/b² = 1.","2":"Use a and b, not a² and b².","3":"5/3 is the eccentricity c/a."},"explanation":["x²/a² − y²/b² = 1 → y = ±(b/a)x."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The asymptotes of $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$ are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$y = \\pm\\tfrac43 x$"},{"key":"b","text":"$y = \\pm\\tfrac34 x$"},{"key":"c","text":"$y = \\pm\\tfrac{16}{9} x$"},{"key":"d","text":"$y = \\pm\\tfrac53 x$"}]$j$::jsonb, 'engine:PD.M3.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.body = $j$The asymptotes of $\dfrac{x^2}{9} - \dfrac{y^2}{16} = 1$ are:$j$ and x.source_note = 'engine:PD.M3.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$x²/a² − y²/b² = 1 → y = ±(b/a)x.

Why not the others:
- **B:** Slope is b/a = 4/3 for x²/a² − y²/b² = 1.
- **C:** Use a and b, not a² and b².
- **D:** 5/3 is the eccentricity c/a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.4.q002', pg_temp.tid('csca_math', 3, 4), 'theory', 2, $j${"kind":"theory","id":"PD.M3.4.q002","topic":"M3.4","level":2,"stems":["The foci of $x^2 - y^2 = 1$ are:"],"options":["$(\\pm\\sqrt2, 0)$","$(\\pm1, 0)$","$(0, \\pm\\sqrt2)$","$(\\pm2, 0)$"],"answer":0,"why_wrong":{"1":"(±1, 0) are the vertices.","2":"x² is positive: foci on the x-axis.","3":"c² = 1 + 1 = 2, so c = √2."},"explanation":["Hyperbola: c² = a² + b²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The foci of $x^2 - y^2 = 1$ are:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$(0, \\pm\\sqrt2)$"},{"key":"b","text":"$(\\pm2, 0)$"},{"key":"c","text":"$(\\pm1, 0)$"},{"key":"d","text":"$(\\pm\\sqrt2, 0)$"}]$j$::jsonb, 'engine:PD.M3.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 4) and not exists (select 1 from questions x where x.body = $j$The foci of $x^2 - y^2 = 1$ are:$j$ and x.source_note = 'engine:PD.M3.4.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Hyperbola: c² = a² + b².

Why not the others:
- **A:** x² is positive: foci on the x-axis.
- **B:** c² = 1 + 1 = 2, so c = √2.
- **C:** (±1, 0) are the vertices.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.5.t001', pg_temp.tid('csca_math', 3, 5), 'template', 1, $j${"kind":"template","id":"PD.M3.5.t001","topic":"M3.5","level":1,"vars":{"p":{"set":[1,2,3,4,6]}},"variants":[{"stems":["Find the focus of the parabola $y^2 = {=4*p}x$."],"answer_text":"$({p}, 0)$","distractors":[{"text":"$({=2*p}, 0)$","why":"y² = 2Px has focus (P/2, 0): here 2P = {=4*p}, P = {=2*p}, focus ({p}, 0)."},{"text":"$(0, {p})$","why":"y² means the parabola opens along the x-axis."},{"text":"$({=4*p}, 0)$","why":"Quarter of the coefficient: {=4*p}/4 = {p}."}],"solution":["y² = 4ax has focus (a, 0).","4a = {=4*p} → a = {p}.","Focus ({p}, 0); directrix x = −{p}."]},{"stems":["What is the directrix of $y^2 = {=4*p}x$?"],"answer_text":"$x = -{p}$","distractors":[{"text":"$x = {p}$","why":"The directrix is on the OTHER side of the vertex from the focus."},{"text":"$y = -{p}$","why":"For y² = …x the directrix is vertical: x = …"},{"text":"$x = -{=2*p}$","why":"a = {=4*p}/4 = {p}."}],"solution":["y² = 4ax: directrix x = −a.","a = {p} → x = −{p}."]}],"concept":["y² = 4ax: focus (a, 0), directrix x = −a."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the focus of the parabola $y^2 = 12x$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$(3, 0)$"},{"key":"b","text":"$(12, 0)$"},{"key":"c","text":"$(6, 0)$"},{"key":"d","text":"$(0, 3)$"}]$j$::jsonb, 'engine:PD.M3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.body = $j$Find the focus of the parabola $y^2 = 12x$.$j$ and x.source_note = 'engine:PD.M3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$y² = 4ax has focus (a, 0).
4a = 12 → a = 3.
Focus (3, 0); directrix x = −3.

Why not the others:
- **B:** Quarter of the coefficient: 12/4 = 3.
- **C:** y² = 2Px has focus (P/2, 0): here 2P = 12, P = 6, focus (3, 0).
- **D:** y² means the parabola opens along the x-axis.

> y² = 4ax: focus (a, 0), directrix x = −a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the directrix of $y^2 = 12x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$y = -3$"},{"key":"b","text":"$x = -3$"},{"key":"c","text":"$x = -6$"},{"key":"d","text":"$x = 3$"}]$j$::jsonb, 'engine:PD.M3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.body = $j$What is the directrix of $y^2 = 12x$?$j$ and x.source_note = 'engine:PD.M3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y² = 4ax: directrix x = −a.
a = 3 → x = −3.

Why not the others:
- **A:** For y² = …x the directrix is vertical: x = …
- **C:** a = 12/4 = 3.
- **D:** The directrix is on the OTHER side of the vertex from the focus.

> y² = 4ax: focus (a, 0), directrix x = −a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the directrix of $y^2 = 4x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x = -2$"},{"key":"b","text":"$y = -1$"},{"key":"c","text":"$x = 1$"},{"key":"d","text":"$x = -1$"}]$j$::jsonb, 'engine:PD.M3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.body = $j$What is the directrix of $y^2 = 4x$?$j$ and x.source_note = 'engine:PD.M3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$y² = 4ax: directrix x = −a.
a = 1 → x = −1.

Why not the others:
- **A:** a = 4/4 = 1.
- **B:** For y² = …x the directrix is vertical: x = …
- **C:** The directrix is on the OTHER side of the vertex from the focus.

> y² = 4ax: focus (a, 0), directrix x = −a.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the directrix of $y^2 = 24x$?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$x = 6$"},{"key":"b","text":"$x = -6$"},{"key":"c","text":"$y = -6$"},{"key":"d","text":"$x = -12$"}]$j$::jsonb, 'engine:PD.M3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 5) and not exists (select 1 from questions x where x.body = $j$What is the directrix of $y^2 = 24x$?$j$ and x.source_note = 'engine:PD.M3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$y² = 4ax: directrix x = −a.
a = 6 → x = −6.

Why not the others:
- **A:** The directrix is on the OTHER side of the vertex from the focus.
- **C:** For y² = …x the directrix is vertical: x = …
- **D:** a = 24/4 = 6.

> y² = 4ax: focus (a, 0), directrix x = −a.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.6.t001', pg_temp.tid('csca_math', 3, 6), 'template', 1, $j${"kind":"template","id":"PD.M3.6.t001","topic":"M3.6","level":1,"vars":{"a":{"int":[-4,5]},"b":{"int":[-4,5]},"c":{"int":[-4,5]},"d":{"int":[-4,5]}},"derived":{"dot":"a*c+b*d"},"variants":[{"stems":["Let $\\vec a = ({a}, {b})$ and $\\vec b = ({c}, {d})$. Find $\\vec a \\cdot \\vec b$."],"answer":"dot","format":"int","distractors":[{"expr":"a*d-b*c","why":"Dot product: multiply MATCHING parts and add: ac + bd."},{"expr":"a*c-b*d","why":"Both products are ADDED."},{"expr":"(a+c)*(b+d)","why":"a·b = x₁x₂ + y₁y₂."}],"solution":["a·b = x₁x₂ + y₁y₂.","= ({a})({c}) + ({b})({d}) = {dot}."]}],"constraints":["a*c+b*d != a*d-b*c"],"concept":["a·b = x₁x₂ + y₁y₂; a ⟂ b ⇔ a·b = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let $\vec a = (4, 0)$ and $\vec b = (1, -1)$. Find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"−5"},{"key":"c","text":"8"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:PD.M3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.body = $j$Let $\vec a = (4, 0)$ and $\vec b = (1, -1)$. Find $\vec a \cdot \vec b$.$j$ and x.source_note = 'engine:PD.M3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (4)(1) + (0)(−1) = 4.

Why not the others:
- **B:** a·b = x₁x₂ + y₁y₂.
- **C:** A common slip value — recheck each step.
- **D:** Dot product: multiply MATCHING parts and add: ac + bd.

> a·b = x₁x₂ + y₁y₂; a ⟂ b ⇔ a·b = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Let $\vec a = (4, -1)$ and $\vec b = (4, 1)$. Find $\vec a \cdot \vec b$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"0"},{"key":"c","text":"15"},{"key":"d","text":"17"}]$j$::jsonb, 'engine:PD.M3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.body = $j$Let $\vec a = (4, -1)$ and $\vec b = (4, 1)$. Find $\vec a \cdot \vec b$.$j$ and x.source_note = 'engine:PD.M3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a·b = x₁x₂ + y₁y₂.
= (4)(4) + (−1)(1) = 15.

Why not the others:
- **A:** Dot product: multiply MATCHING parts and add: ac + bd.
- **B:** a·b = x₁x₂ + y₁y₂.
- **D:** Both products are ADDED.

> a·b = x₁x₂ + y₁y₂; a ⟂ b ⇔ a·b = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.6.t002', pg_temp.tid('csca_math', 3, 6), 'template', 2, $j${"kind":"template","id":"PD.M3.6.t002","topic":"M3.6","level":2,"vars":{"a":{"int":[1,5]},"b":{"int":[-5,5]},"c":{"int":[1,6]}},"derived":{"m":"-a*c/b"},"constraints":["b != 0","isInt(m)"],"variants":[{"stems":["$\\vec a = ({a}, {b})$ and $\\vec b = ({c}, m)$ are perpendicular. Find m."],"answer":"m","format":"int","distractors":[{"expr":"b*c/a","why":"That makes them PARALLEL. Perpendicular: {a}·{c} + {b}m = 0."},{"expr":"a*c/b","why":"Sign: {b}m = −{=a*c}."},{"expr":"-b*c/a","why":"Solve {=a*c} + {b}m = 0 for m."}],"solution":["a ⟂ b ⇔ a·b = 0.","{a}×{c} + {b}m = 0 → m = {m}."]}],"concept":["Perpendicular ⇔ dot product 0; parallel ⇔ x₁y₂ − x₂y₁ = 0."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (2, -2)$ and $\vec b = (4, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.body = $j$$\vec a = (2, -2)$ and $\vec b = (4, m)$ are perpendicular. Find m.$j$ and x.source_note = 'engine:PD.M3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a ⟂ b ⇔ a·b = 0.
2×4 + −2m = 0 → m = 4.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **C:** That makes them PARALLEL. Perpendicular: 2·4 + −2m = 0.

> Perpendicular ⇔ dot product 0; parallel ⇔ x₁y₂ − x₂y₁ = 0.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec a = (3, 3)$ and $\vec b = (6, m)$ are perpendicular. Find m.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"−12"},{"key":"b","text":"6"},{"key":"c","text":"−6"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:PD.M3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 6) and not exists (select 1 from questions x where x.body = $j$$\vec a = (3, 3)$ and $\vec b = (6, m)$ are perpendicular. Find m.$j$ and x.source_note = 'engine:PD.M3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a ⟂ b ⇔ a·b = 0.
3×6 + 3m = 0 → m = −6.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That makes them PARALLEL. Perpendicular: 3·6 + 3m = 0.
- **D:** A common slip value — recheck each step.

> Perpendicular ⇔ dot product 0; parallel ⇔ x₁y₂ − x₂y₁ = 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.7.t001', pg_temp.tid('csca_math', 3, 7), 'template', 1, $j${"kind":"template","id":"PD.M3.7.t001","topic":"M3.7","level":1,"vars":{"a":{"int":[-4,4]},"b":{"int":[-4,4]},"c":{"int":[-4,4]},"d":{"int":[-4,4]}},"derived":{"re":"a*c-b*d","im":"a*d+b*c"},"constraints":["b != 0","d != 0","a != 0","c != 0","re != 0","im != 0","a*c+b*d != 0","a*d-b*c != 0","b*d != 0"],"variants":[{"stems":["Compute $({a} {signed(b)}i)({c} {signed(d)}i)$."],"answer_text":"${re} {signed(im)}i$","distractors":[{"text":"${=a*c+b*d} {signed(im)}i$","why":"i² = −1, so bi · di = −bd."},{"text":"${=a*c} {signed(b*d)}i$","why":"Expand all four products (FOIL)."},{"text":"${re} {signed(a*d-b*c)}i$","why":"The i-terms are ad + bc."}],"solution":["(a + bi)(c + di) = (ac − bd) + (ad + bc)i.","= ${re} {signed(im)}i$."]}],"constraints2":[],"concept":["i² = −1. Powers of i repeat every 4: i, −1, −i, 1."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-1 + 4i)(2 + 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$6 + 6i$"},{"key":"b","text":"$-10 - 10i$"},{"key":"c","text":"$-10 + 6i$"},{"key":"d","text":"$-2 + 8i$"}]$j$::jsonb, 'engine:PD.M3.7.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.body = $j$Compute $(-1 + 4i)(2 + 2i)$.$j$ and x.source_note = 'engine:PD.M3.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= $-10 + 6i$.

Why not the others:
- **A:** i² = −1, so bi · di = −bd.
- **B:** The i-terms are ad + bc.
- **D:** Expand all four products (FOIL).

> i² = −1. Powers of i repeat every 4: i, −1, −i, 1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Compute $(-2 + 3i)(-2 - 2i)$.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$4 - 6i$"},{"key":"b","text":"$10 + 10i$"},{"key":"c","text":"$10 - 2i$"},{"key":"d","text":"$-2 - 2i$"}]$j$::jsonb, 'engine:PD.M3.7.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.body = $j$Compute $(-2 + 3i)(-2 - 2i)$.$j$ and x.source_note = 'engine:PD.M3.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$(a + bi)(c + di) = (ac − bd) + (ad + bc)i.
= $10 - 2i$.

Why not the others:
- **A:** Expand all four products (FOIL).
- **B:** The i-terms are ad + bc.
- **D:** i² = −1, so bi · di = −bd.

> i² = −1. Powers of i repeat every 4: i, −1, −i, 1.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.7.q001', pg_temp.tid('csca_math', 3, 7), 'theory', 1, $j${"kind":"theory","id":"PD.M3.7.q001","topic":"M3.7","level":1,"stems":["The conjugate of $3 - 2i$ is:"],"options":["$3 + 2i$","$-3 + 2i$","$-3 - 2i$","$2 - 3i$"],"answer":0,"why_wrong":{"1":"Only the imaginary part changes sign.","2":"The real part stays.","3":"Parts don't swap."},"explanation":["Conjugate of a + bi is a − bi."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The conjugate of $3 - 2i$ is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$2 - 3i$"},{"key":"b","text":"$-3 + 2i$"},{"key":"c","text":"$-3 - 2i$"},{"key":"d","text":"$3 + 2i$"}]$j$::jsonb, 'engine:PD.M3.7.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.body = $j$The conjugate of $3 - 2i$ is:$j$ and x.source_note = 'engine:PD.M3.7.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Conjugate of a + bi is a − bi.

Why not the others:
- **A:** Parts don't swap.
- **B:** Only the imaginary part changes sign.
- **C:** The real part stays.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.8.t001', pg_temp.tid('csca_math', 3, 8), 'template', 1, $j${"kind":"template","id":"PD.M3.8.t001","topic":"M3.8","level":1,"vars":{"x":{"int":[-3,3]},"y":{"int":[-3,3]},"z":{"int":[-3,3]},"t":{"set":[0,1,2]}},"derived":{"p":"(t==0)*1+(t==1)*2+(t==2)*2","q":"(t==0)*2+(t==1)*3+(t==2)*4","r":"(t==0)*2+(t==1)*6+(t==2)*4","d":"(t==0)*3+(t==1)*7+(t==2)*6"},"variants":[{"stems":["Find the distance between A({x}, {y}, {z}) and B({=x+p}, {=y+q}, {=z+r})."],"answer":"d","format":"int","distractors":[{"expr":"d^2","why":"Take the square root."},{"expr":"p+q+r","why":"Use √(Δx² + Δy² + Δz²)."},{"expr":"sqrt(p^2+q^2)","why":"Include the z-difference."}],"solution":["d = √(Δx² + Δy² + Δz²).","= √({p}² + {q}² + {r}²) = √{=d^2} = {d}."]}],"concept":["3-D distance adds a z² term."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(2, −2, −1) and B(4, 2, 3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:PD.M3.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.body = $j$Find the distance between A(2, −2, −1) and B(4, 2, 3).$j$ and x.source_note = 'engine:PD.M3.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = √(Δx² + Δy² + Δz²).
= √(2² + 4² + 4²) = √36 = 6.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use √(Δx² + Δy² + Δz²).
- **D:** Take the square root.

> 3-D distance adds a z² term.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the distance between A(0, 0, 1) and B(1, 2, 3).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:PD.M3.8.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 8) and not exists (select 1 from questions x where x.body = $j$Find the distance between A(0, 0, 1) and B(1, 2, 3).$j$ and x.source_note = 'engine:PD.M3.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = √(Δx² + Δy² + Δz²).
= √(1² + 2² + 2²) = √9 = 3.

Why not the others:
- **A:** Take the square root.
- **C:** Use √(Δx² + Δy² + Δz²).
- **D:** A common slip value — recheck each step.

> 3-D distance adds a z² term.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.9.t001', pg_temp.tid('csca_math', 3, 9), 'template', 1, $j${"kind":"template","id":"PD.M3.9.t001","topic":"M3.9","level":1,"vars":{"r":{"int":[1,6]},"h":{"int":[2,9]}},"variants":[{"stems":["A cylinder has radius {r} and height {h}. What is its volume?"],"answer":"pi*r^2*h","format":"pi","distractors":[{"expr":"pi*r^2*h/3","why":"⅓ is for a CONE."},{"expr":"2*pi*r*h","why":"That is the curved surface area."},{"expr":"pi*(2*r)^2*h","why":"Use the radius, not the diameter."}],"solution":["V = πr²h.","= π × {r}² × {h} = {=pi*r^2*h|pi}."]},{"stems":["A cone has base radius {r} and height {h}. What is its volume?"],"answer":"pi*r^2*h/3","format":"pi","distractors":[{"expr":"pi*r^2*h","why":"A cone is ⅓ of the cylinder."},{"expr":"pi*r*h/3","why":"Square the radius."},{"expr":"2*pi*r^2*h/3","why":"V = ⅓πr²h."}],"solution":["V = ⅓πr²h.","= ⅓ × π × {r}² × {h} = {=pi*r^2*h/3|pi}."]}],"concept":["Cylinder πr²h; cone ⅓πr²h; sphere ⁴⁄₃πr³, surface 4πr²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has base radius 1 and height 5. What is its volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$5\\pi$"},{"key":"b","text":"$\\frac{10\\pi}{3}$"},{"key":"c","text":"$\\frac{5\\pi}{3}$"},{"key":"d","text":"$\\frac{5\\pi}{6}$"}]$j$::jsonb, 'engine:PD.M3.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$A cone has base radius 1 and height 5. What is its volume?$j$ and x.source_note = 'engine:PD.M3.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = ⅓πr²h.
= ⅓ × π × 1² × 5 = $\frac{5\pi}{3}$.

Why not the others:
- **A:** A cone is ⅓ of the cylinder.
- **B:** V = ⅓πr²h.
- **D:** A common slip value — recheck each step.

> Cylinder πr²h; cone ⅓πr²h; sphere ⁴⁄₃πr³, surface 4πr².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has base radius 3 and height 8. What is its volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$8\\pi$"},{"key":"b","text":"$24\\pi$"},{"key":"c","text":"$72\\pi$"},{"key":"d","text":"$48\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$A cone has base radius 3 and height 8. What is its volume?$j$ and x.source_note = 'engine:PD.M3.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = ⅓πr²h.
= ⅓ × π × 3² × 8 = $24\pi$.

Why not the others:
- **A:** Square the radius.
- **C:** A cone is ⅓ of the cylinder.
- **D:** V = ⅓πr²h.

> Cylinder πr²h; cone ⅓πr²h; sphere ⁴⁄₃πr³, surface 4πr².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cylinder has radius 1 and height 7. What is its volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$28\\pi$"},{"key":"b","text":"$14\\pi$"},{"key":"c","text":"$7\\pi$"},{"key":"d","text":"$\\frac{7\\pi}{3}$"}]$j$::jsonb, 'engine:PD.M3.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$A cylinder has radius 1 and height 7. What is its volume?$j$ and x.source_note = 'engine:PD.M3.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = πr²h.
= π × 1² × 7 = $7\pi$.

Why not the others:
- **A:** Use the radius, not the diameter.
- **B:** That is the curved surface area.
- **D:** ⅓ is for a CONE.

> Cylinder πr²h; cone ⅓πr²h; sphere ⁴⁄₃πr³, surface 4πr².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A cone has base radius 6 and height 5. What is its volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$180\\pi$"},{"key":"b","text":"$10\\pi$"},{"key":"c","text":"$120\\pi$"},{"key":"d","text":"$60\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$A cone has base radius 6 and height 5. What is its volume?$j$ and x.source_note = 'engine:PD.M3.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = ⅓πr²h.
= ⅓ × π × 6² × 5 = $60\pi$.

Why not the others:
- **A:** A cone is ⅓ of the cylinder.
- **B:** Square the radius.
- **C:** V = ⅓πr²h.

> Cylinder πr²h; cone ⅓πr²h; sphere ⁴⁄₃πr³, surface 4πr².$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.9.t002', pg_temp.tid('csca_math', 3, 9), 'template', 1, $j${"kind":"template","id":"PD.M3.9.t002","topic":"M3.9","level":1,"vars":{"r":{"int":[1,6]}},"variants":[{"stems":["What is the surface area of a sphere of radius {r}?"],"answer":"4*pi*r^2","format":"pi","distractors":[{"expr":"4*pi*r^3/3","why":"That is the VOLUME."},{"expr":"pi*r^2","why":"A sphere's surface is 4 times its great circle."},{"expr":"2*pi*r^2","why":"4πr², not 2πr²."}],"solution":["S = 4πr² = 4π × {=r^2} = {=4*pi*r^2|pi}."]},{"stems":["What is the volume of a sphere of radius {r}?"],"answer":"4*pi*r^3/3","format":"pi","distractors":[{"expr":"4*pi*r^2","why":"That is the surface area."},{"expr":"pi*r^3","why":"V = ⁴⁄₃πr³."},{"expr":"4*pi*r^3","why":"Don't forget the ⅓."}],"solution":["V = ⁴⁄₃πr³ = ⁴⁄₃π × {=r^3} = {=4*pi*r^3/3|pi}."]}],"concept":["Doubling every length → area × 4, volume × 8."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the surface area of a sphere of radius 6?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$144\\pi$"},{"key":"b","text":"$288\\pi$"},{"key":"c","text":"$72\\pi$"},{"key":"d","text":"$36\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$What is the surface area of a sphere of radius 6?$j$ and x.source_note = 'engine:PD.M3.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$S = 4πr² = 4π × 36 = $144\pi$.

Why not the others:
- **B:** That is the VOLUME.
- **C:** 4πr², not 2πr².
- **D:** A sphere's surface is 4 times its great circle.

> Doubling every length → area × 4, volume × 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the surface area of a sphere of radius 1?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$4\\pi$"},{"key":"b","text":"$2\\pi$"},{"key":"c","text":"$\\frac{4\\pi}{3}$"},{"key":"d","text":"$\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$What is the surface area of a sphere of radius 1?$j$ and x.source_note = 'engine:PD.M3.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$S = 4πr² = 4π × 1 = $4\pi$.

Why not the others:
- **B:** 4πr², not 2πr².
- **C:** That is the VOLUME.
- **D:** A sphere's surface is 4 times its great circle.

> Doubling every length → area × 4, volume × 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the surface area of a sphere of radius 6?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$72\\pi$"},{"key":"b","text":"$36\\pi$"},{"key":"c","text":"$144\\pi$"},{"key":"d","text":"$288\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$What is the surface area of a sphere of radius 6?$j$ and x.source_note = 'engine:PD.M3.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = 4πr² = 4π × 36 = $144\pi$.

Why not the others:
- **A:** 4πr², not 2πr².
- **B:** A sphere's surface is 4 times its great circle.
- **D:** That is the VOLUME.

> Doubling every length → area × 4, volume × 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the volume of a sphere of radius 4?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{256\\pi}{3}$"},{"key":"b","text":"$\\frac{512\\pi}{3}$"},{"key":"c","text":"$256\\pi$"},{"key":"d","text":"$64\\pi$"}]$j$::jsonb, 'engine:PD.M3.9.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 9) and not exists (select 1 from questions x where x.body = $j$What is the volume of a sphere of radius 4?$j$ and x.source_note = 'engine:PD.M3.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = ⁴⁄₃πr³ = ⁴⁄₃π × 64 = $\frac{256\pi}{3}$.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** Don't forget the ⅓.
- **D:** That is the surface area.

> Doubling every length → area × 4, volume × 8.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.1.t001', pg_temp.tid('csca_math', 4, 1), 'template', 1, $j${"kind":"template","id":"PD.M4.1.t001","topic":"M4.1","level":1,"vars":{"n":{"int":[5,10]},"r":{"int":[2,3]}},"variants":[{"stems":["In how many ways can {r} students be chosen from {n} for a team?"],"answer":"nCr(n,r)","format":"int","distractors":[{"expr":"nPr(n,r)","why":"A team has no order: use C, not P."},{"expr":"n^r","why":"The same student can't be picked twice."},{"expr":"n*r","why":"C(n, r) = n!/(r!(n − r)!)."}],"solution":["Order doesn't matter: C({n}, {r}).","= {=nCr(n,r)}."]},{"stems":["In how many ways can {n} students fill {r} DIFFERENT posts (e.g. captain, vice-captain…)?"],"answer":"nPr(n,r)","format":"int","distractors":[{"expr":"nCr(n,r)","why":"Different posts → order matters: use P."},{"expr":"n^r","why":"One student can't hold two posts."},{"expr":"fact(n)","why":"Only {r} posts are filled."}],"solution":["Order matters: P({n}, {r}) = {n} × … ({r} factors).","= {=nPr(n,r)}."]}],"concept":["Choose (no order) → C; arrange (order) → P."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 7 students fill 2 DIFFERENT posts (e.g. captain, vice-captain…)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5040"},{"key":"b","text":"21"},{"key":"c","text":"42"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:PD.M4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.body = $j$In how many ways can 7 students fill 2 DIFFERENT posts (e.g. captain, vice-captain…)?$j$ and x.source_note = 'engine:PD.M4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Order matters: P(7, 2) = 7 × … (2 factors).
= 42.

Why not the others:
- **A:** Only 2 posts are filled.
- **B:** Different posts → order matters: use P.
- **D:** One student can't hold two posts.

> Choose (no order) → C; arrange (order) → P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 3 students be chosen from 5 for a team?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"60"},{"key":"b","text":"15"},{"key":"c","text":"10"},{"key":"d","text":"125"}]$j$::jsonb, 'engine:PD.M4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.body = $j$In how many ways can 3 students be chosen from 5 for a team?$j$ and x.source_note = 'engine:PD.M4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Order doesn't matter: C(5, 3).
= 10.

Why not the others:
- **A:** A team has no order: use C, not P.
- **B:** C(n, r) = n!/(r!(n − r)!).
- **D:** The same student can't be picked twice.

> Choose (no order) → C; arrange (order) → P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 10 students fill 2 DIFFERENT posts (e.g. captain, vice-captain…)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"180"},{"key":"b","text":"90"},{"key":"c","text":"45"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:PD.M4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.body = $j$In how many ways can 10 students fill 2 DIFFERENT posts (e.g. captain, vice-captain…)?$j$ and x.source_note = 'engine:PD.M4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Order matters: P(10, 2) = 10 × … (2 factors).
= 90.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** Different posts → order matters: use P.
- **D:** One student can't hold two posts.

> Choose (no order) → C; arrange (order) → P.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In how many ways can 9 students fill 3 DIFFERENT posts (e.g. captain, vice-captain…)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"504"},{"key":"b","text":"84"},{"key":"c","text":"729"},{"key":"d","text":"1008"}]$j$::jsonb, 'engine:PD.M4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 1) and not exists (select 1 from questions x where x.body = $j$In how many ways can 9 students fill 3 DIFFERENT posts (e.g. captain, vice-captain…)?$j$ and x.source_note = 'engine:PD.M4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Order matters: P(9, 3) = 9 × … (3 factors).
= 504.

Why not the others:
- **B:** Different posts → order matters: use P.
- **C:** One student can't hold two posts.
- **D:** A common slip value — recheck each step.

> Choose (no order) → C; arrange (order) → P.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.2.t001', pg_temp.tid('csca_math', 4, 2), 'template', 1, $j${"kind":"template","id":"PD.M4.2.t001","topic":"M4.2","level":1,"vars":{"r":{"int":[1,6]},"b":{"int":[1,6]}},"variants":[{"stems":["A bag holds {r} red and {b} blue balls. One ball is drawn at random. What is the probability it is red?"],"answer":"r/(r+b)","format":"frac","distractors":[{"expr":"r/b","why":"Divide by the TOTAL number of balls."},{"expr":"b/(r+b)","why":"That is the probability of blue."},{"expr":"1/(r+b)","why":"There are {r} red balls."}],"solution":["P = favourable / total.","= {r}/{=r+b}."]}],"concept":["Classical probability = favourable ÷ total equally likely outcomes."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag holds 5 red and 1 blue balls. One ball is drawn at random. What is the probability it is red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{5}{3}$"},{"key":"d","text":"$\\frac{5}{6}$"}]$j$::jsonb, 'engine:PD.M4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.body = $j$A bag holds 5 red and 1 blue balls. One ball is drawn at random. What is the probability it is red?$j$ and x.source_note = 'engine:PD.M4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = favourable / total.
= 5/6.

Why not the others:
- **A:** Divide by the TOTAL number of balls.
- **B:** That is the probability of blue.
- **C:** A common slip value — recheck each step.

> Classical probability = favourable ÷ total equally likely outcomes.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A bag holds 6 red and 3 blue balls. One ball is drawn at random. What is the probability it is red?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:PD.M4.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.body = $j$A bag holds 6 red and 3 blue balls. One ball is drawn at random. What is the probability it is red?$j$ and x.source_note = 'engine:PD.M4.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = favourable / total.
= 6/9.

Why not the others:
- **A:** That is the probability of blue.
- **C:** Divide by the TOTAL number of balls.
- **D:** There are 6 red balls.

> Classical probability = favourable ÷ total equally likely outcomes.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.2.t002', pg_temp.tid('csca_math', 4, 2), 'template', 2, $j${"kind":"template","id":"PD.M4.2.t002","topic":"M4.2","level":2,"vars":{"s":{"int":[3,11]}},"derived":{"w":"6-abs(s-7)"},"variants":[{"stems":["Two fair dice are thrown. What is the probability that the sum is {s}?"],"answer":"w/36","format":"frac","distractors":[{"expr":"1/11","why":"The 11 possible sums are NOT equally likely."},{"expr":"w/36*2","why":"Count ordered pairs once each out of 36."},{"expr":"1/36","why":"There are {w} ordered pairs that give {s}."}],"solution":["36 equally likely ordered pairs.","Pairs adding to {s}: {w}.","P = {w}/36 = {=w/36|frac}."]}],"constraints":["s != 7"],"concept":["Dice: count ORDERED pairs out of 36."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 10?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{13}{12}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.body = $j$Two fair dice are thrown. What is the probability that the sum is 10?$j$ and x.source_note = 'engine:PD.M4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$36 equally likely ordered pairs.
Pairs adding to 10: 3.
P = 3/36 = $\frac{1}{12}$.

Why not the others:
- **B:** The 11 possible sums are NOT equally likely.
- **C:** A common slip value — recheck each step.
- **D:** Count ordered pairs once each out of 36.

> Dice: count ORDERED pairs out of 36.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Two fair dice are thrown. What is the probability that the sum is 9?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$\\frac{2}{9}$"},{"key":"b","text":"$\\frac{1}{11}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{10}{9}$"}]$j$::jsonb, 'engine:PD.M4.2.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.body = $j$Two fair dice are thrown. What is the probability that the sum is 9?$j$ and x.source_note = 'engine:PD.M4.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$36 equally likely ordered pairs.
Pairs adding to 9: 4.
P = 4/36 = $\frac{1}{9}$.

Why not the others:
- **A:** Count ordered pairs once each out of 36.
- **B:** The 11 possible sums are NOT equally likely.
- **D:** A common slip value — recheck each step.

> Dice: count ORDERED pairs out of 36.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.2.q001', pg_temp.tid('csca_math', 4, 2), 'theory', 3, $j${"kind":"theory","id":"PD.M4.2.q001","topic":"M4.2","level":3,"stems":["Three fair dice are rolled. The probability that at least two show the same number is:"],"options":["4/9","5/9","1/6","2/3"],"answer":0,"why_wrong":{"1":"5/9 = all different (120/216); take the complement.","2":"Not just one pair of positions.","3":"Compute 1 − P(all different)."},"explanation":["1 − (6·5·4)/216 = 1 − 5/9 = 4/9."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Three fair dice are rolled. The probability that at least two show the same number is:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"5/9"},{"key":"b","text":"4/9"},{"key":"c","text":"2/3"},{"key":"d","text":"1/6"}]$j$::jsonb, 'engine:PD.M4.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 2) and not exists (select 1 from questions x where x.body = $j$Three fair dice are rolled. The probability that at least two show the same number is:$j$ and x.source_note = 'engine:PD.M4.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1 − (6·5·4)/216 = 1 − 5/9 = 4/9.

Why not the others:
- **A:** 5/9 = all different (120/216); take the complement.
- **C:** Compute 1 − P(all different).
- **D:** Not just one pair of positions.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.3.t001', pg_temp.tid('csca_math', 4, 3), 'template', 1, $j${"kind":"template","id":"PD.M4.3.t001","topic":"M4.3","level":1,"vars":{"m":{"int":[3,9]},"d":{"int":[1,3]}},"variants":[{"stems":["Find the variance of the data {=m-2*d}, {=m-d}, {m}, {=m+d}, {=m+2*d}."],"answer":"2*d^2","format":"int","distractors":[{"expr":"m","why":"That is the mean."},{"expr":"sqrt(2)*d","why":"That is the standard deviation; the variance is its square."},{"expr":"10*d^2/4","why":"Population variance divides by n = 5."}],"solution":["Mean = {m}.","Squared deviations: {=4*d^2}, {=d^2}, 0, {=d^2}, {=4*d^2} → total {=10*d^2}.","Variance = {=10*d^2}/5 = {=2*d^2}."]}],"concept":["Variance = mean of the squared deviations. Adding c to all data: variance unchanged; × k: variance × k²."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the variance of the data 5, 7, 9, 11, 13.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"9"},{"key":"c","text":"16"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:PD.M4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.body = $j$Find the variance of the data 5, 7, 9, 11, 13.$j$ and x.source_note = 'engine:PD.M4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Mean = 9.
Squared deviations: 16, 4, 0, 4, 16 → total 40.
Variance = 40/5 = 8.

Why not the others:
- **B:** That is the mean.
- **C:** A common slip value — recheck each step.
- **D:** Population variance divides by n = 5.

> Variance = mean of the squared deviations. Adding c to all data: variance unchanged; × k: variance × k².$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Find the variance of the data 1, 2, 3, 4, 5.$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:PD.M4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.body = $j$Find the variance of the data 1, 2, 3, 4, 5.$j$ and x.source_note = 'engine:PD.M4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Mean = 3.
Squared deviations: 4, 1, 0, 1, 4 → total 10.
Variance = 10/5 = 2.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** A common slip value — recheck each step.
- **D:** That is the mean.

> Variance = mean of the squared deviations. Adding c to all data: variance unchanged; × k: variance × k².$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.3.q001', pg_temp.tid('csca_math', 4, 3), 'theory', 2, $j${"kind":"theory","id":"PD.M4.3.q001","topic":"M4.3","level":2,"stems":["Each value in a data set is multiplied by 3 and then 2 is added. The variance:"],"options":["becomes 9 times as large","becomes 3 times as large","increases by 2","is unchanged"],"answer":0,"why_wrong":{"1":"Spread grows by 3, so variance by 3² = 9.","2":"Adding a constant does not change the spread.","3":"Multiplying DOES change it."},"explanation":["Var(aX + b) = a²·Var(X)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Each value in a data set is multiplied by 3 and then 2 is added. The variance:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"increases by 2"},{"key":"b","text":"is unchanged"},{"key":"c","text":"becomes 3 times as large"},{"key":"d","text":"becomes 9 times as large"}]$j$::jsonb, 'engine:PD.M4.3.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 3) and not exists (select 1 from questions x where x.body = $j$Each value in a data set is multiplied by 3 and then 2 is added. The variance:$j$ and x.source_note = 'engine:PD.M4.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Var(aX + b) = a²·Var(X).

Why not the others:
- **A:** Adding a constant does not change the spread.
- **B:** Multiplying DOES change it.
- **C:** Spread grows by 3, so variance by 3² = 9.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.4.q001', pg_temp.tid('csca_math', 4, 4), 'theory', 1, $j${"kind":"theory","id":"PD.M4.4.q001","topic":"M4.4","level":1,"stems":["X ~ N(μ, σ²). Then P(X < μ) ="],"options":["0.5","1","0.68","0"],"answer":0,"why_wrong":{"1":"Only half the curve is left of μ.","2":"0.68 is P(μ − σ < X < μ + σ).","3":"Half the values are below the mean."},"explanation":["The normal curve is symmetric about μ."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X ~ N(μ, σ²). Then P(X < μ) =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.68"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:PD.M4.4.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.body = $j$X ~ N(μ, σ²). Then P(X < μ) =$j$ and x.source_note = 'engine:PD.M4.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$The normal curve is symmetric about μ.

Why not the others:
- **A:** 0.68 is P(μ − σ < X < μ + σ).
- **B:** Half the values are below the mean.
- **C:** Only half the curve is left of μ.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M4.4.t001', pg_temp.tid('csca_math', 4, 4), 'template', 2, $j${"kind":"template","id":"PD.M4.4.t001","topic":"M4.4","level":2,"vars":{"mu":{"int":[1,10]},"k":{"int":[1,4]},"p":{"set":[0.1,0.15,0.2,0.3]}},"variants":[{"stems":["X ~ N({mu}, σ²) and P(X > {=mu+k}) = {p}. Find P(X < {=mu-k})."],"answer":"p","format":"dec2","distractors":[{"expr":"1-p","why":"By symmetry the two tails are EQUAL."},{"expr":"0.5-p","why":"That is P({=mu-k} < X < {mu})."},{"expr":"1-2*p","why":"That is the middle part."}],"solution":["{=mu+k} and {=mu-k} are equally far from μ = {mu}.","The tails are equal: P(X < {=mu-k}) = {p}."]},{"stems":["X ~ N({mu}, σ²) and P(X > {=mu+k}) = {p}. Find P({=mu-k} < X < {=mu+k})."],"answer":"1-2*p","format":"dec2","distractors":[{"expr":"1-p","why":"Remove BOTH tails."},{"expr":"p","why":"That is one tail."},{"expr":"0.5-p","why":"That is only one half of the middle."}],"solution":["Each tail = {p}.","Middle = 1 − 2 × {p} = {=1-2*p}."]}],"concept":["Symmetry: P(X > μ + a) = P(X < μ − a)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X ~ N(6, σ²) and P(X > 8) = 0.15. Find P(X < 4).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.35"},{"key":"b","text":"0.15"},{"key":"c","text":"0.7"},{"key":"d","text":"0.85"}]$j$::jsonb, 'engine:PD.M4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.body = $j$X ~ N(6, σ²) and P(X > 8) = 0.15. Find P(X < 4).$j$ and x.source_note = 'engine:PD.M4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$8 and 4 are equally far from μ = 6.
The tails are equal: P(X < 4) = 0.15.

Why not the others:
- **A:** That is P(4 < X < 6).
- **C:** That is the middle part.
- **D:** By symmetry the two tails are EQUAL.

> Symmetry: P(X > μ + a) = P(X < μ − a).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X ~ N(8, σ²) and P(X > 12) = 0.1. Find P(4 < X < 12).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.9"},{"key":"b","text":"0.8"},{"key":"c","text":"0.1"},{"key":"d","text":"0.4"}]$j$::jsonb, 'engine:PD.M4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.body = $j$X ~ N(8, σ²) and P(X > 12) = 0.1. Find P(4 < X < 12).$j$ and x.source_note = 'engine:PD.M4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Each tail = 0.1.
Middle = 1 − 2 × 0.1 = 0.8.

Why not the others:
- **A:** Remove BOTH tails.
- **C:** That is one tail.
- **D:** That is only one half of the middle.

> Symmetry: P(X > μ + a) = P(X < μ − a).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X ~ N(1, σ²) and P(X > 5) = 0.2. Find P(−3 < X < 5).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.2"},{"key":"b","text":"0.8"},{"key":"c","text":"0.6"},{"key":"d","text":"0.3"}]$j$::jsonb, 'engine:PD.M4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.body = $j$X ~ N(1, σ²) and P(X > 5) = 0.2. Find P(−3 < X < 5).$j$ and x.source_note = 'engine:PD.M4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each tail = 0.2.
Middle = 1 − 2 × 0.2 = 0.6.

Why not the others:
- **A:** That is one tail.
- **B:** Remove BOTH tails.
- **D:** That is only one half of the middle.

> Symmetry: P(X > μ + a) = P(X < μ − a).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X ~ N(5, σ²) and P(X > 9) = 0.2. Find P(1 < X < 9).$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.3"},{"key":"b","text":"0.2"},{"key":"c","text":"0.6"},{"key":"d","text":"0.8"}]$j$::jsonb, 'engine:PD.M4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 4, 4) and not exists (select 1 from questions x where x.body = $j$X ~ N(5, σ²) and P(X > 9) = 0.2. Find P(1 < X < 9).$j$ and x.source_note = 'engine:PD.M4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Each tail = 0.2.
Middle = 1 − 2 × 0.2 = 0.6.

Why not the others:
- **A:** That is only one half of the middle.
- **B:** That is one tail.
- **D:** Remove BOTH tails.

> Symmetry: P(X > μ + a) = P(X < μ − a).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, data) values ('PD.M3.7.q002', pg_temp.tid('csca_math', 3, 7), 'theory', 1, $j${"kind":"theory","id":"PD.M3.7.q002","topic":"M3.7","level":1,"stems":["$i^{2026}$ ="],"options":["−1","1","i","−i"],"answer":0,"why_wrong":{"1":"2026 = 4 × 506 + 2, so it equals i² = −1.","2":"Remainder 2, not 1.","3":"Remainder 2, not 3."},"explanation":["Powers of i repeat every 4: divide the power by 4 and use the remainder."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$i^{2026}$ =$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"−i"},{"key":"c","text":"−1"},{"key":"d","text":"i"}]$j$::jsonb, 'engine:PD.M3.7.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_math', 3, 7) and not exists (select 1 from questions x where x.body = $j$$i^{2026}$ =$j$ and x.source_note = 'engine:PD.M3.7.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Powers of i repeat every 4: divide the power by 4 and use the remainder.

Why not the others:
- **A:** 2026 = 4 × 506 + 2, so it equals i² = −1.
- **B:** Remainder 2, not 3.
- **D:** Remainder 2, not 1.$j$ from q;
