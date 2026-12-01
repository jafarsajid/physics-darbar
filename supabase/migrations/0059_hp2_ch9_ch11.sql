-- HSC Physics 2nd paper ch9 (atomic & nuclear), ch10 (semiconductors & electronics), ch11 (astronomy): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.1.t001', pg_temp.tid('phy2', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.1.t001","topic":1,"level":2,"vars":{"n":{"set":[1,2,3,4]}},"variants":[{"stems":["হাইড্রোজেন পরমাণুর n = {n} কক্ষপথে ইলেকট্রনের শক্তি কত eV?"],"answer":"-13.6/(n*n)","format":"r2","positive":false,"distractors":[{"expr":"-13.6/n","why":"Eₙ = −13.6/n²।"},{"expr":"13.6/(n*n)","why":"আবদ্ধ অবস্থার শক্তি ঋণাত্মক।"},{"expr":"-13.6*n*n","why":"n² দিয়ে ভাগ।"}],"solution":["Eₙ = −13.6/n² = −13.6/{=n*n}।","≈ {=-13.6/(n*n)|r2} eV।"],"unit":"eV"}],"concept":["n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.4 eV"},{"key":"b","text":"−54.4 eV"},{"key":"c","text":"−3.4 eV"},{"key":"d","text":"−6.8 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/4।
≈ −3.4 eV।

অন্যগুলো কেন নয়:
- **ক:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **খ:** n² দিয়ে ভাগ।
- **ঘ:** Eₙ = −13.6/n²।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−122.4 eV"},{"key":"b","text":"−1.51 eV"},{"key":"c","text":"−4.53 eV"},{"key":"d","text":"1.51 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/9।
≈ −1.51 eV।

অন্যগুলো কেন নয়:
- **ক:** n² দিয়ে ভাগ।
- **গ:** Eₙ = −13.6/n²।
- **ঘ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13.6 eV"},{"key":"b","text":"−13.6 eV"},{"key":"c","text":"−27.2 eV"},{"key":"d","text":"−6.8 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/1।
≈ −13.6 eV।

অন্যগুলো কেন নয়:
- **ক:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4.53 eV"},{"key":"b","text":"−1.51 eV"},{"key":"c","text":"−122.4 eV"},{"key":"d","text":"1.51 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/9।
≈ −1.51 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ = −13.6/n²।
- **গ:** n² দিয়ে ভাগ।
- **ঘ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1.51 eV"},{"key":"b","text":"−122.4 eV"},{"key":"c","text":"1.51 eV"},{"key":"d","text":"−4.53 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/9।
≈ −1.51 eV।

অন্যগুলো কেন নয়:
- **খ:** n² দিয়ে ভাগ।
- **গ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **ঘ:** Eₙ = −13.6/n²।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−27.2 eV"},{"key":"b","text":"−13.6 eV"},{"key":"c","text":"−6.8 eV"},{"key":"d","text":"13.6 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/1।
≈ −13.6 eV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3.4 eV"},{"key":"b","text":"3.4 eV"},{"key":"c","text":"−54.4 eV"},{"key":"d","text":"−6.8 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/4।
≈ −3.4 eV।

অন্যগুলো কেন নয়:
- **খ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **গ:** n² দিয়ে ভাগ।
- **ঘ:** Eₙ = −13.6/n²।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4.53 eV"},{"key":"b","text":"1.51 eV"},{"key":"c","text":"−1.51 eV"},{"key":"d","text":"−122.4 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/9।
≈ −1.51 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ = −13.6/n²।
- **খ:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **ঘ:** n² দিয়ে ভাগ।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.51 eV"},{"key":"b","text":"−1.51 eV"},{"key":"c","text":"−122.4 eV"},{"key":"d","text":"−4.53 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/9।
≈ −1.51 eV।

অন্যগুলো কেন নয়:
- **ক:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **গ:** n² দিয়ে ভাগ।
- **ঘ:** Eₙ = −13.6/n²।

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13.6 eV"},{"key":"b","text":"−27.2 eV"},{"key":"c","text":"−13.6 eV"},{"key":"d","text":"−6.8 eV"}]$j$::jsonb, 'engine:HP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 1 কক্ষপথে ইলেকট্রনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Eₙ = −13.6/n² = −13.6/1।
≈ −13.6 eV।

অন্যগুলো কেন নয়:
- **ক:** আবদ্ধ অবস্থার শক্তি ঋণাত্মক।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> n বাড়লে শক্তি শূন্যের কাছে যায় (কম আবদ্ধ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.1.t002', pg_temp.tid('phy2', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.1.t002","topic":1,"level":2,"vars":{"n":{"set":[2,3,4,5]}},"variants":[{"stems":["হাইড্রোজেন পরমাণুর n = {n} কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)"],"answer":"0.053*n*n","format":"sig3","positive":true,"distractors":[{"expr":"0.053*n","why":"rₙ ∝ n²।"},{"expr":"0.053/(n*n)","why":"উচ্চ কক্ষপথ বড়।"},{"expr":"0.053*n*n*n","why":"n², n³ নয়।"}],"solution":["rₙ = r₁n² = 0.053 × {=n*n}।","≈ {=0.053*n*n|sig3} nm।"],"unit":"nm"}],"concept":["বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.159 nm"},{"key":"b","text":"0.00589 nm"},{"key":"c","text":"1.43 nm"},{"key":"d","text":"0.477 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 9।
≈ 0.477 nm।

অন্যগুলো কেন নয়:
- **ক:** rₙ ∝ n²।
- **খ:** উচ্চ কক্ষপথ বড়।
- **গ:** n², n³ নয়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.00212 nm"},{"key":"b","text":"0.265 nm"},{"key":"c","text":"6.63 nm"},{"key":"d","text":"1.33 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 25।
≈ 1.33 nm।

অন্যগুলো কেন নয়:
- **ক:** উচ্চ কক্ষপথ বড়।
- **খ:** rₙ ∝ n²।
- **গ:** n², n³ নয়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.159 nm"},{"key":"b","text":"0.477 nm"},{"key":"c","text":"1.43 nm"},{"key":"d","text":"0.00589 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 9।
≈ 0.477 nm।

অন্যগুলো কেন নয়:
- **ক:** rₙ ∝ n²।
- **গ:** n², n³ নয়।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 4 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.848 nm"},{"key":"b","text":"0.212 nm"},{"key":"c","text":"3.39 nm"},{"key":"d","text":"0.00331 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 4 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 16।
≈ 0.848 nm।

অন্যগুলো কেন নয়:
- **খ:** rₙ ∝ n²।
- **গ:** n², n³ নয়।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 4 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.848 nm"},{"key":"b","text":"3.39 nm"},{"key":"c","text":"0.212 nm"},{"key":"d","text":"0.00331 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 4 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 16।
≈ 0.848 nm।

অন্যগুলো কেন নয়:
- **খ:** n², n³ নয়।
- **গ:** rₙ ∝ n²।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.63 nm"},{"key":"b","text":"1.33 nm"},{"key":"c","text":"0.265 nm"},{"key":"d","text":"0.00212 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 25।
≈ 1.33 nm।

অন্যগুলো কেন নয়:
- **ক:** n², n³ নয়।
- **গ:** rₙ ∝ n²।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.33 nm"},{"key":"b","text":"0.00212 nm"},{"key":"c","text":"0.265 nm"},{"key":"d","text":"6.63 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 5 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 25।
≈ 1.33 nm।

অন্যগুলো কেন নয়:
- **খ:** উচ্চ কক্ষপথ বড়।
- **গ:** rₙ ∝ n²।
- **ঘ:** n², n³ নয়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.43 nm"},{"key":"b","text":"0.159 nm"},{"key":"c","text":"0.477 nm"},{"key":"d","text":"0.00589 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 9।
≈ 0.477 nm।

অন্যগুলো কেন নয়:
- **ক:** n², n³ নয়।
- **খ:** rₙ ∝ n²।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.106 nm"},{"key":"b","text":"0.212 nm"},{"key":"c","text":"0.424 nm"},{"key":"d","text":"0.0132 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 2 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 4।
≈ 0.212 nm।

অন্যগুলো কেন নয়:
- **ক:** rₙ ∝ n²।
- **গ:** n², n³ নয়।
- **ঘ:** উচ্চ কক্ষপথ বড়।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.477 nm"},{"key":"b","text":"0.00589 nm"},{"key":"c","text":"1.43 nm"},{"key":"d","text":"0.159 nm"}]$j$::jsonb, 'engine:HP2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর n = 3 কক্ষপথের ব্যাসার্ধ কত nm? (r₁ = 0.053 nm)$j$ and x.source_note = 'engine:HP2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$rₙ = r₁n² = 0.053 × 9।
≈ 0.477 nm।

অন্যগুলো কেন নয়:
- **খ:** উচ্চ কক্ষপথ বড়।
- **গ:** n², n³ নয়।
- **ঘ:** rₙ ∝ n²।

> বোর মডেল: rₙ ∝ n², Eₙ ∝ −1/n²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.2.t001', pg_temp.tid('phy2', 9, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.2.t001","topic":2,"level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[1,2]}},"variants":[{"stems":["হাইড্রোজেন পরমাণুর ইলেকট্রন n = {a} থেকে n = {b} কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?"],"answer":"13.6*(1/(b*b) - 1/(a*a))","format":"r2","positive":true,"distractors":[{"expr":"13.6/(a*a)","why":"দুই স্তরের পার্থক্য।"},{"expr":"13.6*(1/b - 1/a)","why":"n² নিতে হবে।"},{"expr":"13.6*(1/(b*b) + 1/(a*a))","why":"বিয়োগ হবে।"}],"solution":["ΔE = 13.6(1/{=b*b} − 1/{=a*a})।","≈ {=13.6*(1/(b*b)-1/(a*a))|r2} eV।"],"unit":"eV"}],"concept":["লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।"],"constraints":["a > b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.45 eV"},{"key":"b","text":"12.75 eV"},{"key":"c","text":"10.2 eV"},{"key":"d","text":"0.85 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/16)।
≈ 12.75 eV।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **গ:** n² নিতে হবে।
- **ঘ:** দুই স্তরের পার্থক্য।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.85 eV"},{"key":"b","text":"2.55 eV"},{"key":"c","text":"4.25 eV"},{"key":"d","text":"3.4 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16)।
≈ 2.55 eV।

অন্যগুলো কেন নয়:
- **ক:** দুই স্তরের পার্থক্য।
- **গ:** বিয়োগ হবে।
- **ঘ:** n² নিতে হবে।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 3 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.89 eV"},{"key":"b","text":"2.27 eV"},{"key":"c","text":"4.91 eV"},{"key":"d","text":"1.51 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 3 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/9)।
≈ 1.89 eV।

অন্যগুলো কেন নয়:
- **খ:** n² নিতে হবে।
- **গ:** বিয়োগ হবে।
- **ঘ:** দুই স্তরের পার্থক্য।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.75 eV"},{"key":"b","text":"0.85 eV"},{"key":"c","text":"10.2 eV"},{"key":"d","text":"14.45 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/16)।
≈ 12.75 eV।

অন্যগুলো কেন নয়:
- **খ:** দুই স্তরের পার্থক্য।
- **গ:** n² নিতে হবে।
- **ঘ:** বিয়োগ হবে।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.8 eV"},{"key":"b","text":"10.2 eV"},{"key":"c","text":"17 eV"},{"key":"d","text":"3.4 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/4)।
≈ 10.2 eV।

অন্যগুলো কেন নয়:
- **ক:** n² নিতে হবে।
- **গ:** বিয়োগ হবে।
- **ঘ:** দুই স্তরের পার্থক্য।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.4 eV"},{"key":"b","text":"2.55 eV"},{"key":"c","text":"0.85 eV"},{"key":"d","text":"4.25 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16)।
≈ 2.55 eV।

অন্যগুলো কেন নয়:
- **ক:** n² নিতে হবে।
- **গ:** দুই স্তরের পার্থক্য।
- **ঘ:** বিয়োগ হবে।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.4 eV"},{"key":"b","text":"0.85 eV"},{"key":"c","text":"2.55 eV"},{"key":"d","text":"4.25 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 4 থেকে n = 2 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16)।
≈ 2.55 eV।

অন্যগুলো কেন নয়:
- **ক:** n² নিতে হবে।
- **খ:** দুই স্তরের পার্থক্য।
- **ঘ:** বিয়োগ হবে।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 3 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.11 eV"},{"key":"b","text":"12.09 eV"},{"key":"c","text":"1.51 eV"},{"key":"d","text":"9.07 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 3 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/9)।
≈ 12.09 eV।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **গ:** দুই স্তরের পার্থক্য।
- **ঘ:** n² নিতে হবে।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17 eV"},{"key":"b","text":"10.2 eV"},{"key":"c","text":"6.8 eV"},{"key":"d","text":"3.4 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/4)।
≈ 10.2 eV।

অন্যগুলো কেন নয়:
- **ক:** বিয়োগ হবে।
- **গ:** n² নিতে হবে।
- **ঘ:** দুই স্তরের পার্থক্য।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10.2 eV"},{"key":"b","text":"17 eV"},{"key":"c","text":"6.8 eV"},{"key":"d","text":"3.4 eV"}]$j$::jsonb, 'engine:HP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রন n = 2 থেকে n = 1 কক্ষপথে নামলে নির্গত ফোটনের শক্তি কত eV?$j$ and x.source_note = 'engine:HP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/1 − 1/4)।
≈ 10.2 eV।

অন্যগুলো কেন নয়:
- **খ:** বিয়োগ হবে।
- **গ:** n² নিতে হবে।
- **ঘ:** দুই স্তরের পার্থক্য।

> লাইমান (n → 1) অতিবেগুনি, বামার (n → 2) দৃশ্যমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.2.t002', pg_temp.tid('phy2', 9, 2), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.9.2.t002","topic":2,"level":3,"vars":{"a":{"set":[3,4,5]}},"variants":[{"stems":["হাইড্রোজেনের বামার সিরিজে n = {a} থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)"],"answer":"1240/(13.6*(0.25 - 1/(a*a)))","format":"r0","positive":true,"distractors":[{"expr":"1240/(13.6*(1 - 1/(a*a)))","why":"বামার: n = 2 এ নামে।"},{"expr":"1240/(13.6/(a*a))","why":"দুই স্তরের পার্থক্য।"},{"expr":"13.6*(0.25 - 1/(a*a))*1240","why":"λ = hc/ΔE।"}],"solution":["ΔE = 13.6(1/4 − 1/{=a*a}) eV।","λ = 1240/ΔE ≈ {=1240/(13.6*(0.25-1/(a*a)))|r0} nm।"],"unit":"nm"}],"concept":["বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"486 nm"},{"key":"b","text":"3162 nm"},{"key":"c","text":"97 nm"},{"key":"d","text":"1459 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16) eV।
λ = 1240/ΔE ≈ 486 nm।

অন্যগুলো কেন নয়:
- **খ:** λ = hc/ΔE।
- **গ:** বামার: n = 2 এ নামে।
- **ঘ:** দুই স্তরের পার্থক্য।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"486 nm"},{"key":"b","text":"97 nm"},{"key":"c","text":"1459 nm"},{"key":"d","text":"3162 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16) eV।
λ = 1240/ΔE ≈ 486 nm।

অন্যগুলো কেন নয়:
- **খ:** বামার: n = 2 এ নামে।
- **গ:** দুই স্তরের পার্থক্য।
- **ঘ:** λ = hc/ΔE।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3162 nm"},{"key":"b","text":"1459 nm"},{"key":"c","text":"97 nm"},{"key":"d","text":"486 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16) eV।
λ = 1240/ΔE ≈ 486 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = hc/ΔE।
- **খ:** দুই স্তরের পার্থক্য।
- **গ:** বামার: n = 2 এ নামে।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"486 nm"},{"key":"b","text":"97 nm"},{"key":"c","text":"3162 nm"},{"key":"d","text":"1459 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16) eV।
λ = 1240/ΔE ≈ 486 nm।

অন্যগুলো কেন নয়:
- **খ:** বামার: n = 2 এ নামে।
- **গ:** λ = hc/ΔE।
- **ঘ:** দুই স্তরের পার্থক্য।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"97 nm"},{"key":"b","text":"1459 nm"},{"key":"c","text":"3162 nm"},{"key":"d","text":"486 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 4 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/16) eV।
λ = 1240/ΔE ≈ 486 nm।

অন্যগুলো কেন নয়:
- **ক:** বামার: n = 2 এ নামে।
- **খ:** দুই স্তরের পার্থক্য।
- **গ:** λ = hc/ΔE।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 3 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"821 nm"},{"key":"b","text":"656 nm"},{"key":"c","text":"2342 nm"},{"key":"d","text":"103 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 3 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/9) eV।
λ = 1240/ΔE ≈ 656 nm।

অন্যগুলো কেন নয়:
- **ক:** দুই স্তরের পার্থক্য।
- **গ:** λ = hc/ΔE।
- **ঘ:** বামার: n = 2 এ নামে।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"95 nm"},{"key":"b","text":"3541 nm"},{"key":"c","text":"434 nm"},{"key":"d","text":"2279 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/25) eV।
λ = 1240/ΔE ≈ 434 nm।

অন্যগুলো কেন নয়:
- **ক:** বামার: n = 2 এ নামে।
- **খ:** λ = hc/ΔE।
- **ঘ:** দুই স্তরের পার্থক্য।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"434 nm"},{"key":"b","text":"2279 nm"},{"key":"c","text":"3541 nm"},{"key":"d","text":"95 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/25) eV।
λ = 1240/ΔE ≈ 434 nm।

অন্যগুলো কেন নয়:
- **খ:** দুই স্তরের পার্থক্য।
- **গ:** λ = hc/ΔE।
- **ঘ:** বামার: n = 2 এ নামে।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 3 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"821 nm"},{"key":"b","text":"2342 nm"},{"key":"c","text":"656 nm"},{"key":"d","text":"103 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 3 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/9) eV।
λ = 1240/ΔE ≈ 656 nm।

অন্যগুলো কেন নয়:
- **ক:** দুই স্তরের পার্থক্য।
- **খ:** λ = hc/ΔE।
- **ঘ:** বামার: n = 2 এ নামে।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"95 nm"},{"key":"b","text":"2279 nm"},{"key":"c","text":"434 nm"},{"key":"d","text":"3541 nm"}]$j$::jsonb, 'engine:HP2.9.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেনের বামার সিরিজে n = 5 থেকে n = 2 এ নামার সময় নির্গত আলোর তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/4 − 1/25) eV।
λ = 1240/ΔE ≈ 434 nm।

অন্যগুলো কেন নয়:
- **ক:** বামার: n = 2 এ নামে।
- **খ:** দুই স্তরের পার্থক্য।
- **ঘ:** λ = hc/ΔE।

> বামার সিরিজের রেখাগুলো দৃশ্যমান অঞ্চলে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.4.t001', pg_temp.tid('phy2', 9, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.4.t001","topic":4,"level":2,"vars":{"T":{"set":[2,5,10]},"n":{"set":[2,3,4]}},"variants":[{"stems":["একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু {T} দিন। {=n*T} দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?"],"answer":"1/2^n","format":"frac","positive":true,"distractors":[{"expr":"1/(2*n)","why":"প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।"},{"expr":"1/n","why":"সূচকীয়, রৈখিক নয়।"},{"expr":"1 - 1/2^n","why":"এটা ক্ষয়প্রাপ্ত অংশ।"}],"solution":["অর্ধায়ু সংখ্যা = {=n*T}/{T} = {n}।","N/N₀ = (½) এর ঘাত {n} = 1/{=2^n}।"]}],"concept":["N = N₀(½)^(t/T½)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"$\\frac{7}{8}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 6/2 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয়, রৈখিক নয়।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 15 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{8}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{8}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 15 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 15/5 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষয়প্রাপ্ত অংশ।
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।
- **গ:** সূচকীয়, রৈখিক নয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 20 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{8}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 20 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 20/10 = 2।
N/N₀ = (½) এর ঘাত 2 = 1/4।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়, রৈখিক নয়।
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **ঘ:** A common slip value — recheck each step.

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 30 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{8}$"},{"key":"d","text":"$\\frac{7}{8}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 30 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 30/10 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়, রৈখিক নয়।
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{8}$"},{"key":"b","text":"$\\frac{1}{8}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{6}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 6/2 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয়, রৈখিক নয়।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"$\\frac{7}{8}$"},{"key":"d","text":"$\\frac{1}{8}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 6/2 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **ক:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।
- **খ:** সূচকীয়, রৈখিক নয়।
- **গ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"$\\frac{7}{8}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 6/2 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।
- **ঘ:** সূচকীয়, রৈখিক নয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 20 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{8}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 20 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 20/10 = 2।
N/N₀ = (½) এর ঘাত 2 = 1/4।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **ঘ:** সূচকীয়, রৈখিক নয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 30 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{7}{8}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 দিন। 30 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 30/10 = 3।
N/N₀ = (½) এর ঘাত 3 = 1/8।

অন্যগুলো কেন নয়:
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক: (½)ⁿ।
- **গ:** সূচকীয়, রৈখিক নয়।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 4 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{4}$"}]$j$::jsonb, 'engine:HP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 4 দিন পর মূল পদার্থের কত ভগ্নাংশ অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:HP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 4/2 = 2।
N/N₀ = (½) এর ঘাত 2 = 1/4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** সূচকীয়, রৈখিক নয়।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.4.t002', pg_temp.tid('phy2', 9, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.4.t002","topic":4,"level":2,"vars":{"T":{"set":[5,10,20,30]}},"variants":[{"stems":["একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু {T} বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?"],"answer":"0.693/T","format":"sig3","positive":true,"distractors":[{"expr":"T/0.693","why":"λ = 0.693/T½।"},{"expr":"1/T","why":"ln2 গুণ।"},{"expr":"0.693*T","why":"ভাগ হবে।"}],"solution":["λ = ln2/T½ = 0.693/{T}।","≈ {=0.693/T|sig3} /বছর।"],"unit":"/বছর"}],"concept":["গড় আয়ু τ = 1/λ = 1.44 T½।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 30 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"43.3 /বছর"},{"key":"b","text":"0.0333 /বছর"},{"key":"c","text":"20.8 /বছর"},{"key":"d","text":"0.0231 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 30 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = ln2/T½ = 0.693/30।
≈ 0.0231 /বছর।

অন্যগুলো কেন নয়:
- **ক:** λ = 0.693/T½।
- **খ:** ln2 গুণ।
- **গ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 30 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0333 /বছর"},{"key":"b","text":"0.0231 /বছর"},{"key":"c","text":"43.3 /বছর"},{"key":"d","text":"20.8 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 30 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = ln2/T½ = 0.693/30।
≈ 0.0231 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **গ:** λ = 0.693/T½।
- **ঘ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0693 /বছর"},{"key":"b","text":"0.1 /বছর"},{"key":"c","text":"14.4 /বছর"},{"key":"d","text":"6.93 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = ln2/T½ = 0.693/10।
≈ 0.0693 /বছর।

অন্যগুলো কেন নয়:
- **খ:** ln2 গুণ।
- **গ:** λ = 0.693/T½।
- **ঘ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 /বছর"},{"key":"b","text":"7.22 /বছর"},{"key":"c","text":"3.46 /বছর"},{"key":"d","text":"0.139 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = ln2/T½ = 0.693/5।
≈ 0.139 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **খ:** λ = 0.693/T½।
- **গ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.93 /বছর"},{"key":"b","text":"0.0693 /বছর"},{"key":"c","text":"0.1 /বছর"},{"key":"d","text":"14.4 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = ln2/T½ = 0.693/10।
≈ 0.0693 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **গ:** ln2 গুণ।
- **ঘ:** λ = 0.693/T½।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 /বছর"},{"key":"b","text":"14.4 /বছর"},{"key":"c","text":"0.0693 /বছর"},{"key":"d","text":"6.93 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = ln2/T½ = 0.693/10।
≈ 0.0693 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **খ:** λ = 0.693/T½।
- **ঘ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.0693 /বছর"},{"key":"b","text":"6.93 /বছর"},{"key":"c","text":"14.4 /বছর"},{"key":"d","text":"0.1 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 10 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = ln2/T½ = 0.693/10।
≈ 0.0693 /বছর।

অন্যগুলো কেন নয়:
- **খ:** ভাগ হবে।
- **গ:** λ = 0.693/T½।
- **ঘ:** ln2 গুণ।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 /বছর"},{"key":"b","text":"0.139 /বছর"},{"key":"c","text":"3.46 /বছর"},{"key":"d","text":"7.22 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = ln2/T½ = 0.693/5।
≈ 0.139 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **গ:** ভাগ হবে।
- **ঘ:** λ = 0.693/T½।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 20 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 /বছর"},{"key":"b","text":"28.9 /বছর"},{"key":"c","text":"0.0347 /বছর"},{"key":"d","text":"13.9 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 20 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = ln2/T½ = 0.693/20।
≈ 0.0347 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **খ:** λ = 0.693/T½।
- **ঘ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 /বছর"},{"key":"b","text":"7.22 /বছর"},{"key":"c","text":"0.139 /বছর"},{"key":"d","text":"3.46 /বছর"}]$j$::jsonb, 'engine:HP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 বছর। এর ক্ষয় ধ্রুবক কত (প্রতি বছর)?$j$ and x.source_note = 'engine:HP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = ln2/T½ = 0.693/5।
≈ 0.139 /বছর।

অন্যগুলো কেন নয়:
- **ক:** ln2 গুণ।
- **খ:** λ = 0.693/T½।
- **ঘ:** ভাগ হবে।

> গড় আয়ু τ = 1/λ = 1.44 T½।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.4.t003', pg_temp.tid('phy2', 9, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.4.t003","topic":4,"level":2,"vars":{"N":{"set":[16,32,64,128]},"k":{"set":[1,2,3]}},"variants":[{"stems":["একটি নমুনায় শুরুতে {N} mg তেজস্ক্রিয় পদার্থ ছিল। {k}টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?"],"answer":"N*(1 - 1/2^k)","format":"r2","positive":true,"distractors":[{"expr":"N/2^k","why":"এটা অবশিষ্ট।"},{"expr":"N*k/2","why":"সূচকীয়।"},{"expr":"N/(2*k)","why":"(½)ᵏ।"}],"solution":["অবশিষ্ট = {N}/{=2^k} = {=N/2^k|r2} mg।","ক্ষয় = {=N*(1-1/2^k)|r2} mg।"],"unit":"mg"}],"concept":["প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 1টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32.01 mg"},{"key":"b","text":"16 mg"},{"key":"c","text":"64 mg"},{"key":"d","text":"32 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 1টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অবশিষ্ট = 64/2 = 32 mg।
ক্ষয় = 32 mg।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"96 mg"},{"key":"b","text":"10.67 mg"},{"key":"c","text":"8 mg"},{"key":"d","text":"56 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অবশিষ্ট = 64/8 = 8 mg।
ক্ষয় = 56 mg।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়।
- **খ:** (½)ᵏ।
- **গ:** এটা অবশিষ্ট।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 mg"},{"key":"b","text":"96 mg"},{"key":"c","text":"48 mg"},{"key":"d","text":"16 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অবশিষ্ট = 64/4 = 16 mg।
ক্ষয় = 48 mg।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা অবশিষ্ট।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 32 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 mg"},{"key":"b","text":"5.33 mg"},{"key":"c","text":"28 mg"},{"key":"d","text":"48 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 32 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অবশিষ্ট = 32/8 = 4 mg।
ক্ষয় = 28 mg।

অন্যগুলো কেন নয়:
- **ক:** এটা অবশিষ্ট।
- **খ:** (½)ᵏ।
- **ঘ:** সূচকীয়।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 mg"},{"key":"b","text":"56 mg"},{"key":"c","text":"10.67 mg"},{"key":"d","text":"96 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অবশিষ্ট = 64/8 = 8 mg।
ক্ষয় = 56 mg।

অন্যগুলো কেন নয়:
- **ক:** এটা অবশিষ্ট।
- **গ:** (½)ᵏ।
- **ঘ:** সূচকীয়।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 128 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"96 mg"},{"key":"b","text":"128 mg"},{"key":"c","text":"32 mg"},{"key":"d","text":"192 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 128 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অবশিষ্ট = 128/4 = 32 mg।
ক্ষয় = 96 mg।

অন্যগুলো কেন নয়:
- **খ:** সূচকীয়।
- **গ:** এটা অবশিষ্ট।
- **ঘ:** A common slip value — recheck each step.

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 16 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 mg"},{"key":"b","text":"24 mg"},{"key":"c","text":"12 mg"},{"key":"d","text":"4 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 16 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অবশিষ্ট = 16/4 = 4 mg।
ক্ষয় = 12 mg।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা অবশিষ্ট।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 128 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"96 mg"},{"key":"b","text":"32 mg"},{"key":"c","text":"192 mg"},{"key":"d","text":"128 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 128 mg তেজস্ক্রিয় পদার্থ ছিল। 2টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অবশিষ্ট = 128/4 = 32 mg।
ক্ষয় = 96 mg।

অন্যগুলো কেন নয়:
- **খ:** এটা অবশিষ্ট।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূচকীয়।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 16 mg তেজস্ক্রিয় পদার্থ ছিল। 1টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 mg"},{"key":"b","text":"4 mg"},{"key":"c","text":"8.01 mg"},{"key":"d","text":"16 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 16 mg তেজস্ক্রিয় পদার্থ ছিল। 1টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অবশিষ্ট = 16/2 = 8 mg।
ক্ষয় = 8 mg।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 mg"},{"key":"b","text":"10.67 mg"},{"key":"c","text":"56 mg"},{"key":"d","text":"96 mg"}]$j$::jsonb, 'engine:HP2.9.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি নমুনায় শুরুতে 64 mg তেজস্ক্রিয় পদার্থ ছিল। 3টি অর্ধায়ু পর কত mg ক্ষয় হয়ে যাবে?$j$ and x.source_note = 'engine:HP2.9.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অবশিষ্ট = 64/8 = 8 mg।
ক্ষয় = 56 mg।

অন্যগুলো কেন নয়:
- **ক:** এটা অবশিষ্ট।
- **খ:** (½)ᵏ।
- **ঘ:** সূচকীয়।

> প্রতি অর্ধায়ুতে বাকি অংশের অর্ধেক ক্ষয় হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.5.t001', pg_temp.tid('phy2', 9, 5), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.9.5.t001","topic":5,"level":3,"vars":{"z":{"set":[1]}},"contexts":[{"X":"হিলিয়াম-4 (⁴He)","dm":"0.0304","E":"28.3","A":4,"pn":"7.07"},{"X":"ডিউটেরিয়াম (²H)","dm":"0.00239","E":"2.22","A":2,"pn":"1.11"}],"variants":[{"stems":["{X} নিউক্লিয়াসের ভর ত্রুটি {dm} u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)"],"answer_text":"{E} MeV","distractors":[{"text":"{pn} MeV","why":"এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।"},{"text":"{dm} MeV","why":"u কে 931 দিয়ে গুণ করো।"},{"text":"931 MeV","why":"ভর ত্রুটি গুণ বাকি।"}],"solution":["বন্ধন শক্তি = Δm × 931 MeV = {dm} × 931।","≈ {E} MeV।"]}],"concept":["নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2.22 MeV"},{"key":"b","text":"1.11 MeV"},{"key":"c","text":"931 MeV"},{"key":"d","text":"0.00239 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.00239 × 931।
≈ 2.22 MeV।

অন্যগুলো কেন নয়:
- **খ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **গ:** ভর ত্রুটি গুণ বাকি।
- **ঘ:** u কে 931 দিয়ে গুণ করো।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"28.3 MeV"},{"key":"b","text":"931 MeV"},{"key":"c","text":"0.0304 MeV"},{"key":"d","text":"7.07 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **খ:** ভর ত্রুটি গুণ বাকি।
- **গ:** u কে 931 দিয়ে গুণ করো।
- **ঘ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"931 MeV"},{"key":"b","text":"0.0304 MeV"},{"key":"c","text":"28.3 MeV"},{"key":"d","text":"7.07 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **ক:** ভর ত্রুটি গুণ বাকি।
- **খ:** u কে 931 দিয়ে গুণ করো।
- **ঘ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"931 MeV"},{"key":"b","text":"7.07 MeV"},{"key":"c","text":"0.0304 MeV"},{"key":"d","text":"28.3 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **ক:** ভর ত্রুটি গুণ বাকি।
- **খ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **গ:** u কে 931 দিয়ে গুণ করো।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"7.07 MeV"},{"key":"b","text":"28.3 MeV"},{"key":"c","text":"0.0304 MeV"},{"key":"d","text":"931 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **ক:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **গ:** u কে 931 দিয়ে গুণ করো।
- **ঘ:** ভর ত্রুটি গুণ বাকি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"931 MeV"},{"key":"b","text":"28.3 MeV"},{"key":"c","text":"7.07 MeV"},{"key":"d","text":"0.0304 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **ক:** ভর ত্রুটি গুণ বাকি।
- **গ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **ঘ:** u কে 931 দিয়ে গুণ করো।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"931 MeV"},{"key":"b","text":"1.11 MeV"},{"key":"c","text":"2.22 MeV"},{"key":"d","text":"0.00239 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.00239 × 931।
≈ 2.22 MeV।

অন্যগুলো কেন নয়:
- **ক:** ভর ত্রুটি গুণ বাকি।
- **খ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **ঘ:** u কে 931 দিয়ে গুণ করো।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.00239 MeV"},{"key":"b","text":"931 MeV"},{"key":"c","text":"1.11 MeV"},{"key":"d","text":"2.22 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.00239 × 931।
≈ 2.22 MeV।

অন্যগুলো কেন নয়:
- **ক:** u কে 931 দিয়ে গুণ করো।
- **খ:** ভর ত্রুটি গুণ বাকি।
- **গ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.0304 MeV"},{"key":"b","text":"28.3 MeV"},{"key":"c","text":"7.07 MeV"},{"key":"d","text":"931 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$হিলিয়াম-4 (⁴He) নিউক্লিয়াসের ভর ত্রুটি 0.0304 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.0304 × 931।
≈ 28.3 MeV।

অন্যগুলো কেন নয়:
- **ক:** u কে 931 দিয়ে গুণ করো।
- **গ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।
- **ঘ:** ভর ত্রুটি গুণ বাকি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"0.00239 MeV"},{"key":"b","text":"931 MeV"},{"key":"c","text":"2.22 MeV"},{"key":"d","text":"1.11 MeV"}]$j$::jsonb, 'engine:HP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$ডিউটেরিয়াম (²H) নিউক্লিয়াসের ভর ত্রুটি 0.00239 u। এর বন্ধন শক্তি কত MeV? (1 u = 931 MeV)$j$ and x.source_note = 'engine:HP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধন শক্তি = Δm × 931 MeV = 0.00239 × 931।
≈ 2.22 MeV।

অন্যগুলো কেন নয়:
- **ক:** u কে 931 দিয়ে গুণ করো।
- **খ:** ভর ত্রুটি গুণ বাকি।
- **ঘ:** এটা নিউক্লিয়ন প্রতি বন্ধন শক্তি।

> নিউক্লিয়ন প্রতি বন্ধন শক্তি বেশি মানে নিউক্লিয়াস বেশি সুস্থিত (Fe-56 সর্বোচ্চ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.6.t001', pg_temp.tid('phy2', 9, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.6.t001","topic":6,"level":2,"vars":{"m":{"set":[1,2,5]}},"variants":[{"stems":["একটি ফিশন বিক্রিয়ায় {m} mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)"],"answer":"m*1e-6*9e16/1e10","format":"r1","positive":true,"distractors":[{"expr":"m*1e-3*9e16/1e10","why":"mg = 10⁻⁶ kg।"},{"expr":"m*1e-6*3e8/1e10","why":"c² নিতে হবে।"},{"expr":"m*9e16/1e10","why":"এককে রূপান্তর।"}],"solution":["E = mc² = {m}×10⁻⁶ × 9×10¹⁶।","= {=m*9|r1}×10¹⁰ J।"]}],"concept":["ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9000"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"9000000"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = mc² = 1×10⁻⁶ × 9×10¹⁶।
= 9×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** mg = 10⁻⁶ kg।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এককে রূপান্তর।

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9000"},{"key":"b","text":"9000000"},{"key":"c","text":"9"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = mc² = 1×10⁻⁶ × 9×10¹⁶।
= 9×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** mg = 10⁻⁶ kg।
- **খ:** এককে রূপান্তর।
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"9"},{"key":"c","text":"18"},{"key":"d","text":"18000"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = mc² = 2×10⁻⁶ × 9×10¹⁶।
= 18×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** mg = 10⁻⁶ kg।

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 5 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45000"},{"key":"b","text":"45"},{"key":"c","text":"90"},{"key":"d","text":"22.5"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 5 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = mc² = 5×10⁻⁶ × 9×10¹⁶।
= 45×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** mg = 10⁻⁶ kg।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 5 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22.5"},{"key":"b","text":"45"},{"key":"c","text":"90"},{"key":"d","text":"45000"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 5 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = mc² = 5×10⁻⁶ × 9×10¹⁶।
= 45×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** mg = 10⁻⁶ kg।

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"18"},{"key":"c","text":"18000"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = mc² = 2×10⁻⁶ × 9×10¹⁶।
= 18×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** mg = 10⁻⁶ kg।
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"36"},{"key":"c","text":"18000"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 2×10⁻⁶ × 9×10¹⁶।
= 18×10¹⁰ J।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** mg = 10⁻⁶ kg।
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9000"},{"key":"b","text":"18"},{"key":"c","text":"9000000"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 1 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = mc² = 1×10⁻⁶ × 9×10¹⁶।
= 9×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** mg = 10⁻⁶ kg।
- **খ:** A common slip value — recheck each step.
- **গ:** এককে রূপান্তর।

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"18000"},{"key":"c","text":"18"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = mc² = 2×10⁻⁶ × 9×10¹⁶।
= 18×10¹⁰ J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** mg = 10⁻⁶ kg।
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"18000"},{"key":"c","text":"9"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HP2.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি ফিশন বিক্রিয়ায় 2 mg ভর শক্তিতে রূপান্তরিত হলো। কত ×10¹⁰ J শক্তি মুক্ত হবে? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = mc² = 2×10⁻⁶ × 9×10¹⁶।
= 18×10¹⁰ J।

অন্যগুলো কেন নয়:
- **খ:** mg = 10⁻⁶ kg।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ফিশনে প্রতি নিউক্লিয়াসে প্রায় 200 MeV শক্তি মুক্ত হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.4.p001', pg_temp.tid('phy2', 9, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.9.4.p001","topic":4,"level":2,"stems":{"pick_true":["তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?"],"pick_false":["তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।","why":"2 প্রোটন + 2 নিউট্রন।"},{"text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।","why":"আধানহীন।"},{"text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।","why":"ভারী ও দ্বি-আধানযুক্ত।"},{"text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।","why":"নিউট্রন → প্রোটন।"}],"false":[{"text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।","why":"সবচেয়ে বেশি।"},{"text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।","why":"4 কমে।"},{"text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।","why":"ইলেকট্রন (β⁻)।"},{"text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।","why":"অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"b","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** True: ভারী ও দ্বি-আধানযুক্ত।
- **খ:** True: আধানহীন।
- **ঘ:** True: নিউট্রন → প্রোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"},{"key":"b","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** True: আধানহীন।
- **খ:** True: 2 প্রোটন + 2 নিউট্রন।
- **ঘ:** True: নিউট্রন → প্রোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"b","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2 প্রোটন + 2 নিউট্রন।

অন্যগুলো কেন নয়:
- **খ:** False: সবচেয়ে বেশি।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: 4 কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"b","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"c","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"d","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **ক:** False: 4 কমে।
- **গ:** False: ইলেকট্রন (β⁻)।
- **ঘ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"b","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"c","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"d","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2 প্রোটন + 2 নিউট্রন।

অন্যগুলো কেন নয়:
- **খ:** False: 4 কমে।
- **গ:** False: ইলেকট্রন (β⁻)।
- **ঘ:** False: সবচেয়ে বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"},{"key":"b","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"c","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"d","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: 4 কমে।

অন্যগুলো কেন নয়:
- **ক:** True: নিউট্রন → প্রোটন।
- **খ:** True: 2 প্রোটন + 2 নিউট্রন।
- **ঘ:** True: ভারী ও দ্বি-আধানযুক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"b","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"},{"key":"c","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"d","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আধানহীন।

অন্যগুলো কেন নয়:
- **ক:** False: সবচেয়ে বেশি।
- **গ:** False: ইলেকট্রন (β⁻)।
- **ঘ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"b","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"c","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"d","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2 প্রোটন + 2 নিউট্রন।

অন্যগুলো কেন নয়:
- **ক:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **খ:** False: 4 কমে।
- **ঘ:** False: সবচেয়ে বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"b","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **খ:** False: ইলেকট্রন (β⁻)।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: সবচেয়ে বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"b","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"c","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"d","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আধানহীন।

অন্যগুলো কেন নয়:
- **ক:** False: ইলেকট্রন (β⁻)।
- **খ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **গ:** False: সবচেয়ে বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"b","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"},{"key":"c","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"d","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ইলেকট্রন (β⁻)।

অন্যগুলো কেন নয়:
- **ক:** True: ভারী ও দ্বি-আধানযুক্ত।
- **খ:** True: আধানহীন।
- **ঘ:** True: নিউট্রন → প্রোটন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"b","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2 প্রোটন + 2 নিউট্রন।

অন্যগুলো কেন নয়:
- **ক:** False: ইলেকট্রন (β⁻)।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: 4 কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"},{"key":"b","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: নিউট্রন → প্রোটন।

অন্যগুলো কেন নয়:
- **খ:** False: 4 কমে।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: সবচেয়ে বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"b","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"c","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"d","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **ক:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **গ:** False: সবচেয়ে বেশি।
- **ঘ:** False: ইলেকট্রন (β⁻)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"b","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"},{"key":"c","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"d","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আধানহীন।

অন্যগুলো কেন নয়:
- **ক:** False: ইলেকট্রন (β⁻)।
- **গ:** False: 4 কমে।
- **ঘ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"},{"key":"b","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **ক:** False: 4 কমে।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: ইলেকট্রন (β⁻)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"b","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"c","text":"আলফা কণা হিলিয়াম নিউক্লিয়াস।"},{"key":"d","text":"গামা রশ্মি তড়িৎ ও চৌম্বক ক্ষেত্রে বিক্ষিপ্ত হয় না।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ইলেকট্রন (β⁻)।

অন্যগুলো কেন নয়:
- **ক:** True: ভারী ও দ্বি-আধানযুক্ত।
- **গ:** True: 2 প্রোটন + 2 নিউট্রন।
- **ঘ:** True: আধানহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"b","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"c","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"d","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **খ:** False: ইলেকট্রন (β⁻)।
- **গ:** False: সবচেয়ে বেশি।
- **ঘ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা কণা ধনাত্মক আধানযুক্ত প্রোটন।"},{"key":"b","text":"আলফার আয়নায়ন ক্ষমতা সবচেয়ে বেশি।"},{"key":"c","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"d","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ভারী ও দ্বি-আধানযুক্ত।

অন্যগুলো কেন নয়:
- **ক:** False: ইলেকট্রন (β⁻)।
- **গ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **ঘ:** False: 4 কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিটা ক্ষয়ে পারমাণবিক সংখ্যা 1 বাড়ে।"},{"key":"b","text":"তাপমাত্রা বাড়ালে অর্ধায়ু কমে।"},{"key":"c","text":"গামা রশ্মির ভেদন ক্ষমতা সবচেয়ে কম।"},{"key":"d","text":"আলফা ক্ষয়ে ভরসংখ্যা 2 কমে।"}]$j$::jsonb, 'engine:HP2.9.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$তেজস্ক্রিয় রশ্মি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: নিউট্রন → প্রোটন।

অন্যগুলো কেন নয়:
- **খ:** False: অর্ধায়ু বাহ্যিক অবস্থার উপর নির্ভর করে না।
- **গ:** False: সবচেয়ে বেশি।
- **ঘ:** False: 4 কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.6.p001', pg_temp.tid('phy2', 9, 6), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.9.6.p001","topic":6,"level":2,"stems":{"pick_true":["নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?"],"pick_false":["নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"সূর্যের শক্তির উৎস ফিউশন।","why":"হাইড্রোজেন → হিলিয়াম।"},{"text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।","why":"U-235।"},{"text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।","why":"কুলম্ব বিকর্ষণ অতিক্রম।"},{"text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।","why":"সংকট ভর।"}],"false":[{"text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।","why":"ভারী নিউক্লিয়াস ভাঙে।"},{"text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।","why":"কোটি কেলভিন লাগে।"},{"text":"ফিশনে ভর ত্রুটি হয় না।","why":"ভর ত্রুটিই শক্তির উৎস।"},{"text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।","why":"নিউট্রন শোষণ করে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"b","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"c","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"d","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কুলম্ব বিকর্ষণ অতিক্রম।

অন্যগুলো কেন নয়:
- **ক:** False: নিউট্রন শোষণ করে।
- **খ:** False: ভর ত্রুটিই শক্তির উৎস।
- **গ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"b","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"c","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"d","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: U-235।

অন্যগুলো কেন নয়:
- **ক:** False: ভর ত্রুটিই শক্তির উৎস।
- **খ:** False: কোটি কেলভিন লাগে।
- **গ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"b","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"c","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"d","text":"ফিশনে ভর ত্রুটি হয় না।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংকট ভর।

অন্যগুলো কেন নয়:
- **ক:** False: কোটি কেলভিন লাগে।
- **খ:** False: ভারী নিউক্লিয়াস ভাঙে।
- **ঘ:** False: ভর ত্রুটিই শক্তির উৎস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"b","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"},{"key":"c","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"d","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: U-235।

অন্যগুলো কেন নয়:
- **ক:** False: ভর ত্রুটিই শক্তির উৎস।
- **গ:** False: নিউট্রন শোষণ করে।
- **ঘ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"},{"key":"b","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"c","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"d","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ভারী নিউক্লিয়াস ভাঙে।

অন্যগুলো কেন নয়:
- **ক:** True: U-235।
- **খ:** True: সংকট ভর।
- **ঘ:** True: কুলম্ব বিকর্ষণ অতিক্রম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"b","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"c","text":"সূর্যের শক্তির উৎস ফিউশন।"},{"key":"d","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কোটি কেলভিন লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: কুলম্ব বিকর্ষণ অতিক্রম।
- **গ:** True: হাইড্রোজেন → হিলিয়াম।
- **ঘ:** True: U-235।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"b","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"c","text":"সূর্যের শক্তির উৎস ফিউশন।"},{"key":"d","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: হাইড্রোজেন → হিলিয়াম।

অন্যগুলো কেন নয়:
- **ক:** False: নিউট্রন শোষণ করে।
- **খ:** False: ভর ত্রুটিই শক্তির উৎস।
- **ঘ:** False: কোটি কেলভিন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"b","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"c","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"d","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংকট ভর।

অন্যগুলো কেন নয়:
- **খ:** False: নিউট্রন শোষণ করে।
- **গ:** False: কোটি কেলভিন লাগে।
- **ঘ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"},{"key":"b","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"c","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"d","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: নিউট্রন শোষণ করে।

অন্যগুলো কেন নয়:
- **ক:** True: U-235।
- **গ:** True: কুলম্ব বিকর্ষণ অতিক্রম।
- **ঘ:** True: সংকট ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"b","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"c","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"d","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: নিউট্রন শোষণ করে।

অন্যগুলো কেন নয়:
- **ক:** True: কুলম্ব বিকর্ষণ অতিক্রম।
- **খ:** True: সংকট ভর।
- **ঘ:** True: U-235।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"},{"key":"b","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"c","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"d","text":"সূর্যের শক্তির উৎস ফিউশন।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ভর ত্রুটিই শক্তির উৎস।

অন্যগুলো কেন নয়:
- **ক:** True: U-235।
- **খ:** True: কুলম্ব বিকর্ষণ অতিক্রম।
- **ঘ:** True: হাইড্রোজেন → হিলিয়াম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"b","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"c","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"d","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কুলম্ব বিকর্ষণ অতিক্রম।

অন্যগুলো কেন নয়:
- **ক:** False: নিউট্রন শোষণ করে।
- **খ:** False: ভারী নিউক্লিয়াস ভাঙে।
- **গ:** False: ভর ত্রুটিই শক্তির উৎস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"b","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"c","text":"সূর্যের শক্তির উৎস ফিউশন।"},{"key":"d","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: হাইড্রোজেন → হিলিয়াম।

অন্যগুলো কেন নয়:
- **ক:** False: ভর ত্রুটিই শক্তির উৎস।
- **খ:** False: নিউট্রন শোষণ করে।
- **ঘ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"b","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"c","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"d","text":"ফিশনে ভর ত্রুটি হয় না।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংকট ভর।

অন্যগুলো কেন নয়:
- **খ:** False: নিউট্রন শোষণ করে।
- **গ:** False: ভারী নিউক্লিয়াস ভাঙে।
- **ঘ:** False: ভর ত্রুটিই শক্তির উৎস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"b","text":"সূর্যের শক্তির উৎস ফিউশন।"},{"key":"c","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"d","text":"ফিশনে ভর ত্রুটি হয় না।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: হাইড্রোজেন → হিলিয়াম।

অন্যগুলো কেন নয়:
- **ক:** False: কোটি কেলভিন লাগে।
- **গ:** False: নিউট্রন শোষণ করে।
- **ঘ:** False: ভর ত্রুটিই শক্তির উৎস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"b","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"c","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"d","text":"ফিশনে ভর ত্রুটি হয় না।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কুলম্ব বিকর্ষণ অতিক্রম।

অন্যগুলো কেন নয়:
- **খ:** False: ভারী নিউক্লিয়াস ভাঙে।
- **গ:** False: নিউট্রন শোষণ করে।
- **ঘ:** False: ভর ত্রুটিই শক্তির উৎস।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"b","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"c","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"d","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কুলম্ব বিকর্ষণ অতিক্রম।

অন্যগুলো কেন নয়:
- **ক:** False: নিউট্রন শোষণ করে।
- **খ:** False: ভর ত্রুটিই শক্তির উৎস।
- **ঘ:** False: কোটি কেলভিন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"},{"key":"b","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"c","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"},{"key":"d","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কোটি কেলভিন লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: কুলম্ব বিকর্ষণ অতিক্রম।
- **গ:** True: সংকট ভর।
- **ঘ:** True: U-235।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিউশন কক্ষ তাপমাত্রায় ঘটে।"},{"key":"b","text":"সূর্যের শক্তির উৎস ফিউশন।"},{"key":"c","text":"পারমাণবিক বিদ্যুৎকেন্দ্রে নিয়ন্ত্রিত ফিশন হয়।"},{"key":"d","text":"ফিউশনের জন্য অতি উচ্চ তাপমাত্রা লাগে।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: কোটি কেলভিন লাগে।

অন্যগুলো কেন নয়:
- **খ:** True: হাইড্রোজেন → হিলিয়াম।
- **গ:** True: U-235।
- **ঘ:** True: কুলম্ব বিকর্ষণ অতিক্রম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফিশনে ভর ত্রুটি হয় না।"},{"key":"b","text":"নিয়ন্ত্রক দণ্ড নিউট্রনের বেগ বাড়ায়।"},{"key":"c","text":"ফিশনে হালকা নিউক্লিয়াস যুক্ত হয়।"},{"key":"d","text":"শৃঙ্খল বিক্রিয়ায় নিউট্রন পরবর্তী ফিশন ঘটায়।"}]$j$::jsonb, 'engine:HP2.9.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 6) and not exists (select 1 from questions x where x.body = $j$নিউক্লিয়ার ফিশন ও ফিউশন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.9.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংকট ভর।

অন্যগুলো কেন নয়:
- **ক:** False: ভর ত্রুটিই শক্তির উৎস।
- **খ:** False: নিউট্রন শোষণ করে।
- **গ:** False: ভারী নিউক্লিয়াস ভাঙে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.3.q001', pg_temp.tid('phy2', 9, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.9.3.q001","topic":3,"level":2,"stems":["এক্স-রে উৎপাদনে ত্বরণ বিভব বাড়ালে কী পরিবর্তন হয়?"],"options":["ন্যূনতম তরঙ্গদৈর্ঘ্য কমে, এক্স-রে কঠিন হয়","তীব্রতা কমে","ন্যূনতম তরঙ্গদৈর্ঘ্য বাড়ে","কোনো পরিবর্তন হয় না"],"answer":0,"why_wrong":{"1":"তীব্রতা ফিলামেন্ট প্রবাহে নির্ভর করে।","2":"λmin = hc/eV, V বাড়লে কমে।","3":"শক্তি বাড়ে।"},"explanation":["ভেদন ক্ষমতা (কাঠিন্য) ত্বরণ বিভবে, তীব্রতা ফিলামেন্ট প্রবাহে নিয়ন্ত্রিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$এক্স-রে উৎপাদনে ত্বরণ বিভব বাড়ালে কী পরিবর্তন হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ন্যূনতম তরঙ্গদৈর্ঘ্য বাড়ে"},{"key":"b","text":"তীব্রতা কমে"},{"key":"c","text":"ন্যূনতম তরঙ্গদৈর্ঘ্য কমে, এক্স-রে কঠিন হয়"},{"key":"d","text":"কোনো পরিবর্তন হয় না"}]$j$::jsonb, 'engine:HP2.9.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$এক্স-রে উৎপাদনে ত্বরণ বিভব বাড়ালে কী পরিবর্তন হয়?$j$ and x.source_note = 'engine:HP2.9.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভেদন ক্ষমতা (কাঠিন্য) ত্বরণ বিভবে, তীব্রতা ফিলামেন্ট প্রবাহে নিয়ন্ত্রিত।

অন্যগুলো কেন নয়:
- **ক:** λmin = hc/eV, V বাড়লে কমে।
- **খ:** তীব্রতা ফিলামেন্ট প্রবাহে নির্ভর করে।
- **ঘ:** শক্তি বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.9.3.t001', pg_temp.tid('phy2', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.9.3.t001","topic":3,"level":2,"vars":{"V":{"set":[20,25,40,50]}},"variants":[{"stems":["একটি এক্স-রে নলে {V} kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)"],"answer":"1240/(V*1000)*1000","format":"r1","positive":true,"distractors":[{"expr":"1240/V","why":"kV → V এবং nm → pm।"},{"expr":"1240/(V*1000)","why":"nm → pm (×1000)।"},{"expr":"V*1000/1240","why":"λ = hc/eV।"}],"solution":["λmin = hc/eV = 1240/({V}×10³) nm।","= {=1240/V|r1} pm।"],"unit":"pm"}],"concept":["ডুয়েন-হান্ট সূত্র: λmin = hc/eV।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 20 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16.1 pm"},{"key":"b","text":"62 pm"},{"key":"c","text":"124 pm"},{"key":"d","text":"0.1 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 20 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = hc/eV = 1240/(20×10³) nm।
= 62 pm।

অন্যগুলো কেন নয়:
- **ক:** λ = hc/eV।
- **গ:** A common slip value — recheck each step.
- **ঘ:** nm → pm (×1000)।

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62 pm"},{"key":"b","text":"32.3 pm"},{"key":"c","text":"15.5 pm"},{"key":"d","text":"31 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmin = hc/eV = 1240/(40×10³) nm।
= 31 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λ = hc/eV।
- **গ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.5 pm"},{"key":"b","text":"62 pm"},{"key":"c","text":"31 pm"},{"key":"d","text":"32.3 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmin = hc/eV = 1240/(40×10³) nm।
= 31 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** λ = hc/eV।

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.4 pm"},{"key":"b","text":"24.8 pm"},{"key":"c","text":"40.3 pm"},{"key":"d","text":"49.6 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = hc/eV = 1240/(50×10³) nm।
= 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** λ = hc/eV।
- **ঘ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"31 pm"},{"key":"b","text":"32.3 pm"},{"key":"c","text":"62 pm"},{"key":"d","text":"15.5 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmin = hc/eV = 1240/(40×10³) nm।
= 31 pm।

অন্যগুলো কেন নয়:
- **খ:** λ = hc/eV।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 20 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 pm"},{"key":"b","text":"16.1 pm"},{"key":"c","text":"124 pm"},{"key":"d","text":"62 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 20 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmin = hc/eV = 1240/(20×10³) nm।
= 62 pm।

অন্যগুলো কেন নয়:
- **ক:** nm → pm (×1000)।
- **খ:** λ = hc/eV।
- **গ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40.3 pm"},{"key":"b","text":"12.4 pm"},{"key":"c","text":"24.8 pm"},{"key":"d","text":"49.6 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmin = hc/eV = 1240/(50×10³) nm।
= 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** λ = hc/eV।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62 pm"},{"key":"b","text":"31 pm"},{"key":"c","text":"32.3 pm"},{"key":"d","text":"15.5 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = hc/eV = 1240/(40×10³) nm।
= 31 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** λ = hc/eV।
- **ঘ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24.8 pm"},{"key":"b","text":"49.6 pm"},{"key":"c","text":"12.4 pm"},{"key":"d","text":"40.3 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 50 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmin = hc/eV = 1240/(50×10³) nm।
= 24.8 pm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λ = hc/eV।

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15.5 pm"},{"key":"b","text":"32.3 pm"},{"key":"c","text":"62 pm"},{"key":"d","text":"31 pm"}]$j$::jsonb, 'engine:HP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি এক্স-রে নলে 40 kV বিভব প্রয়োগ করা হলো। নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV·nm)$j$ and x.source_note = 'engine:HP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmin = hc/eV = 1240/(40×10³) nm।
= 31 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λ = hc/eV।
- **গ:** A common slip value — recheck each step.

> ডুয়েন-হান্ট সূত্র: λmin = hc/eV।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$হাইড্রোজেন পরমাণুর একটি ইলেকট্রন n = 4 শক্তিস্তর থেকে বিভিন্ন ধাপে নিম্নতর স্তরে নেমে আসে। (E₁ = −13.6 eV, hc = 1240 eV·nm)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$হাইড্রোজেন পরমাণুর একটি ইলেকট্রন n = 4 শক্তিস্তর থেকে বিভিন্ন ধাপে নিম্নতর স্তরে নেমে আসে। (E₁ = −13.6 eV, hc = 1240 eV·nm)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আয়নীকরণ শক্তি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভূমি অবস্থার পরমাণু থেকে একটি ইলেকট্রনকে সম্পূর্ণ মুক্ত করতে প্রয়োজনীয় ন্যূনতম শক্তি।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পরমাণুর বর্ণালী রৈখিক হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ইলেকট্রনের শক্তিস্তর নির্দিষ্ট (কোয়ান্টায়িত); স্তরান্তরে নির্দিষ্ট শক্তির ফোটন নির্গত হয়, তাই নির্দিষ্ট তরঙ্গদৈর্ঘ্যের রেখা।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$n = 4 থেকে n = 2 তে নামলে নির্গত আলোর তরঙ্গদৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ΔE = 13.6(1/4 − 1/16) = 2.55 eV; λ = 1240/2.55 ≈ 486 nm (নীল-সবুজ, বামার)।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$এই অবস্থা থেকে সর্বোচ্চ কতটি ভিন্ন রেখা পাওয়া যাবে এবং তার মধ্যে কোনগুলো দৃশ্যমান — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রেখাসংখ্যা = n(n−1)/2 = 6। দৃশ্যমান শুধু বামার (→ n = 2): 4→2 (486 nm) ও 3→2 (656 nm)। লাইমান (→1) অতিবেগুনি, প্যাশেন (4→3) অবলোহিত।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি হাসপাতালে ক্যান্সার চিকিৎসায় কোবাল্ট-60 ব্যবহার করা হয়, যার অর্ধায়ু 5.27 বছর। হাসপাতালটি 2020 সালে 100 g কোবাল্ট-60 কিনেছিল। ডাক্তার বলেছেন সক্রিয়তা মূলের 25% এ নামলে উৎসটি পাল্টাতে হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি হাসপাতালে ক্যান্সার চিকিৎসায় কোবাল্ট-60 ব্যবহার করা হয়, যার অর্ধায়ু 5.27 বছর। হাসপাতালটি 2020 সালে 100 g কোবাল্ট-60 কিনেছিল। ডাক্তার বলেছেন সক্রিয়তা মূলের 25% এ নামলে উৎসটি পাল্টাতে হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অর্ধায়ু কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে সময়ে কোনো তেজস্ক্রিয় পদার্থের মোট পরমাণুর অর্ধেক ক্ষয়প্রাপ্ত হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তেজস্ক্রিয়তা একটি নিউক্লিয় ঘটনা — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তাপ, চাপ বা রাসায়নিক বিক্রিয়ায় ক্ষয়ের হার বদলায় না; ক্ষয় নিউক্লিয়াসের অস্থিতিশীলতা থেকে হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কোবাল্ট-60 এর ক্ষয় ধ্রুবক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$λ = 0.693/5.27 ≈ 0.1315 /বছর।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন সালে উৎসটি পাল্টাতে হবে এবং 2030 সালে কত গ্রাম অবশিষ্ট থাকবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$25% = দুটি অর্ধায়ু = 10.54 বছর → 2030 সালের মাঝামাঝি (2030.5)। 2030 এ (10 বছর) N = 100 × e^(−0.1315×10) ≈ 26.8 g।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$²³⁵U নিউক্লিয়াসের ফিশন বিক্রিয়া: ²³⁵U + n → ¹⁴¹Ba + ⁹²Kr + 3n। ভর: U-235 = 235.0439 u, n = 1.0087 u, Ba-141 = 140.9144 u, Kr-92 = 91.9262 u। (1 u = 931 MeV)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$²³⁵U নিউক্লিয়াসের ফিশন বিক্রিয়া: ²³⁵U + n → ¹⁴¹Ba + ⁹²Kr + 3n। ভর: U-235 = 235.0439 u, n = 1.0087 u, Ba-141 = 140.9144 u, Kr-92 = 91.9262 u। (1 u = 931 MeV)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ভর ত্রুটি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নিউক্লিয়াসের উপাদান কণাগুলোর মোট ভর ও নিউক্লিয়াসের প্রকৃত ভরের পার্থক্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শৃঙ্খল বিক্রিয়া চালু রাখতে সংকট ভর প্রয়োজন কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ভর কম হলে নির্গত নিউট্রনের বেশিরভাগ বাইরে বেরিয়ে যায়; সংকট ভরে প্রতিটি ফিশনে অন্তত একটি নিউট্রন নতুন ফিশন ঘটায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$এই বিক্রিয়ায় ভর ত্রুটি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাম = 235.0439 + 1.0087 = 236.0526 u; ডান = 140.9144 + 91.9262 + 3×1.0087 = 235.8667 u; Δm = 0.1859 u।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রতি ফিশনে মুক্ত শক্তি নির্ণয় করো এবং 1 kg U-235 সম্পূর্ণ ফিশন হলে কত শক্তি পাওয়া যাবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = 0.1859 × 931 ≈ 173.1 MeV। 1 kg এ পরমাণু = 6.02×10²⁶/235 ≈ 2.56×10²⁴; মোট ≈ 2.56×10²⁴ × 173.1 × 1.6×10⁻¹³ J ≈ 7.09×10¹³ J — কয়েক হাজার টন কয়লার সমান।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ডেন্টাল এক্স-রে মেশিনে 50 kV বিভব পার্থক্যে ইলেকট্রন ত্বরিত হয়ে টাংস্টেন লক্ষ্যবস্তুতে আঘাত করে। নলের প্রবাহ 5 mA এবং ইলেকট্রনের শক্তির মাত্র 1% এক্স-রে তে রূপান্তরিত হয়। (hc = 1240 eV·nm)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ডেন্টাল এক্স-রে মেশিনে 50 kV বিভব পার্থক্যে ইলেকট্রন ত্বরিত হয়ে টাংস্টেন লক্ষ্যবস্তুতে আঘাত করে। নলের প্রবাহ 5 mA এবং ইলেকট্রনের শক্তির মাত্র 1% এক্স-রে তে রূপান্তরিত হয়। (hc = 1240 eV·nm)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$এক্স-রে কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উচ্চ শক্তির ইলেকট্রন ভারী ধাতুতে আঘাত করে হঠাৎ থেমে গেলে নির্গত অতি ক্ষুদ্র তরঙ্গদৈর্ঘ্যের তড়িৎচুম্বকীয় বিকিরণ।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$এক্স-রে নলের লক্ষ্যবস্তু হিসেবে টাংস্টেন ব্যবহার করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উচ্চ পারমাণবিক সংখ্যা (বেশি দক্ষ এক্স-রে উৎপাদন) এবং খুব উচ্চ গলনাঙ্ক (প্রচুর তাপ সহ্য করে)।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$নির্গত এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$λmin = 1240/50000 nm = 0.0248 nm = 24.8 pm।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$লক্ষ্যবস্তুতে প্রতি সেকেন্ডে উৎপন্ন তাপ নির্ণয় করো এবং কেন লক্ষ্যবস্তু ঠান্ডা রাখার ব্যবস্থা লাগে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ক্ষমতা = VI = 50000 × 0.005 = 250 W; তাপ = 99% = 247.5 J/s। এত তাপে লক্ষ্যবস্তু গলে যেতে পারে, তাই তেল বা পানি দিয়ে শীতলীকরণ ও ঘূর্ণায়মান অ্যানোড ব্যবহার করা হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$রাদারফোর্ডের আলফা কণা বিক্ষেপণ পরীক্ষায় 5 MeV শক্তির আলফা কণা সোনার (Z = 79) পাতে সরাসরি আঘাত করতে এগিয়ে গেল। (k = 9×10⁹ N·m²/C², e = 1.6×10⁻¹⁹ C)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$রাদারফোর্ডের আলফা কণা বিক্ষেপণ পরীক্ষায় 5 MeV শক্তির আলফা কণা সোনার (Z = 79) পাতে সরাসরি আঘাত করতে এগিয়ে গেল। (k = 9×10⁹ N·m²/C², e = 1.6×10⁻¹⁹ C)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বোরের প্রথম স্বীকার্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ইলেকট্রন শুধু নির্দিষ্ট কক্ষপথে ঘোরে যেখানে কৌণিক ভরবেগ h/2π এর পূর্ণ গুণিতক এবং সেখানে শক্তি বিকিরণ করে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রাদারফোর্ডের পরমাণু মডেলের সীমাবদ্ধতা কী?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চিরায়ত তত্ত্বে ঘূর্ণায়মান ইলেকট্রন শক্তি বিকিরণ করে সর্পিলাকারে নিউক্লিয়াসে পড়ে যাওয়ার কথা; পরমাণুর স্থায়িত্ব ও রৈখিক বর্ণালী ব্যাখ্যা করতে পারে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$আলফা কণার শক্তি জুলে প্রকাশ করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = 5×10⁶ × 1.6×10⁻¹⁹ = 8×10⁻¹³ J।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আলফা কণা নিউক্লিয়াসের কত কাছে পৌঁছাবে নির্ণয় করো এবং এ থেকে নিউক্লিয়াসের আকার সম্পর্কে কী সিদ্ধান্তে আসা যায় — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$K = k(2e)(79e)/r → r = 9×10⁹ × 2 × 79 × (1.6×10⁻¹⁹)²/8×10⁻¹³ ≈ 4.55×10⁻¹⁴ m। নিউক্লিয়াস এর চেয়ে ছোট, পরমাণুর (~10⁻¹⁰ m) তুলনায় প্রায় 10⁴ গুণ ক্ষুদ্র — পরমাণুর বেশিরভাগই ফাঁকা।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 9, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সূর্যের কেন্দ্রে চারটি হাইড্রোজেন নিউক্লিয়াস মিলে একটি হিলিয়াম নিউক্লিয়াস তৈরি হয়। ¹H এর ভর 1.00783 u এবং ⁴He এর ভর 4.00260 u। (1 u = 931 MeV, বিক্রিয়ায় পজিট্রন ও নিউট্রিনোর ভর উপেক্ষা করো)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সূর্যের কেন্দ্রে চারটি হাইড্রোজেন নিউক্লিয়াস মিলে একটি হিলিয়াম নিউক্লিয়াস তৈরি হয়। ¹H এর ভর 1.00783 u এবং ⁴He এর ভর 4.00260 u। (1 u = 931 MeV, বিক্রিয়ায় পজিট্রন ও নিউট্রিনোর ভর উপেক্ষা করো)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নিউক্লিয়ার ফিউশন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুই বা ততোধিক হালকা নিউক্লিয়াস মিলে একটি ভারী নিউক্লিয়াস গঠন এবং শক্তি নির্গমনের প্রক্রিয়া।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পৃথিবীতে নিয়ন্ত্রিত ফিউশন বিদ্যুৎকেন্দ্র তৈরি কঠিন কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কুলম্ব বিকর্ষণ অতিক্রমে কোটি কেলভিন তাপমাত্রা লাগে এবং এত উত্তপ্ত প্লাজমা ধরে রাখার মতো পাত্র নেই — চৌম্বক আবদ্ধকরণ এখনো পরীক্ষামূলক।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$এই বিক্রিয়ায় মুক্ত শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δm = 4 × 1.00783 − 4.00260 = 0.02872 u; E ≈ 26.7 MeV।$s$::text), null);
  tid := pg_temp.tid('phy2', 9, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ভরের শতকরা কত অংশ শক্তিতে রূপান্তরিত হয় এবং ফিশনের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Δm/m = 0.02872/4.03132 ≈ 0.71%। U-235 ফিশনে ≈ 200/(236×931) ≈ 0.09% — ফিউশনে প্রতি একক ভরে প্রায় 8 গুণ বেশি শক্তি।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.5.t001', pg_temp.tid('phy2', 10, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.5.t001","topic":5,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"n":"5","b":"101","x1":"100","x2":"111","x3":"1001"},{"n":"9","b":"1001","x1":"1000","x2":"1011","x3":"1101"},{"n":"12","b":"1100","x1":"1101","x2":"1110","x3":"11"},{"n":"13","b":"1101","x1":"1100","x2":"1111","x3":"1011"},{"n":"18","b":"10010","x1":"10011","x2":"10000","x3":"1001"},{"n":"21","b":"10101","x1":"10100","x2":"10111","x3":"11001"},{"n":"25","b":"11001","x1":"11000","x2":"11011","x3":"10011"},{"n":"27","b":"11011","x1":"11010","x2":"11001","x3":"11111"},{"n":"30","b":"11110","x1":"11111","x2":"11100","x3":"1111"},{"n":"37","b":"100101","x1":"100100","x2":"100111","x3":"101001"},{"n":"45","b":"101101","x1":"101100","x2":"101111","x3":"110001"},{"n":"54","b":"110110","x1":"110111","x2":"110100","x3":"11011"}],"variants":[{"stems":["দশমিক সংখ্যা {n} এর বাইনারি রূপ কোনটি?"],"answer_text":"({b})₂","distractors":[{"text":"({x1})₂","why":"সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।"},{"text":"({x2})₂","why":"2 এর ঘরের অঙ্ক আবার দেখো।"},{"text":"({x3})₂","why":"ভাগশেষ নিচ থেকে উপরে পড়তে হয়।"}],"solution":["{n} কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।","= ({b})₂।"]}],"concept":["বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 21 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(10101)₂"},{"key":"b","text":"(10100)₂"},{"key":"c","text":"(11001)₂"},{"key":"d","text":"(10111)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 21 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$21 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (10101)₂।

অন্যগুলো কেন নয়:
- **খ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **গ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **ঘ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 54 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(110110)₂"},{"key":"b","text":"(110100)₂"},{"key":"c","text":"(110111)₂"},{"key":"d","text":"(11011)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 54 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$54 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (110110)₂।

অন্যগুলো কেন নয়:
- **খ:** 2 এর ঘরের অঙ্ক আবার দেখো।
- **গ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **ঘ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 18 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(10010)₂"},{"key":"b","text":"(10000)₂"},{"key":"c","text":"(10011)₂"},{"key":"d","text":"(1001)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 18 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$18 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (10010)₂।

অন্যগুলো কেন নয়:
- **খ:** 2 এর ঘরের অঙ্ক আবার দেখো।
- **গ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **ঘ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 30 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(11111)₂"},{"key":"b","text":"(1111)₂"},{"key":"c","text":"(11100)₂"},{"key":"d","text":"(11110)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 30 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$30 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (11110)₂।

অন্যগুলো কেন নয়:
- **ক:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **গ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 27 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(11001)₂"},{"key":"b","text":"(11111)₂"},{"key":"c","text":"(11010)₂"},{"key":"d","text":"(11011)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 27 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$27 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (11011)₂।

অন্যগুলো কেন নয়:
- **ক:** 2 এর ঘরের অঙ্ক আবার দেখো।
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **গ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 45 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(101100)₂"},{"key":"b","text":"(110001)₂"},{"key":"c","text":"(101101)₂"},{"key":"d","text":"(101111)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 45 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$45 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (101101)₂।

অন্যগুলো কেন নয়:
- **ক:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **ঘ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 13 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(1101)₂"},{"key":"b","text":"(1011)₂"},{"key":"c","text":"(1100)₂"},{"key":"d","text":"(1111)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 13 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$13 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (1101)₂।

অন্যগুলো কেন নয়:
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **গ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **ঘ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 37 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(100100)₂"},{"key":"b","text":"(101001)₂"},{"key":"c","text":"(100101)₂"},{"key":"d","text":"(100111)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 37 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$37 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (100101)₂।

অন্যগুলো কেন নয়:
- **ক:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **ঘ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 5 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(101)₂"},{"key":"b","text":"(111)₂"},{"key":"c","text":"(1001)₂"},{"key":"d","text":"(100)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 5 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$5 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (101)₂।

অন্যগুলো কেন নয়:
- **খ:** 2 এর ঘরের অঙ্ক আবার দেখো।
- **গ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **ঘ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দশমিক সংখ্যা 21 এর বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(10101)₂"},{"key":"b","text":"(11001)₂"},{"key":"c","text":"(10100)₂"},{"key":"d","text":"(10111)₂"}]$j$::jsonb, 'engine:HP2.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$দশমিক সংখ্যা 21 এর বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:HP2.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$21 কে বারবার 2 দিয়ে ভাগ করে ভাগশেষ নিচ থেকে উপরে পড়ো।
= (10101)₂।

অন্যগুলো কেন নয়:
- **খ:** ভাগশেষ নিচ থেকে উপরে পড়তে হয়।
- **গ:** সর্বশেষ (LSB) অঙ্ক মিলাও: বিজোড় সংখ্যায় 1।
- **ঘ:** 2 এর ঘরের অঙ্ক আবার দেখো।

> বাইনারিতে ঘরের মান: 1, 2, 4, 8, 16, 32…$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.5.t002', pg_temp.tid('phy2', 10, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.5.t002","topic":5,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"b":"101","n":"5","y1":"6","y2":"9","y3":"3"},{"b":"1001","n":"9","y1":"10","y2":"13","y3":"7"},{"b":"1100","n":"12","y1":"13","y2":"3","y3":"10"},{"b":"1101","n":"13","y1":"14","y2":"11","y3":"15"},{"b":"10010","n":"18","y1":"19","y2":"9","y3":"16"},{"b":"10101","n":"21","y1":"22","y2":"25","y3":"19"},{"b":"11001","n":"25","y1":"26","y2":"19","y3":"23"},{"b":"11011","n":"27","y1":"28","y2":"31","y3":"25"},{"b":"11110","n":"30","y1":"31","y2":"15","y3":"28"},{"b":"100101","n":"37","y1":"38","y2":"41","y3":"35"},{"b":"101101","n":"45","y1":"46","y2":"49","y3":"43"},{"b":"110110","n":"54","y1":"55","y2":"27","y3":"52"}],"variants":[{"stems":["বাইনারি সংখ্যা ({b})₂ এর দশমিক মান কত?"],"answer_text":"{n}","distractors":[{"text":"{y1}","why":"প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।"},{"text":"{y2}","why":"ডান দিক থেকে ঘর গোনা শুরু।"},{"text":"{y3}","why":"সবগুলো ঘরের মান যোগ করো।"}],"solution":["ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।","= {n}।"]}],"concept":["(1011)₂ = 8 + 0 + 2 + 1 = 11।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"10"},{"key":"c","text":"13"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 9।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **গ:** ডান দিক থেকে ঘর গোনা শুরু।
- **ঘ:** সবগুলো ঘরের মান যোগ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"13"},{"key":"c","text":"7"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 9।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **খ:** ডান দিক থেকে ঘর গোনা শুরু।
- **গ:** সবগুলো ঘরের মান যোগ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (1101)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"11"},{"key":"c","text":"15"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (1101)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 13।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **খ:** ডান দিক থেকে ঘর গোনা শুরু।
- **গ:** সবগুলো ঘরের মান যোগ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (11001)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19"},{"key":"b","text":"26"},{"key":"c","text":"23"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (11001)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 25।

অন্যগুলো কেন নয়:
- **ক:** ডান দিক থেকে ঘর গোনা শুরু।
- **খ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **গ:** সবগুলো ঘরের মান যোগ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (100101)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"35"},{"key":"b","text":"38"},{"key":"c","text":"41"},{"key":"d","text":"37"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (100101)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 37।

অন্যগুলো কেন নয়:
- **ক:** সবগুলো ঘরের মান যোগ করো।
- **খ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **গ:** ডান দিক থেকে ঘর গোনা শুরু।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (10010)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"18"},{"key":"c","text":"19"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (10010)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 18।

অন্যগুলো কেন নয়:
- **ক:** সবগুলো ঘরের মান যোগ করো।
- **গ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **ঘ:** ডান দিক থেকে ঘর গোনা শুরু।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (101)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (101)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 5।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **খ:** ডান দিক থেকে ঘর গোনা শুরু।
- **ঘ:** সবগুলো ঘরের মান যোগ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"9"},{"key":"c","text":"10"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (1001)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 9।

অন্যগুলো কেন নয়:
- **ক:** সবগুলো ঘরের মান যোগ করো।
- **গ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।
- **ঘ:** ডান দিক থেকে ঘর গোনা শুরু।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (1101)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"13"},{"key":"c","text":"11"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (1101)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 13।

অন্যগুলো কেন নয়:
- **ক:** সবগুলো ঘরের মান যোগ করো।
- **গ:** ডান দিক থেকে ঘর গোনা শুরু।
- **ঘ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাইনারি সংখ্যা (11110)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15"},{"key":"b","text":"28"},{"key":"c","text":"30"},{"key":"d","text":"31"}]$j$::jsonb, 'engine:HP2.10.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$বাইনারি সংখ্যা (11110)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:HP2.10.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ডান থেকে ঘরের মান 1, 2, 4, 8…; 1 থাকা ঘরগুলোর মান যোগ করো।
= 30।

অন্যগুলো কেন নয়:
- **ক:** ডান দিক থেকে ঘর গোনা শুরু।
- **খ:** সবগুলো ঘরের মান যোগ করো।
- **ঘ:** প্রতিটি অঙ্ককে তার ঘরের মান দিয়ে গুণ করো।

> (1011)₂ = 8 + 0 + 2 + 1 = 11।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.4.t001', pg_temp.tid('phy2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.4.t001","topic":4,"level":2,"vars":{"Ie":{"set":[5,10,20]},"a":{"set":[0.95,0.98,0.99]}},"variants":[{"stems":["একটি ট্রানজিস্টরের নিঃসারক প্রবাহ {Ie} mA এবং প্রবাহ বিবর্ধন গুণক α = {a}। সংগ্রাহক প্রবাহ কত mA?"],"answer":"a*Ie","format":"r2","positive":true,"distractors":[{"expr":"Ie","why":"Ic = αIe।"},{"expr":"(1-a)*Ie","why":"এটা ভূমি প্রবাহ।"},{"expr":"Ie/a","why":"গুণ হবে।"}],"solution":["Ic = αIe = {a} × {Ie}।","= {=a*Ie|r2} mA।"],"unit":"mA"}],"concept":["Ie = Ib + Ic।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.95। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 mA"},{"key":"b","text":"5.26 mA"},{"key":"c","text":"4.75 mA"},{"key":"d","text":"0.25 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.95। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ic = αIe = 0.95 × 5।
= 4.75 mA।

অন্যগুলো কেন নয়:
- **ক:** Ic = αIe।
- **খ:** গুণ হবে।
- **ঘ:** এটা ভূমি প্রবাহ।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.95। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 mA"},{"key":"b","text":"4.75 mA"},{"key":"c","text":"5.26 mA"},{"key":"d","text":"5 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.95। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Ic = αIe = 0.95 × 5।
= 4.75 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূমি প্রবাহ।
- **গ:** গুণ হবে।
- **ঘ:** Ic = αIe।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10.2 mA"},{"key":"b","text":"10 mA"},{"key":"c","text":"9.8 mA"},{"key":"d","text":"0.2 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ic = αIe = 0.98 × 10।
= 9.8 mA।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** Ic = αIe।
- **ঘ:** এটা ভূমি প্রবাহ।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.95 mA"},{"key":"b","text":"0.05 mA"},{"key":"c","text":"5.05 mA"},{"key":"d","text":"5 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = αIe = 0.99 × 5।
= 4.95 mA।

অন্যগুলো কেন নয়:
- **খ:** এটা ভূমি প্রবাহ।
- **গ:** গুণ হবে।
- **ঘ:** Ic = αIe।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 mA"},{"key":"b","text":"4.9 mA"},{"key":"c","text":"0.1 mA"},{"key":"d","text":"5.1 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Ic = αIe = 0.98 × 5।
= 4.9 mA।

অন্যগুলো কেন নয়:
- **ক:** Ic = αIe।
- **গ:** এটা ভূমি প্রবাহ।
- **ঘ:** গুণ হবে।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 20 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20.2 mA"},{"key":"b","text":"0.2 mA"},{"key":"c","text":"20 mA"},{"key":"d","text":"19.8 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 20 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Ic = αIe = 0.99 × 20।
= 19.8 mA।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** এটা ভূমি প্রবাহ।
- **গ:** Ic = αIe।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 mA"},{"key":"b","text":"10 mA"},{"key":"c","text":"10.2 mA"},{"key":"d","text":"9.8 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Ic = αIe = 0.98 × 10।
= 9.8 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূমি প্রবাহ।
- **খ:** Ic = αIe।
- **গ:** গুণ হবে।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 mA"},{"key":"b","text":"5 mA"},{"key":"c","text":"0.1 mA"},{"key":"d","text":"5.1 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.98। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = αIe = 0.98 × 5।
= 4.9 mA।

অন্যগুলো কেন নয়:
- **খ:** Ic = αIe।
- **গ:** এটা ভূমি প্রবাহ।
- **ঘ:** গুণ হবে।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 mA"},{"key":"b","text":"5.05 mA"},{"key":"c","text":"4.95 mA"},{"key":"d","text":"5 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 5 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ic = αIe = 0.99 × 5।
= 4.95 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূমি প্রবাহ।
- **খ:** গুণ হবে।
- **ঘ:** Ic = αIe।

> Ie = Ib + Ic।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 mA"},{"key":"b","text":"10.1 mA"},{"key":"c","text":"0.1 mA"},{"key":"d","text":"9.9 mA"}]$j$::jsonb, 'engine:HP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের নিঃসারক প্রবাহ 10 mA এবং প্রবাহ বিবর্ধন গুণক α = 0.99। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Ic = αIe = 0.99 × 10।
= 9.9 mA।

অন্যগুলো কেন নয়:
- **ক:** Ic = αIe।
- **খ:** গুণ হবে।
- **গ:** এটা ভূমি প্রবাহ।

> Ie = Ib + Ic।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.4.t002', pg_temp.tid('phy2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.4.t002","topic":4,"level":2,"vars":{"a":{"set":[0.95,0.98,0.99,0.9]}},"variants":[{"stems":["একটি ট্রানজিস্টরের α = {a} হলে β এর মান কত?"],"answer":"a/(1-a)","format":"r0","positive":true,"distractors":[{"expr":"1/(1-a)","why":"β = α/(1 − α)।"},{"expr":"a/(1+a)","why":"উল্টো সূত্র।"},{"expr":"(1-a)/a","why":"অনুপাত উল্টো।"}],"solution":["β = α/(1 − α) = {a}/{=1-a|r2}।","≈ {=a/(1-a)|r0}।"]}],"concept":["β = Ic/Ib, α = Ic/Ie।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.95 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19"},{"key":"b","text":"20"},{"key":"c","text":"9"},{"key":"d","text":"38"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.95 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = α/(1 − α) = 0.95/0.05।
≈ 19।

অন্যগুলো কেন নয়:
- **খ:** β = α/(1 − α)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"24"},{"key":"c","text":"49"},{"key":"d","text":"98"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.98/0.02।
≈ 49।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.9/0.1।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** β = α/(1 − α)।

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98"},{"key":"b","text":"50"},{"key":"c","text":"49"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.98/0.02।
≈ 49।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** β = α/(1 − α)।
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"18"},{"key":"c","text":"5"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.9/0.1।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.99 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"99"},{"key":"b","text":"49"},{"key":"c","text":"100"},{"key":"d","text":"198"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.99 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = α/(1 − α) = 0.99/0.01।
≈ 99।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** β = α/(1 − α)।
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"9"},{"key":"c","text":"5"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.9 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = α/(1 − α) = 0.9/0.1।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24"},{"key":"b","text":"98"},{"key":"c","text":"50"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.98/0.02।
≈ 49।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** β = α/(1 − α)।

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.99 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100"},{"key":"b","text":"198"},{"key":"c","text":"49"},{"key":"d","text":"99"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.99 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.99/0.01।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"49"},{"key":"c","text":"24"},{"key":"d","text":"98"}]$j$::jsonb, 'engine:HP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের α = 0.98 হলে β এর মান কত?$j$ and x.source_note = 'engine:HP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = α/(1 − α) = 0.98/0.02।
≈ 49।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> β = Ic/Ib, α = Ic/Ie।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.4.t003', pg_temp.tid('phy2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.4.t003","topic":4,"level":2,"vars":{"Ib":{"set":[20,40,50]},"beta":{"set":[50,100,150]}},"variants":[{"stems":["একটি ট্রানজিস্টরের β = {beta} এবং ভূমি প্রবাহ {Ib} μA। সংগ্রাহক প্রবাহ কত mA?"],"answer":"beta*Ib/1000","format":"r2","positive":true,"distractors":[{"expr":"beta*Ib","why":"μA → mA।"},{"expr":"Ib/beta/1000","why":"Ic = βIb।"},{"expr":"(beta+1)*Ib/1000","why":"এটা নিঃসারক প্রবাহ।"}],"solution":["Ic = βIb = {beta} × {Ib} μA।","= {=beta*Ib/1000|r2} mA।"],"unit":"mA"}],"concept":["সাধারণ নিঃসারক সংযোগে বিবর্ধন β।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 50 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mA"},{"key":"b","text":"1000 mA"},{"key":"c","text":"2 mA"},{"key":"d","text":"1.02 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 50 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = βIb = 50 × 20 μA।
= 1 mA।

অন্যগুলো কেন নয়:
- **খ:** μA → mA।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা নিঃসারক প্রবাহ।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 mA"},{"key":"b","text":"6 mA"},{"key":"c","text":"6.04 mA"},{"key":"d","text":"6000 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Ic = βIb = 150 × 40 μA।
= 6 mA।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা নিঃসারক প্রবাহ।
- **ঘ:** μA → mA।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 mA"},{"key":"b","text":"15 mA"},{"key":"c","text":"7.55 mA"},{"key":"d","text":"7500 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = βIb = 150 × 50 μA।
= 7.5 mA।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা নিঃসারক প্রবাহ।
- **ঘ:** μA → mA।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 100 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.05 mA"},{"key":"b","text":"5 mA"},{"key":"c","text":"10 mA"},{"key":"d","text":"5000 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 100 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Ic = βIb = 100 × 50 μA।
= 5 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা নিঃসারক প্রবাহ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** μA → mA।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 100 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 mA"},{"key":"b","text":"2.02 mA"},{"key":"c","text":"2000 mA"},{"key":"d","text":"4 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 100 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = βIb = 100 × 20 μA।
= 2 mA।

অন্যগুলো কেন নয়:
- **খ:** এটা নিঃসারক প্রবাহ।
- **গ:** μA → mA।
- **ঘ:** A common slip value — recheck each step.

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7500 mA"},{"key":"b","text":"7.55 mA"},{"key":"c","text":"7.5 mA"},{"key":"d","text":"15 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ic = βIb = 150 × 50 μA।
= 7.5 mA।

অন্যগুলো কেন নয়:
- **ক:** μA → mA।
- **খ:** এটা নিঃসারক প্রবাহ।
- **ঘ:** A common slip value — recheck each step.

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 mA"},{"key":"b","text":"7500 mA"},{"key":"c","text":"7.55 mA"},{"key":"d","text":"7.5 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 50 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Ic = βIb = 150 × 50 μA।
= 7.5 mA।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** μA → mA।
- **গ:** এটা নিঃসারক প্রবাহ।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.02 mA"},{"key":"b","text":"3 mA"},{"key":"c","text":"3000 mA"},{"key":"d","text":"6 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 20 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Ic = βIb = 150 × 20 μA।
= 3 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা নিঃসারক প্রবাহ।
- **গ:** μA → mA।
- **ঘ:** A common slip value — recheck each step.

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 50 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 mA"},{"key":"b","text":"4 mA"},{"key":"c","text":"2.04 mA"},{"key":"d","text":"2000 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 50 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Ic = βIb = 50 × 40 μA।
= 2 mA।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা নিঃসারক প্রবাহ।
- **ঘ:** μA → mA।

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.04 mA"},{"key":"b","text":"6000 mA"},{"key":"c","text":"6 mA"},{"key":"d","text":"12 mA"}]$j$::jsonb, 'engine:HP2.10.4.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের β = 150 এবং ভূমি প্রবাহ 40 μA। সংগ্রাহক প্রবাহ কত mA?$j$ and x.source_note = 'engine:HP2.10.4.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Ic = βIb = 150 × 40 μA।
= 6 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা নিঃসারক প্রবাহ।
- **খ:** μA → mA।
- **ঘ:** A common slip value — recheck each step.

> সাধারণ নিঃসারক সংযোগে বিবর্ধন β।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.3.t001', pg_temp.tid('phy2', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.3.t001","topic":3,"level":2,"vars":{"V0":{"set":[220,311]},"kind":{"set":[1]}},"variants":[{"stems":["একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান {V0} V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)"],"answer":"V0/3.1416","format":"r0","positive":true,"distractors":[{"expr":"2*V0/3.1416","why":"এটা পূর্ণতরঙ্গের জন্য।"},{"expr":"V0/1.4142","why":"এটা rms মান।"},{"expr":"V0","why":"অর্ধচক্র কাটা পড়ে।"}],"solution":["অর্ধতরঙ্গে V_dc = V₀/π = {V0}/3.1416।","≈ {=V0/3.1416|r0} V।"],"unit":"V"}],"concept":["পূর্ণতরঙ্গে V_dc = 2V₀/π।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"156 V"},{"key":"b","text":"70 V"},{"key":"c","text":"220 V"},{"key":"d","text":"140 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 220/3.1416।
≈ 70 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **গ:** অর্ধচক্র কাটা পড়ে।
- **ঘ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"99 V"},{"key":"b","text":"198 V"},{"key":"c","text":"311 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 311/3.1416।
≈ 99 V।

অন্যগুলো কেন নয়:
- **খ:** এটা পূর্ণতরঙ্গের জন্য।
- **গ:** অর্ধচক্র কাটা পড়ে।
- **ঘ:** এটা rms মান।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"70 V"},{"key":"c","text":"156 V"},{"key":"d","text":"140 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 220/3.1416।
≈ 70 V।

অন্যগুলো কেন নয়:
- **ক:** অর্ধচক্র কাটা পড়ে।
- **গ:** এটা rms মান।
- **ঘ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"156 V"},{"key":"c","text":"140 V"},{"key":"d","text":"70 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 220/3.1416।
≈ 70 V।

অন্যগুলো কেন নয়:
- **ক:** অর্ধচক্র কাটা পড়ে।
- **খ:** এটা rms মান।
- **গ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"99 V"},{"key":"c","text":"198 V"},{"key":"d","text":"311 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 311/3.1416।
≈ 99 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **গ:** এটা পূর্ণতরঙ্গের জন্য।
- **ঘ:** অর্ধচক্র কাটা পড়ে।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"140 V"},{"key":"c","text":"156 V"},{"key":"d","text":"70 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 220/3.1416।
≈ 70 V।

অন্যগুলো কেন নয়:
- **ক:** অর্ধচক্র কাটা পড়ে।
- **খ:** এটা পূর্ণতরঙ্গের জন্য।
- **গ:** এটা rms মান।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"311 V"},{"key":"c","text":"198 V"},{"key":"d","text":"99 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 311/3.1416।
≈ 99 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **খ:** অর্ধচক্র কাটা পড়ে।
- **গ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"99 V"},{"key":"c","text":"311 V"},{"key":"d","text":"198 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 311/3.1416।
≈ 99 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **গ:** অর্ধচক্র কাটা পড়ে।
- **ঘ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"311 V"},{"key":"b","text":"99 V"},{"key":"c","text":"220 V"},{"key":"d","text":"198 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 311 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 311/3.1416।
≈ 99 V।

অন্যগুলো কেন নয়:
- **ক:** অর্ধচক্র কাটা পড়ে।
- **গ:** এটা rms মান।
- **ঘ:** এটা পূর্ণতরঙ্গের জন্য।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"70 V"},{"key":"b","text":"140 V"},{"key":"c","text":"156 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:HP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধতরঙ্গ রেক্টিফায়ারে ইনপুট AC এর শীর্ষমান 220 V। আউটপুটের গড় DC বিভব কত V? (ডায়োড আদর্শ)$j$ and x.source_note = 'engine:HP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধতরঙ্গে V_dc = V₀/π = 220/3.1416।
≈ 70 V।

অন্যগুলো কেন নয়:
- **খ:** এটা পূর্ণতরঙ্গের জন্য।
- **গ:** এটা rms মান।
- **ঘ:** অর্ধচক্র কাটা পড়ে।

> পূর্ণতরঙ্গে V_dc = 2V₀/π।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.6.t001', pg_temp.tid('phy2', 10, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.10.6.t001","topic":6,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"g":"AND","A":"1","B":"0","y":"0","n":"1"},{"g":"OR","A":"1","B":"0","y":"1","n":"0"},{"g":"NAND","A":"1","B":"1","y":"0","n":"1"},{"g":"NOR","A":"0","B":"0","y":"1","n":"0"},{"g":"XOR","A":"1","B":"1","y":"0","n":"1"},{"g":"XOR","A":"1","B":"0","y":"1","n":"0"},{"g":"NAND","A":"0","B":"1","y":"1","n":"0"},{"g":"NOR","A":"1","B":"0","y":"0","n":"1"}],"variants":[{"stems":["একটি {g} গেটের ইনপুট A = {A} ও B = {B} হলে আউটপুট কত?"],"answer_text":"{y}","distractors":[{"text":"{n}","why":"{g} গেটের সত্যক সারণি আবার দেখো।"},{"text":"অনির্ধারিত","why":"ডিজিটাল গেটের আউটপুট 0 বা 1।"},{"text":"2","why":"বাইনারিতে শুধু 0 ও 1।"}],"solution":["{g} গেটের সত্যক সারণি অনুযায়ী A = {A}, B = {B} এ আউটপুট {y}।"]}],"concept":["NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 0 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"অনির্ধারিত"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 0 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 0, B = 0 এ আউটপুট 1।

অন্যগুলো কেন নয়:
- **ক:** বাইনারিতে শুধু 0 ও 1।
- **খ:** NOR গেটের সত্যক সারণি আবার দেখো।
- **ঘ:** ডিজিটাল গেটের আউটপুট 0 বা 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি XOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"অনির্ধারিত"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি XOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$XOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 1।

অন্যগুলো কেন নয়:
- **খ:** ডিজিটাল গেটের আউটপুট 0 বা 1।
- **গ:** বাইনারিতে শুধু 0 ও 1।
- **ঘ:** XOR গেটের সত্যক সারণি আবার দেখো।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"অনির্ধারিত"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** NOR গেটের সত্যক সারণি আবার দেখো।
- **খ:** বাইনারিতে শুধু 0 ও 1।
- **গ:** ডিজিটাল গেটের আউটপুট 0 বা 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনির্ধারিত"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** ডিজিটাল গেটের আউটপুট 0 বা 1।
- **গ:** NOR গেটের সত্যক সারণি আবার দেখো।
- **ঘ:** বাইনারিতে শুধু 0 ও 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NAND গেটের ইনপুট A = 0 ও B = 1 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"অনির্ধারিত"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NAND গেটের ইনপুট A = 0 ও B = 1 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$NAND গেটের সত্যক সারণি অনুযায়ী A = 0, B = 1 এ আউটপুট 1।

অন্যগুলো কেন নয়:
- **খ:** বাইনারিতে শুধু 0 ও 1।
- **গ:** NAND গেটের সত্যক সারণি আবার দেখো।
- **ঘ:** ডিজিটাল গেটের আউটপুট 0 বা 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"অনির্ধারিত"},{"key":"c","text":"2"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** NOR গেটের সত্যক সারণি আবার দেখো।
- **খ:** ডিজিটাল গেটের আউটপুট 0 বা 1।
- **গ:** বাইনারিতে শুধু 0 ও 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি OR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0"},{"key":"c","text":"অনির্ধারিত"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি OR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$OR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 1।

অন্যগুলো কেন নয়:
- **ক:** বাইনারিতে শুধু 0 ও 1।
- **খ:** OR গেটের সত্যক সারণি আবার দেখো।
- **গ:** ডিজিটাল গেটের আউটপুট 0 বা 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি XOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"অনির্ধারিত"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি XOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$XOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 1।

অন্যগুলো কেন নয়:
- **খ:** বাইনারিতে শুধু 0 ও 1।
- **গ:** ডিজিটাল গেটের আউটপুট 0 বা 1।
- **ঘ:** XOR গেটের সত্যক সারণি আবার দেখো।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনির্ধারিত"},{"key":"b","text":"0"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** ডিজিটাল গেটের আউটপুট 0 বা 1।
- **গ:** বাইনারিতে শুধু 0 ও 1।
- **ঘ:** NOR গেটের সত্যক সারণি আবার দেখো।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"2"},{"key":"c","text":"0"},{"key":"d","text":"অনির্ধারিত"}]$j$::jsonb, 'engine:HP2.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$একটি NOR গেটের ইনপুট A = 1 ও B = 0 হলে আউটপুট কত?$j$ and x.source_note = 'engine:HP2.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$NOR গেটের সত্যক সারণি অনুযায়ী A = 1, B = 0 এ আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** NOR গেটের সত্যক সারণি আবার দেখো।
- **খ:** বাইনারিতে শুধু 0 ও 1।
- **ঘ:** ডিজিটাল গেটের আউটপুট 0 বা 1।

> NAND ও NOR কে সর্বজনীন গেট বলে — এগুলো দিয়ে যেকোনো গেট তৈরি করা যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.6.p001', pg_temp.tid('phy2', 10, 6), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.10.6.p001","topic":6,"level":2,"stems":{"pick_true":["বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?"],"pick_false":["বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?"]},"true":[{"text":"A + 1 = 1","why":"OR এ 1 থাকলেই 1।"},{"text":"A · 0 = 0","why":"AND এ 0 থাকলেই 0।"},{"text":"A + A' = 1","why":"পূরক নিয়ম।"},{"text":"(A · B)' = A' + B'","why":"ডি মরগান।"}],"false":[{"text":"A + 1 = A","why":"A + 1 = 1।"},{"text":"A · A' = 1","why":"= 0।"},{"text":"(A + B)' = A' + B'","why":"= A' · B'।"},{"text":"A + A = 2A","why":"A + A = A।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + 1 = A"},{"key":"b","text":"A + 1 = 1"},{"key":"c","text":"A · 0 = 0"},{"key":"d","text":"(A · B)' = A' + B'"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: A + 1 = 1।

অন্যগুলো কেন নয়:
- **খ:** True: OR এ 1 থাকলেই 1।
- **গ:** True: AND এ 0 থাকলেই 0।
- **ঘ:** True: ডি মরগান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(A + B)' = A' + B'"},{"key":"b","text":"A + 1 = A"},{"key":"c","text":"A + A = 2A"},{"key":"d","text":"A + 1 = 1"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: OR এ 1 থাকলেই 1।

অন্যগুলো কেন নয়:
- **ক:** False: = A' · B'।
- **খ:** False: A + 1 = 1।
- **গ:** False: A + A = A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A · A' = 1"},{"key":"b","text":"A + A = 2A"},{"key":"c","text":"(A · B)' = A' + B'"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ডি মরগান।

অন্যগুলো কেন নয়:
- **ক:** False: = 0।
- **খ:** False: A + A = A।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A · A' = 1"},{"key":"b","text":"(A + B)' = A' + B'"},{"key":"c","text":"A + A' = 1"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: পূরক নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: = 0।
- **খ:** False: = A' · B'।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + 1 = A"},{"key":"b","text":"(A + B)' = A' + B'"},{"key":"c","text":"A · A' = 1"},{"key":"d","text":"A + A' = 1"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পূরক নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: A + 1 = 1।
- **খ:** False: = A' · B'।
- **গ:** False: = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + 1 = 1"},{"key":"b","text":"(A · B)' = A' + B'"},{"key":"c","text":"A · 0 = 0"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** True: OR এ 1 থাকলেই 1।
- **খ:** True: ডি মরগান।
- **গ:** True: AND এ 0 থাকলেই 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A · 0 = 0"},{"key":"b","text":"(A + B)' = A' + B'"},{"key":"c","text":"A + A = 2A"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: AND এ 0 থাকলেই 0।

অন্যগুলো কেন নয়:
- **খ:** False: = A' · B'।
- **গ:** False: A + A = A।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A = 2A"},{"key":"b","text":"A + A' = 1"},{"key":"c","text":"(A + B)' = A' + B'"},{"key":"d","text":"A · A' = 1"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পূরক নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: A + A = A।
- **গ:** False: = A' · B'।
- **ঘ:** False: = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(A · B)' = A' + B'"},{"key":"b","text":"A · A' = 1"},{"key":"c","text":"A + 1 = 1"},{"key":"d","text":"A · 0 = 0"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: = 0।

অন্যগুলো কেন নয়:
- **ক:** True: ডি মরগান।
- **গ:** True: OR এ 1 থাকলেই 1।
- **ঘ:** True: AND এ 0 থাকলেই 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A' = 1"},{"key":"b","text":"A · 0 = 0"},{"key":"c","text":"(A · B)' = A' + B'"},{"key":"d","text":"A + A = 2A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A + A = A।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক নিয়ম।
- **খ:** True: AND এ 0 থাকলেই 0।
- **গ:** True: ডি মরগান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + 1 = 1"},{"key":"b","text":"A · 0 = 0"},{"key":"c","text":"A + A' = 1"},{"key":"d","text":"A + A = 2A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A + A = A।

অন্যগুলো কেন নয়:
- **ক:** True: OR এ 1 থাকলেই 1।
- **খ:** True: AND এ 0 থাকলেই 0।
- **গ:** True: পূরক নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(A · B)' = A' + B'"},{"key":"b","text":"A + A = 2A"},{"key":"c","text":"A · A' = 1"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ডি মরগান।

অন্যগুলো কেন নয়:
- **খ:** False: A + A = A।
- **গ:** False: = 0।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A = 2A"},{"key":"b","text":"A · 0 = 0"},{"key":"c","text":"A + A' = 1"},{"key":"d","text":"(A · B)' = A' + B'"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: A + A = A।

অন্যগুলো কেন নয়:
- **খ:** True: AND এ 0 থাকলেই 0।
- **গ:** True: পূরক নিয়ম।
- **ঘ:** True: ডি মরগান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(A · B)' = A' + B'"},{"key":"b","text":"(A + B)' = A' + B'"},{"key":"c","text":"A · 0 = 0"},{"key":"d","text":"A + A' = 1"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: = A' · B'।

অন্যগুলো কেন নয়:
- **ক:** True: ডি মরগান।
- **গ:** True: AND এ 0 থাকলেই 0।
- **ঘ:** True: পূরক নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A · A' = 1"},{"key":"b","text":"A + A = 2A"},{"key":"c","text":"A + 1 = 1"},{"key":"d","text":"(A + B)' = A' + B'"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: OR এ 1 থাকলেই 1।

অন্যগুলো কেন নয়:
- **ক:** False: = 0।
- **খ:** False: A + A = A।
- **ঘ:** False: = A' · B'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A = 2A"},{"key":"b","text":"A + A' = 1"},{"key":"c","text":"A · A' = 1"},{"key":"d","text":"(A + B)' = A' + B'"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পূরক নিয়ম।

অন্যগুলো কেন নয়:
- **ক:** False: A + A = A।
- **গ:** False: = 0।
- **ঘ:** False: = A' · B'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A = 2A"},{"key":"b","text":"A + 1 = 1"},{"key":"c","text":"A · A' = 1"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: OR এ 1 থাকলেই 1।

অন্যগুলো কেন নয়:
- **ক:** False: A + A = A।
- **গ:** False: = 0।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"(A · B)' = A' + B'"},{"key":"b","text":"A + A' = 1"},{"key":"c","text":"(A + B)' = A' + B'"},{"key":"d","text":"A · 0 = 0"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: = A' · B'।

অন্যগুলো কেন নয়:
- **ক:** True: ডি মরগান।
- **খ:** True: পূরক নিয়ম।
- **ঘ:** True: AND এ 0 থাকলেই 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A = 2A"},{"key":"b","text":"A · 0 = 0"},{"key":"c","text":"A + 1 = A"},{"key":"d","text":"A · A' = 1"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: AND এ 0 থাকলেই 0।

অন্যগুলো কেন নয়:
- **ক:** False: A + A = A।
- **গ:** False: A + 1 = 1।
- **ঘ:** False: = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"A + A' = 1"},{"key":"b","text":"A · A' = 1"},{"key":"c","text":"A · 0 = 0"},{"key":"d","text":"(A · B)' = A' + B'"}]$j$::jsonb, 'engine:HP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিত অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: = 0।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক নিয়ম।
- **গ:** True: AND এ 0 থাকলেই 0।
- **ঘ:** True: ডি মরগান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.2.p001', pg_temp.tid('phy2', 10, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.10.2.p001","topic":2,"level":2,"stems":{"pick_true":["অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?"],"pick_false":["অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।","why":"অতিরিক্ত ইলেকট্রন।"},{"text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।","why":"হোল।"},{"text":"p-টাইপে সংখ্যাগুরু বাহক হোল।","why":"সংজ্ঞা।"},{"text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।","why":"বাহক বাড়ে।"}],"false":[{"text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।","why":"সামগ্রিকভাবে নিস্তড়িৎ।"},{"text":"বোরন মেশালে n-টাইপ হয়।","why":"p-টাইপ।"},{"text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।","why":"কমে।"},{"text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।","why":"অনেক বেশি (>3 eV)।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"b","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"},{"key":"c","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"d","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: হোল।
- **গ:** True: অতিরিক্ত ইলেকট্রন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"b","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"c","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"d","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: সামগ্রিকভাবে নিস্তড়িৎ।
- **খ:** False: p-টাইপ।
- **গ:** False: অনেক বেশি (>3 eV)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"b","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"c","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"d","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: p-টাইপ।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: অতিরিক্ত ইলেকট্রন।
- **ঘ:** True: হোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"b","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"d","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: p-টাইপ।
- **গ:** False: কমে।
- **ঘ:** False: অনেক বেশি (>3 eV)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"b","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"d","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: বাহক বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** False: অনেক বেশি (>3 eV)।
- **খ:** False: p-টাইপ।
- **ঘ:** False: সামগ্রিকভাবে নিস্তড়িৎ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"b","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"d","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: p-টাইপ।

অন্যগুলো কেন নয়:
- **ক:** True: অতিরিক্ত ইলেকট্রন।
- **গ:** True: বাহক বাড়ে।
- **ঘ:** True: হোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"},{"key":"b","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"d","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: হোল।
- **খ:** True: বাহক বাড়ে।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"b","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"c","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"d","text":"বোরন মেশালে n-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: অনেক বেশি (>3 eV)।
- **ঘ:** False: p-টাইপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"b","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"c","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"},{"key":"d","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: হোল।

অন্যগুলো কেন নয়:
- **ক:** False: p-টাইপ।
- **খ:** False: অনেক বেশি (>3 eV)।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"b","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"c","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"d","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: অনেক বেশি (>3 eV)।

অন্যগুলো কেন নয়:
- **ক:** True: বাহক বাড়ে।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: হোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"b","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"c","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"d","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অতিরিক্ত ইলেকট্রন।

অন্যগুলো কেন নয়:
- **ক:** False: সামগ্রিকভাবে নিস্তড়িৎ।
- **গ:** False: p-টাইপ।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"b","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"c","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"d","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বাহক বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** False: অনেক বেশি (>3 eV)।
- **খ:** False: কমে।
- **গ:** False: সামগ্রিকভাবে নিস্তড়িৎ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"b","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"c","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"d","text":"বোরন মেশালে n-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **খ:** False: অনেক বেশি (>3 eV)।
- **ঘ:** False: p-টাইপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"b","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"c","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"d","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: p-টাইপ।

অন্যগুলো কেন নয়:
- **খ:** True: অতিরিক্ত ইলেকট্রন।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: হোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"b","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"d","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: বাহক বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** False: p-টাইপ।
- **খ:** False: কমে।
- **ঘ:** False: সামগ্রিকভাবে নিস্তড়িৎ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"},{"key":"b","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"c","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"d","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বাহক বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** False: অনেক বেশি (>3 eV)।
- **খ:** False: সামগ্রিকভাবে নিস্তড়িৎ।
- **গ:** False: p-টাইপ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"b","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"c","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"d","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অতিরিক্ত ইলেকট্রন।

অন্যগুলো কেন নয়:
- **ক:** False: সামগ্রিকভাবে নিস্তড়িৎ।
- **গ:** False: কমে।
- **ঘ:** False: অনেক বেশি (>3 eV)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"b","text":"n-টাইপ অর্ধপরিবাহী ঋণাত্মক আধানযুক্ত।"},{"key":"c","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"d","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অতিরিক্ত ইলেকট্রন।

অন্যগুলো কেন নয়:
- **খ:** False: সামগ্রিকভাবে নিস্তড়িৎ।
- **গ:** False: p-টাইপ।
- **ঘ:** False: অনেক বেশি (>3 eV)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পঞ্চযোজী অপদ্রব্য মেশালে n-টাইপ অর্ধপরিবাহী হয়।"},{"key":"b","text":"p-টাইপে সংখ্যাগুরু বাহক হোল।"},{"key":"c","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"d","text":"ত্রিযোজী অপদ্রব্য মেশালে p-টাইপ হয়।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: p-টাইপ।

অন্যগুলো কেন নয়:
- **ক:** True: অতিরিক্ত ইলেকট্রন।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: হোল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ বাড়ে।"},{"key":"b","text":"তাপমাত্রা বাড়লে অর্ধপরিবাহীর রোধ কমে।"},{"key":"c","text":"বোরন মেশালে n-টাইপ হয়।"},{"key":"d","text":"অন্তরকের নিষিদ্ধ শক্তি ব্যবধান খুব কম।"}]$j$::jsonb, 'engine:HP2.10.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 2) and not exists (select 1 from questions x where x.body = $j$অর্ধপরিবাহী সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.10.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: বাহক বাড়ে।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: p-টাইপ।
- **ঘ:** False: অনেক বেশি (>3 eV)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.3.q001', pg_temp.tid('phy2', 10, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.10.3.q001","topic":3,"level":2,"stems":["p-n জংশন ডায়োডকে সম্মুখী ঝোঁকে যুক্ত করলে —"],"options":["নিঃশেষিত স্তর সরু হয়, প্রবাহ চলে","নিঃশেষিত স্তর চওড়া হয়","কোনো প্রবাহ চলে না","ডায়োড নষ্ট হয়"],"answer":0,"why_wrong":{"1":"এটা বিমুখী ঝোঁকে ঘটে।","2":"সম্মুখী ঝোঁকে প্রবাহ চলে।","3":"স্বাভাবিক কার্যপ্রণালী।"},"explanation":["p প্রান্ত ধনাত্মক, n প্রান্ত ঋণাত্মক — বিভব বাধা কমে, বাহক জংশন পার হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$p-n জংশন ডায়োডকে সম্মুখী ঝোঁকে যুক্ত করলে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো প্রবাহ চলে না"},{"key":"b","text":"নিঃশেষিত স্তর চওড়া হয়"},{"key":"c","text":"নিঃশেষিত স্তর সরু হয়, প্রবাহ চলে"},{"key":"d","text":"ডায়োড নষ্ট হয়"}]$j$::jsonb, 'engine:HP2.10.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$p-n জংশন ডায়োডকে সম্মুখী ঝোঁকে যুক্ত করলে —$j$ and x.source_note = 'engine:HP2.10.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$p প্রান্ত ধনাত্মক, n প্রান্ত ঋণাত্মক — বিভব বাধা কমে, বাহক জংশন পার হয়।

অন্যগুলো কেন নয়:
- **ক:** সম্মুখী ঝোঁকে প্রবাহ চলে।
- **খ:** এটা বিমুখী ঝোঁকে ঘটে।
- **ঘ:** স্বাভাবিক কার্যপ্রণালী।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.10.1.q001', pg_temp.tid('phy2', 10, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.10.1.q001","topic":1,"level":2,"stems":["সিলিকনের নিষিদ্ধ শক্তি ব্যবধান প্রায় —"],"options":["1.1 eV","0.7 eV","6 eV","0 eV"],"answer":0,"why_wrong":{"1":"জার্মেনিয়ামের প্রায় 0.7 eV।","2":"এটা অন্তরকের (হীরা)।","3":"পরিবাহীতে ব্যান্ড উপরিপাতিত।"},"explanation":["অর্ধপরিবাহীর শক্তি ব্যবধান ছোট (~1 eV), অন্তরকের বড় (> 3 eV)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সিলিকনের নিষিদ্ধ শক্তি ব্যবধান প্রায় —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 eV"},{"key":"b","text":"0.7 eV"},{"key":"c","text":"1.1 eV"},{"key":"d","text":"6 eV"}]$j$::jsonb, 'engine:HP2.10.1.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$সিলিকনের নিষিদ্ধ শক্তি ব্যবধান প্রায় —$j$ and x.source_note = 'engine:HP2.10.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধপরিবাহীর শক্তি ব্যবধান ছোট (~1 eV), অন্তরকের বড় (> 3 eV)।

অন্যগুলো কেন নয়:
- **ক:** পরিবাহীতে ব্যান্ড উপরিপাতিত।
- **খ:** জার্মেনিয়ামের প্রায় 0.7 eV।
- **ঘ:** এটা অন্তরকের (হীরা)।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি মোবাইল চার্জারে 220 V (rms), 50 Hz AC কে 12 V শীর্ষমানে নামিয়ে চারটি ডায়োড দিয়ে ব্রিজ রেক্টিফায়ারে DC করা হয়। প্রতিটি সিলিকন ডায়োডে সম্মুখী বিভব পতন 0.7 V।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি মোবাইল চার্জারে 220 V (rms), 50 Hz AC কে 12 V শীর্ষমানে নামিয়ে চারটি ডায়োড দিয়ে ব্রিজ রেক্টিফায়ারে DC করা হয়। প্রতিটি সিলিকন ডায়োডে সম্মুখী বিভব পতন 0.7 V।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$রেক্টিফায়ার কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে বর্তনী পরিবর্তী প্রবাহকে একমুখী প্রবাহে রূপান্তর করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ডায়োড একমুখী প্রবাহ চালনা করে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সম্মুখী ঝোঁকে বিভব বাধা কমে প্রবাহ চলে; বিমুখী ঝোঁকে নিঃশেষিত স্তর চওড়া হয়ে প্রবাহ প্রায় শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$রেক্টিফায়ারের আউটপুটের শীর্ষ বিভব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ব্রিজে একসাথে দুটি ডায়োড পরিবাহী: V = 12 − 2 × 0.7 = 10.6 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আউটপুটের কম্পাঙ্ক কত হবে এবং অর্ধতরঙ্গ রেক্টিফায়ারের চেয়ে এটি কেন ভালো — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পূর্ণতরঙ্গে উভয় অর্ধচক্র ব্যবহৃত হয়, স্পন্দন কম্পাঙ্ক 100 Hz। গড় DC = 2V₀/π (অর্ধতরঙ্গের দ্বিগুণ), তরঙ্গায়ন কম, ফিল্টার করা সহজ — দক্ষতা বেশি।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি n-p-n ট্রানজিস্টর সাধারণ নিঃসারক বিবর্ধক হিসেবে ব্যবহৃত। ভূমি প্রবাহ 40 μA এবং সংগ্রাহক প্রবাহ 4 mA। সংগ্রাহক বর্তনীতে 2 kΩ রোধ এবং ইনপুট রোধ 1 kΩ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি n-p-n ট্রানজিস্টর সাধারণ নিঃসারক বিবর্ধক হিসেবে ব্যবহৃত। ভূমি প্রবাহ 40 μA এবং সংগ্রাহক প্রবাহ 4 mA। সংগ্রাহক বর্তনীতে 2 kΩ রোধ এবং ইনপুট রোধ 1 kΩ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ট্রানজিস্টর কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তিন প্রান্তবিশিষ্ট অর্ধপরিবাহী যন্ত্র (নিঃসারক, ভূমি, সংগ্রাহক), যা বিবর্ধক ও সুইচ হিসেবে কাজ করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ট্রানজিস্টরের ভূমি অংশ পাতলা ও হালকা অপমিশ্রিত হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যাতে নিঃসারক থেকে আসা বাহকের খুব কম অংশ ভূমিতে পুনর্মিলিত হয় এবং বেশিরভাগ সংগ্রাহকে পৌঁছায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ট্রানজিস্টরের β ও α নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$β = Ic/Ib = 4000/40 = 100; α = β/(1 + β) = 100/101 ≈ 0.99।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বিবর্ধকটির বিভব বিবর্ধন ও ক্ষমতা বিবর্ধন নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Av = β × Rout/Rin = 100 × 2 = 200; ক্ষমতা বিবর্ধন = β × Av = 100 × 200 = 20000।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ঘরে দরজা খোলা থাকলে (A = 1) বা জানালা খোলা থাকলে (B = 1) এবং রাত হলে (C = 1) অ্যালার্ম (Y) বাজবে — এমন একটি লজিক বর্তনী তৈরি করতে হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ঘরে দরজা খোলা থাকলে (A = 1) বা জানালা খোলা থাকলে (B = 1) এবং রাত হলে (C = 1) অ্যালার্ম (Y) বাজবে — এমন একটি লজিক বর্তনী তৈরি করতে হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লজিক গেট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ডিজিটাল বর্তনী এক বা একাধিক বাইনারি ইনপুট থেকে নির্দিষ্ট যুক্তি অনুযায়ী একটি বাইনারি আউটপুট দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$NAND গেটকে সর্বজনীন গেট বলা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শুধু NAND গেট দিয়ে AND, OR, NOT সহ যেকোনো লজিক গেট তৈরি করা যায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বর্তনীটির বুলিয়ান রাশিমালা লেখো ও সত্যক সারণির যে সারিতে Y = 1 তা দেখাও।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Y = (A + B)·C; Y = 1 যখন C = 1 এবং A, B এর অন্তত একটি 1: (A,B,C) = (0,1,1), (1,0,1), (1,1,1)।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$শুধু NAND গেট ব্যবহার করে বর্তনীটি তৈরি করা সম্ভব কি না — ডি মরগানের উপপাদ্য দিয়ে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A + B = (A'·B')' = NAND(A', B'), যেখানে A' = NAND(A,A)। তারপর (A+B)·C = NOT(NAND(A+B, C)) = NAND(X, X), X = NAND(A+B, C)। মোট 5টি NAND গেটে সম্ভব।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি কম্পিউটার মেমোরিতে দশমিক সংখ্যা 45 ও 27 কে বাইনারিতে সংরক্ষণ করা হয়। প্রতিটি সংখ্যার জন্য 8 বিট বরাদ্দ।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি কম্পিউটার মেমোরিতে দশমিক সংখ্যা 45 ও 27 কে বাইনারিতে সংরক্ষণ করা হয়। প্রতিটি সংখ্যার জন্য 8 বিট বরাদ্দ।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বিট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বাইনারি সংখ্যা পদ্ধতির একক অঙ্ক (0 বা 1)।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ডিজিটাল ইলেকট্রনিক্সে বাইনারি পদ্ধতি ব্যবহার করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সুইচের দুটি অবস্থা (চালু/বন্ধ, উচ্চ/নিম্ন বিভব) সহজে ও নির্ভরযোগ্যভাবে 1 ও 0 দিয়ে প্রকাশ করা যায়; গোলমাল কম।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$45 ও 27 কে 8 বিট বাইনারিতে প্রকাশ করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$45 = 00101101, 27 = 00011011।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বাইনারিতে সংখ্যা দুটির যোগফল নির্ণয় করে দশমিকে যাচাই করো এবং 8 বিটে সর্বোচ্চ কত সংরক্ষণ সম্ভব বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$00101101 + 00011011 = 01001000 = 64 + 8 = 72 = 45 + 27 ✓। 8 বিটে সর্বোচ্চ 11111111 = 255।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$বিশুদ্ধ সিলিকন কেলাসে কিছু পরমাণুর স্থানে ফসফরাস এবং অন্য একটি নমুনায় বোরন অপদ্রব্য হিসেবে মেশানো হলো। সিলিকনের নিষিদ্ধ শক্তি ব্যবধান 1.1 eV।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$বিশুদ্ধ সিলিকন কেলাসে কিছু পরমাণুর স্থানে ফসফরাস এবং অন্য একটি নমুনায় বোরন অপদ্রব্য হিসেবে মেশানো হলো। সিলিকনের নিষিদ্ধ শক্তি ব্যবধান 1.1 eV।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ডোপিং কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিশুদ্ধ অর্ধপরিবাহীতে নিয়ন্ত্রিত পরিমাণ অপদ্রব্য মিশিয়ে এর পরিবাহিতা বাড়ানোর প্রক্রিয়া।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পরম শূন্য তাপমাত্রায় বিশুদ্ধ সিলিকন অন্তরকের মতো আচরণ করে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তখন যোজন ব্যান্ডের কোনো ইলেকট্রন 1.1 eV ব্যবধান পার হয়ে পরিবহন ব্যান্ডে যাওয়ার শক্তি পায় না।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কোন নমুনাটি n-টাইপ ও কোনটি p-টাইপ — কারণসহ লেখো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ফসফরাস পঞ্চযোজী, একটি অতিরিক্ত মুক্ত ইলেকট্রন দেয় → n-টাইপ। বোরন ত্রিযোজী, একটি হোল সৃষ্টি করে → p-টাইপ।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$1100 nm এর চেয়ে বড় তরঙ্গদৈর্ঘ্যের আলো সিলিকন সোলার সেলে বিদ্যুৎ উৎপাদন করতে পারে না — যুক্তিসহ বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ফোটনের শক্তি = 1240/λ; λ = 1100 nm এ E ≈ 1.13 eV ≈ নিষিদ্ধ ব্যবধান। এর চেয়ে বড় তরঙ্গদৈর্ঘ্যে শক্তি 1.1 eV এর কম, ইলেকট্রন-হোল জোড় তৈরি হয় না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 10, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$তামা, কাচ ও জার্মেনিয়ামের তিনটি নমুনার ব্যান্ড গঠন তুলনা করা হলো। জার্মেনিয়ামের নিষিদ্ধ শক্তি ব্যবধান 0.7 eV এবং কাচের প্রায় 6 eV।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$তামা, কাচ ও জার্মেনিয়ামের তিনটি নমুনার ব্যান্ড গঠন তুলনা করা হলো। জার্মেনিয়ামের নিষিদ্ধ শক্তি ব্যবধান 0.7 eV এবং কাচের প্রায় 6 eV।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নিষিদ্ধ শক্তি ব্যবধান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যোজন ব্যান্ডের সর্বোচ্চ শক্তি ও পরিবহন ব্যান্ডের সর্বনিম্ন শক্তির পার্থক্য, যেখানে ইলেকট্রন থাকতে পারে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তামা ভালো পরিবাহী কেন — ব্যান্ড তত্ত্বের আলোকে ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তামায় যোজন ও পরিবহন ব্যান্ড উপরিপাতিত; সামান্য বিভবেই অসংখ্য মুক্ত ইলেকট্রন চলতে পারে।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$জার্মেনিয়ামের ব্যান্ড ব্যবধান পার হতে ইলেকট্রনকে সর্বোচ্চ কত তরঙ্গদৈর্ঘ্যের আলো দিতে হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$λ = 1240/0.7 ≈ 1771 nm (অবলোহিত)।$s$::text), null);
  tid := pg_temp.tid('phy2', 10, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$তাপমাত্রা বাড়ালে তিনটি নমুনার রোধ কীভাবে বদলাবে — তুলনামূলক বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তামা: বাহক সংখ্যা স্থির, সংঘর্ষ বাড়ে → রোধ বাড়ে। জার্মেনিয়াম: অনেক ইলেকট্রন ব্যবধান পার হয় → রোধ দ্রুত কমে। কাচ: ব্যবধান বিশাল, সাধারণ তাপমাত্রায় অন্তরকই থাকে।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.2.t001', pg_temp.tid('phy2', 11, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.11.2.t001","topic":2,"level":2,"vars":{"d":{"set":[4.2,8.6,25,100]}},"variants":[{"stems":["একটি নক্ষত্র পৃথিবী থেকে {d} আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)"],"answer":"d*0.946","format":"r2","positive":true,"distractors":[{"expr":"d*9.46","why":"10¹⁵ → 10¹⁶ এ রূপান্তর।"},{"expr":"d*0.0946","why":"ঘাত মিলাও।"},{"expr":"d/0.946","why":"গুণ হবে।"}],"solution":["দূরত্ব = {d} × 9.46×10¹⁵ m।","≈ {=d*0.946|r2}×10¹⁶ m।"]}],"concept":["আলোকবর্ষ দূরত্বের একক, সময়ের নয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.97"},{"key":"b","text":"0.4"},{"key":"c","text":"4.44"},{"key":"d","text":"39.73"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দূরত্ব = 4.2 × 9.46×10¹⁵ m।
≈ 3.97×10¹⁶ m।

অন্যগুলো কেন নয়:
- **খ:** ঘাত মিলাও।
- **গ:** গুণ হবে।
- **ঘ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.46"},{"key":"b","text":"946"},{"key":"c","text":"94.6"},{"key":"d","text":"105.71"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দূরত্ব = 100 × 9.46×10¹⁵ m।
≈ 94.6×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** ঘাত মিলাও।
- **খ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **ঘ:** গুণ হবে।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"39.73"},{"key":"b","text":"3.97"},{"key":"c","text":"4.44"},{"key":"d","text":"0.4"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দূরত্ব = 4.2 × 9.46×10¹⁵ m।
≈ 3.97×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **গ:** গুণ হবে।
- **ঘ:** ঘাত মিলাও।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"946"},{"key":"b","text":"9.46"},{"key":"c","text":"94.6"},{"key":"d","text":"105.71"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দূরত্ব = 100 × 9.46×10¹⁵ m।
≈ 94.6×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **খ:** ঘাত মিলাও।
- **ঘ:** গুণ হবে।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.14"},{"key":"b","text":"81.36"},{"key":"c","text":"0.81"},{"key":"d","text":"9.09"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দূরত্ব = 8.6 × 9.46×10¹⁵ m।
≈ 8.14×10¹⁶ m।

অন্যগুলো কেন নয়:
- **খ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **গ:** ঘাত মিলাও।
- **ঘ:** গুণ হবে।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"94.6"},{"key":"b","text":"9.46"},{"key":"c","text":"105.71"},{"key":"d","text":"946"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দূরত্ব = 100 × 9.46×10¹⁵ m।
≈ 94.6×10¹⁶ m।

অন্যগুলো কেন নয়:
- **খ:** ঘাত মিলাও।
- **গ:** গুণ হবে।
- **ঘ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.14"},{"key":"b","text":"9.09"},{"key":"c","text":"81.36"},{"key":"d","text":"0.81"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দূরত্ব = 8.6 × 9.46×10¹⁵ m।
≈ 8.14×10¹⁶ m।

অন্যগুলো কেন নয়:
- **খ:** গুণ হবে।
- **গ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **ঘ:** ঘাত মিলাও।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"946"},{"key":"b","text":"9.46"},{"key":"c","text":"105.71"},{"key":"d","text":"94.6"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 100 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দূরত্ব = 100 × 9.46×10¹⁵ m।
≈ 94.6×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** 10¹⁵ → 10¹⁶ এ রূপান্তর।
- **খ:** ঘাত মিলাও।
- **গ:** গুণ হবে।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.44"},{"key":"b","text":"0.4"},{"key":"c","text":"3.97"},{"key":"d","text":"39.73"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 4.2 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দূরত্ব = 4.2 × 9.46×10¹⁵ m।
≈ 3.97×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** ঘাত মিলাও।
- **ঘ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.81"},{"key":"b","text":"9.09"},{"key":"c","text":"81.36"},{"key":"d","text":"8.14"}]$j$::jsonb, 'engine:HP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$একটি নক্ষত্র পৃথিবী থেকে 8.6 আলোকবর্ষ দূরে। এর দূরত্ব কত ×10¹⁶ m? (1 আলোকবর্ষ = 9.46×10¹⁵ m)$j$ and x.source_note = 'engine:HP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দূরত্ব = 8.6 × 9.46×10¹⁵ m।
≈ 8.14×10¹⁶ m।

অন্যগুলো কেন নয়:
- **ক:** ঘাত মিলাও।
- **খ:** গুণ হবে।
- **গ:** 10¹⁵ → 10¹⁶ এ রূপান্তর।

> আলোকবর্ষ দূরত্বের একক, সময়ের নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.4.t001', pg_temp.tid('phy2', 11, 4), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.11.4.t001","topic":4,"level":3,"vars":{"M":{"set":[3,5,10,20]}},"variants":[{"stems":["সূর্যের {M} গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)"],"answer":"3*M","format":"int","positive":true,"distractors":[{"expr":"3/M","why":"R ∝ M।"},{"expr":"3*M*M","why":"R = 2GM/c², রৈখিক।"},{"expr":"3","why":"ভর গুণ।"}],"solution":["R = 2GM/c² ∝ M।","≈ 3 × {M} = {=3*M} km।"],"unit":"km"}],"concept":["শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 3 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 km"},{"key":"b","text":"3 km"},{"key":"c","text":"27 km"},{"key":"d","text":"9 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 3 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 3 = 9 km।

অন্যগুলো কেন নয়:
- **ক:** R ∝ M।
- **খ:** ভর গুণ।
- **গ:** R = 2GM/c², রৈখিক।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 km"},{"key":"b","text":"120 km"},{"key":"c","text":"1200 km"},{"key":"d","text":"3 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 20 = 60 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = 2GM/c², রৈখিক।
- **ঘ:** ভর গুণ।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3 km"},{"key":"b","text":"1200 km"},{"key":"c","text":"120 km"},{"key":"d","text":"60 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 20 = 60 km।

অন্যগুলো কেন নয়:
- **ক:** ভর গুণ।
- **খ:** R = 2GM/c², রৈখিক।
- **গ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3 km"},{"key":"b","text":"120 km"},{"key":"c","text":"60 km"},{"key":"d","text":"1200 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 20 = 60 km।

অন্যগুলো কেন নয়:
- **ক:** ভর গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** R = 2GM/c², রৈখিক।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30 km"},{"key":"b","text":"3 km"},{"key":"c","text":"300 km"},{"key":"d","text":"60 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 10 = 30 km।

অন্যগুলো কেন নয়:
- **খ:** ভর গুণ।
- **গ:** R = 2GM/c², রৈখিক।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3 km"},{"key":"b","text":"300 km"},{"key":"c","text":"30 km"},{"key":"d","text":"60 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 10 = 30 km।

অন্যগুলো কেন নয়:
- **ক:** ভর গুণ।
- **খ:** R = 2GM/c², রৈখিক।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3 km"},{"key":"b","text":"30 km"},{"key":"c","text":"300 km"},{"key":"d","text":"60 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 10 = 30 km।

অন্যগুলো কেন নয়:
- **ক:** ভর গুণ।
- **গ:** R = 2GM/c², রৈখিক।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 5 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"75 km"},{"key":"b","text":"30 km"},{"key":"c","text":"3 km"},{"key":"d","text":"15 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 5 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 5 = 15 km।

অন্যগুলো কেন নয়:
- **ক:** R = 2GM/c², রৈখিক।
- **খ:** A common slip value — recheck each step.
- **গ:** ভর গুণ।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30 km"},{"key":"b","text":"60 km"},{"key":"c","text":"300 km"},{"key":"d","text":"3 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 10 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 10 = 30 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = 2GM/c², রৈখিক।
- **ঘ:** ভর গুণ।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 3 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9 km"},{"key":"b","text":"3 km"},{"key":"c","text":"1 km"},{"key":"d","text":"27 km"}]$j$::jsonb, 'engine:HP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 3 গুণ ভরের একটি নক্ষত্র কৃষ্ণগহ্বরে পরিণত হলে এর শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের জন্য প্রায় 3 km)$j$ and x.source_note = 'engine:HP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² ∝ M।
≈ 3 × 3 = 9 km।

অন্যগুলো কেন নয়:
- **খ:** ভর গুণ।
- **গ:** R ∝ M।
- **ঘ:** R = 2GM/c², রৈখিক।

> শোয়ার্জশিল্ড ব্যাসার্ধের ভেতর থেকে আলোও বের হতে পারে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.1.t001', pg_temp.tid('phy2', 11, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.11.1.t001","topic":1,"level":2,"vars":{"v":{"set":[700,1400,2100,3500]}},"variants":[{"stems":["হাবলের সূত্র অনুযায়ী একটি ছায়াপথ {v} km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?"],"answer":"v/70","format":"r1","positive":true,"distractors":[{"expr":"v*70","why":"d = v/H₀।"},{"expr":"70/v","why":"উল্টো।"},{"expr":"v/7","why":"H₀ = 70।"}],"solution":["d = v/H₀ = {v}/70।","= {=v/70|r1} Mpc।"],"unit":"Mpc"}],"concept":["দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 700 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 Mpc"},{"key":"b","text":"100 Mpc"},{"key":"c","text":"49000 Mpc"},{"key":"d","text":"10 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 700 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = v/H₀ = 700/70।
= 10 Mpc।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** H₀ = 70।
- **গ:** d = v/H₀।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 Mpc"},{"key":"b","text":"200 Mpc"},{"key":"c","text":"0.1 Mpc"},{"key":"d","text":"98000 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = v/H₀ = 1400/70।
= 20 Mpc।

অন্যগুলো কেন নয়:
- **খ:** H₀ = 70।
- **গ:** উল্টো।
- **ঘ:** d = v/H₀।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"147000 Mpc"},{"key":"b","text":"300 Mpc"},{"key":"c","text":"30 Mpc"},{"key":"d","text":"60 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = v/H₀ = 2100/70।
= 30 Mpc।

অন্যগুলো কেন নয়:
- **ক:** d = v/H₀।
- **খ:** H₀ = 70।
- **ঘ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 Mpc"},{"key":"b","text":"245000 Mpc"},{"key":"c","text":"100 Mpc"},{"key":"d","text":"50 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = v/H₀ = 3500/70।
= 50 Mpc।

অন্যগুলো কেন নয়:
- **ক:** H₀ = 70।
- **খ:** d = v/H₀।
- **গ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"147000 Mpc"},{"key":"b","text":"60 Mpc"},{"key":"c","text":"300 Mpc"},{"key":"d","text":"30 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = v/H₀ = 2100/70।
= 30 Mpc।

অন্যগুলো কেন নয়:
- **ক:** d = v/H₀।
- **খ:** A common slip value — recheck each step.
- **গ:** H₀ = 70।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 Mpc"},{"key":"b","text":"200 Mpc"},{"key":"c","text":"98000 Mpc"},{"key":"d","text":"0.1 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = v/H₀ = 1400/70।
= 20 Mpc।

অন্যগুলো কেন নয়:
- **খ:** H₀ = 70।
- **গ:** d = v/H₀।
- **ঘ:** উল্টো।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 Mpc"},{"key":"b","text":"500 Mpc"},{"key":"c","text":"245000 Mpc"},{"key":"d","text":"100 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = v/H₀ = 3500/70।
= 50 Mpc।

অন্যগুলো কেন নয়:
- **খ:** H₀ = 70।
- **গ:** d = v/H₀।
- **ঘ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 Mpc"},{"key":"b","text":"245000 Mpc"},{"key":"c","text":"50 Mpc"},{"key":"d","text":"500 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 3500 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = v/H₀ = 3500/70।
= 50 Mpc।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** d = v/H₀।
- **ঘ:** H₀ = 70।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"300 Mpc"},{"key":"b","text":"60 Mpc"},{"key":"c","text":"147000 Mpc"},{"key":"d","text":"30 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 2100 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = v/H₀ = 2100/70।
= 30 Mpc।

অন্যগুলো কেন নয়:
- **ক:** H₀ = 70।
- **খ:** A common slip value — recheck each step.
- **গ:** d = v/H₀।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"98000 Mpc"},{"key":"b","text":"20 Mpc"},{"key":"c","text":"200 Mpc"},{"key":"d","text":"0.1 Mpc"}]$j$::jsonb, 'engine:HP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবলের সূত্র অনুযায়ী একটি ছায়াপথ 1400 km/s বেগে দূরে সরছে। হাবল ধ্রুবক 70 km/s/Mpc হলে ছায়াপথটির দূরত্ব কত Mpc?$j$ and x.source_note = 'engine:HP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = v/H₀ = 1400/70।
= 20 Mpc।

অন্যগুলো কেন নয়:
- **ক:** d = v/H₀।
- **গ:** H₀ = 70।
- **ঘ:** উল্টো।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারণশীল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.3.p001', pg_temp.tid('phy2', 11, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.11.3.p001","topic":3,"level":2,"stems":{"pick_true":["নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?"],"pick_false":["নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।","why":"H → He।"},{"text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।","why":"কম ভর।"},{"text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।","why":"ভর বেশি।"},{"text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।","why":"শ্বেত বামনের সর্বোচ্চ ভর।"}],"false":[{"text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।","why":"ভর কম, শ্বেত বামন।"},{"text":"নক্ষত্রের শক্তির উৎস ফিশন।","why":"ফিউশন।"},{"text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।","why":"সুপারনোভার পর।"},{"text":"লাল দানব নক্ষত্রের প্রথম ধাপ।","why":"নীহারিকা → প্রোটোস্টার প্রথমে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"b","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"},{"key":"c","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"d","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: নীহারিকা → প্রোটোস্টার প্রথমে।

অন্যগুলো কেন নয়:
- **খ:** True: ভর বেশি।
- **গ:** True: H → He।
- **ঘ:** True: শ্বেত বামনের সর্বোচ্চ ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"b","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ফিউশন।

অন্যগুলো কেন নয়:
- **খ:** True: H → He।
- **গ:** True: কম ভর।
- **ঘ:** True: ভর বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"b","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"c","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"d","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: H → He।

অন্যগুলো কেন নয়:
- **খ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **গ:** False: সুপারনোভার পর।
- **ঘ:** False: ভর কম, শ্বেত বামন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"},{"key":"b","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **ক:** False: ভর কম, শ্বেত বামন।
- **খ:** False: ফিউশন।
- **ঘ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"b","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"c","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"d","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: H → He।

অন্যগুলো কেন নয়:
- **ক:** False: ফিউশন।
- **গ:** False: সুপারনোভার পর।
- **ঘ:** False: ভর কম, শ্বেত বামন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"},{"key":"b","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"c","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"d","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: H → He।

অন্যগুলো কেন নয়:
- **ক:** False: ভর কম, শ্বেত বামন।
- **খ:** False: ফিউশন।
- **ঘ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"b","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"c","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"d","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **ক:** False: সুপারনোভার পর।
- **গ:** False: ফিউশন।
- **ঘ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"},{"key":"b","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"c","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"d","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: নীহারিকা → প্রোটোস্টার প্রথমে।

অন্যগুলো কেন নয়:
- **ক:** True: ভর বেশি।
- **খ:** True: কম ভর।
- **ঘ:** True: H → He।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"b","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: নীহারিকা → প্রোটোস্টার প্রথমে।

অন্যগুলো কেন নয়:
- **ক:** True: শ্বেত বামনের সর্বোচ্চ ভর।
- **খ:** True: ভর বেশি।
- **গ:** True: কম ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"b","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"c","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"d","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শ্বেত বামনের সর্বোচ্চ ভর।

অন্যগুলো কেন নয়:
- **ক:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **গ:** False: সুপারনোভার পর।
- **ঘ:** False: ভর কম, শ্বেত বামন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"b","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"c","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"d","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সুপারনোভার পর।

অন্যগুলো কেন নয়:
- **ক:** True: কম ভর।
- **গ:** True: শ্বেত বামনের সর্বোচ্চ ভর।
- **ঘ:** True: ভর বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"b","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"c","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"},{"key":"d","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **ক:** False: ফিউশন।
- **খ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **গ:** False: ভর কম, শ্বেত বামন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"b","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"},{"key":"c","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"d","text":"নক্ষত্রের শক্তির উৎস ফিশন।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **খ:** False: সুপারনোভার পর।
- **গ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **ঘ:** False: ফিউশন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"b","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"},{"key":"c","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"d","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: নীহারিকা → প্রোটোস্টার প্রথমে।

অন্যগুলো কেন নয়:
- **খ:** True: ভর বেশি।
- **গ:** True: শ্বেত বামনের সর্বোচ্চ ভর।
- **ঘ:** True: কম ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"b","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"নিউট্রন নক্ষত্র নীহারিকা থেকে সরাসরি তৈরি হয়।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **ক:** False: ফিউশন।
- **খ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **ঘ:** False: সুপারনোভার পর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"b","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ভর কম, শ্বেত বামন।

অন্যগুলো কেন নয়:
- **ক:** True: H → He।
- **খ:** True: শ্বেত বামনের সর্বোচ্চ ভর।
- **গ:** True: কম ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"b","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"},{"key":"c","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"d","text":"নক্ষত্রের শক্তির উৎস ফিশন।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ফিউশন।

অন্যগুলো কেন নয়:
- **ক:** True: H → He।
- **খ:** True: শ্বেত বামনের সর্বোচ্চ ভর।
- **গ:** True: কম ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"b","text":"অতি ভারী নক্ষত্র সুপারনোভা বিস্ফোরণের পর কৃষ্ণগহ্বর হতে পারে।"},{"key":"c","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"d","text":"চন্দ্রশেখর সীমা প্রায় 1.4 সৌরভর।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: নীহারিকা → প্রোটোস্টার প্রথমে।

অন্যগুলো কেন নয়:
- **ক:** True: কম ভর।
- **খ:** True: ভর বেশি।
- **ঘ:** True: শ্বেত বামনের সর্বোচ্চ ভর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সূর্যের মতো নক্ষত্র শেষে শ্বেত বামন হয়।"},{"key":"b","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"c","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"},{"key":"d","text":"নক্ষত্রের শক্তির উৎস ফিশন।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কম ভর।

অন্যগুলো কেন নয়:
- **খ:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **গ:** False: ভর কম, শ্বেত বামন।
- **ঘ:** False: ফিউশন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লাল দানব নক্ষত্রের প্রথম ধাপ।"},{"key":"b","text":"নক্ষত্রের শক্তির উৎস কেন্দ্রে নিউক্লিয়ার ফিউশন।"},{"key":"c","text":"নক্ষত্রের শক্তির উৎস ফিশন।"},{"key":"d","text":"সূর্য শেষে কৃষ্ণগহ্বর হবে।"}]$j$::jsonb, 'engine:HP2.11.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের জীবনচক্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: H → He।

অন্যগুলো কেন নয়:
- **ক:** False: নীহারিকা → প্রোটোস্টার প্রথমে।
- **গ:** False: ফিউশন।
- **ঘ:** False: ভর কম, শ্বেত বামন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.1.p001', pg_temp.tid('phy2', 11, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.11.1.p001","topic":1,"level":2,"stems":{"pick_true":["মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?"],"pick_false":["মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।","why":"মূল ধারণা।"},{"text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।","why":"CMB।"},{"text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।","why":"প্রসারণ।"},{"text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।","why":"আধুনিক হিসাব।"}],"false":[{"text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।","why":"লোহিত সরণ।"},{"text":"মহাবিশ্ব সংকুচিত হচ্ছে।","why":"প্রসারিত হচ্ছে।"},{"text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।","why":"সর্বত্র স্থানের প্রসারণ।"},{"text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।","why":"13.8 শত কোটি।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"},{"key":"d","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সর্বত্র স্থানের প্রসারণ।

অন্যগুলো কেন নয়:
- **ক:** True: প্রসারণ।
- **খ:** True: মূল ধারণা।
- **গ:** True: CMB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"},{"key":"d","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্রসারিত হচ্ছে।

অন্যগুলো কেন নয়:
- **ক:** True: CMB।
- **খ:** True: মূল ধারণা।
- **গ:** True: আধুনিক হিসাব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"d","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: প্রসারিত হচ্ছে।
- **গ:** False: লোহিত সরণ।
- **ঘ:** False: সর্বত্র স্থানের প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"b","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"d","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: প্রসারণ।

অন্যগুলো কেন নয়:
- **ক:** False: 13.8 শত কোটি।
- **খ:** False: প্রসারিত হচ্ছে।
- **গ:** False: লোহিত সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"b","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"c","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"d","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: লোহিত সরণ।
- **খ:** False: প্রসারিত হচ্ছে।
- **ঘ:** False: সর্বত্র স্থানের প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"b","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"},{"key":"c","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"},{"key":"d","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 13.8 শত কোটি।

অন্যগুলো কেন নয়:
- **খ:** True: প্রসারণ।
- **গ:** True: আধুনিক হিসাব।
- **ঘ:** True: মূল ধারণা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"d","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: সর্বত্র স্থানের প্রসারণ।
- **গ:** False: প্রসারিত হচ্ছে।
- **ঘ:** False: 13.8 শত কোটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"b","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"},{"key":"d","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রসারণ।

অন্যগুলো কেন নয়:
- **ক:** False: লোহিত সরণ।
- **খ:** False: সর্বত্র স্থানের প্রসারণ।
- **ঘ:** False: প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"b","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"d","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: CMB।

অন্যগুলো কেন নয়:
- **ক:** False: প্রসারিত হচ্ছে।
- **গ:** False: লোহিত সরণ।
- **ঘ:** False: সর্বত্র স্থানের প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"b","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"c","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"d","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আধুনিক হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: সর্বত্র স্থানের প্রসারণ।
- **খ:** False: লোহিত সরণ।
- **গ:** False: 13.8 শত কোটি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"b","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"c","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"},{"key":"d","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: CMB।

অন্যগুলো কেন নয়:
- **ক:** False: 13.8 শত কোটি।
- **খ:** False: সর্বত্র স্থানের প্রসারণ।
- **ঘ:** False: প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"b","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"c","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"},{"key":"d","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: আধুনিক হিসাব।

অন্যগুলো কেন নয়:
- **ক:** False: 13.8 শত কোটি।
- **খ:** False: প্রসারিত হচ্ছে।
- **ঘ:** False: লোহিত সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"b","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"c","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"d","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: 13.8 শত কোটি।
- **খ:** False: প্রসারিত হচ্ছে।
- **গ:** False: সর্বত্র স্থানের প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"},{"key":"b","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"},{"key":"c","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"d","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্রসারিত হচ্ছে।

অন্যগুলো কেন নয়:
- **ক:** True: প্রসারণ।
- **খ:** True: আধুনিক হিসাব।
- **গ:** True: মূল ধারণা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"},{"key":"d","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: প্রসারিত হচ্ছে।

অন্যগুলো কেন নয়:
- **খ:** True: মূল ধারণা।
- **গ:** True: CMB।
- **ঘ:** True: আধুনিক হিসাব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"b","text":"মহাবিশ্বের বয়স প্রায় 13.8 শত কোটি বছর।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় লোহিত সরণ দেখা যায়।"},{"key":"d","text":"মহাজাগতিক অণুতরঙ্গ পটভূমি বিকিরণ বিগ ব্যাংয়ের প্রমাণ।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: লোহিত সরণ।

অন্যগুলো কেন নয়:
- **খ:** True: আধুনিক হিসাব।
- **গ:** True: প্রসারণ।
- **ঘ:** True: CMB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"b","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"c","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"d","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: সর্বত্র স্থানের প্রসারণ।
- **খ:** False: 13.8 শত কোটি।
- **গ:** False: প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"b","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"c","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"d","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: সর্বত্র স্থানের প্রসারণ।
- **খ:** False: 13.8 শত কোটি।
- **গ:** False: লোহিত সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"},{"key":"b","text":"মহাবিশ্বের বয়স প্রায় 5 শত কোটি বছর।"},{"key":"c","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"d","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: লোহিত সরণ।
- **খ:** False: 13.8 শত কোটি।
- **গ:** False: প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মহাবিশ্ব সংকুচিত হচ্ছে।"},{"key":"b","text":"বিগ ব্যাং তত্ত্বমতে মহাবিশ্ব এক অতি ঘন ও উষ্ণ অবস্থা থেকে প্রসারিত হয়েছে।"},{"key":"c","text":"বিগ ব্যাং একটি নির্দিষ্ট স্থানে ঘটা বিস্ফোরণ।"},{"key":"d","text":"দূরের ছায়াপথের আলোয় নীল সরণ দেখা যায়।"}]$j$::jsonb, 'engine:HP2.11.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$মহাবিশ্বের উৎপত্তি সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.11.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: মূল ধারণা।

অন্যগুলো কেন নয়:
- **ক:** False: প্রসারিত হচ্ছে।
- **গ:** False: সর্বত্র স্থানের প্রসারণ।
- **ঘ:** False: লোহিত সরণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.2.q001', pg_temp.tid('phy2', 11, 2), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HP2.11.2.q001","topic":2,"level":1,"stems":["আমাদের সৌরজগৎ কোন ছায়াপথের অন্তর্ভুক্ত?"],"options":["আকাশগঙ্গা (মিল্কিওয়ে)","অ্যান্ড্রোমিডা","ম্যাজেলানিক মেঘ","ট্রায়াঙ্গুলাম"],"answer":0,"why_wrong":{"1":"নিকটতম বড় ছায়াপথ।","2":"মিল্কিওয়ের উপগ্রহ ছায়াপথ।","3":"স্থানীয় দলের আরেক সদস্য।"},"explanation":["মিল্কিওয়ে একটি সর্পিল ছায়াপথ; সূর্য কেন্দ্র থেকে প্রায় 26000 আলোকবর্ষ দূরে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আমাদের সৌরজগৎ কোন ছায়াপথের অন্তর্ভুক্ত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ট্রায়াঙ্গুলাম"},{"key":"b","text":"আকাশগঙ্গা (মিল্কিওয়ে)"},{"key":"c","text":"অ্যান্ড্রোমিডা"},{"key":"d","text":"ম্যাজেলানিক মেঘ"}]$j$::jsonb, 'engine:HP2.11.2.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$আমাদের সৌরজগৎ কোন ছায়াপথের অন্তর্ভুক্ত?$j$ and x.source_note = 'engine:HP2.11.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মিল্কিওয়ে একটি সর্পিল ছায়াপথ; সূর্য কেন্দ্র থেকে প্রায় 26000 আলোকবর্ষ দূরে।

অন্যগুলো কেন নয়:
- **ক:** স্থানীয় দলের আরেক সদস্য।
- **গ:** নিকটতম বড় ছায়াপথ।
- **ঘ:** মিল্কিওয়ের উপগ্রহ ছায়াপথ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.4.q001', pg_temp.tid('phy2', 11, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.11.4.q001","topic":4,"level":2,"stems":["কৃষ্ণগহ্বর থেকে আলো বের হতে পারে না কারণ —"],"options":["এর মুক্তিবেগ আলোর বেগের চেয়ে বেশি","এটি আলো প্রতিফলিত করে","এর তাপমাত্রা শূন্য","এর ভর শূন্য"],"answer":0,"why_wrong":{"1":"সব শোষণ করে।","2":"তাপমাত্রার কারণে নয়।","3":"ভর বিশাল।"},"explanation":["ঘটনা দিগন্তের ভেতরে মুক্তিবেগ > c।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কৃষ্ণগহ্বর থেকে আলো বের হতে পারে না কারণ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এটি আলো প্রতিফলিত করে"},{"key":"b","text":"এর মুক্তিবেগ আলোর বেগের চেয়ে বেশি"},{"key":"c","text":"এর ভর শূন্য"},{"key":"d","text":"এর তাপমাত্রা শূন্য"}]$j$::jsonb, 'engine:HP2.11.4.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$কৃষ্ণগহ্বর থেকে আলো বের হতে পারে না কারণ —$j$ and x.source_note = 'engine:HP2.11.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ঘটনা দিগন্তের ভেতরে মুক্তিবেগ > c।

অন্যগুলো কেন নয়:
- **ক:** সব শোষণ করে।
- **গ:** ভর বিশাল।
- **ঘ:** তাপমাত্রার কারণে নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.11.3.q001', pg_temp.tid('phy2', 11, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.11.3.q001","topic":3,"level":2,"stems":["নক্ষত্রের রং নীল হলে বোঝা যায় এর পৃষ্ঠের তাপমাত্রা —"],"options":["বেশি","কম","সূর্যের সমান","শূন্যের কাছাকাছি"],"answer":0,"why_wrong":{"1":"লাল নক্ষত্র শীতল।","2":"সূর্য হলুদ।","3":"উজ্জ্বল নক্ষত্র।"},"explanation":["ভীনের সূত্র: উষ্ণতর নক্ষত্রের λmax ছোট (নীল)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নক্ষত্রের রং নীল হলে বোঝা যায় এর পৃষ্ঠের তাপমাত্রা —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বেশি"},{"key":"b","text":"সূর্যের সমান"},{"key":"c","text":"কম"},{"key":"d","text":"শূন্যের কাছাকাছি"}]$j$::jsonb, 'engine:HP2.11.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$নক্ষত্রের রং নীল হলে বোঝা যায় এর পৃষ্ঠের তাপমাত্রা —$j$ and x.source_note = 'engine:HP2.11.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভীনের সূত্র: উষ্ণতর নক্ষত্রের λmax ছোট (নীল)।

অন্যগুলো কেন নয়:
- **খ:** সূর্য হলুদ।
- **গ:** লাল নক্ষত্র শীতল।
- **ঘ:** উজ্জ্বল নক্ষত্র।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 11, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$জ্যোতির্বিদরা দেখলেন একটি ছায়াপথ থেকে আসা হাইড্রোজেনের একটি রেখার তরঙ্গদৈর্ঘ্য পরীক্ষাগারে 656 nm হলেও পর্যবেক্ষণে 662.56 nm পাওয়া যাচ্ছে। (c = 3×10⁵ km/s, হাবল ধ্রুবক H₀ = 70 km/s/Mpc)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$জ্যোতির্বিদরা দেখলেন একটি ছায়াপথ থেকে আসা হাইড্রোজেনের একটি রেখার তরঙ্গদৈর্ঘ্য পরীক্ষাগারে 656 nm হলেও পর্যবেক্ষণে 662.56 nm পাওয়া যাচ্ছে। (c = 3×10⁵ km/s, হাবল ধ্রুবক H₀ = 70 km/s/Mpc)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 11, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লোহিত সরণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দূরে সরে যাওয়া উৎস থেকে আসা আলোর তরঙ্গদৈর্ঘ্য বেড়ে বর্ণালীর লাল প্রান্তের দিকে সরে যাওয়া।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$লোহিত সরণ মহাবিশ্বের প্রসারণের প্রমাণ — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রায় সব দূরবর্তী ছায়াপথে লোহিত সরণ দেখা যায় এবং দূরত্বের সাথে তা বাড়ে, অর্থাৎ সবাই পরস্পর থেকে দূরে সরছে।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ছায়াপথটির অপসরণ বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$z = Δλ/λ = 6.56/656 = 0.01; v = zc = 3000 km/s।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ছায়াপথটির দূরত্ব নির্ণয় করো এবং হাবল ধ্রুবক থেকে মহাবিশ্বের বয়সের মোটামুটি হিসাব দাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$d = v/H₀ = 3000/70 ≈ 42.9 Mpc। বয়স ≈ 1/H₀ = (3.09×10¹⁹ km/Mpc)/(70 km/s/Mpc) ≈ 14×10⁹ বছর — প্রায় 14 শত কোটি বছর।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 11, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি নক্ষত্র X ও Y এর ভর যথাক্রমে সূর্যের 1 গুণ ও 25 গুণ। X এর পৃষ্ঠের তাপমাত্রা 5800 K এবং Y এর 29000 K। (ভীনের ধ্রুবক 2.9×10⁻³ m·K)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি নক্ষত্র X ও Y এর ভর যথাক্রমে সূর্যের 1 গুণ ও 25 গুণ। X এর পৃষ্ঠের তাপমাত্রা 5800 K এবং Y এর 29000 K। (ভীনের ধ্রুবক 2.9×10⁻³ m·K)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 11, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নীহারিকা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মহাশূন্যে গ্যাস (প্রধানত হাইড্রোজেন) ও ধূলিকণার বিশাল মেঘ, যেখান থেকে নক্ষত্রের জন্ম হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$নক্ষত্র মহাকর্ষের টানে চুপসে যায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্রে ফিউশনে উৎপন্ন তাপ ও বিকিরণের বহির্মুখী চাপ অন্তর্মুখী মহাকর্ষ বলকে ভারসাম্যে রাখে।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$Y নক্ষত্রের সর্বোচ্চ বিকিরণের তরঙ্গদৈর্ঘ্য নির্ণয় করো এবং এর রং কেমন দেখাবে লেখো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$λmax = 2.9×10⁻³/29000 = 100 nm (অতিবেগুনি) — নক্ষত্রটি নীলাভ সাদা দেখাবে।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$X ও Y নক্ষত্রের জীবনের শেষ পরিণতি তুলনা করে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$X (1 সৌরভর): লাল দানব → গ্রহ নীহারিকা → শ্বেত বামন (চন্দ্রশেখর সীমা 1.4 এর নিচে)। Y (25 সৌরভর): লাল অতিদানব → সুপারনোভা → অবশিষ্ট কেন্দ্র ভারী হওয়ায় কৃষ্ণগহ্বর। ভারী নক্ষত্র দ্রুত জ্বালানি ফুরায়, আয়ু কম।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 11, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি নক্ষত্রের ভর সূর্যের 10 গুণ (সূর্যের ভর 2×10³⁰ kg) এবং এটি চুপসে কৃষ্ণগহ্বরে পরিণত হলো। (G = 6.67×10⁻¹¹ N·m²/kg², c = 3×10⁸ m/s)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি নক্ষত্রের ভর সূর্যের 10 গুণ (সূর্যের ভর 2×10³⁰ kg) এবং এটি চুপসে কৃষ্ণগহ্বরে পরিণত হলো। (G = 6.67×10⁻¹¹ N·m²/kg², c = 3×10⁸ m/s)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 11, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ঘটনা দিগন্ত কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কৃষ্ণগহ্বরের চারপাশের সেই সীমা যার ভেতর থেকে কোনো কিছু, এমনকি আলোও, বের হতে পারে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কৃষ্ণগহ্বর সরাসরি দেখা যায় না, তবু এর অস্তিত্ব কীভাবে জানা যায়?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আশপাশের নক্ষত্রের কক্ষপথ, পতিত পদার্থের উত্তপ্ত চাকতি থেকে এক্স-রে নিঃসরণ, মহাকর্ষীয় লেন্সিং ও মহাকর্ষ তরঙ্গ থেকে।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কৃষ্ণগহ্বরটির শোয়ার্জশিল্ড ব্যাসার্ধ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 2×10³¹/(9×10¹⁶) ≈ 29.6 km।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পৃথিবীকে (ভর 6×10²⁴ kg) কৃষ্ণগহ্বর বানাতে কত ব্যাসার্ধে সংকুচিত করতে হবে এবং এ থেকে কী বোঝা যায় — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = 2 × 6.67×10⁻¹¹ × 6×10²⁴/9×10¹⁶ ≈ 8.9 mm — একটি মার্বেলের আকার। অর্থাৎ কৃষ্ণগহ্বরের জন্য বিপুল ঘনত্ব লাগে; সাধারণ বস্তু নিজে থেকে কৃষ্ণগহ্বর হয় না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 11, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সূর্য থেকে পৃথিবীর দূরত্ব 1.5×10¹¹ m এবং নিকটতম নক্ষত্র প্রক্সিমা সেন্টোরি 4.24 আলোকবর্ষ দূরে। (c = 3×10⁸ m/s, 1 আলোকবর্ষ = 9.46×10¹⁵ m)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সূর্য থেকে পৃথিবীর দূরত্ব 1.5×10¹¹ m এবং নিকটতম নক্ষত্র প্রক্সিমা সেন্টোরি 4.24 আলোকবর্ষ দূরে। (c = 3×10⁸ m/s, 1 আলোকবর্ষ = 9.46×10¹⁵ m)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 11, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আলোকবর্ষ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শূন্যস্থানে আলো এক বছরে যে দূরত্ব অতিক্রম করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রাতের আকাশে আমরা যে নক্ষত্র দেখি তা হয়তো এখন আর নেই — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নক্ষত্রের আলো আমাদের কাছে পৌঁছাতে বহু বছর লাগে; আমরা আলো ছাড়ার মুহূর্তের নক্ষত্র দেখি।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সূর্যের আলো পৃথিবীতে পৌঁছাতে কত সময় লাগে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$t = 1.5×10¹¹/3×10⁸ = 500 s ≈ 8.3 মিনিট।$s$::text), null);
  tid := pg_temp.tid('phy2', 11, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রক্সিমা সেন্টোরির দূরত্ব সূর্যের দূরত্বের কত গুণ এবং 0.1c বেগের মহাকাশযানে সেখানে যেতে কত সময় লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch11') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দূরত্ব = 4.24 × 9.46×10¹⁵ ≈ 4.01×10¹⁶ m — সূর্যের দূরত্বের ≈ 267000 গুণ। 0.1c এ সময় ≈ 42.4 বছর (পৃথিবীর হিসাবে)।$s$::text), null);
end $do$;
