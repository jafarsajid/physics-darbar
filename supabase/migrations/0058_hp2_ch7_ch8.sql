-- HSC Physics 2nd paper ch7 (physical optics) + ch8 (beginning of modern physics): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.2.t001', pg_temp.tid('phy2', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.2.t001","topic":2,"level":2,"vars":{"lam":{"set":[500,600,589]},"D":{"set":[1,1.5,2]},"d":{"set":[0.5,1,2]}},"variants":[{"stems":["ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য {lam} nm, চিড়দ্বয়ের দূরত্ব {d} mm এবং পর্দার দূরত্ব {D} m। ডোরার প্রস্থ কত mm?"],"answer":"lam*1e-9*D/(d*1e-3)*1e3","format":"r2","positive":true,"distractors":[{"expr":"lam*1e-9*d*1e-3/D*1e3","why":"β = λD/d।"},{"expr":"lam*1e-9*D/(d*1e-3)","why":"m → mm।"},{"expr":"2*lam*1e-9*D/(d*1e-3)*1e3","why":"একটি ডোরার প্রস্থ λD/d।"}],"solution":["β = λD/d = {lam}×10⁻⁹ × {D}/({d}×10⁻³) m।","≈ {=lam*1e-9*D/(d*1e-3)*1e3|r2} mm।"],"unit":"mm"}],"concept":["ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.88 mm"},{"key":"b","text":"0.44 mm"},{"key":"c","text":"0.89 mm"},{"key":"d","text":"1.77 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 1.5/(1×10⁻³) m।
≈ 0.88 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** একটি ডোরার প্রস্থ λD/d।

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 2 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 mm"},{"key":"b","text":"0.6 mm"},{"key":"c","text":"1.2 mm"},{"key":"d","text":"0.61 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 2 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d = 600×10⁻⁹ × 2/(2×10⁻³) m।
≈ 0.6 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একটি ডোরার প্রস্থ λD/d।
- **ঘ:** A common slip value — recheck each step.

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 mm"},{"key":"b","text":"4 mm"},{"key":"c","text":"1 mm"},{"key":"d","text":"2.01 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 2/(0.5×10⁻³) m।
≈ 2 mm।

অন্যগুলো কেন নয়:
- **খ:** একটি ডোরার প্রস্থ λD/d।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.41 mm"},{"key":"b","text":"2.4 mm"},{"key":"c","text":"4.8 mm"},{"key":"d","text":"1.2 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d = 600×10⁻⁹ × 2/(0.5×10⁻³) m।
≈ 2.4 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একটি ডোরার প্রস্থ λD/d।
- **ঘ:** A common slip value — recheck each step.

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.19 mm"},{"key":"b","text":"2.36 mm"},{"key":"c","text":"0.59 mm"},{"key":"d","text":"1.18 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 2/(1×10⁻³) m।
≈ 1.18 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** একটি ডোরার প্রস্থ λD/d।
- **গ:** A common slip value — recheck each step.

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 mm"},{"key":"b","text":"0.75 mm"},{"key":"c","text":"3 mm"},{"key":"d","text":"1.51 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 1.5/(0.5×10⁻³) m।
≈ 1.5 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** একটি ডোরার প্রস্থ λD/d।
- **ঘ:** A common slip value — recheck each step.

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 1 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 mm"},{"key":"b","text":"1.01 mm"},{"key":"c","text":"2 mm"},{"key":"d","text":"1 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 1 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 1/(0.5×10⁻³) m।
≈ 1 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** একটি ডোরার প্রস্থ λD/d।

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.45 mm"},{"key":"b","text":"0.9 mm"},{"key":"c","text":"0.91 mm"},{"key":"d","text":"1.8 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1.5 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d = 600×10⁻⁹ × 1.5/(1×10⁻³) m।
≈ 0.9 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** একটি ডোরার প্রস্থ λD/d।

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.37 mm"},{"key":"b","text":"1.18 mm"},{"key":"c","text":"2.36 mm"},{"key":"d","text":"4.71 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 0.5 mm এবং পর্দার দূরত্ব 2 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 2/(0.5×10⁻³) m।
≈ 2.36 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** একটি ডোরার প্রস্থ λD/d।

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1 m। ডোরার প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.6 mm"},{"key":"b","text":"0.29 mm"},{"key":"c","text":"1.18 mm"},{"key":"d","text":"0.59 mm"}]$j$::jsonb, 'engine:HP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড়দ্বয়ের দূরত্ব 1 mm এবং পর্দার দূরত্ব 1 m। ডোরার প্রস্থ কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 1/(1×10⁻³) m।
≈ 0.59 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** একটি ডোরার প্রস্থ λD/d।

> ডোরার প্রস্থ λ ও D এর সমানুপাতিক, d এর ব্যস্তানুপাতিক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.2.t002', pg_temp.tid('phy2', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.2.t002","topic":2,"level":2,"vars":{"k":{"set":[2,3]}},"variants":[{"stems":["ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব {k} গুণ করলে ডোরার প্রস্থ কত গুণ হবে?"],"answer":"1/k","format":"frac","positive":true,"distractors":[{"expr":"k","why":"β ∝ 1/d।"},{"expr":"1/(k*k)","why":"বর্গ নয়।"},{"expr":"k*k","why":"β ∝ 1/d।"}],"solution":["β = λD/d ∝ 1/d।","→ 1/{k} গুণ।"]}],"concept":["চিড় কাছাকাছি হলে ডোরা চওড়া হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** β ∝ 1/d।
- **খ:** বর্গ নয়।
- **গ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** β ∝ 1/d।
- **গ:** বর্গ নয়।
- **ঘ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়।
- **গ:** β ∝ 1/d।
- **ঘ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গ নয়।
- **খ:** β ∝ 1/d।
- **গ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** β ∝ 1/d।
- **খ:** বর্গ নয়।
- **গ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** β ∝ 1/d।
- **গ:** বর্গ নয়।
- **ঘ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 3 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** β ∝ 1/d।
- **খ:** β ∝ 1/d।
- **ঘ:** বর্গ নয়।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** β ∝ 1/d।
- **গ:** β ∝ 1/d।
- **ঘ:** বর্গ নয়।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নয়।
- **গ:** β ∝ 1/d।
- **ঘ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় চিড়দ্বয়ের দূরত্ব 2 গুণ করলে ডোরার প্রস্থ কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d ∝ 1/d।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** বর্গ নয়।
- **গ:** β ∝ 1/d।
- **ঘ:** β ∝ 1/d।

> চিড় কাছাকাছি হলে ডোরা চওড়া হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.2.t003', pg_temp.tid('phy2', 7, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.2.t003","topic":2,"level":2,"vars":{"n":{"set":[3,4,5]},"b":{"set":[0.2,0.4,0.5]}},"variants":[{"stems":["ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ {b} mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে {n}তম উজ্জ্বল ডোরার দূরত্ব কত mm?"],"answer":"n*b","format":"r2","positive":true,"distractors":[{"expr":"(n-0.5)*b","why":"এটা অন্ধকার ডোরা।"},{"expr":"(n+1)*b","why":"কেন্দ্রীয় ডোরা শূন্যতম।"},{"expr":"n*b/2","why":"xₙ = nβ।"}],"solution":["xₙ = nβ = {n} × {b}।","= {=n*b|r2} mm।"],"unit":"mm"}],"concept":["n-তম অন্ধকার ডোরা: (n − ½)β।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 mm"},{"key":"b","text":"1 mm"},{"key":"c","text":"0.7 mm"},{"key":"d","text":"0.4 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = nβ = 4 × 0.2।
= 0.8 mm।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্রীয় ডোরা শূন্যতম।
- **গ:** এটা অন্ধকার ডোরা।
- **ঘ:** xₙ = nβ।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 mm"},{"key":"b","text":"3 mm"},{"key":"c","text":"1.25 mm"},{"key":"d","text":"2.25 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = nβ = 5 × 0.5।
= 2.5 mm।

অন্যগুলো কেন নয়:
- **খ:** কেন্দ্রীয় ডোরা শূন্যতম।
- **গ:** xₙ = nβ।
- **ঘ:** এটা অন্ধকার ডোরা।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 mm"},{"key":"b","text":"1.75 mm"},{"key":"c","text":"2 mm"},{"key":"d","text":"1 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = nβ = 4 × 0.5।
= 2 mm।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রীয় ডোরা শূন্যতম।
- **খ:** এটা অন্ধকার ডোরা।
- **ঘ:** xₙ = nβ।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.4 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mm"},{"key":"b","text":"0.6 mm"},{"key":"c","text":"1.2 mm"},{"key":"d","text":"1.6 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.4 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = nβ = 3 × 0.4।
= 1.2 mm।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্ধকার ডোরা।
- **খ:** xₙ = nβ।
- **ঘ:** কেন্দ্রীয় ডোরা শূন্যতম।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 mm"},{"key":"b","text":"0.5 mm"},{"key":"c","text":"0.8 mm"},{"key":"d","text":"0.6 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$xₙ = nβ = 3 × 0.2।
= 0.6 mm।

অন্যগুলো কেন নয়:
- **ক:** xₙ = nβ।
- **খ:** এটা অন্ধকার ডোরা।
- **গ:** কেন্দ্রীয় ডোরা শূন্যতম।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.4 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 mm"},{"key":"b","text":"2 mm"},{"key":"c","text":"1 mm"},{"key":"d","text":"1.8 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.4 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$xₙ = nβ = 5 × 0.4।
= 2 mm।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রীয় ডোরা শূন্যতম।
- **গ:** xₙ = nβ।
- **ঘ:** এটা অন্ধকার ডোরা।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 mm"},{"key":"b","text":"1.25 mm"},{"key":"c","text":"2.25 mm"},{"key":"d","text":"2.5 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$xₙ = nβ = 5 × 0.5।
= 2.5 mm।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রীয় ডোরা শূন্যতম।
- **খ:** xₙ = nβ।
- **গ:** এটা অন্ধকার ডোরা।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 mm"},{"key":"b","text":"0.6 mm"},{"key":"c","text":"0.3 mm"},{"key":"d","text":"0.5 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$xₙ = nβ = 3 × 0.2।
= 0.6 mm।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রীয় ডোরা শূন্যতম।
- **গ:** xₙ = nβ।
- **ঘ:** এটা অন্ধকার ডোরা।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 mm"},{"key":"b","text":"0.5 mm"},{"key":"c","text":"0.6 mm"},{"key":"d","text":"0.3 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = nβ = 3 × 0.2।
= 0.6 mm।

অন্যগুলো কেন নয়:
- **ক:** কেন্দ্রীয় ডোরা শূন্যতম।
- **খ:** এটা অন্ধকার ডোরা।
- **ঘ:** xₙ = nβ।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.7 mm"},{"key":"b","text":"1 mm"},{"key":"c","text":"0.4 mm"},{"key":"d","text":"0.8 mm"}]$j$::jsonb, 'engine:HP2.7.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় ডোরার প্রস্থ 0.2 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 4তম উজ্জ্বল ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:HP2.7.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$xₙ = nβ = 4 × 0.2।
= 0.8 mm।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্ধকার ডোরা।
- **খ:** কেন্দ্রীয় ডোরা শূন্যতম।
- **গ:** xₙ = nβ।

> n-তম অন্ধকার ডোরা: (n − ½)β।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.3.t001', pg_temp.tid('phy2', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.3.t001","topic":3,"level":2,"vars":{"N":{"set":[5000,6000,4000]},"n":{"set":[1,2]}},"variants":[{"stems":["একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ {N}টি রেখা। {n}ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?"],"answer":"0.5/(N*100)/n*1e9","format":"r0","positive":true,"distractors":[{"expr":"1/(N*100)/n*1e9","why":"sin30° = 0.5 গুণ।"},{"expr":"0.5/N/n*1e9","why":"cm → m।"},{"expr":"0.5/(N*100)*n*1e9","why":"λ = d sinθ/n।"}],"solution":["d = 1/{N} cm = 1/({N}×100) m; d sinθ = nλ।","λ = d × 0.5/{n} ≈ {=0.5/(N*100)/n*1e9|r0} nm।"],"unit":"nm"}],"concept":["গ্রেটিং সমীকরণ: d sinθ = nλ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 6000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1667 nm"},{"key":"b","text":"83333 nm"},{"key":"c","text":"833 nm"},{"key":"d","text":"417 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 6000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/6000 cm = 1/(6000×100) m; d sinθ = nλ।
λ = d × 0.5/1 ≈ 833 nm।

অন্যগুলো কেন নয়:
- **ক:** sin30° = 0.5 গুণ।
- **খ:** cm → m।
- **ঘ:** A common slip value — recheck each step.

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 nm"},{"key":"b","text":"1000 nm"},{"key":"c","text":"100000 nm"},{"key":"d","text":"500 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1/5000 cm = 1/(5000×100) m; d sinθ = nλ।
λ = d × 0.5/1 ≈ 1000 nm।

অন্যগুলো কেন নয়:
- **ক:** sin30° = 0.5 গুণ।
- **গ:** cm → m।
- **ঘ:** A common slip value — recheck each step.

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1250 nm"},{"key":"b","text":"625 nm"},{"key":"c","text":"62500 nm"},{"key":"d","text":"2500 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1/4000 cm = 1/(4000×100) m; d sinθ = nλ।
λ = d × 0.5/2 ≈ 625 nm।

অন্যগুলো কেন নয়:
- **ক:** sin30° = 0.5 গুণ।
- **গ:** cm → m।
- **ঘ:** λ = d sinθ/n।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 nm"},{"key":"b","text":"100000 nm"},{"key":"c","text":"1000 nm"},{"key":"d","text":"2000 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/5000 cm = 1/(5000×100) m; d sinθ = nλ।
λ = d × 0.5/1 ≈ 1000 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm → m।
- **ঘ:** sin30° = 0.5 গুণ।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 nm"},{"key":"b","text":"100000 nm"},{"key":"c","text":"2000 nm"},{"key":"d","text":"1000 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = 1/5000 cm = 1/(5000×100) m; d sinθ = nλ।
λ = d × 0.5/1 ≈ 1000 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm → m।
- **গ:** sin30° = 0.5 গুণ।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50000 nm"},{"key":"b","text":"500 nm"},{"key":"c","text":"1000 nm"},{"key":"d","text":"2000 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1/5000 cm = 1/(5000×100) m; d sinθ = nλ।
λ = d × 0.5/2 ≈ 500 nm।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** sin30° = 0.5 গুণ।
- **ঘ:** λ = d sinθ/n।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 nm"},{"key":"b","text":"500 nm"},{"key":"c","text":"100000 nm"},{"key":"d","text":"2000 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা। 1ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = 1/5000 cm = 1/(5000×100) m; d sinθ = nλ।
λ = d × 0.5/1 ≈ 1000 nm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** cm → m।
- **ঘ:** sin30° = 0.5 গুণ।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1250 nm"},{"key":"b","text":"62500 nm"},{"key":"c","text":"2500 nm"},{"key":"d","text":"625 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = 1/4000 cm = 1/(4000×100) m; d sinθ = nλ।
λ = d × 0.5/2 ≈ 625 nm।

অন্যগুলো কেন নয়:
- **ক:** sin30° = 0.5 গুণ।
- **খ:** cm → m।
- **গ:** λ = d sinθ/n।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 6000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"833 nm"},{"key":"b","text":"417 nm"},{"key":"c","text":"41667 nm"},{"key":"d","text":"1667 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 6000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1/6000 cm = 1/(6000×100) m; d sinθ = nλ।
λ = d × 0.5/2 ≈ 417 nm।

অন্যগুলো কেন নয়:
- **ক:** sin30° = 0.5 গুণ।
- **গ:** cm → m।
- **ঘ:** λ = d sinθ/n।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"625 nm"},{"key":"b","text":"62500 nm"},{"key":"c","text":"1250 nm"},{"key":"d","text":"2500 nm"}]$j$::jsonb, 'engine:HP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 4000টি রেখা। 2ম ক্রমের বর্ণালী 30° কোণে পাওয়া গেলে আলোর তরঙ্গদৈর্ঘ্য কত nm?$j$ and x.source_note = 'engine:HP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = 1/4000 cm = 1/(4000×100) m; d sinθ = nλ।
λ = d × 0.5/2 ≈ 625 nm।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** sin30° = 0.5 গুণ।
- **ঘ:** λ = d sinθ/n।

> গ্রেটিং সমীকরণ: d sinθ = nλ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.3.t002', pg_temp.tid('phy2', 7, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.3.t002","topic":3,"level":2,"vars":{"N":{"set":[5000,4000,2500]},"lam":{"set":[500,600,400]}},"variants":[{"stems":["প্রতি cm এ {N}টি রেখাবিশিষ্ট গ্রেটিংয়ে {lam} nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?"],"answer":"floor(1/(N*100)/(lam*1e-9))","format":"int","positive":true,"distractors":[{"expr":"floor(1/(N*100)/(lam*1e-9))+1","why":"sinθ ≤ 1 → n ≤ d/λ।"},{"expr":"1/(N*100)/(lam*1e-9)*2","why":"n ≤ d/λ।"},{"expr":"floor(1/(N*100)/(lam*1e-9))-1","why":"পূর্ণসংখ্যা অংশ নিতে হবে।"}],"solution":["n_max ≤ d/λ = (1/{N} cm)/{lam} nm।","= {=1/(N*100)/(lam*1e-9)|r2} → সর্বোচ্চ {=floor(1/(N*100)/(lam*1e-9))}।"]}],"concept":["sinθ এর সর্বোচ্চ মান 1।"],"constraints":["1/(N*100)/(lam*1e-9) - floor(1/(N*100)/(lam*1e-9)) > 0.01"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 400 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 400 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n_max ≤ d/λ = (1/4000 cm)/400 nm।
= 6.25 → সর্বোচ্চ 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** sinθ ≤ 1 → n ≤ d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 400 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"12"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 400 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n_max ≤ d/λ = (1/4000 cm)/400 nm।
= 6.25 → সর্বোচ্চ 6।

অন্যগুলো কেন নয়:
- **ক:** sinθ ≤ 1 → n ≤ d/λ।
- **খ:** A common slip value — recheck each step.
- **গ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n_max ≤ d/λ = (1/5000 cm)/600 nm।
= 3.33 → সর্বোচ্চ 3।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণসংখ্যা অংশ নিতে হবে।
- **গ:** sinθ ≤ 1 → n ≤ d/λ।
- **ঘ:** A common slip value — recheck each step.

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"7"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n_max ≤ d/λ = (1/2500 cm)/600 nm।
= 6.67 → সর্বোচ্চ 6।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণসংখ্যা অংশ নিতে হবে।
- **খ:** sinθ ≤ 1 → n ≤ d/λ।
- **গ:** A common slip value — recheck each step.

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"3"},{"key":"c","text":"8"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 4000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n_max ≤ d/λ = (1/4000 cm)/600 nm।
= 4.17 → সর্বোচ্চ 4।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণসংখ্যা অংশ নিতে হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** sinθ ≤ 1 → n ≤ d/λ।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n_max ≤ d/λ = (1/5000 cm)/600 nm।
= 3.33 → সর্বোচ্চ 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** sinθ ≤ 1 → n ≤ d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n_max ≤ d/λ = (1/2500 cm)/600 nm।
= 6.67 → সর্বোচ্চ 6।

অন্যগুলো কেন নয়:
- **ক:** sinθ ≤ 1 → n ≤ d/λ।
- **গ:** পূর্ণসংখ্যা অংশ নিতে হবে।
- **ঘ:** A common slip value — recheck each step.

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n_max ≤ d/λ = (1/5000 cm)/600 nm।
= 3.33 → সর্বোচ্চ 3।

অন্যগুলো কেন নয়:
- **ক:** sinθ ≤ 1 → n ≤ d/λ।
- **খ:** A common slip value — recheck each step.
- **গ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"7"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 2500টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n_max ≤ d/λ = (1/2500 cm)/600 nm।
= 6.67 → সর্বোচ্চ 6।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** sinθ ≤ 1 → n ≤ d/λ।
- **গ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি cm এ 5000টি রেখাবিশিষ্ট গ্রেটিংয়ে 600 nm আলো ফেললে সর্বোচ্চ কত ক্রমের বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:HP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n_max ≤ d/λ = (1/5000 cm)/600 nm।
= 3.33 → সর্বোচ্চ 3।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** sinθ ≤ 1 → n ≤ d/λ।
- **গ:** পূর্ণসংখ্যা অংশ নিতে হবে।

> sinθ এর সর্বোচ্চ মান 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.4.t001', pg_temp.tid('phy2', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.4.t001","topic":4,"level":2,"vars":{"I":{"set":[40,60,80,100]}},"variants":[{"stems":["একটি সমবর্তক দিয়ে অসমবর্তিত {I} W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?"],"answer":"I/2","format":"r1","positive":true,"distractors":[{"expr":"I","why":"অসমবর্তিত আলোর অর্ধেক যায়।"},{"expr":"I/4","why":"একটি সমবর্তক।"},{"expr":"I*0.75","why":"অর্ধেক।"}],"solution":["অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।","= {=I/2|r1} W/m²।"],"unit":"W/m²"}],"concept":["পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 60 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 W/m²"},{"key":"b","text":"15 W/m²"},{"key":"c","text":"60 W/m²"},{"key":"d","text":"30 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 60 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 30 W/m²।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **খ:** একটি সমবর্তক।
- **গ:** অসমবর্তিত আলোর অর্ধেক যায়।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"80 W/m²"},{"key":"d","text":"20 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 40 W/m²।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **গ:** অসমবর্তিত আলোর অর্ধেক যায়।
- **ঘ:** একটি সমবর্তক।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 100 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 W/m²"},{"key":"b","text":"75 W/m²"},{"key":"c","text":"25 W/m²"},{"key":"d","text":"100 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 100 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 50 W/m²।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক।
- **গ:** একটি সমবর্তক।
- **ঘ:** অসমবর্তিত আলোর অর্ধেক যায়।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"60 W/m²"},{"key":"d","text":"80 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 40 W/m²।

অন্যগুলো কেন নয়:
- **ক:** একটি সমবর্তক।
- **গ:** অর্ধেক।
- **ঘ:** অসমবর্তিত আলোর অর্ধেক যায়।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 60 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 W/m²"},{"key":"b","text":"60 W/m²"},{"key":"c","text":"30 W/m²"},{"key":"d","text":"15 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 60 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 30 W/m²।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **খ:** অসমবর্তিত আলোর অর্ধেক যায়।
- **ঘ:** একটি সমবর্তক।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 W/m²"},{"key":"b","text":"10 W/m²"},{"key":"c","text":"30 W/m²"},{"key":"d","text":"40 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 20 W/m²।

অন্যগুলো কেন নয়:
- **খ:** একটি সমবর্তক।
- **গ:** অর্ধেক।
- **ঘ:** অসমবর্তিত আলোর অর্ধেক যায়।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"10 W/m²"},{"key":"d","text":"20 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 20 W/m²।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক।
- **খ:** অসমবর্তিত আলোর অর্ধেক যায়।
- **গ:** একটি সমবর্তক।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 100 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 W/m²"},{"key":"b","text":"100 W/m²"},{"key":"c","text":"50 W/m²"},{"key":"d","text":"75 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 100 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 50 W/m²।

অন্যগুলো কেন নয়:
- **ক:** একটি সমবর্তক।
- **খ:** অসমবর্তিত আলোর অর্ধেক যায়।
- **ঘ:** অর্ধেক।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 W/m²"},{"key":"b","text":"30 W/m²"},{"key":"c","text":"10 W/m²"},{"key":"d","text":"40 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 40 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 20 W/m²।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক।
- **গ:** একটি সমবর্তক।
- **ঘ:** অসমবর্তিত আলোর অর্ধেক যায়।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"60 W/m²"},{"key":"d","text":"20 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$একটি সমবর্তক দিয়ে অসমবর্তিত 80 W/m² তীব্রতার আলো পাঠানো হলো। নির্গত আলোর তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অসমবর্তিত আলো সমবর্তকে অর্ধেক কমে।
= 40 W/m²।

অন্যগুলো কেন নয়:
- **ক:** অসমবর্তিত আলোর অর্ধেক যায়।
- **গ:** অর্ধেক।
- **ঘ:** একটি সমবর্তক।

> পরের বিশ্লেষকে মালুসের সূত্র: I = I₀ cos²θ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.4.t002', pg_temp.tid('phy2', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.4.t002","topic":4,"level":2,"vars":{"I":{"set":[20,40,80]},"th":{"set":[30,45,60]}},"variants":[{"stems":["সমবর্তিত {I} W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে {th}° কোণে আছে। নির্গত তীব্রতা কত W/m²?"],"answer":"I*cos(th)*cos(th)","format":"r1","positive":true,"distractors":[{"expr":"I*cos(th)","why":"মালুস: cos² θ।"},{"expr":"I*sin(th)*sin(th)","why":"cos², sin² নয়।"},{"expr":"I/2","why":"এটা অসমবর্তিত আলোর জন্য।"}],"solution":["I = I₀ cos²θ = {I} × cos²{th}°।","= {=I*cos(th)*cos(th)|r1} W/m²।"],"unit":"W/m²"}],"concept":["মালুসের সূত্র।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 80 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 W/m²"},{"key":"b","text":"56.6 W/m²"},{"key":"c","text":"80 W/m²"},{"key":"d","text":"20 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 80 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = I₀ cos²θ = 80 × cos²45°।
= 40 W/m²।

অন্যগুলো কেন নয়:
- **খ:** মালুস: cos² θ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"34.6 W/m²"},{"key":"b","text":"20 W/m²"},{"key":"c","text":"10 W/m²"},{"key":"d","text":"30 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = I₀ cos²θ = 40 × cos²30°।
= 30 W/m²।

অন্যগুলো কেন নয়:
- **ক:** মালুস: cos² θ।
- **খ:** এটা অসমবর্তিত আলোর জন্য।
- **গ:** cos², sin² নয়।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 W/m²"},{"key":"b","text":"10 W/m²"},{"key":"c","text":"20 W/m²"},{"key":"d","text":"30 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = I₀ cos²θ = 40 × cos²60°।
= 10 W/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** মালুস: cos² θ।
- **ঘ:** cos², sin² নয়।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 W/m²"},{"key":"b","text":"20 W/m²"},{"key":"c","text":"10 W/m²"},{"key":"d","text":"30 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = I₀ cos²θ = 40 × cos²60°।
= 10 W/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** মালুস: cos² θ।
- **ঘ:** cos², sin² নয়।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 W/m²"},{"key":"b","text":"5 W/m²"},{"key":"c","text":"10 W/m²"},{"key":"d","text":"2.5 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = I₀ cos²θ = 20 × cos²60°।
= 5 W/m²।

অন্যগুলো কেন নয়:
- **ক:** cos², sin² নয়।
- **গ:** মালুস: cos² θ।
- **ঘ:** A common slip value — recheck each step.

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.1 W/m²"},{"key":"b","text":"10 W/m²"},{"key":"c","text":"5 W/m²"},{"key":"d","text":"20 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I = I₀ cos²θ = 20 × cos²45°।
= 10 W/m²।

অন্যগুলো কেন নয়:
- **ক:** মালুস: cos² θ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 W/m²"},{"key":"b","text":"10 W/m²"},{"key":"c","text":"5 W/m²"},{"key":"d","text":"17.3 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 20 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = I₀ cos²θ = 20 × cos²30°।
= 15 W/m²।

অন্যগুলো কেন নয়:
- **খ:** এটা অসমবর্তিত আলোর জন্য।
- **গ:** cos², sin² নয়।
- **ঘ:** মালুস: cos² θ।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"20 W/m²"},{"key":"d","text":"28.3 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 45° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I = I₀ cos²θ = 40 × cos²45°।
= 20 W/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** মালুস: cos² θ।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 80 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 W/m²"},{"key":"b","text":"40 W/m²"},{"key":"c","text":"20 W/m²"},{"key":"d","text":"69.3 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 80 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 30° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I = I₀ cos²θ = 80 × cos²30°।
= 60 W/m²।

অন্যগুলো কেন নয়:
- **খ:** এটা অসমবর্তিত আলোর জন্য।
- **গ:** cos², sin² নয়।
- **ঘ:** মালুস: cos² θ।

> মালুসের সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 W/m²"},{"key":"b","text":"5 W/m²"},{"key":"c","text":"20 W/m²"},{"key":"d","text":"10 W/m²"}]$j$::jsonb, 'engine:HP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$সমবর্তিত 40 W/m² তীব্রতার আলো একটি বিশ্লেষকের উপর পড়ে, যার অক্ষ সমবর্তন তলের সাথে 60° কোণে আছে। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:HP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I = I₀ cos²θ = 40 × cos²60°।
= 10 W/m²।

অন্যগুলো কেন নয়:
- **ক:** cos², sin² নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** মালুস: cos² θ।

> মালুসের সূত্র।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.4.t003', pg_temp.tid('phy2', 7, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.7.4.t003","topic":4,"level":2,"vars":{"n":{"set":[1.5,1.33,1.73]}},"variants":[{"stems":["প্রতিসরাঙ্ক {n} এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)"],"answer":"atan(n)","format":"r1","positive":true,"distractors":[{"expr":"asin(1/n)","why":"এটা সংকট কোণ।"},{"expr":"acos(1/n)","why":"tan θp = n।"},{"expr":"atan(1/n)","why":"tan θp = n।"}],"solution":["tan θp = n = {n}।","θp ≈ {=atan(n)|r1}°।"],"unit":"°"}],"concept":["ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.7 °"},{"key":"b","text":"48.2 °"},{"key":"c","text":"41.8 °"},{"key":"d","text":"56.3 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θp = n = 1.5।
θp ≈ 56.3°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **খ:** tan θp = n।
- **গ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"41.2 °"},{"key":"b","text":"53.1 °"},{"key":"c","text":"48.8 °"},{"key":"d","text":"36.9 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan θp = n = 1.33।
θp ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tan θp = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.73 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"54.7 °"},{"key":"b","text":"35.3 °"},{"key":"c","text":"60 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.73 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan θp = n = 1.73।
θp ≈ 60°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **খ:** এটা সংকট কোণ।
- **ঘ:** tan θp = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36.9 °"},{"key":"b","text":"48.8 °"},{"key":"c","text":"53.1 °"},{"key":"d","text":"41.2 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tan θp = n = 1.33।
θp ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **খ:** এটা সংকট কোণ।
- **ঘ:** tan θp = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56.3 °"},{"key":"b","text":"41.8 °"},{"key":"c","text":"33.7 °"},{"key":"d","text":"48.2 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan θp = n = 1.5।
θp ≈ 56.3°।

অন্যগুলো কেন নয়:
- **খ:** এটা সংকট কোণ।
- **গ:** tan θp = n।
- **ঘ:** tan θp = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56.3 °"},{"key":"b","text":"48.2 °"},{"key":"c","text":"33.7 °"},{"key":"d","text":"41.8 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tan θp = n = 1.5।
θp ≈ 56.3°।

অন্যগুলো কেন নয়:
- **খ:** tan θp = n।
- **গ:** tan θp = n।
- **ঘ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48.2 °"},{"key":"b","text":"56.3 °"},{"key":"c","text":"41.8 °"},{"key":"d","text":"33.7 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan θp = n = 1.5।
θp ≈ 56.3°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tan θp = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.73 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"54.7 °"},{"key":"b","text":"60 °"},{"key":"c","text":"30 °"},{"key":"d","text":"35.3 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.73 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tan θp = n = 1.73।
θp ≈ 60°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **গ:** tan θp = n।
- **ঘ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48.2 °"},{"key":"b","text":"33.7 °"},{"key":"c","text":"41.8 °"},{"key":"d","text":"56.3 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θp = n = 1.5।
θp ≈ 56.3°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **খ:** tan θp = n।
- **গ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36.9 °"},{"key":"b","text":"41.2 °"},{"key":"c","text":"48.8 °"},{"key":"d","text":"53.1 °"}]$j$::jsonb, 'engine:HP2.7.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি তলে কোন আপতন কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত হবে? (ব্রুস্টার কোণ)$j$ and x.source_note = 'engine:HP2.7.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tan θp = n = 1.33।
θp ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** tan θp = n।
- **খ:** tan θp = n।
- **গ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.1.p001', pg_temp.tid('phy2', 7, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.7.1.p001","topic":1,"level":2,"stems":{"pick_true":["তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?"],"pick_false":["তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।","why":"হাইগেনস।"},{"text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।","why":"সব দিকে সমান।"},{"text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।","why":"সংজ্ঞা।"},{"text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।","why":"সূর্যালোক।"}],"false":[{"text":"রশ্মি তরঙ্গমুখের সমান্তরাল।","why":"লম্ব।"},{"text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।","why":"সমান দশা।"},{"text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।","why":"বেলনাকার।"},{"text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।","why":"যায়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"b","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"c","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"d","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: যায়।

অন্যগুলো কেন নয়:
- **ক:** True: সূর্যালোক।
- **খ:** True: সংজ্ঞা।
- **গ:** True: হাইগেনস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"b","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"c","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: লম্ব।

অন্যগুলো কেন নয়:
- **ক:** True: সূর্যালোক।
- **খ:** True: সব দিকে সমান।
- **গ:** True: হাইগেনস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"b","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"},{"key":"c","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"d","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সূর্যালোক।

অন্যগুলো কেন নয়:
- **খ:** False: লম্ব।
- **গ:** False: বেলনাকার।
- **ঘ:** False: সমান দশা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"b","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"c","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সূর্যালোক।

অন্যগুলো কেন নয়:
- **খ:** False: যায়।
- **গ:** False: বেলনাকার।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"},{"key":"b","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"c","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"},{"key":"d","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সব দিকে সমান।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব।
- **গ:** False: সমান দশা।
- **ঘ:** False: যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"b","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"c","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"d","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: যায়।

অন্যগুলো কেন নয়:
- **ক:** True: হাইগেনস।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: সূর্যালোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"},{"key":"b","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"c","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"d","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: হাইগেনস।

অন্যগুলো কেন নয়:
- **ক:** False: সমান দশা।
- **গ:** False: বেলনাকার।
- **ঘ:** False: যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"},{"key":"b","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"c","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"d","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: হাইগেনস।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব।
- **খ:** False: বেলনাকার।
- **ঘ:** False: সমান দশা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"b","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"c","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সব দিকে সমান।

অন্যগুলো কেন নয়:
- **ক:** False: যায়।
- **গ:** False: বেলনাকার।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"b","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"c","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: বেলনাকার।
- **গ:** False: সমান দশা।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"b","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"c","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: হাইগেনস।

অন্যগুলো কেন নয়:
- **ক:** False: বেলনাকার।
- **গ:** False: সমান দশা।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"b","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"c","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"d","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: যায়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: সূর্যালোক।
- **গ:** True: সব দিকে সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"b","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"c","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সব দিকে সমান।

অন্যগুলো কেন নয়:
- **খ:** False: বেলনাকার।
- **গ:** False: সমান দশা।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"b","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"c","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"d","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বেলনাকার।

অন্যগুলো কেন নয়:
- **ক:** True: হাইগেনস।
- **খ:** True: সব দিকে সমান।
- **গ:** True: সূর্যালোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"b","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"},{"key":"c","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"d","text":"একই তরঙ্গমুখে বিভিন্ন বিন্দুর দশা ভিন্ন।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সব দিকে সমান।

অন্যগুলো কেন নয়:
- **ক:** False: বেলনাকার।
- **খ:** False: লম্ব।
- **ঘ:** False: সমান দশা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"b","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"c","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"d","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বেলনাকার।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: সূর্যালোক।
- **ঘ:** True: সব দিকে সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তরঙ্গমুখের প্রতিটি বিন্দু গৌণ তরঙ্গের উৎস।"},{"key":"b","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"c","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"d","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বেলনাকার।

অন্যগুলো কেন নয়:
- **ক:** True: হাইগেনস।
- **খ:** True: সংজ্ঞা।
- **গ:** True: সূর্যালোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"},{"key":"b","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"c","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"d","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সব দিকে সমান।

অন্যগুলো কেন নয়:
- **ক:** False: লম্ব।
- **খ:** False: বেলনাকার।
- **গ:** False: যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রৈখিক উৎস থেকে গোলীয় তরঙ্গমুখ হয়।"},{"key":"b","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"},{"key":"c","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সমান্তরাল।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: বেলনাকার।
- **গ:** False: যায়।
- **ঘ:** False: লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিন্দু উৎস থেকে কাছে গোলীয় তরঙ্গমুখ তৈরি হয়।"},{"key":"b","text":"অনেক দূরের উৎসের তরঙ্গমুখ প্রায় সমতল।"},{"key":"c","text":"হাইগেনসের নীতি দিয়ে প্রতিসরণ ব্যাখ্যা করা যায় না।"},{"key":"d","text":"রশ্মি তরঙ্গমুখের সাথে লম্ব।"}]$j$::jsonb, 'engine:HP2.7.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 1) and not exists (select 1 from questions x where x.body = $j$তরঙ্গমুখ ও হাইগেনসের নীতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: যায়।

অন্যগুলো কেন নয়:
- **ক:** True: সব দিকে সমান।
- **খ:** True: সূর্যালোক।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.2.p001', pg_temp.tid('phy2', 7, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.7.2.p001","topic":2,"level":2,"stems":{"pick_true":["আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?"],"pick_false":["আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।","why":"দশা পার্থক্য ধ্রুব থাকা দরকার।"},{"text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।","why":"শক্তির সংরক্ষণ।"},{"text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।","why":"উজ্জ্বল ডোরা।"},{"text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।","why":"পাতলা পর্দা।"}],"false":[{"text":"দুটি আলাদা বাল্ব সুসংগত উৎস।","why":"স্বাধীন উৎস সুসংগত নয়।"},{"text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।","why":"পুনর্বণ্টন।"},{"text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।","why":"অন্ধকার।"},{"text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।","why":"কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"c","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"d","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **খ:** False: স্বাধীন উৎস সুসংগত নয়।
- **গ:** False: অন্ধকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"b","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"c","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **খ:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **গ:** False: অন্ধকার।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"c","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা পার্থক্য ধ্রুব থাকা দরকার।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **খ:** False: পুনর্বণ্টন।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"b","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"c","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"d","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পাতলা পর্দা।

অন্যগুলো কেন নয়:
- **ক:** False: অন্ধকার।
- **খ:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **গ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"c","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **খ:** False: স্বাধীন উৎস সুসংগত নয়।
- **ঘ:** False: পুনর্বণ্টন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"c","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"d","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উজ্জ্বল ডোরা।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **খ:** False: পুনর্বণ্টন।
- **গ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"b","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"c","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **ক:** False: স্বাধীন উৎস সুসংগত নয়।
- **খ:** False: অন্ধকার।
- **ঘ:** False: পুনর্বণ্টন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"b","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"c","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: স্বাধীন উৎস সুসংগত নয়।

অন্যগুলো কেন নয়:
- **ক:** True: দশা পার্থক্য ধ্রুব থাকা দরকার।
- **খ:** True: পাতলা পর্দা।
- **গ:** True: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"b","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"c","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দশা পার্থক্য ধ্রুব থাকা দরকার।

অন্যগুলো কেন নয়:
- **ক:** False: অন্ধকার।
- **গ:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"b","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"c","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"},{"key":"d","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: অন্ধকার।

অন্যগুলো কেন নয়:
- **ক:** True: শক্তির সংরক্ষণ।
- **গ:** True: উজ্জ্বল ডোরা।
- **ঘ:** True: দশা পার্থক্য ধ্রুব থাকা দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পাতলা পর্দা।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **গ:** False: পুনর্বণ্টন।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"b","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"c","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"d","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা পার্থক্য ধ্রুব থাকা দরকার।

অন্যগুলো কেন নয়:
- **ক:** False: পুনর্বণ্টন।
- **খ:** False: অন্ধকার।
- **ঘ:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"},{"key":"b","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"c","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"d","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: অন্ধকার।

অন্যগুলো কেন নয়:
- **ক:** True: উজ্জ্বল ডোরা।
- **খ:** True: পাতলা পর্দা।
- **গ:** True: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"b","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"c","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"d","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: স্বাধীন উৎস সুসংগত নয়।

অন্যগুলো কেন নয়:
- **খ:** True: শক্তির সংরক্ষণ।
- **গ:** True: পাতলা পর্দা।
- **ঘ:** True: উজ্জ্বল ডোরা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"b","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"c","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: পাতলা পর্দা।

অন্যগুলো কেন নয়:
- **ক:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **খ:** False: অন্ধকার।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"},{"key":"b","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"c","text":"ব্যতিচারে শক্তি ধ্বংস হয় না, পুনর্বণ্টিত হয়।"},{"key":"d","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।

অন্যগুলো কেন নয়:
- **ক:** True: উজ্জ্বল ডোরা।
- **গ:** True: শক্তির সংরক্ষণ।
- **ঘ:** True: পাতলা পর্দা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ এর পূর্ণসংখ্যা গুণিতক হলে গঠনমূলক ব্যতিচার।"},{"key":"b","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"d","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: উজ্জ্বল ডোরা।

অন্যগুলো কেন নয়:
- **খ:** False: অন্ধকার।
- **গ:** False: পুনর্বণ্টন।
- **ঘ:** False: স্বাধীন উৎস সুসংগত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"b","text":"সাবানের বুদবুদের রং ব্যতিচারের ফল।"},{"key":"c","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"},{"key":"d","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পাতলা পর্দা।

অন্যগুলো কেন নয়:
- **ক:** False: স্বাধীন উৎস সুসংগত নয়।
- **গ:** False: পুনর্বণ্টন।
- **ঘ:** False: অন্ধকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"b","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"c","text":"সাদা আলোয় ব্যতিচারে সব ডোরা সাদা।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দশা পার্থক্য ধ্রুব থাকা দরকার।

অন্যগুলো কেন নয়:
- **খ:** False: স্বাধীন উৎস সুসংগত নয়।
- **গ:** False: কেন্দ্রীয় সাদা, বাকিগুলো রঙিন।
- **ঘ:** False: পুনর্বণ্টন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পথ পার্থক্য λ/2 হলে উজ্জ্বল ডোরা।"},{"key":"b","text":"দুটি আলাদা বাল্ব সুসংগত উৎস।"},{"key":"c","text":"সুসংগত উৎস ছাড়া স্থায়ী ব্যতিচার নকশা হয় না।"},{"key":"d","text":"ধ্বংসাত্মক ব্যতিচারে শক্তি বিনষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.7.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$আলোর ব্যতিচার সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.7.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দশা পার্থক্য ধ্রুব থাকা দরকার।

অন্যগুলো কেন নয়:
- **ক:** False: অন্ধকার।
- **খ:** False: স্বাধীন উৎস সুসংগত নয়।
- **ঘ:** False: পুনর্বণ্টন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.7.4.q001', pg_temp.tid('phy2', 7, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.7.4.q001","topic":4,"level":2,"stems":["কোন ঘটনা প্রমাণ করে যে আলো অনুপ্রস্থ তরঙ্গ?"],"options":["সমবর্তন","ব্যতিচার","অপবর্তন","প্রতিসরণ"],"answer":0,"why_wrong":{"1":"অনুদৈর্ঘ্য তরঙ্গেও ঘটে।","2":"শব্দেও ঘটে।","3":"সব তরঙ্গেই ঘটে।"},"explanation":["অনুদৈর্ঘ্য তরঙ্গকে সমবর্তিত করা যায় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন ঘটনা প্রমাণ করে যে আলো অনুপ্রস্থ তরঙ্গ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ব্যতিচার"},{"key":"b","text":"প্রতিসরণ"},{"key":"c","text":"সমবর্তন"},{"key":"d","text":"অপবর্তন"}]$j$::jsonb, 'engine:HP2.7.4.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$কোন ঘটনা প্রমাণ করে যে আলো অনুপ্রস্থ তরঙ্গ?$j$ and x.source_note = 'engine:HP2.7.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুদৈর্ঘ্য তরঙ্গকে সমবর্তিত করা যায় না।

অন্যগুলো কেন নয়:
- **ক:** অনুদৈর্ঘ্য তরঙ্গেও ঘটে।
- **খ:** সব তরঙ্গেই ঘটে।
- **ঘ:** শব্দেও ঘটে।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$ইয়ং-এর দ্বিচিড় পরীক্ষায় চিড়দ্বয়ের দূরত্ব 0.5 mm এবং চিড় থেকে পর্দার দূরত্ব 1 m। 600 nm তরঙ্গদৈর্ঘ্যের আলো ব্যবহার করা হলো। পরে পুরো ব্যবস্থাটি পানিতে (n = 4/3) ডুবানো হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$ইয়ং-এর দ্বিচিড় পরীক্ষায় চিড়দ্বয়ের দূরত্ব 0.5 mm এবং চিড় থেকে পর্দার দূরত্ব 1 m। 600 nm তরঙ্গদৈর্ঘ্যের আলো ব্যবহার করা হলো। পরে পুরো ব্যবস্থাটি পানিতে (n = 4/3) ডুবানো হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সুসংগত উৎস কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে দুটি উৎস থেকে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য সমান এবং দশা পার্থক্য সময়ের সাথে ধ্রুব থাকে।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দুটি স্বাধীন বাল্ব থেকে ব্যতিচার নকশা পাওয়া যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্বাধীন উৎসের দশা পার্থক্য অতি দ্রুত এলোমেলোভাবে বদলায়; নকশা স্থির থাকে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বায়ুতে ডোরার প্রস্থ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$β = λD/d = 600×10⁻⁹ × 1/0.5×10⁻³ = 1.2 mm।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পানিতে ডোবালে ডোরার প্রস্থ ও কেন্দ্র থেকে তৃতীয় অন্ধকার ডোরার দূরত্বের কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পানিতে λ' = 600/(4/3) = 450 nm → β' = 0.9 mm। তৃতীয় অন্ধকার ডোরা: বায়ুতে 2.5β = 3 mm, পানিতে 2.5 × 0.9 = 2.25 mm — নকশা সংকুচিত হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা আছে। সোডিয়াম আলো (589 nm) গ্রেটিংয়ের উপর লম্বভাবে আপতিত হলো। পরে সাদা আলো (400–700 nm) ব্যবহার করা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি অপবর্তন গ্রেটিংয়ে প্রতি cm এ 5000টি রেখা আছে। সোডিয়াম আলো (589 nm) গ্রেটিংয়ের উপর লম্বভাবে আপতিত হলো। পরে সাদা আলো (400–700 nm) ব্যবহার করা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$গ্রেটিং ধ্রুবক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পাশাপাশি দুটি চিড়ের অনুরূপ বিন্দুর মধ্যবর্তী দূরত্ব (চিড়ের প্রস্থ + অস্বচ্ছ অংশ)।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শব্দের অপবর্তন সহজে বোঝা যায় কিন্তু আলোর অপবর্তন যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শব্দের তরঙ্গদৈর্ঘ্য দরজা-জানালার মাপের, আলোর তরঙ্গদৈর্ঘ্য অতি ক্ষুদ্র; অপবর্তন স্পষ্ট হয় যখন বাধার আকার তরঙ্গদৈর্ঘ্যের কাছাকাছি।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সোডিয়াম আলোর প্রথম ক্রমের বর্ণালীর অপবর্তন কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$d = 2×10⁻⁶ m; sinθ = 589×10⁻⁹/2×10⁻⁶ = 0.2945 → θ ≈ 17.1°।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সাদা আলোয় দ্বিতীয় ও তৃতীয় ক্রমের বর্ণালী পরস্পরকে আংশিক ঢেকে দেয় কি না — গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দ্বিতীয় ক্রমে লাল: sinθ = 2 × 700/2000 = 0.70; তৃতীয় ক্রমে বেগুনি: sinθ = 3 × 400/2000 = 0.60। 0.60 < 0.70, তাই তৃতীয় ক্রমের শুরু দ্বিতীয় ক্রমের শেষের আগেই — আংশিক উপরিপাতন ঘটে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সূর্যের আলো একটি পোলারয়েড P₁ এর মধ্য দিয়ে গিয়ে আরেকটি পোলারয়েড P₂ তে পড়ে। আপতিত আলোর তীব্রতা 800 W/m²। P₂ কে ঘুরিয়ে বিভিন্ন কোণে রাখা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সূর্যের আলো একটি পোলারয়েড P₁ এর মধ্য দিয়ে গিয়ে আরেকটি পোলারয়েড P₂ তে পড়ে। আপতিত আলোর তীব্রতা 800 W/m²। P₂ কে ঘুরিয়ে বিভিন্ন কোণে রাখা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সমবর্তন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে প্রক্রিয়ায় আলোর কম্পন একটি নির্দিষ্ট তলে সীমাবদ্ধ করা হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পোলারয়েড সানগ্লাস পানির উপর থেকে আসা ঝলক কমায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পানি থেকে প্রতিফলিত আলো আংশিক অনুভূমিকভাবে সমবর্তিত; সানগ্লাসের উল্লম্ব অক্ষ তা আটকে দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$P₁ থেকে নির্গত আলোর তীব্রতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I₁ = 800/2 = 400 W/m²।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$P₂ এর অক্ষ P₁ এর সাথে 60° কোণে থাকলে নির্গত তীব্রতা কত হবে এবং মাঝে 30° কোণে তৃতীয় একটি পোলারয়েড ঢোকালে কী ঘটবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I = 400 cos²60° = 100 W/m²। মাঝে 30° এ: 400 cos²30° = 300, তারপর 300 cos²30° = 225 W/m² — আলো বাড়ে, কারণ প্রতি ধাপে কোণ ছোট।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$পুকুরের পানিতে একটি ঢিল ফেললে বৃত্তাকার ঢেউ ছড়িয়ে পড়ে। অনেক দূরের সূর্য থেকে আসা আলোকে সমতল তরঙ্গ ধরা হয়। আলো বায়ু (বেগ 3×10⁸ m/s) থেকে কাচে (বেগ 2×10⁸ m/s) 30° কোণে আপতিত হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$পুকুরের পানিতে একটি ঢিল ফেললে বৃত্তাকার ঢেউ ছড়িয়ে পড়ে। অনেক দূরের সূর্য থেকে আসা আলোকে সমতল তরঙ্গ ধরা হয়। আলো বায়ু (বেগ 3×10⁸ m/s) থেকে কাচে (বেগ 2×10⁸ m/s) 30° কোণে আপতিত হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তরঙ্গমুখ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তরঙ্গের যে সব বিন্দু একই দশায় কম্পিত হয় তাদের সংযোগকারী তল।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ঢিলের ঢেউ বৃত্তাকার কিন্তু দূরের সূর্যালোক সমতল তরঙ্গমুখ কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিন্দু উৎস থেকে চারদিকে সমান বেগে ছড়ায় বলে গোলীয়/বৃত্তাকার; বহু দূরে বক্রতার ব্যাসার্ধ বিশাল হওয়ায় তরঙ্গমুখ প্রায় সমতল।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কাচের প্রতিসরাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$n = c/v = 3/2 = 1.5।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$হাইগেনসের নীতি ব্যবহার করে প্রতিসরণ কোণ নির্ণয় করো এবং তরঙ্গদৈর্ঘ্য ও কম্পাঙ্কের কী পরিবর্তন হয় বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin r = sin30°/1.5 = 1/3 → r ≈ 19.5°। কম্পাঙ্ক উৎসের ধর্ম, অপরিবর্তিত; বেগ কমায় তরঙ্গদৈর্ঘ্য 1.5 গুণ কমে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সাবানের বুদবুদে সূর্যালোক পড়লে রঙিন নকশা দেখা যায়। ল্যাবে একজন ছাত্র ইয়ং-এর পরীক্ষায় একটি চিড়ের সামনে 1.5 প্রতিসরাঙ্কের 6 μm পুরু একটি স্বচ্ছ পাত বসাল। আলোর তরঙ্গদৈর্ঘ্য 600 nm।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সাবানের বুদবুদে সূর্যালোক পড়লে রঙিন নকশা দেখা যায়। ল্যাবে একজন ছাত্র ইয়ং-এর পরীক্ষায় একটি চিড়ের সামনে 1.5 প্রতিসরাঙ্কের 6 μm পুরু একটি স্বচ্ছ পাত বসাল। আলোর তরঙ্গদৈর্ঘ্য 600 nm।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পথ পার্থক্য কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি তরঙ্গের উৎস থেকে কোনো বিন্দু পর্যন্ত অতিক্রান্ত পথের দৈর্ঘ্যের পার্থক্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সাবানের বুদবুদ রঙিন দেখায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পাতলা পর্দার উপর ও নিচের তল থেকে প্রতিফলিত আলোর ব্যতিচারে নির্দিষ্ট পুরুত্বে নির্দিষ্ট বর্ণের গঠনমূলক ব্যতিচার হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাতটি অতিরিক্ত কত পথ পার্থক্য সৃষ্টি করে নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δ = (n − 1)t = 0.5 × 6 μm = 3 μm।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পাত বসানোর ফলে ডোরা নকশা কত ডোরা সরে যাবে ও কোন দিকে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ডোরা সংখ্যা = Δ/λ = 3000/600 = 5টি; পাত যে চিড়ের সামনে সেই দিকে সরে যায় (সেখানে আলোক পথ বাড়ে)। ডোরার প্রস্থ বদলায় না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 7, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কাচের ফলকের (n = √3) উপর অসমবর্তিত আলো বিভিন্ন কোণে ফেলা হলো। একটি বিশেষ কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত পাওয়া গেল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কাচের ফলকের (n = √3) উপর অসমবর্তিত আলো বিভিন্ন কোণে ফেলা হলো। একটি বিশেষ কোণে প্রতিফলিত আলো পূর্ণ সমবর্তিত পাওয়া গেল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ব্রুস্টারের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সমবর্তন কোণে প্রতিফলকের প্রতিসরাঙ্ক ঐ কোণের ট্যানজেন্টের সমান: n = tan θp।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শব্দ তরঙ্গকে সমবর্তিত করা যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বায়ুতে শব্দ অনুদৈর্ঘ্য তরঙ্গ; কম্পন সঞ্চালনের দিকেই, তাই কোনো তলে সীমাবদ্ধ করার প্রশ্ন নেই।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমবর্তন কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tan θp = √3 → θp = 60°।$s$::text), null);
  tid := pg_temp.tid('phy2', 7, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সমবর্তন কোণে প্রতিসরণ কোণ নির্ণয় করে দেখাও যে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch7') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin r = sin60°/√3 = 0.5 → r = 30°; 60° + 30° = 90°, তাই প্রতিফলিত ও প্রতিসৃত রশ্মির মধ্যবর্তী কোণ 180° − 90° = 90°।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.2.t001', pg_temp.tid('phy2', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.2.t001","topic":2,"level":2,"vars":{"L":{"set":[1,2,5,10]}},"variants":[{"stems":["একটি {L} m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?"],"answer":"L*0.8","format":"r2","positive":true,"distractors":[{"expr":"L/0.8","why":"চলমান দণ্ড ছোট দেখায়।"},{"expr":"L*0.6","why":"√(1 − 0.36) = 0.8।"},{"expr":"L*0.64","why":"বর্গমূল নিতে হবে।"}],"solution":["L = L₀√(1 − v²/c²) = {L} × √(1 − 0.36)।","= {=L*0.8|r2} m।"],"unit":"m"}],"concept":["দৈর্ঘ্য সংকোচন শুধু গতির দিকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"3.2 m"},{"key":"c","text":"6.25 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 5 × √(1 − 0.36)।
= 4 m।

অন্যগুলো কেন নয়:
- **ক:** √(1 − 0.36) = 0.8।
- **খ:** বর্গমূল নিতে হবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 m"},{"key":"b","text":"3 m"},{"key":"c","text":"4 m"},{"key":"d","text":"3.2 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 5 × √(1 − 0.36)।
= 4 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **খ:** √(1 − 0.36) = 0.8।
- **ঘ:** বর্গমূল নিতে হবে।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 m"},{"key":"b","text":"1.28 m"},{"key":"c","text":"1.2 m"},{"key":"d","text":"1.6 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 2 × √(1 − 0.36)।
= 1.6 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **খ:** বর্গমূল নিতে হবে।
- **গ:** √(1 − 0.36) = 0.8।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 1 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.64 m"},{"key":"b","text":"1.25 m"},{"key":"c","text":"0.8 m"},{"key":"d","text":"0.6 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 1 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 1 × √(1 − 0.36)।
= 0.8 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **খ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** √(1 − 0.36) = 0.8।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 m"},{"key":"b","text":"4 m"},{"key":"c","text":"3 m"},{"key":"d","text":"3.2 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 5 × √(1 − 0.36)।
= 4 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **গ:** √(1 − 0.36) = 0.8।
- **ঘ:** বর্গমূল নিতে হবে।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 1 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.25 m"},{"key":"b","text":"0.8 m"},{"key":"c","text":"0.64 m"},{"key":"d","text":"0.6 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 1 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 1 × √(1 − 0.36)।
= 0.8 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **গ:** বর্গমূল নিতে হবে।
- **ঘ:** √(1 − 0.36) = 0.8।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 m"},{"key":"b","text":"3 m"},{"key":"c","text":"3.2 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 5 × √(1 − 0.36)।
= 4 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **খ:** √(1 − 0.36) = 0.8।
- **গ:** বর্গমূল নিতে হবে।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.2 m"},{"key":"b","text":"4 m"},{"key":"c","text":"6.25 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 5 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 5 × √(1 − 0.36)।
= 4 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে হবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** √(1 − 0.36) = 0.8।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 m"},{"key":"b","text":"1.28 m"},{"key":"c","text":"2.5 m"},{"key":"d","text":"1.6 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 2 × √(1 − 0.36)।
= 1.6 m।

অন্যগুলো কেন নয়:
- **ক:** √(1 − 0.36) = 0.8।
- **খ:** বর্গমূল নিতে হবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.6 m"},{"key":"b","text":"1.28 m"},{"key":"c","text":"2.5 m"},{"key":"d","text":"1.2 m"}]$j$::jsonb, 'engine:HP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি 2 m লম্বা দণ্ড তার দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দণ্ডের দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:HP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 2 × √(1 − 0.36)।
= 1.6 m।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নিতে হবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** √(1 − 0.36) = 0.8।

> দৈর্ঘ্য সংকোচন শুধু গতির দিকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.2.t002', pg_temp.tid('phy2', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.2.t002","topic":2,"level":2,"vars":{"t":{"set":[2,5,10,20]}},"variants":[{"stems":["একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে {t} s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?"],"answer":"t/0.6","format":"r2","positive":true,"distractors":[{"expr":"t*0.6","why":"চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।"},{"expr":"t/0.8","why":"√(1 − 0.64) = 0.6।"},{"expr":"t/0.36","why":"বর্গমূল।"}],"solution":["t = t₀/√(1 − v²/c²) = {t}/0.6।","≈ {=t/0.6|r2} s।"],"unit":"s"}],"concept":["কাল দীর্ঘায়ন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"12.5 s"},{"key":"c","text":"16.67 s"},{"key":"d","text":"27.78 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 10/0.6।
≈ 16.67 s।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **খ:** √(1 − 0.64) = 0.6।
- **ঘ:** বর্গমূল।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 2 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 s"},{"key":"b","text":"3.33 s"},{"key":"c","text":"2.5 s"},{"key":"d","text":"5.56 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 2 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 2/0.6।
≈ 3.33 s।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **গ:** √(1 − 0.64) = 0.6।
- **ঘ:** বর্গমূল।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27.78 s"},{"key":"b","text":"6 s"},{"key":"c","text":"16.67 s"},{"key":"d","text":"12.5 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 10/0.6।
≈ 16.67 s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **ঘ:** √(1 − 0.64) = 0.6।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"55.56 s"},{"key":"b","text":"12 s"},{"key":"c","text":"33.33 s"},{"key":"d","text":"25 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 20/0.6।
≈ 33.33 s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **ঘ:** √(1 − 0.64) = 0.6।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.33 s"},{"key":"b","text":"55.56 s"},{"key":"c","text":"25 s"},{"key":"d","text":"12 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 20/0.6।
≈ 33.33 s।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** √(1 − 0.64) = 0.6।
- **ঘ:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"27.78 s"},{"key":"b","text":"12.5 s"},{"key":"c","text":"16.67 s"},{"key":"d","text":"6 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 10/0.6।
≈ 16.67 s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** √(1 − 0.64) = 0.6।
- **ঘ:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 2 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.2 s"},{"key":"b","text":"5.56 s"},{"key":"c","text":"3.33 s"},{"key":"d","text":"2.5 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 2 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 2/0.6।
≈ 3.33 s।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **খ:** বর্গমূল।
- **ঘ:** √(1 − 0.64) = 0.6।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"27.78 s"},{"key":"c","text":"16.67 s"},{"key":"d","text":"12.5 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 10 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 10/0.6।
≈ 16.67 s।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **খ:** বর্গমূল।
- **ঘ:** √(1 − 0.64) = 0.6।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.33 s"},{"key":"b","text":"12 s"},{"key":"c","text":"55.56 s"},{"key":"d","text":"25 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 20/0.6।
≈ 33.33 s।

অন্যগুলো কেন নয়:
- **খ:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **গ:** বর্গমূল।
- **ঘ:** √(1 − 0.64) = 0.6।

> কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 s"},{"key":"b","text":"33.33 s"},{"key":"c","text":"25 s"},{"key":"d","text":"55.56 s"}]$j$::jsonb, 'engine:HP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি ঘড়ি 0.8c বেগে চলমান রকেটে আছে। রকেটে 20 s সময়, পৃথিবীর পর্যবেক্ষকের কাছে কত s?$j$ and x.source_note = 'engine:HP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = t₀/√(1 − v²/c²) = 20/0.6।
≈ 33.33 s।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে → বেশি সময় মাপা হয়।
- **গ:** √(1 − 0.64) = 0.6।
- **ঘ:** বর্গমূল।

> কাল দীর্ঘায়ন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.2.t003', pg_temp.tid('phy2', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.2.t003","topic":2,"level":2,"vars":{"m":{"set":[1,2,5]}},"variants":[{"stems":["স্থির ভর {m} kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?"],"answer":"m/0.8","format":"r2","positive":true,"distractors":[{"expr":"m*0.8","why":"ভর বাড়ে।"},{"expr":"m/0.6","why":"√(1 − 0.36) = 0.8।"},{"expr":"m/0.64","why":"বর্গমূল।"}],"solution":["m = m₀/√(1 − v²/c²) = {m}/0.8।","= {=m/0.8|r2} kg।"],"unit":"kg"}],"concept":["আলোর বেগের কাছে ভর অসীমের দিকে যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 kg"},{"key":"b","text":"7.81 kg"},{"key":"c","text":"4 kg"},{"key":"d","text":"8.33 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 5/0.8।
= 6.25 kg।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল।
- **গ:** ভর বাড়ে।
- **ঘ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.13 kg"},{"key":"b","text":"2.5 kg"},{"key":"c","text":"1.6 kg"},{"key":"d","text":"3.33 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 2/0.8।
= 2.5 kg।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** ভর বাড়ে।
- **ঘ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 kg"},{"key":"b","text":"3.33 kg"},{"key":"c","text":"1.6 kg"},{"key":"d","text":"3.13 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 2/0.8।
= 2.5 kg।

অন্যগুলো কেন নয়:
- **খ:** √(1 − 0.36) = 0.8।
- **গ:** ভর বাড়ে।
- **ঘ:** বর্গমূল।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.81 kg"},{"key":"b","text":"6.25 kg"},{"key":"c","text":"4 kg"},{"key":"d","text":"8.33 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 5/0.8।
= 6.25 kg।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **গ:** ভর বাড়ে।
- **ঘ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.6 kg"},{"key":"b","text":"3.13 kg"},{"key":"c","text":"3.33 kg"},{"key":"d","text":"2.5 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 2 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 2/0.8।
= 2.5 kg।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়ে।
- **খ:** বর্গমূল।
- **গ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 kg"},{"key":"b","text":"7.81 kg"},{"key":"c","text":"8.33 kg"},{"key":"d","text":"6.25 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 5/0.8।
= 6.25 kg।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়ে।
- **খ:** বর্গমূল।
- **গ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.67 kg"},{"key":"b","text":"0.8 kg"},{"key":"c","text":"1.56 kg"},{"key":"d","text":"1.25 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 1/0.8।
= 1.25 kg।

অন্যগুলো কেন নয়:
- **ক:** √(1 − 0.36) = 0.8।
- **খ:** ভর বাড়ে।
- **গ:** বর্গমূল।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.25 kg"},{"key":"b","text":"4 kg"},{"key":"c","text":"7.81 kg"},{"key":"d","text":"8.33 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 5 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 5/0.8।
= 6.25 kg।

অন্যগুলো কেন নয়:
- **খ:** ভর বাড়ে।
- **গ:** বর্গমূল।
- **ঘ:** √(1 − 0.36) = 0.8।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.56 kg"},{"key":"b","text":"1.67 kg"},{"key":"c","text":"1.25 kg"},{"key":"d","text":"0.8 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 1/0.8।
= 1.25 kg।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল।
- **খ:** √(1 − 0.36) = 0.8।
- **ঘ:** ভর বাড়ে।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 kg"},{"key":"b","text":"1.67 kg"},{"key":"c","text":"1.56 kg"},{"key":"d","text":"1.25 kg"}]$j$::jsonb, 'engine:HP2.8.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$স্থির ভর 1 kg এর একটি বস্তু 0.6c বেগে চললে এর আপেক্ষিক ভর কত kg?$j$ and x.source_note = 'engine:HP2.8.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = m₀/√(1 − v²/c²) = 1/0.8।
= 1.25 kg।

অন্যগুলো কেন নয়:
- **ক:** ভর বাড়ে।
- **খ:** √(1 − 0.36) = 0.8।
- **গ:** বর্গমূল।

> আলোর বেগের কাছে ভর অসীমের দিকে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.3.t001', pg_temp.tid('phy2', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.3.t001","topic":3,"level":2,"vars":{"m":{"set":[1,2,5]}},"variants":[{"stems":["{m} g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)"],"answer":"m*1e-3*9e16/1e13","format":"r1","positive":true,"distractors":[{"expr":"m*9e16/1e13","why":"g → kg।"},{"expr":"m*1e-3*3e8/1e13","why":"c² নিতে হবে।"},{"expr":"m*1e-3*9e16/2/1e13","why":"E = mc², অর্ধেক নয়।"}],"solution":["E = mc² = {m}×10⁻³ × 9×10¹⁶।","= {=m*9*10|r1}×10¹³ J।"]}],"concept":["আইনস্টাইনের ভর-শক্তি সমীকরণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45"},{"key":"b","text":"22.5"},{"key":"c","text":"90"},{"key":"d","text":"45000"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$5 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 5×10⁻³ × 9×10¹⁶।
= 450×10¹³ J।

অন্যগুলো কেন নয়:
- **খ:** E = mc², অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** g → kg।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18000"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **গ:** E = mc², অর্ধেক নয়।
- **ঘ:** A common slip value — recheck each step.

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"36"},{"key":"c","text":"18000"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** g → kg।
- **ঘ:** E = mc², অর্ধেক নয়।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18000"},{"key":"b","text":"9"},{"key":"c","text":"36"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** E = mc², অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"18000"},{"key":"c","text":"36"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **খ:** g → kg।
- **গ:** A common slip value — recheck each step.
- **ঘ:** E = mc², অর্ধেক নয়।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18000"},{"key":"c","text":"36"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** E = mc², অর্ধেক নয়।
- **খ:** g → kg।
- **গ:** A common slip value — recheck each step.

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18000"},{"key":"b","text":"36"},{"key":"c","text":"9"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$2 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = mc² = 2×10⁻³ × 9×10¹⁶।
= 180×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** A common slip value — recheck each step.
- **গ:** E = mc², অর্ধেক নয়।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90"},{"key":"b","text":"45000"},{"key":"c","text":"45"},{"key":"d","text":"22.5"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$5 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = mc² = 5×10⁻³ × 9×10¹⁶।
= 450×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** g → kg।
- **ঘ:** E = mc², অর্ধেক নয়।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9000"},{"key":"b","text":"18"},{"key":"c","text":"4.5"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$1 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = mc² = 1×10⁻³ × 9×10¹⁶।
= 90×10¹³ J।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** A common slip value — recheck each step.
- **গ:** E = mc², অর্ধেক নয়।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"4.5"},{"key":"c","text":"18"},{"key":"d","text":"9000"}]$j$::jsonb, 'engine:HP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$1 g ভর সম্পূর্ণ শক্তিতে রূপান্তরিত হলে কত ×10¹³ J শক্তি পাওয়া যাবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 1×10⁻³ × 9×10¹⁶।
= 90×10¹³ J।

অন্যগুলো কেন নয়:
- **খ:** E = mc², অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** g → kg।

> আইনস্টাইনের ভর-শক্তি সমীকরণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.5.t001', pg_temp.tid('phy2', 8, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.5.t001","topic":5,"level":2,"vars":{"W":{"set":[2,2.3,4.5]},"f":{"set":[1,1.2,1.5]}},"variants":[{"stems":["একটি ধাতুর কার্যাপেক্ষক {W} eV। এর উপর {f}×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)"],"answer":"4.14*f - W","format":"r2","positive":true,"distractors":[{"expr":"4.14*f","why":"কার্যাপেক্ষক বাদ দাও।"},{"expr":"4.14*f + W","why":"Kmax = hf − W।"},{"expr":"W - 4.14*f","why":"চিহ্ন উল্টো।"}],"solution":["hf = 4.14×10⁻¹⁵ × {f}×10¹⁵ = {=4.14*f|r2} eV।","Kmax = hf − W = {=4.14*f-W|r2} eV।"],"unit":"eV"}],"concept":["আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।"],"constraints":["4.14*f > W + 0.2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.14 eV"},{"key":"b","text":"4.28 eV"},{"key":"c","text":"4.14 eV"},{"key":"d","text":"6.14 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1×10¹⁵ = 4.14 eV।
Kmax = hf − W = 2.14 eV।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** কার্যাপেক্ষক বাদ দাও।
- **ঘ:** Kmax = hf − W।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.97 eV"},{"key":"b","text":"5.94 eV"},{"key":"c","text":"2.97 eV"},{"key":"d","text":"4.97 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.2×10¹⁵ = 4.97 eV।
Kmax = hf − W = 2.97 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **খ:** A common slip value — recheck each step.
- **ঘ:** কার্যাপেক্ষক বাদ দাও।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2.3 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.44 eV"},{"key":"b","text":"4.14 eV"},{"key":"c","text":"1.84 eV"},{"key":"d","text":"3.68 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2.3 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1×10¹⁵ = 4.14 eV।
Kmax = hf − W = 1.84 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **খ:** কার্যাপেক্ষক বাদ দাও।
- **ঘ:** A common slip value — recheck each step.

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.97 eV"},{"key":"b","text":"5.94 eV"},{"key":"c","text":"4.97 eV"},{"key":"d","text":"2.97 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.2×10¹⁵ = 4.97 eV।
Kmax = hf − W = 2.97 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **খ:** A common slip value — recheck each step.
- **গ:** কার্যাপেক্ষক বাদ দাও।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.47 eV"},{"key":"b","text":"4.97 eV"},{"key":"c","text":"0.47 eV"},{"key":"d","text":"0.94 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.2×10¹⁵ = 4.97 eV।
Kmax = hf − W = 0.47 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **খ:** কার্যাপেক্ষক বাদ দাও।
- **ঘ:** A common slip value — recheck each step.

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.28 eV"},{"key":"b","text":"4.14 eV"},{"key":"c","text":"2.14 eV"},{"key":"d","text":"6.14 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1×10¹⁵ = 4.14 eV।
Kmax = hf − W = 2.14 eV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** কার্যাপেক্ষক বাদ দাও।
- **ঘ:** Kmax = hf − W।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.47 eV"},{"key":"b","text":"0.47 eV"},{"key":"c","text":"4.97 eV"},{"key":"d","text":"0.94 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.2×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.2×10¹⁵ = 4.97 eV।
Kmax = hf − W = 0.47 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **গ:** কার্যাপেক্ষক বাদ দাও।
- **ঘ:** A common slip value — recheck each step.

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.14 eV"},{"key":"b","text":"4.28 eV"},{"key":"c","text":"4.14 eV"},{"key":"d","text":"2.14 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1×10¹⁵ = 4.14 eV।
Kmax = hf − W = 2.14 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − W।
- **খ:** A common slip value — recheck each step.
- **গ:** কার্যাপেক্ষক বাদ দাও।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.5×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.21 eV"},{"key":"b","text":"3.42 eV"},{"key":"c","text":"1.71 eV"},{"key":"d","text":"10.71 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4.5 eV। এর উপর 1.5×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.5×10¹⁵ = 6.21 eV।
Kmax = hf − W = 1.71 eV।

অন্যগুলো কেন নয়:
- **ক:** কার্যাপেক্ষক বাদ দাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** Kmax = hf − W।

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.5×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.21 eV"},{"key":"b","text":"6.21 eV"},{"key":"c","text":"8.21 eV"},{"key":"d","text":"8.42 eV"}]$j$::jsonb, 'engine:HP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর উপর 1.5×10¹⁵ Hz কম্পাঙ্কের আলো পড়লে নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (h = 4.14×10⁻¹⁵ eV·s)$j$ and x.source_note = 'engine:HP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$hf = 4.14×10⁻¹⁵ × 1.5×10¹⁵ = 6.21 eV।
Kmax = hf − W = 4.21 eV।

অন্যগুলো কেন নয়:
- **খ:** কার্যাপেক্ষক বাদ দাও।
- **গ:** Kmax = hf − W।
- **ঘ:** A common slip value — recheck each step.

> আইনস্টাইনের ফটোতড়িৎ সমীকরণ: hf = W + Kmax।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.5.t002', pg_temp.tid('phy2', 8, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.5.t002","topic":5,"level":2,"vars":{"W":{"set":[2,2.5,3,4]}},"variants":[{"stems":["একটি ধাতুর কার্যাপেক্ষক {W} eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)"],"answer":"1240/W","format":"r0","positive":true,"distractors":[{"expr":"W*1240","why":"λ₀ = hc/W।"},{"expr":"1240/W/2","why":"অর্ধেক নয়।"},{"expr":"W/1240","why":"উল্টো।"}],"solution":["λ₀ = hc/W = 1240/{W}।","= {=1240/W|r0} nm।"],"unit":"nm"}],"concept":["λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"620 nm"},{"key":"b","text":"155 nm"},{"key":"c","text":"4960 nm"},{"key":"d","text":"310 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ₀ = hc/W = 1240/4।
= 310 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অর্ধেক নয়।
- **গ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"248 nm"},{"key":"b","text":"992 nm"},{"key":"c","text":"3100 nm"},{"key":"d","text":"496 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ₀ = hc/W = 1240/2.5।
= 496 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"310 nm"},{"key":"b","text":"1240 nm"},{"key":"c","text":"620 nm"},{"key":"d","text":"2480 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/W = 1240/2।
= 620 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"310 nm"},{"key":"b","text":"155 nm"},{"key":"c","text":"620 nm"},{"key":"d","text":"4960 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/W = 1240/4।
= 310 nm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2480 nm"},{"key":"b","text":"620 nm"},{"key":"c","text":"310 nm"},{"key":"d","text":"1240 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ₀ = hc/W = 1240/2।
= 620 nm।

অন্যগুলো কেন নয়:
- **ক:** λ₀ = hc/W।
- **গ:** অর্ধেক নয়।
- **ঘ:** A common slip value — recheck each step.

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"620 nm"},{"key":"b","text":"155 nm"},{"key":"c","text":"310 nm"},{"key":"d","text":"4960 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/W = 1240/4।
= 310 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অর্ধেক নয়।
- **ঘ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 3 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"413 nm"},{"key":"b","text":"3720 nm"},{"key":"c","text":"827 nm"},{"key":"d","text":"207 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 3 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/W = 1240/3।
= 413 nm।

অন্যগুলো কেন নয়:
- **খ:** λ₀ = hc/W।
- **গ:** A common slip value — recheck each step.
- **ঘ:** অর্ধেক নয়।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 3 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"207 nm"},{"key":"b","text":"827 nm"},{"key":"c","text":"413 nm"},{"key":"d","text":"3720 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 3 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/W = 1240/3।
= 413 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1240 nm"},{"key":"b","text":"310 nm"},{"key":"c","text":"620 nm"},{"key":"d","text":"2480 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/W = 1240/2।
= 620 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** অর্ধেক নয়।
- **ঘ:** λ₀ = hc/W।

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"248 nm"},{"key":"b","text":"3100 nm"},{"key":"c","text":"992 nm"},{"key":"d","text":"496 nm"}]$j$::jsonb, 'engine:HP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। এর সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ₀ = hc/W = 1240/2.5।
= 496 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** λ₀ = hc/W।
- **গ:** A common slip value — recheck each step.

> λ₀ এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো ইলেকট্রন নিঃসরণ করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.4.t001', pg_temp.tid('phy2', 8, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.4.t001","topic":4,"level":2,"vars":{"lam":{"set":[400,500,600,620]}},"variants":[{"stems":["{lam} nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)"],"answer":"1240/lam","format":"r2","positive":true,"distractors":[{"expr":"lam/1240","why":"E = hc/λ।"},{"expr":"1240*lam","why":"ভাগ হবে।"},{"expr":"1240/lam*2","why":"সূত্র আবার দেখো।"}],"solution":["E = hc/λ = 1240/{lam}।","≈ {=1240/lam|r2} eV।"],"unit":"eV"}],"concept":["কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 eV"},{"key":"b","text":"620000 eV"},{"key":"c","text":"4.96 eV"},{"key":"d","text":"2.48 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = hc/λ = 1240/500।
≈ 2.48 eV।

অন্যগুলো কেন নয়:
- **ক:** E = hc/λ।
- **খ:** ভাগ হবে।
- **গ:** সূত্র আবার দেখো।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$620 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 eV"},{"key":"b","text":"2 eV"},{"key":"c","text":"768800 eV"},{"key":"d","text":"0.5 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$620 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = hc/λ = 1240/620।
≈ 2 eV।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **গ:** ভাগ হবে।
- **ঘ:** E = hc/λ।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 eV"},{"key":"b","text":"2.48 eV"},{"key":"c","text":"4.96 eV"},{"key":"d","text":"620000 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = hc/λ = 1240/500।
≈ 2.48 eV।

অন্যগুলো কেন নয়:
- **ক:** E = hc/λ।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** ভাগ হবে।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.2 eV"},{"key":"b","text":"3.1 eV"},{"key":"c","text":"0.32 eV"},{"key":"d","text":"496000 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = hc/λ = 1240/400।
≈ 3.1 eV।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **গ:** E = hc/λ।
- **ঘ:** ভাগ হবে।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.1 eV"},{"key":"b","text":"496000 eV"},{"key":"c","text":"0.32 eV"},{"key":"d","text":"6.2 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = hc/λ = 1240/400।
≈ 3.1 eV।

অন্যগুলো কেন নয়:
- **খ:** ভাগ হবে।
- **গ:** E = hc/λ।
- **ঘ:** সূত্র আবার দেখো।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.48 eV"},{"key":"b","text":"4.96 eV"},{"key":"c","text":"620000 eV"},{"key":"d","text":"0.4 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = hc/λ = 1240/500।
≈ 2.48 eV।

অন্যগুলো কেন নয়:
- **খ:** সূত্র আবার দেখো।
- **গ:** ভাগ হবে।
- **ঘ:** E = hc/λ।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.96 eV"},{"key":"b","text":"0.4 eV"},{"key":"c","text":"620000 eV"},{"key":"d","text":"2.48 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = hc/λ = 1240/500।
≈ 2.48 eV।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **খ:** E = hc/λ।
- **গ:** ভাগ হবে।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.32 eV"},{"key":"b","text":"6.2 eV"},{"key":"c","text":"496000 eV"},{"key":"d","text":"3.1 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$400 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = hc/λ = 1240/400।
≈ 3.1 eV।

অন্যগুলো কেন নয়:
- **ক:** E = hc/λ।
- **খ:** সূত্র আবার দেখো।
- **গ:** ভাগ হবে।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"744000 eV"},{"key":"b","text":"4.13 eV"},{"key":"c","text":"0.48 eV"},{"key":"d","text":"2.07 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$600 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = hc/λ = 1240/600।
≈ 2.07 eV।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** সূত্র আবার দেখো।
- **গ:** E = hc/λ।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.96 eV"},{"key":"b","text":"620000 eV"},{"key":"c","text":"0.4 eV"},{"key":"d","text":"2.48 eV"}]$j$::jsonb, 'engine:HP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$500 nm তরঙ্গদৈর্ঘ্যের একটি ফোটনের শক্তি কত eV? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = hc/λ = 1240/500।
≈ 2.48 eV।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **খ:** ভাগ হবে।
- **গ:** E = hc/λ।

> কম তরঙ্গদৈর্ঘ্য → বেশি শক্তি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.6.t001', pg_temp.tid('phy2', 8, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.6.t001","topic":6,"level":2,"vars":{"V":{"set":[25,100,150,400]}},"variants":[{"stems":["{V} V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)"],"answer":"1.227/sqrt(V)","format":"sig3","positive":true,"distractors":[{"expr":"1.227/V","why":"√V দিয়ে ভাগ।"},{"expr":"1.227*sqrt(V)","why":"ভাগ হবে।"},{"expr":"1.227/sqrt(2*V)","why":"সূত্রে √V।"}],"solution":["λ = h/√(2meV) ≈ 1.227/√{V} nm।","≈ {=1.227/sqrt(V)|sig3} nm।"],"unit":"nm"}],"concept":["ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.123 nm"},{"key":"b","text":"0.0123 nm"},{"key":"c","text":"12.3 nm"},{"key":"d","text":"0.0868 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$100 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√100 nm।
≈ 0.123 nm।

অন্যগুলো কেন নয়:
- **খ:** √V দিয়ে ভাগ।
- **গ:** ভাগ হবে।
- **ঘ:** সূত্রে √V।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0434 nm"},{"key":"b","text":"0.00307 nm"},{"key":"c","text":"0.0614 nm"},{"key":"d","text":"24.5 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$400 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√400 nm।
≈ 0.0614 nm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে √V।
- **খ:** √V দিয়ে ভাগ।
- **ঘ:** ভাগ হবে।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.14 nm"},{"key":"b","text":"0.174 nm"},{"key":"c","text":"0.245 nm"},{"key":"d","text":"0.0491 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√25 nm।
≈ 0.245 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** সূত্রে √V।
- **ঘ:** √V দিয়ে ভাগ।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.14 nm"},{"key":"b","text":"0.245 nm"},{"key":"c","text":"0.0491 nm"},{"key":"d","text":"0.174 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√25 nm।
≈ 0.245 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **গ:** √V দিয়ে ভাগ।
- **ঘ:** সূত্রে √V।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 nm"},{"key":"b","text":"0.0708 nm"},{"key":"c","text":"0.1 nm"},{"key":"d","text":"0.00818 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√150 nm।
≈ 0.1 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** সূত্রে √V।
- **ঘ:** √V দিয়ে ভাগ।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0614 nm"},{"key":"b","text":"24.5 nm"},{"key":"c","text":"0.00307 nm"},{"key":"d","text":"0.0434 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$400 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√400 nm।
≈ 0.0614 nm।

অন্যগুলো কেন নয়:
- **খ:** ভাগ হবে।
- **গ:** √V দিয়ে ভাগ।
- **ঘ:** সূত্রে √V।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.174 nm"},{"key":"b","text":"0.245 nm"},{"key":"c","text":"6.14 nm"},{"key":"d","text":"0.0491 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√25 nm।
≈ 0.245 nm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে √V।
- **গ:** ভাগ হবে।
- **ঘ:** √V দিয়ে ভাগ।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 nm"},{"key":"b","text":"0.00818 nm"},{"key":"c","text":"0.1 nm"},{"key":"d","text":"0.0708 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√150 nm।
≈ 0.1 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** √V দিয়ে ভাগ।
- **ঘ:** সূত্রে √V।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.245 nm"},{"key":"b","text":"0.0491 nm"},{"key":"c","text":"0.174 nm"},{"key":"d","text":"6.14 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$25 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√25 nm।
≈ 0.245 nm।

অন্যগুলো কেন নয়:
- **খ:** √V দিয়ে ভাগ।
- **গ:** সূত্রে √V।
- **ঘ:** ভাগ হবে।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 nm"},{"key":"b","text":"0.00818 nm"},{"key":"c","text":"0.0708 nm"},{"key":"d","text":"0.1 nm"}]$j$::jsonb, 'engine:HP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$150 V বিভব পার্থক্যে ত্বরিত একটি ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত nm? (λ = 1.227/√V nm)$j$ and x.source_note = 'engine:HP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = h/√(2meV) ≈ 1.227/√150 nm।
≈ 0.1 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** √V দিয়ে ভাগ।
- **গ:** সূত্রে √V।

> ভরবেগ বাড়লে দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.6.t002', pg_temp.tid('phy2', 8, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.8.6.t002","topic":6,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["একটি কণার বেগ {k} গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?"],"answer":"1/k","format":"frac","positive":true,"distractors":[{"expr":"k","why":"λ = h/mv।"},{"expr":"1/(k*k)","why":"λ ∝ 1/v।"},{"expr":"k*k","why":"λ ∝ 1/v।"}],"solution":["λ = h/(mv) ∝ 1/v।","→ 1/{k} গুণ।"]}],"concept":["দ্য ব্রগলি: λ = h/p।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **খ:** λ ∝ 1/v।
- **গ:** λ = h/mv।
- **ঘ:** λ ∝ 1/v।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** λ ∝ 1/v।
- **গ:** λ = h/mv।
- **ঘ:** λ ∝ 1/v।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** λ = h/mv।
- **ঘ:** λ ∝ 1/v।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** λ ∝ 1/v।
- **গ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** λ ∝ 1/v।
- **ঘ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 2 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/2 গুণ।

অন্যগুলো কেন নয়:
- **খ:** λ ∝ 1/v।
- **গ:** λ ∝ 1/v।
- **ঘ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** λ ∝ 1/v।
- **গ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 3 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/3 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** λ ∝ 1/v।
- **ঘ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 4 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 4 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **খ:** A common slip value — recheck each step.
- **ঘ:** λ = h/mv।

> দ্য ব্রগলি: λ = h/p।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণার বেগ 4 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"4"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP2.8.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণার বেগ 4 গুণ করলে (অনাপেক্ষিক) দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.8.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = h/(mv) ∝ 1/v।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** λ ∝ 1/v।
- **গ:** λ = h/mv।
- **ঘ:** A common slip value — recheck each step.

> দ্য ব্রগলি: λ = h/p।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.7.t001', pg_temp.tid('phy2', 8, 7), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.8.7.t001","topic":7,"level":3,"vars":{"dx":{"set":[1,2,5]}},"variants":[{"stems":["একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা {dx}×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)"],"answer":"1.055e-34/2/(dx*1e-10)/1e-25","format":"r2","positive":true,"distractors":[{"expr":"1.055e-34/(dx*1e-10)/1e-25","why":"ħ/2 নিতে হবে।"},{"expr":"6.63e-34/(dx*1e-10)/1e-25","why":"ħ = h/2π।"},{"expr":"1.055e-34*2/(dx*1e-10)/1e-25","why":"ħ/2।"}],"solution":["Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × {dx}×10⁻¹⁰)।","≈ {=1.055e-34/2/(dx*1e-10)/1e-25|r2}×10⁻²⁵ kg·m/s।"]}],"concept":["অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1.05"},{"key":"b","text":"13.26"},{"key":"c","text":"2.11"},{"key":"d","text":"4.22"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 5×10⁻¹⁰)।
≈ 1.05×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** ħ = h/2π।
- **গ:** ħ/2 নিতে হবে।
- **ঘ:** ħ/2।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 1×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"66.3"},{"key":"b","text":"5.28"},{"key":"c","text":"10.55"},{"key":"d","text":"21.1"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 1×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 1×10⁻¹⁰)।
≈ 5.28×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ = h/2π।
- **গ:** ħ/2 নিতে হবে।
- **ঘ:** ħ/2।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"5.28"},{"key":"b","text":"10.55"},{"key":"c","text":"33.15"},{"key":"d","text":"2.64"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 2×10⁻¹⁰)।
≈ 2.64×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ/2 নিতে হবে।
- **খ:** ħ/2।
- **গ:** ħ = h/2π।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2.64"},{"key":"b","text":"10.55"},{"key":"c","text":"33.15"},{"key":"d","text":"5.28"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 2×10⁻¹⁰)।
≈ 2.64×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** ħ/2।
- **গ:** ħ = h/2π।
- **ঘ:** ħ/2 নিতে হবে।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4.22"},{"key":"b","text":"2.11"},{"key":"c","text":"1.05"},{"key":"d","text":"13.26"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 5×10⁻¹⁰)।
≈ 1.05×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ/2।
- **খ:** ħ/2 নিতে হবে।
- **ঘ:** ħ = h/2π।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"33.15"},{"key":"b","text":"2.64"},{"key":"c","text":"10.55"},{"key":"d","text":"5.28"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 2×10⁻¹⁰)।
≈ 2.64×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ = h/2π।
- **গ:** ħ/2।
- **ঘ:** ħ/2 নিতে হবে।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"33.15"},{"key":"b","text":"5.28"},{"key":"c","text":"10.55"},{"key":"d","text":"2.64"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 2×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 2×10⁻¹⁰)।
≈ 2.64×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ = h/2π।
- **খ:** ħ/2 নিতে হবে।
- **গ:** ħ/2।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"13.26"},{"key":"b","text":"4.22"},{"key":"c","text":"1.05"},{"key":"d","text":"2.11"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 5×10⁻¹⁰)।
≈ 1.05×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ = h/2π।
- **খ:** ħ/2।
- **ঘ:** ħ/2 নিতে হবে।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 1×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"21.1"},{"key":"b","text":"66.3"},{"key":"c","text":"5.28"},{"key":"d","text":"10.55"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 1×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 1×10⁻¹⁰)।
≈ 5.28×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **ক:** ħ/2।
- **খ:** ħ = h/2π।
- **ঘ:** ħ/2 নিতে হবে।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1.05"},{"key":"b","text":"13.26"},{"key":"c","text":"4.22"},{"key":"d","text":"2.11"}]$j$::jsonb, 'engine:HP2.8.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 7) and not exists (select 1 from questions x where x.body = $j$একটি ইলেকট্রনের অবস্থানের অনিশ্চয়তা 5×10⁻¹⁰ m। ভরবেগের ন্যূনতম অনিশ্চয়তা কত ×10⁻²⁵ kg·m/s? (ħ = 1.055×10⁻³⁴ J·s, Δx Δp ≥ ħ/2)$j$ and x.source_note = 'engine:HP2.8.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2 × 5×10⁻¹⁰)।
≈ 1.05×10⁻²⁵ kg·m/s।

অন্যগুলো কেন নয়:
- **খ:** ħ = h/2π।
- **গ:** ħ/2।
- **ঘ:** ħ/2 নিতে হবে।

> অবস্থান ও ভরবেগ একসাথে নিখুঁতভাবে জানা অসম্ভব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.5.p001', pg_temp.tid('phy2', 8, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.8.5.p001","topic":5,"level":2,"stems":{"pick_true":["ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?"],"pick_false":["ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।","why":"বেশি ফোটন।"},{"text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।","why":"hf − W।"},{"text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।","why":"যত তীব্রই হোক।"},{"text":"নিঃসরণ প্রায় তাৎক্ষণিক।","why":"কোনো বিলম্ব নেই।"}],"false":[{"text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।","why":"সংখ্যা বাড়ে, শক্তি নয়।"},{"text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।","why":"সূচন কম্পাঙ্ক লাগে।"},{"text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।","why":"কণা ধর্ম।"},{"text":"নিঃসরণে কয়েক মিনিট সময় লাগে।","why":"তাৎক্ষণিক।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"b","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"},{"key":"c","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"d","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যত তীব্রই হোক।

অন্যগুলো কেন নয়:
- **ক:** False: সূচন কম্পাঙ্ক লাগে।
- **খ:** False: তাৎক্ষণিক।
- **ঘ:** False: কণা ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"b","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"c","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"d","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: কণা ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** True: যত তীব্রই হোক।
- **খ:** True: hf − W।
- **ঘ:** True: বেশি ফোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"b","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"c","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"},{"key":"d","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: hf − W।

অন্যগুলো কেন নয়:
- **ক:** False: সংখ্যা বাড়ে, শক্তি নয়।
- **গ:** False: তাৎক্ষণিক।
- **ঘ:** False: কণা ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"},{"key":"b","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"c","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"d","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সূচন কম্পাঙ্ক লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: বেশি ফোটন।
- **খ:** True: কোনো বিলম্ব নেই।
- **ঘ:** True: যত তীব্রই হোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"b","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"c","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"d","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: কণা ধর্ম।

অন্যগুলো কেন নয়:
- **ক:** True: যত তীব্রই হোক।
- **খ:** True: কোনো বিলম্ব নেই।
- **ঘ:** True: বেশি ফোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"b","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"c","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"d","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সংখ্যা বাড়ে, শক্তি নয়।

অন্যগুলো কেন নয়:
- **ক:** True: কোনো বিলম্ব নেই।
- **খ:** True: যত তীব্রই হোক।
- **ঘ:** True: hf − W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"b","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"c","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"d","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সংখ্যা বাড়ে, শক্তি নয়।

অন্যগুলো কেন নয়:
- **ক:** True: যত তীব্রই হোক।
- **গ:** True: কোনো বিলম্ব নেই।
- **ঘ:** True: hf − W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"b","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"},{"key":"c","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"d","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সূচন কম্পাঙ্ক লাগে।

অন্যগুলো কেন নয়:
- **খ:** True: বেশি ফোটন।
- **গ:** True: hf − W।
- **ঘ:** True: কোনো বিলম্ব নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"b","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"c","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"d","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কোনো বিলম্ব নেই।

অন্যগুলো কেন নয়:
- **খ:** False: কণা ধর্ম।
- **গ:** False: সংখ্যা বাড়ে, শক্তি নয়।
- **ঘ:** False: সূচন কম্পাঙ্ক লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"b","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"c","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"d","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সংখ্যা বাড়ে, শক্তি নয়।

অন্যগুলো কেন নয়:
- **খ:** True: কোনো বিলম্ব নেই।
- **গ:** True: যত তীব্রই হোক।
- **ঘ:** True: বেশি ফোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"b","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"c","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"},{"key":"d","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সূচন কম্পাঙ্ক লাগে।

অন্যগুলো কেন নয়:
- **খ:** True: hf − W।
- **গ:** True: বেশি ফোটন।
- **ঘ:** True: যত তীব্রই হোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"b","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"c","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"d","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কোনো বিলম্ব নেই।

অন্যগুলো কেন নয়:
- **খ:** False: সংখ্যা বাড়ে, শক্তি নয়।
- **গ:** False: সূচন কম্পাঙ্ক লাগে।
- **ঘ:** False: তাৎক্ষণিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"b","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"c","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"d","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: যত তীব্রই হোক।

অন্যগুলো কেন নয়:
- **খ:** False: সংখ্যা বাড়ে, শক্তি নয়।
- **গ:** False: কণা ধর্ম।
- **ঘ:** False: সূচন কম্পাঙ্ক লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"b","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"},{"key":"c","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"d","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: hf − W।

অন্যগুলো কেন নয়:
- **খ:** False: তাৎক্ষণিক।
- **গ:** False: সূচন কম্পাঙ্ক লাগে।
- **ঘ:** False: কণা ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"b","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"c","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"d","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যত তীব্রই হোক।

অন্যগুলো কেন নয়:
- **ক:** False: কণা ধর্ম।
- **খ:** False: সূচন কম্পাঙ্ক লাগে।
- **ঘ:** False: তাৎক্ষণিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিঃসরণ প্রায় তাৎক্ষণিক।"},{"key":"b","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"c","text":"নিঃসরণে কয়েক মিনিট সময় লাগে।"},{"key":"d","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: তাৎক্ষণিক।

অন্যগুলো কেন নয়:
- **ক:** True: কোনো বিলম্ব নেই।
- **খ:** True: hf − W।
- **ঘ:** True: যত তীব্রই হোক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"b","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"},{"key":"c","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"d","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বেশি ফোটন।

অন্যগুলো কেন নয়:
- **ক:** False: সূচন কম্পাঙ্ক লাগে।
- **খ:** False: সংখ্যা বাড়ে, শক্তি নয়।
- **গ:** False: কণা ধর্ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"b","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"},{"key":"c","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"d","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: বেশি ফোটন।

অন্যগুলো কেন নয়:
- **ক:** False: কণা ধর্ম।
- **গ:** False: সূচন কম্পাঙ্ক লাগে।
- **ঘ:** False: সংখ্যা বাড়ে, শক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফটোতড়িৎ ক্রিয়া আলোর তরঙ্গ ধর্ম প্রমাণ করে।"},{"key":"b","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"c","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"d","text":"তীব্রতা বাড়ালে সর্বোচ্চ গতিশক্তি বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: যত তীব্রই হোক।

অন্যগুলো কেন নয়:
- **ক:** False: কণা ধর্ম।
- **খ:** False: সূচন কম্পাঙ্ক লাগে।
- **ঘ:** False: সংখ্যা বাড়ে, শক্তি নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো কম্পাঙ্কের তীব্র আলোয় ইলেকট্রন বের হয়।"},{"key":"b","text":"সূচন কম্পাঙ্কের নিচে কোনো ইলেকট্রন নির্গত হয় না।"},{"key":"c","text":"সর্বোচ্চ গতিশক্তি আলোর কম্পাঙ্কের উপর নির্ভর করে।"},{"key":"d","text":"আলোর তীব্রতা বাড়ালে নির্গত ইলেকট্রনের সংখ্যা বাড়ে।"}]$j$::jsonb, 'engine:HP2.8.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$ফটোতড়িৎ ক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সূচন কম্পাঙ্ক লাগে।

অন্যগুলো কেন নয়:
- **খ:** True: যত তীব্রই হোক।
- **গ:** True: hf − W।
- **ঘ:** True: বেশি ফোটন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.1.p001', pg_temp.tid('phy2', 8, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.8.1.p001","topic":1,"level":2,"stems":{"pick_true":["আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?"],"pick_false":["আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।","why":"প্রথম স্বীকার্য।"},{"text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।","why":"দ্বিতীয় স্বীকার্য।"},{"text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।","why":"কাল দীর্ঘায়ন।"},{"text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।","why":"অসীম শক্তি লাগবে।"}],"false":[{"text":"চলমান দণ্ড লম্বা দেখায়।","why":"ছোট দেখায়।"},{"text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।","why":"করে না।"},{"text":"ত্বরিত কাঠামোও জড় কাঠামো।","why":"জড় কাঠামো ত্বরণহীন।"},{"text":"উচ্চ বেগে ভর কমে।","why":"বাড়ে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"b","text":"উচ্চ বেগে ভর কমে।"},{"key":"c","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"d","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** True: অসীম শক্তি লাগবে।
- **গ:** True: দ্বিতীয় স্বীকার্য।
- **ঘ:** True: কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"b","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"c","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"d","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ছোট দেখায়।

অন্যগুলো কেন নয়:
- **খ:** True: অসীম শক্তি লাগবে।
- **গ:** True: প্রথম স্বীকার্য।
- **ঘ:** True: দ্বিতীয় স্বীকার্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"b","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"c","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"d","text":"চলমান দণ্ড লম্বা দেখায়।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ছোট দেখায়।

অন্যগুলো কেন নয়:
- **ক:** True: কাল দীর্ঘায়ন।
- **খ:** True: দ্বিতীয় স্বীকার্য।
- **গ:** True: অসীম শক্তি লাগবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"b","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"c","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"d","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **ক:** True: অসীম শক্তি লাগবে।
- **খ:** True: প্রথম স্বীকার্য।
- **ঘ:** True: দ্বিতীয় স্বীকার্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"b","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"c","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"d","text":"উচ্চ বেগে ভর কমে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কাল দীর্ঘায়ন।

অন্যগুলো কেন নয়:
- **খ:** False: করে না।
- **গ:** False: জড় কাঠামো ত্বরণহীন।
- **ঘ:** False: বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উচ্চ বেগে ভর কমে।"},{"key":"b","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"c","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"d","text":"ত্বরিত কাঠামোও জড় কাঠামো।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রথম স্বীকার্য।

অন্যগুলো কেন নয়:
- **ক:** False: বাড়ে।
- **খ:** False: ছোট দেখায়।
- **ঘ:** False: জড় কাঠামো ত্বরণহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"b","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"c","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"d","text":"চলমান দণ্ড লম্বা দেখায়।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কাল দীর্ঘায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: জড় কাঠামো ত্বরণহীন।
- **গ:** False: করে না।
- **ঘ:** False: ছোট দেখায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"b","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"c","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কাল দীর্ঘায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: ছোট দেখায়।
- **খ:** False: জড় কাঠামো ত্বরণহীন।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"b","text":"উচ্চ বেগে ভর কমে।"},{"key":"c","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"d","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** True: অসীম শক্তি লাগবে।
- **গ:** True: প্রথম স্বীকার্য।
- **ঘ:** True: কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"b","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"c","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **ক:** True: প্রথম স্বীকার্য।
- **খ:** True: অসীম শক্তি লাগবে।
- **গ:** True: কাল দীর্ঘায়ন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"b","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"c","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"d","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **খ:** True: প্রথম স্বীকার্য।
- **গ:** True: অসীম শক্তি লাগবে।
- **ঘ:** True: দ্বিতীয় স্বীকার্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উচ্চ বেগে ভর কমে।"},{"key":"b","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"c","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"d","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বাড়ে।

অন্যগুলো কেন নয়:
- **খ:** True: অসীম শক্তি লাগবে।
- **গ:** True: দ্বিতীয় স্বীকার্য।
- **ঘ:** True: প্রথম স্বীকার্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"b","text":"উচ্চ বেগে ভর কমে।"},{"key":"c","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বিতীয় স্বীকার্য।

অন্যগুলো কেন নয়:
- **খ:** False: বাড়ে।
- **গ:** False: জড় কাঠামো ত্বরণহীন।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উচ্চ বেগে ভর কমে।"},{"key":"b","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"c","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কাল দীর্ঘায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: বাড়ে।
- **খ:** False: জড় কাঠামো ত্বরণহীন।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"b","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"c","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"d","text":"উচ্চ বেগে ভর কমে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অসীম শক্তি লাগবে।

অন্যগুলো কেন নয়:
- **ক:** False: জড় কাঠামো ত্বরণহীন।
- **গ:** False: ছোট দেখায়।
- **ঘ:** False: বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"b","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"c","text":"উচ্চ বেগে ভর কমে।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রথম স্বীকার্য।

অন্যগুলো কেন নয়:
- **খ:** False: ছোট দেখায়।
- **গ:** False: বাড়ে।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান দণ্ড লম্বা দেখায়।"},{"key":"b","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"c","text":"উচ্চ বেগে ভর কমে।"},{"key":"d","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কাল দীর্ঘায়ন।

অন্যগুলো কেন নয়:
- **ক:** False: ছোট দেখায়।
- **খ:** False: করে না।
- **গ:** False: বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"b","text":"সব জড় প্রসঙ্গ কাঠামোতে পদার্থবিজ্ঞানের সূত্র একই।"},{"key":"c","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"d","text":"উচ্চ বেগে ভর কমে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** True: কাল দীর্ঘায়ন।
- **খ:** True: প্রথম স্বীকার্য।
- **গ:** True: দ্বিতীয় স্বীকার্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"},{"key":"b","text":"ত্বরিত কাঠামোও জড় কাঠামো।"},{"key":"c","text":"উচ্চ বেগে ভর কমে।"},{"key":"d","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বিতীয় স্বীকার্য।

অন্যগুলো কেন নয়:
- **খ:** False: জড় কাঠামো ত্বরণহীন।
- **গ:** False: বাড়ে।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো বস্তুর বেগ আলোর বেগে পৌঁছাতে পারে না।"},{"key":"b","text":"আলোর বেগ উৎসের বেগের উপর নির্ভর করে।"},{"key":"c","text":"চলমান ঘড়ি স্থির পর্যবেক্ষকের কাছে ধীরে চলে।"},{"key":"d","text":"শূন্যস্থানে আলোর বেগ সব পর্যবেক্ষকের কাছে সমান।"}]$j$::jsonb, 'engine:HP2.8.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 1) and not exists (select 1 from questions x where x.body = $j$আপেক্ষিকতার বিশেষ তত্ত্ব সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.8.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **ক:** True: অসীম শক্তি লাগবে।
- **গ:** True: কাল দীর্ঘায়ন।
- **ঘ:** True: দ্বিতীয় স্বীকার্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.8.4.q001', pg_temp.tid('phy2', 8, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.8.4.q001","topic":4,"level":2,"stems":["কৃষ্ণবস্তুর তাপমাত্রা বাড়লে সর্বোচ্চ বিকিরণের তরঙ্গদৈর্ঘ্য —"],"options":["কমে","বাড়ে","অপরিবর্তিত থাকে","শূন্য হয়"],"answer":0,"why_wrong":{"1":"ভীনের সূত্রে উল্টো।","2":"λmax T = ধ্রুবক।","3":"সসীম মান।"},"explanation":["ভীনের সরণ সূত্র: λmax T = 2.9×10⁻³ m·K।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৃষ্ণবস্তুর তাপমাত্রা বাড়লে সর্বোচ্চ বিকিরণের তরঙ্গদৈর্ঘ্য —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কমে"},{"key":"b","text":"শূন্য হয়"},{"key":"c","text":"অপরিবর্তিত থাকে"},{"key":"d","text":"বাড়ে"}]$j$::jsonb, 'engine:HP2.8.4.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$কৃষ্ণবস্তুর তাপমাত্রা বাড়লে সর্বোচ্চ বিকিরণের তরঙ্গদৈর্ঘ্য —$j$ and x.source_note = 'engine:HP2.8.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভীনের সরণ সূত্র: λmax T = 2.9×10⁻³ m·K।

অন্যগুলো কেন নয়:
- **খ:** সসীম মান।
- **গ:** λmax T = ধ্রুবক।
- **ঘ:** ভীনের সূত্রে উল্টো।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ফটোসেলের ক্যাথোডের কার্যাপেক্ষক 2.2 eV। এর উপর প্রথমে 400 nm এবং পরে 700 nm তরঙ্গদৈর্ঘ্যের আলো ফেলা হলো। (hc = 1240 eV·nm)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ফটোসেলের ক্যাথোডের কার্যাপেক্ষক 2.2 eV। এর উপর প্রথমে 400 nm এবং পরে 700 nm তরঙ্গদৈর্ঘ্যের আলো ফেলা হলো। (hc = 1240 eV·nm)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কার্যাপেক্ষক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ধাতুর পৃষ্ঠ থেকে একটি ইলেকট্রনকে মুক্ত করতে প্রয়োজনীয় ন্যূনতম শক্তি।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$আলোর তীব্রতা বাড়ালে ফটো-ইলেকট্রনের সর্বোচ্চ গতিশক্তি বাড়ে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তীব্রতা মানে ফোটনের সংখ্যা; প্রতিটি ফোটনের শক্তি hf অপরিবর্তিত, তাই প্রতিটি ইলেকট্রন সমান সর্বোচ্চ শক্তি পায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$400 nm আলোর জন্য নির্গত ইলেকট্রনের সর্বোচ্চ গতিশক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = 1240/400 = 3.1 eV; Kmax = 3.1 − 2.2 = 0.9 eV।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$700 nm আলো দিয়ে ফটোসেল চালু হবে কি না এবং নিবৃত্তি বিভব কত লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$700 nm এ E = 1.77 eV < 2.2 eV — কোনো ইলেকট্রন বের হবে না (সূচন তরঙ্গদৈর্ঘ্য 564 nm)। 400 nm এর জন্য নিবৃত্তি বিভব 0.9 V।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$পৃথিবী থেকে একটি মহাকাশযান 0.8c বেগে একটি নক্ষত্রের দিকে যাত্রা করল, যা পৃথিবী থেকে 8 আলোকবর্ষ দূরে। যানের নভোচারীর বয়স যাত্রার শুরুতে 30 বছর এবং পৃথিবীতে তার যমজ ভাই রয়ে গেল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$পৃথিবী থেকে একটি মহাকাশযান 0.8c বেগে একটি নক্ষত্রের দিকে যাত্রা করল, যা পৃথিবী থেকে 8 আলোকবর্ষ দূরে। যানের নভোচারীর বয়স যাত্রার শুরুতে 30 বছর এবং পৃথিবীতে তার যমজ ভাই রয়ে গেল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$জড় প্রসঙ্গ কাঠামো কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে কাঠামোয় নিউটনের প্রথম সূত্র খাটে; স্থির বা সমবেগে চলমান কাঠামো।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দৈনন্দিন জীবনে কাল দীর্ঘায়ন টের পাওয়া যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দৈনন্দিন বেগ আলোর বেগের তুলনায় নগণ্য; √(1 − v²/c²) প্রায় 1।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পৃথিবীর হিসাবে নক্ষত্রে পৌঁছাতে কত সময় লাগবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$t = 8/0.8 = 10 বছর।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$নক্ষত্রে পৌঁছানোর সময় দুই যমজের বয়স কত হবে এবং নভোচারীর কাছে দূরত্ব কত মনে হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যানের ঘড়িতে t₀ = 10 × 0.6 = 6 বছর → নভোচারীর বয়স 36, পৃথিবীর ভাইয়ের 40। নভোচারীর কাছে দূরত্ব সংকুচিত: 8 × 0.6 = 4.8 আলোকবর্ষ (4.8/0.8 = 6 বছর — সঙ্গতিপূর্ণ)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সূর্য প্রতি সেকেন্ডে 3.8×10²⁶ J শক্তি বিকিরণ করে। একটি পারমাণবিক বিদ্যুৎকেন্দ্রে প্রতিদিন ইউরেনিয়ামের 1 g ভর শক্তিতে রূপান্তরিত হয়। (c = 3×10⁸ m/s)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সূর্য প্রতি সেকেন্ডে 3.8×10²⁶ J শক্তি বিকিরণ করে। একটি পারমাণবিক বিদ্যুৎকেন্দ্রে প্রতিদিন ইউরেনিয়ামের 1 g ভর শক্তিতে রূপান্তরিত হয়। (c = 3×10⁸ m/s)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ভর-শক্তি সমতুল্যতা নীতি কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভর ও শক্তি পরস্পর রূপান্তরযোগ্য; E = mc²।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রাসায়নিক বিক্রিয়ায় ভরের পরিবর্তন সাধারণত টের পাওয়া যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রাসায়নিক শক্তি অতি সামান্য; E/c² দিয়ে ভাগ করলে ভরের পরিবর্তন মাপার অযোগ্য ক্ষুদ্র।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সূর্য প্রতি সেকেন্ডে কত ভর হারায় নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δm = E/c² = 3.8×10²⁶/9×10¹⁶ ≈ 4.22×10⁹ kg।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বিদ্যুৎকেন্দ্রটির কার্যকর ক্ষমতা নির্ণয় করো এবং 30% দক্ষতায় কত মেগাওয়াট বিদ্যুৎ পাওয়া যাবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = 10⁻³ × 9×10¹⁶ = 9×10¹³ J/দিন; P = 9×10¹³/86400 ≈ 1042 MW (তাপীয়); বিদ্যুৎ ≈ 0.3 × 1042 ≈ 312 MW।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ইলেকট্রন অণুবীক্ষণ যন্ত্রে ইলেকট্রনকে 10 kV বিভব পার্থক্যে ত্বরিত করা হয়। সাধারণ আলোক অণুবীক্ষণে 500 nm আলো ব্যবহৃত হয়। (h = 6.63×10⁻³⁴ J·s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ইলেকট্রন অণুবীক্ষণ যন্ত্রে ইলেকট্রনকে 10 kV বিভব পার্থক্যে ত্বরিত করা হয়। সাধারণ আলোক অণুবীক্ষণে 500 nm আলো ব্যবহৃত হয়। (h = 6.63×10⁻³⁴ J·s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গতিশীল কণার সাথে সংশ্লিষ্ট তরঙ্গের তরঙ্গদৈর্ঘ্য λ = h/p।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ক্রিকেট বলের তরঙ্গধর্ম দেখা যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বলের ভরবেগ বিশাল, λ = h/p এতই ক্ষুদ্র (~10⁻³⁴ m) যে অপবর্তন বা ব্যতিচার পর্যবেক্ষণযোগ্য নয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 10⁴) ≈ 5.4×10⁻²³ kg·m/s; λ = h/p ≈ 12.29 pm।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আলোক অণুবীক্ষণের তুলনায় ইলেকট্রন অণুবীক্ষণে কত ছোট বস্তু দেখা সম্ভব — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিভেদন ক্ষমতা তরঙ্গদৈর্ঘ্যের ব্যস্তানুপাতিক: 500 nm/12.29 pm ≈ 41000 গুণ ছোট বিস্তারিত দেখা সম্ভব — ভাইরাস, অণুর গঠন।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কামারের চুল্লিতে লোহার দণ্ড গরম করলে প্রথমে লাল, পরে কমলা ও সাদা হয়। সূর্যের পৃষ্ঠ থেকে সর্বোচ্চ বিকিরণ 500 nm তরঙ্গদৈর্ঘ্যে ঘটে। (ভীনের ধ্রুবক b = 2.9×10⁻³ m·K, h = 6.63×10⁻³⁴ J·s)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কামারের চুল্লিতে লোহার দণ্ড গরম করলে প্রথমে লাল, পরে কমলা ও সাদা হয়। সূর্যের পৃষ্ঠ থেকে সর্বোচ্চ বিকিরণ 500 nm তরঙ্গদৈর্ঘ্যে ঘটে। (ভীনের ধ্রুবক b = 2.9×10⁻³ m·K, h = 6.63×10⁻³⁴ J·s)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কৃষ্ণবস্তু কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে বস্তু তার উপর আপতিত সব তরঙ্গদৈর্ঘ্যের বিকিরণ সম্পূর্ণ শোষণ করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$গরম লোহার রং তাপমাত্রার সাথে বদলায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভীনের সূত্র অনুযায়ী তাপমাত্রা বাড়লে সর্বোচ্চ বিকিরণের তরঙ্গদৈর্ঘ্য কমে, লাল থেকে ছোট তরঙ্গদৈর্ঘ্যের দিকে সরে।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সূর্যের পৃষ্ঠের তাপমাত্রা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = b/λmax = 2.9×10⁻³/500×10⁻⁹ = 5800 K।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$500 nm ফোটনের শক্তি নির্ণয় করো এবং প্ল্যাঙ্কের কোয়ান্টাম ধারণা ছাড়া কৃষ্ণবস্তুর বর্ণালী কেন ব্যাখ্যা করা যেত না — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = hc/λ = 6.63×10⁻³⁴ × 3×10⁸/5×10⁻⁷ ≈ 3.98×10⁻¹⁹ J (≈ 2.48 eV)। চিরায়ত তত্ত্বে ক্ষুদ্র তরঙ্গদৈর্ঘ্যে শক্তি অসীম হতো (অতিবেগুনি বিপর্যয়); শক্তি hf এর গুচ্ছে নির্গত হয় ধরলে উচ্চ কম্পাঙ্কে বিকিরণ কমে যায় — পর্যবেক্ষণের সাথে মেলে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 8, 7); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পরমাণুর নিউক্লিয়াসের ব্যাস প্রায় 10⁻¹⁴ m। একটি ছাত্র দাবি করল যে ইলেকট্রন নিউক্লিয়াসের ভেতরে থাকতে পারে। (h = 6.63×10⁻³⁴ J·s, ħ = 1.055×10⁻³⁴ J·s, ইলেকট্রনের ভর 9.1×10⁻³¹ kg)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পরমাণুর নিউক্লিয়াসের ব্যাস প্রায় 10⁻¹⁴ m। একটি ছাত্র দাবি করল যে ইলেকট্রন নিউক্লিয়াসের ভেতরে থাকতে পারে। (h = 6.63×10⁻³⁴ J·s, ħ = 1.055×10⁻³⁴ J·s, ইলেকট্রনের ভর 9.1×10⁻³¹ kg)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 8, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$হাইজেনবার্গের অনিশ্চয়তা নীতি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো কণার অবস্থান ও ভরবেগ একই সাথে নিখুঁতভাবে নির্ণয় করা যায় না: Δx Δp ≥ ħ/2।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দৈনন্দিন বস্তুর ক্ষেত্রে অনিশ্চয়তা নীতি টের পাওয়া যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ħ অতি ক্ষুদ্র; বড় ভরে বেগের অনিশ্চয়তা নগণ্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$নিউক্লিয়াসে আবদ্ধ ইলেকট্রনের ভরবেগের ন্যূনতম অনিশ্চয়তা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δp ≥ ħ/(2Δx) = 1.055×10⁻³⁴/(2×10⁻¹⁴) ≈ 5.28×10⁻²¹ kg·m/s।$s$::text), null);
  tid := pg_temp.tid('phy2', 8, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$এই ভরবেগের সাথে সংশ্লিষ্ট শক্তি হিসাব করে ছাত্রের দাবির যৌক্তিকতা বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$p ≈ 5.3×10⁻²¹ হলে pc ≈ 5.3×10⁻²¹ × 3×10⁸ ≈ 1.6×10⁻¹² J ≈ 10 MeV (আপেক্ষিক; mc² = 0.51 MeV এর অনেক বেশি)। β-ক্ষয়ে নির্গত ইলেকট্রনের শক্তি কয়েক MeV এর কম এবং নিউক্লিয়াস এমন ইলেকট্রন ধরে রাখতে পারে না — দাবিটি অযৌক্তিক।$s$::text), null);
end $do$;
