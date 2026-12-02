-- HSC Physics 2nd paper ch1-11: admission-standard MCQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.2.t001', pg_temp.tid('phy2', 1, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.2.t001","topic":2,"level":3,"vars":{"n":{"set":[1,2,3]},"T":{"set":[300,400,500]},"k":{"set":[2,3,4]}},"variants":[{"stems":["{n} mol আদর্শ গ্যাস {T} K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন {k} গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)"],"answer":"n*8.31*T*ln(k)","format":"r0","positive":true,"distractors":[{"expr":"n*8.31*T*lg(k)","why":"সূত্রে স্বাভাবিক লগ (ln)।"},{"expr":"n*8.31*T*(k - 1)","why":"সমোষ্ণে W = nRT ln(V₂/V₁)।"},{"expr":"n*8.31*T","why":"আয়তনের অনুপাতের লগ গুণ হবে।"}],"solution":["W = nRT ln(V₂/V₁) = {n}×8.31×{T}×ln{k}।","≈ {=n*8.31*T*ln(k)|r0} J।"],"unit":"J"}],"concept":["সমোষ্ণে ΔU = 0, তাই Q = W।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37395 J"},{"key":"b","text":"7505 J"},{"key":"c","text":"17280 J"},{"key":"d","text":"12465 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3×8.31×500×ln4।
≈ 17280 J।

অন্যগুলো কেন নয়:
- **ক:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **খ:** সূত্রে স্বাভাবিক লগ (ln)।
- **ঘ:** আয়তনের অনুপাতের লগ গুণ হবে।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4155 J"},{"key":"b","text":"8310 J"},{"key":"c","text":"1982 J"},{"key":"d","text":"4565 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1×8.31×500×ln3।
≈ 4565 J।

অন্যগুলো কেন নয়:
- **ক:** আয়তনের অনুপাতের লগ গুণ হবে।
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** সূত্রে স্বাভাবিক লগ (ln)।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3652 J"},{"key":"b","text":"1586 J"},{"key":"c","text":"6648 J"},{"key":"d","text":"3324 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1×8.31×400×ln3।
≈ 3652 J।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে স্বাভাবিক লগ (ln)।
- **গ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **ঘ:** আয়তনের অনুপাতের লগ গুণ হবে।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3456 J"},{"key":"b","text":"1501 J"},{"key":"c","text":"6912 J"},{"key":"d","text":"4986 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 2×8.31×300×ln2।
≈ 3456 J।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে স্বাভাবিক লগ (ln)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সমোষ্ণে W = nRT ln(V₂/V₁)।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10368 J"},{"key":"b","text":"22437 J"},{"key":"c","text":"7479 J"},{"key":"d","text":"4503 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3×8.31×300×ln4।
≈ 10368 J।

অন্যগুলো কেন নয়:
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** আয়তনের অনুপাতের লগ গুণ হবে।
- **ঘ:** সূত্রে স্বাভাবিক লগ (ln)।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2502 J"},{"key":"b","text":"12465 J"},{"key":"c","text":"4155 J"},{"key":"d","text":"5760 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1×8.31×500×ln4।
≈ 5760 J।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে স্বাভাবিক লগ (ln)।
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** আয়তনের অনুপাতের লগ গুণ হবে।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2880 J"},{"key":"b","text":"4155 J"},{"key":"c","text":"1251 J"},{"key":"d","text":"5760 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1×8.31×500×ln2।
≈ 2880 J।

অন্যগুলো কেন নয়:
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** সূত্রে স্বাভাবিক লগ (ln)।
- **ঘ:** A common slip value — recheck each step.

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3568 J"},{"key":"b","text":"14958 J"},{"key":"c","text":"7479 J"},{"key":"d","text":"8217 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3×8.31×300×ln3।
≈ 8217 J।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে স্বাভাবিক লগ (ln)।
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** আয়তনের অনুপাতের লগ গুণ হবে।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12465 J"},{"key":"b","text":"37395 J"},{"key":"c","text":"7505 J"},{"key":"d","text":"17280 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3×8.31×500×ln4।
≈ 17280 J।

অন্যগুলো কেন নয়:
- **ক:** আয়তনের অনুপাতের লগ গুণ হবে।
- **খ:** সমোষ্ণে W = nRT ln(V₂/V₁)।
- **গ:** সূত্রে স্বাভাবিক লগ (ln)।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3324 J"},{"key":"b","text":"2001 J"},{"key":"c","text":"9972 J"},{"key":"d","text":"4608 J"}]$j$::jsonb, 'engine:AP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। গ্যাস কর্তৃক কৃতকাজ কত J? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1×8.31×400×ln4।
≈ 4608 J।

অন্যগুলো কেন নয়:
- **ক:** আয়তনের অনুপাতের লগ গুণ হবে।
- **খ:** সূত্রে স্বাভাবিক লগ (ln)।
- **গ:** সমোষ্ণে W = nRT ln(V₂/V₁)।

> সমোষ্ণে ΔU = 0, তাই Q = W।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.2.t002', pg_temp.tid('phy2', 1, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.2.t002","topic":2,"level":3,"vars":{"T1":{"set":[273,300,350]},"k":{"set":[2,4,8]}},"variants":[{"stems":["{T1} K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/{k} অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?"],"answer":"T1*k^0.4","format":"r1","positive":true,"distractors":[{"expr":"T1*k","why":"TV^(γ−1) ধ্রুব।"},{"expr":"T1*k^1.4","why":"ঘাত γ − 1 = 0.4।"},{"expr":"T1/k^0.4","why":"সংকোচনে তাপমাত্রা বাড়ে।"}],"solution":["T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × {k}^0.4।","≈ {=T1*k^0.4|r1} K।"],"unit":"K"}],"concept":["দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"118.8 K"},{"key":"b","text":"627.2 K"},{"key":"c","text":"2184 K"},{"key":"d","text":"5017.5 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 8^0.4।
≈ 627.2 K।

অন্যগুলো কেন নয়:
- **ক:** সংকোচনে তাপমাত্রা বাড়ে।
- **গ:** TV^(γ−1) ধ্রুব।
- **ঘ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2184 K"},{"key":"b","text":"118.8 K"},{"key":"c","text":"5017.5 K"},{"key":"d","text":"627.2 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 8^0.4।
≈ 627.2 K।

অন্যগুলো কেন নয়:
- **ক:** TV^(γ−1) ধ্রুব।
- **খ:** সংকোচনে তাপমাত্রা বাড়ে।
- **গ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"522.3 K"},{"key":"b","text":"1200 K"},{"key":"c","text":"172.3 K"},{"key":"d","text":"2089.3 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 4^0.4।
≈ 522.3 K।

অন্যগুলো কেন নয়:
- **খ:** TV^(γ−1) ধ্রুব।
- **গ:** সংকোচনে তাপমাত্রা বাড়ে।
- **ঘ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5017.5 K"},{"key":"b","text":"627.2 K"},{"key":"c","text":"2184 K"},{"key":"d","text":"118.8 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 8^0.4।
≈ 627.2 K।

অন্যগুলো কেন নয়:
- **ক:** ঘাত γ − 1 = 0.4।
- **গ:** TV^(γ−1) ধ্রুব।
- **ঘ:** সংকোচনে তাপমাত্রা বাড়ে।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"172.3 K"},{"key":"b","text":"522.3 K"},{"key":"c","text":"1200 K"},{"key":"d","text":"2089.3 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 4^0.4।
≈ 522.3 K।

অন্যগুলো কেন নয়:
- **ক:** সংকোচনে তাপমাত্রা বাড়ে।
- **গ:** TV^(γ−1) ধ্রুব।
- **ঘ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2184 K"},{"key":"b","text":"118.8 K"},{"key":"c","text":"627.2 K"},{"key":"d","text":"5017.5 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/8 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 8^0.4।
≈ 627.2 K।

অন্যগুলো কেন নয়:
- **ক:** TV^(γ−1) ধ্রুব।
- **খ:** সংকোচনে তাপমাত্রা বাড়ে।
- **ঘ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1092 K"},{"key":"b","text":"1901.3 K"},{"key":"c","text":"156.8 K"},{"key":"d","text":"475.3 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 4^0.4।
≈ 475.3 K।

অন্যগুলো কেন নয়:
- **ক:** TV^(γ−1) ধ্রুব।
- **খ:** ঘাত γ − 1 = 0.4।
- **গ:** সংকোচনে তাপমাত্রা বাড়ে।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"546 K"},{"key":"b","text":"720.5 K"},{"key":"c","text":"206.9 K"},{"key":"d","text":"360.2 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$273 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 2^0.4।
≈ 360.2 K।

অন্যগুলো কেন নয়:
- **ক:** TV^(γ−1) ধ্রুব।
- **খ:** ঘাত γ − 1 = 0.4।
- **গ:** সংকোচনে তাপমাত্রা বাড়ে।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$350 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"923.7 K"},{"key":"b","text":"265.3 K"},{"key":"c","text":"461.8 K"},{"key":"d","text":"700 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$350 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 2^0.4।
≈ 461.8 K।

অন্যগুলো কেন নয়:
- **ক:** ঘাত γ − 1 = 0.4।
- **খ:** সংকোচনে তাপমাত্রা বাড়ে।
- **ঘ:** TV^(γ−1) ধ্রুব।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1200 K"},{"key":"b","text":"522.3 K"},{"key":"c","text":"172.3 K"},{"key":"d","text":"2089.3 K"}]$j$::jsonb, 'engine:AP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার বাতাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করা হলো। চূড়ান্ত তাপমাত্রা কত K?$j$ and x.source_note = 'engine:AP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₁V₁^(γ−1) = T₂V₂^(γ−1) → T₂ = T₁ × 4^0.4।
≈ 522.3 K।

অন্যগুলো কেন নয়:
- **ক:** TV^(γ−1) ধ্রুব।
- **গ:** সংকোচনে তাপমাত্রা বাড়ে।
- **ঘ:** ঘাত γ − 1 = 0.4।

> দ্রুত সংকোচনে তাপ বেরোনোর সময় পায় না — গ্যাস গরম হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.2.t003', pg_temp.tid('phy2', 1, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.2.t003","topic":2,"level":3,"vars":{"P1":{"set":[1,2]},"k":{"set":[2,3,4]}},"variants":[{"stems":["{P1}×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/{k} অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?"],"answer":"P1*k^1.4","format":"r2","positive":true,"distractors":[{"expr":"P1*k","why":"এটা সমোষ্ণ প্রক্রিয়ায়।"},{"expr":"P1*k^0.4","why":"PV^γ ধ্রুব, ঘাত 1.4।"},{"expr":"P1*k^1.67","why":"দ্বিপরমাণুকে γ = 1.4।"}],"solution":["P₂ = P₁(V₁/V₂)^γ = {P1} × {k}^1.4।","≈ {=P1*k^1.4|r2} ×10⁵ Pa।"],"unit":"×10⁵ Pa"}],"concept":["রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.32 ×10⁵ Pa"},{"key":"b","text":"2.64 ×10⁵ Pa"},{"key":"c","text":"2 ×10⁵ Pa"},{"key":"d","text":"3.18 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 2^1.4।
≈ 2.64 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** PV^γ ধ্রুব, ঘাত 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **ঘ:** দ্বিপরমাণুকে γ = 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.1 ×10⁵ Pa"},{"key":"b","text":"6 ×10⁵ Pa"},{"key":"c","text":"12.53 ×10⁵ Pa"},{"key":"d","text":"9.31 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 2 × 3^1.4।
≈ 9.31 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** PV^γ ধ্রুব, ঘাত 1.4।
- **খ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **গ:** দ্বিপরমাণুকে γ = 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.55 ×10⁵ Pa"},{"key":"b","text":"4.66 ×10⁵ Pa"},{"key":"c","text":"3 ×10⁵ Pa"},{"key":"d","text":"6.26 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 3^1.4।
≈ 4.66 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** PV^γ ধ্রুব, ঘাত 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **ঘ:** দ্বিপরমাণুকে γ = 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.13 ×10⁵ Pa"},{"key":"b","text":"6.96 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"1.74 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 4^1.4।
≈ 6.96 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** দ্বিপরমাণুকে γ = 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **ঘ:** PV^γ ধ্রুব, ঘাত 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.74 ×10⁵ Pa"},{"key":"b","text":"6.96 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"10.13 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 4^1.4।
≈ 6.96 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** PV^γ ধ্রুব, ঘাত 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **ঘ:** দ্বিপরমাণুকে γ = 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.18 ×10⁵ Pa"},{"key":"b","text":"1.32 ×10⁵ Pa"},{"key":"c","text":"2 ×10⁵ Pa"},{"key":"d","text":"2.64 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 2^1.4।
≈ 2.64 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** দ্বিপরমাণুকে γ = 1.4।
- **খ:** PV^γ ধ্রুব, ঘাত 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.53 ×10⁵ Pa"},{"key":"b","text":"6 ×10⁵ Pa"},{"key":"c","text":"3.1 ×10⁵ Pa"},{"key":"d","text":"9.31 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 2 × 3^1.4।
≈ 9.31 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** দ্বিপরমাণুকে γ = 1.4।
- **খ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **গ:** PV^γ ধ্রুব, ঘাত 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.66 ×10⁵ Pa"},{"key":"b","text":"6.26 ×10⁵ Pa"},{"key":"c","text":"1.55 ×10⁵ Pa"},{"key":"d","text":"3 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/3 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 3^1.4।
≈ 4.66 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **খ:** দ্বিপরমাণুকে γ = 1.4।
- **গ:** PV^γ ধ্রুব, ঘাত 1.4।
- **ঘ:** এটা সমোষ্ণ প্রক্রিয়ায়।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.64 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"3.18 ×10⁵ Pa"},{"key":"d","text":"1.32 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/2 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 1 × 2^1.4।
≈ 2.64 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **খ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **গ:** দ্বিপরমাণুকে γ = 1.4।
- **ঘ:** PV^γ ধ্রুব, ঘাত 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.25 ×10⁵ Pa"},{"key":"b","text":"13.93 ×10⁵ Pa"},{"key":"c","text":"8 ×10⁵ Pa"},{"key":"d","text":"3.48 ×10⁵ Pa"}]$j$::jsonb, 'engine:AP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপের একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে সংকুচিত করে আয়তন 1/4 অংশ করলে চূড়ান্ত চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:AP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₂ = P₁(V₁/V₂)^γ = 2 × 4^1.4।
≈ 13.93 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** দ্বিপরমাণুকে γ = 1.4।
- **গ:** এটা সমোষ্ণ প্রক্রিয়ায়।
- **ঘ:** PV^γ ধ্রুব, ঘাত 1.4।

> রুদ্ধতাপীয় রেখা সমোষ্ণের চেয়ে খাড়া।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.5.t001', pg_temp.tid('phy2', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.5.t001","topic":5,"level":3,"vars":{"T2":{"set":[280,300,320]},"e":{"set":[40,50,60]}},"variants":[{"stems":["একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা {T2} K। দক্ষতা {e}% পেতে উৎসের তাপমাত্রা কত K হতে হবে?"],"answer":"T2/(1 - e/100)","format":"r0","positive":true,"distractors":[{"expr":"T2*(1 + e/100)","why":"η = 1 − T₂/T₁ থেকে T₁ বের করো।"},{"expr":"T2/(e/100)","why":"T₁ = T₂/(1 − η)।"},{"expr":"T2 + e","why":"অনুপাতের সম্পর্ক।"}],"solution":["T₂/T₁ = 1 − {=e/100|r2}।","T₁ = {T2}/{=1 - e/100|r2} ≈ {=T2/(1 - e/100)|r0} K।"],"unit":"K"}],"concept":["দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 40% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"750 K"},{"key":"b","text":"500 K"},{"key":"c","text":"340 K"},{"key":"d","text":"420 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 40% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂/T₁ = 1 − 0.4।
T₁ = 300/0.6 ≈ 500 K।

অন্যগুলো কেন নয়:
- **ক:** T₁ = T₂/(1 − η)।
- **গ:** অনুপাতের সম্পর্ক।
- **ঘ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"600 K"},{"key":"b","text":"1200 K"},{"key":"c","text":"350 K"},{"key":"d","text":"450 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₂/T₁ = 1 − 0.5।
T₁ = 300/0.5 ≈ 600 K।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** অনুপাতের সম্পর্ক।
- **ঘ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 280 K। দক্ষতা 40% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"700 K"},{"key":"b","text":"392 K"},{"key":"c","text":"320 K"},{"key":"d","text":"467 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 280 K। দক্ষতা 40% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₂/T₁ = 1 − 0.4।
T₁ = 280/0.6 ≈ 467 K।

অন্যগুলো কেন নয়:
- **ক:** T₁ = T₂/(1 − η)।
- **খ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।
- **গ:** অনুপাতের সম্পর্ক।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"480 K"},{"key":"b","text":"360 K"},{"key":"c","text":"750 K"},{"key":"d","text":"500 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂/T₁ = 1 − 0.6।
T₁ = 300/0.4 ≈ 750 K।

অন্যগুলো কেন নয়:
- **ক:** η = 1 − T₂/T₁ থেকে T₁ বের করো।
- **খ:** অনুপাতের সম্পর্ক।
- **ঘ:** T₁ = T₂/(1 − η)।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"370 K"},{"key":"b","text":"640 K"},{"key":"c","text":"480 K"},{"key":"d","text":"1280 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂/T₁ = 1 − 0.5।
T₁ = 320/0.5 ≈ 640 K।

অন্যগুলো কেন নয়:
- **ক:** অনুপাতের সম্পর্ক।
- **গ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।
- **ঘ:** A common slip value — recheck each step.

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"350 K"},{"key":"b","text":"600 K"},{"key":"c","text":"1200 K"},{"key":"d","text":"450 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 300 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂/T₁ = 1 − 0.5।
T₁ = 300/0.5 ≈ 600 K।

অন্যগুলো কেন নয়:
- **ক:** অনুপাতের সম্পর্ক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"800 K"},{"key":"b","text":"380 K"},{"key":"c","text":"533 K"},{"key":"d","text":"512 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₂/T₁ = 1 − 0.6।
T₁ = 320/0.4 ≈ 800 K।

অন্যগুলো কেন নয়:
- **খ:** অনুপাতের সম্পর্ক।
- **গ:** T₁ = T₂/(1 − η)।
- **ঘ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1280 K"},{"key":"b","text":"640 K"},{"key":"c","text":"480 K"},{"key":"d","text":"370 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 50% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂/T₁ = 1 − 0.5।
T₁ = 320/0.5 ≈ 640 K।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।
- **ঘ:** অনুপাতের সম্পর্ক।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"512 K"},{"key":"b","text":"533 K"},{"key":"c","text":"800 K"},{"key":"d","text":"380 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 320 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂/T₁ = 1 − 0.6।
T₁ = 320/0.4 ≈ 800 K।

অন্যগুলো কেন নয়:
- **ক:** η = 1 − T₂/T₁ থেকে T₁ বের করো।
- **খ:** T₁ = T₂/(1 − η)।
- **ঘ:** অনুপাতের সম্পর্ক।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 280 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"467 K"},{"key":"b","text":"340 K"},{"key":"c","text":"700 K"},{"key":"d","text":"448 K"}]$j$::jsonb, 'engine:AP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিনের গ্রাহকের তাপমাত্রা 280 K। দক্ষতা 60% পেতে উৎসের তাপমাত্রা কত K হতে হবে?$j$ and x.source_note = 'engine:AP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂/T₁ = 1 − 0.6।
T₁ = 280/0.4 ≈ 700 K।

অন্যগুলো কেন নয়:
- **ক:** T₁ = T₂/(1 − η)।
- **খ:** অনুপাতের সম্পর্ক।
- **ঘ:** η = 1 − T₂/T₁ থেকে T₁ বের করো।

> দক্ষতা শুধু দুই আধারের পরম তাপমাত্রার উপর নির্ভরশীল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.5.t002', pg_temp.tid('phy2', 1, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.5.t002","topic":5,"level":3,"vars":{"T2":{"set":[253,263,273]},"T1":{"set":[303,313]},"W":{"set":[100,200,500]}},"variants":[{"stems":["একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা {T2} K ও বাইরের {T1} K। {W} J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?"],"answer":"W*T2/(T1 - T2)","format":"r0","positive":true,"distractors":[{"expr":"W*T1/(T1 - T2)","why":"এটা বাইরে বর্জিত তাপ।"},{"expr":"W*(T1 - T2)/T2","why":"COP = T₂/(T₁ − T₂)।"},{"expr":"W*T2/T1","why":"হরে তাপমাত্রার পার্থক্য।"}],"solution":["COP = T₂/(T₁ − T₂) = {T2}/{=T1-T2|int} ≈ {=T2/(T1 - T2)|r2}।","Q₂ = COP × W ≈ {=W*T2/(T1 - T2)|r0} J।"],"unit":"J"}],"concept":["বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 273 K ও বাইরের 303 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2020 J"},{"key":"b","text":"180 J"},{"key":"c","text":"22 J"},{"key":"d","text":"1820 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 273 K ও বাইরের 303 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 273/30 ≈ 9.1।
Q₂ = COP × W ≈ 1820 J।

অন্যগুলো কেন নয়:
- **ক:** এটা বাইরে বর্জিত তাপ।
- **খ:** হরে তাপমাত্রার পার্থক্য।
- **গ:** COP = T₂/(T₁ − T₂)।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38 J"},{"key":"b","text":"168 J"},{"key":"c","text":"1252 J"},{"key":"d","text":"1052 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 263/50 ≈ 5.26।
Q₂ = COP × W ≈ 1052 J।

অন্যগুলো কেন নয়:
- **ক:** COP = T₂/(T₁ − T₂)।
- **খ:** হরে তাপমাত্রার পার্থক্য।
- **গ:** এটা বাইরে বর্জিত তাপ।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2530 J"},{"key":"b","text":"417 J"},{"key":"c","text":"3030 J"},{"key":"d","text":"99 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 253/50 ≈ 5.06।
Q₂ = COP × W ≈ 2530 J।

অন্যগুলো কেন নয়:
- **খ:** হরে তাপমাত্রার পার্থক্য।
- **গ:** এটা বাইরে বর্জিত তাপ।
- **ঘ:** COP = T₂/(T₁ − T₂)।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"417 J"},{"key":"b","text":"2530 J"},{"key":"c","text":"3030 J"},{"key":"d","text":"99 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 253/50 ≈ 5.06।
Q₂ = COP × W ≈ 2530 J।

অন্যগুলো কেন নয়:
- **ক:** হরে তাপমাত্রার পার্থক্য।
- **গ:** এটা বাইরে বর্জিত তাপ।
- **ঘ:** COP = T₂/(T₁ − T₂)।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 303 K। 100 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"758 J"},{"key":"b","text":"15 J"},{"key":"c","text":"658 J"},{"key":"d","text":"87 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 303 K। 100 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 263/40 ≈ 6.58।
Q₂ = COP × W ≈ 658 J।

অন্যগুলো কেন নয়:
- **ক:** এটা বাইরে বর্জিত তাপ।
- **খ:** COP = T₂/(T₁ − T₂)।
- **ঘ:** হরে তাপমাত্রার পার্থক্য।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 273 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4550 J"},{"key":"b","text":"5050 J"},{"key":"c","text":"55 J"},{"key":"d","text":"450 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 273 K ও বাইরের 303 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 273/30 ≈ 9.1।
Q₂ = COP × W ≈ 4550 J।

অন্যগুলো কেন নয়:
- **খ:** এটা বাইরে বর্জিত তাপ।
- **গ:** COP = T₂/(T₁ − T₂)।
- **ঘ:** হরে তাপমাত্রার পার্থক্য।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38 J"},{"key":"b","text":"1252 J"},{"key":"c","text":"1052 J"},{"key":"d","text":"168 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 200 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 263/50 ≈ 5.26।
Q₂ = COP × W ≈ 1052 J।

অন্যগুলো কেন নয়:
- **ক:** COP = T₂/(T₁ − T₂)।
- **খ:** এটা বাইরে বর্জিত তাপ।
- **ঘ:** হরে তাপমাত্রার পার্থক্য।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"95 J"},{"key":"b","text":"420 J"},{"key":"c","text":"3130 J"},{"key":"d","text":"2630 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 313 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 263/50 ≈ 5.26।
Q₂ = COP × W ≈ 2630 J।

অন্যগুলো কেন নয়:
- **ক:** COP = T₂/(T₁ − T₂)।
- **খ:** হরে তাপমাত্রার পার্থক্য।
- **গ:** এটা বাইরে বর্জিত তাপ।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 303 K। 100 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15 J"},{"key":"b","text":"658 J"},{"key":"c","text":"758 J"},{"key":"d","text":"87 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 263 K ও বাইরের 303 K। 100 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 263/40 ≈ 6.58।
Q₂ = COP × W ≈ 658 J।

অন্যগুলো কেন নয়:
- **ক:** COP = T₂/(T₁ − T₂)।
- **গ:** এটা বাইরে বর্জিত তাপ।
- **ঘ:** হরে তাপমাত্রার পার্থক্য।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 313 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"404 J"},{"key":"b","text":"119 J"},{"key":"c","text":"2108 J"},{"key":"d","text":"2608 J"}]$j$::jsonb, 'engine:AP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটরের ভিতরের তাপমাত্রা 253 K ও বাইরের 313 K। 500 J কাজ খরচ করে এটি ভিতর থেকে কত J তাপ সরাতে পারে?$j$ and x.source_note = 'engine:AP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 253/60 ≈ 4.22।
Q₂ = COP × W ≈ 2108 J।

অন্যগুলো কেন নয়:
- **ক:** হরে তাপমাত্রার পার্থক্য।
- **খ:** COP = T₂/(T₁ − T₂)।
- **ঘ:** এটা বাইরে বর্জিত তাপ।

> বাইরের ও ভিতরের তাপমাত্রার পার্থক্য কম হলে COP বেশি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.1.6.t001', pg_temp.tid('phy2', 1, 6), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.1.6.t001","topic":6,"level":4,"vars":{"m":{"set":[0.5,1,2]},"t1":{"set":[20,27,30]},"t2":{"set":[80,100]}},"variants":[{"stems":["{m} kg পানিকে {t1}°C থেকে {t2}°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)"],"answer":"m*4200*ln((t2 + 273)/(t1 + 273))","format":"r1","positive":true,"distractors":[{"expr":"m*4200*(t2 - t1)/(t1 + 273)","why":"তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।"},{"expr":"m*4200*ln(t2/t1)","why":"কেলভিনে নিতে হবে।"},{"expr":"m*4200*(t2 - t1)/(t2 + 273)","why":"ΔS = mc ln(T₂/T₁)।"}],"solution":["ΔS = mc ln(T₂/T₁) = {m}×4200×ln({=t2+273|int}/{=t1+273|int})।","≈ {=m*4200*ln((t2 + 273)/(t1 + 273))|r1} J/K।"],"unit":"J/K"}],"concept":["তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg পানিকে 27°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"914.7 J/K"},{"key":"b","text":"822 J/K"},{"key":"c","text":"1022 J/K"},{"key":"d","text":"5499.2 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg পানিকে 27°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 1×4200×ln(373/300)।
≈ 914.7 J/K।

অন্যগুলো কেন নয়:
- **খ:** ΔS = mc ln(T₂/T₁)।
- **গ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।
- **ঘ:** কেলভিনে নিতে হবে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 27°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"411 J/K"},{"key":"b","text":"457.4 J/K"},{"key":"c","text":"511 J/K"},{"key":"d","text":"2749.6 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 27°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(373/300)।
≈ 457.4 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = mc ln(T₂/T₁)।
- **গ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।
- **ঘ:** কেলভিনে নিতে হবে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg পানিকে 30°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"970.3 J/K"},{"key":"b","text":"5056.7 J/K"},{"key":"c","text":"873 J/K"},{"key":"d","text":"788.2 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg পানিকে 30°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 1×4200×ln(373/303)।
≈ 873 J/K।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।
- **খ:** কেলভিনে নিতে হবে।
- **ঘ:** ΔS = mc ln(T₂/T₁)।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 30°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"297.5 J/K"},{"key":"b","text":"320.7 J/K"},{"key":"c","text":"2059.7 J/K"},{"key":"d","text":"346.5 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 30°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(353/303)।
≈ 320.7 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = mc ln(T₂/T₁)।
- **গ:** কেলভিনে নিতে হবে।
- **ঘ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"450.4 J/K"},{"key":"b","text":"3379.8 J/K"},{"key":"c","text":"507 J/K"},{"key":"d","text":"573.4 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(373/293)।
≈ 507 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = mc ln(T₂/T₁)।
- **খ:** কেলভিনে নিতে হবে।
- **ঘ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg পানিকে 20°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5822.4 J/K"},{"key":"b","text":"860.1 J/K"},{"key":"c","text":"782.4 J/K"},{"key":"d","text":"713.9 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg পানিকে 20°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 1×4200×ln(353/293)।
≈ 782.4 J/K।

অন্যগুলো কেন নয়:
- **ক:** কেলভিনে নিতে হবে।
- **খ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।
- **ঘ:** ΔS = mc ln(T₂/T₁)।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 30°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"394.1 J/K"},{"key":"b","text":"2528.3 J/K"},{"key":"c","text":"485.1 J/K"},{"key":"d","text":"436.5 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 30°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(373/303)।
≈ 436.5 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = mc ln(T₂/T₁)।
- **খ:** কেলভিনে নিতে হবে।
- **গ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg পানিকে 20°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1564.9 J/K"},{"key":"b","text":"11644.9 J/K"},{"key":"c","text":"1720.1 J/K"},{"key":"d","text":"1427.8 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$2 kg পানিকে 20°C থেকে 80°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 2×4200×ln(353/293)।
≈ 1564.9 J/K।

অন্যগুলো কেন নয়:
- **খ:** কেলভিনে নিতে হবে।
- **গ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।
- **ঘ:** ΔS = mc ln(T₂/T₁)।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"507 J/K"},{"key":"b","text":"450.4 J/K"},{"key":"c","text":"3379.8 J/K"},{"key":"d","text":"573.4 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(373/293)।
≈ 507 J/K।

অন্যগুলো কেন নয়:
- **খ:** ΔS = mc ln(T₂/T₁)।
- **গ:** কেলভিনে নিতে হবে।
- **ঘ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"450.4 J/K"},{"key":"b","text":"3379.8 J/K"},{"key":"c","text":"573.4 J/K"},{"key":"d","text":"507 J/K"}]$j$::jsonb, 'engine:AP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$0.5 kg পানিকে 20°C থেকে 100°C পর্যন্ত গরম করলে এনট্রপির পরিবর্তন কত J/K? (পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔS = mc ln(T₂/T₁) = 0.5×4200×ln(373/293)।
≈ 507 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = mc ln(T₂/T₁)।
- **খ:** কেলভিনে নিতে হবে।
- **গ:** তাপমাত্রা স্থির নয় — সমাকলন করে ln আসে।

> তাপমাত্রা বদলালে dQ/T সমাকলন করতে হয়।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.2.t001', pg_temp.tid('phy2', 2, 2), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.2.t001","topic":2,"level":4,"vars":{"q":{"set":[1,2,4]},"k":{"set":[2,3]},"d":{"set":[30,60,90]}},"variants":[{"stems":["{q} μC ও {=k*k*q|int} μC দুটি সমধর্মী আধান {d} cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?"],"answer":"d/(1 + k)","format":"r1","positive":true,"distractors":[{"expr":"d*k/(1 + k)","why":"নিরপেক্ষ বিন্দু ছোট আধানের কাছে।"},{"expr":"d/2","why":"আধান অসমান।"},{"expr":"d/(1 + k*k)","why":"দূরত্বের অনুপাত √(q₂/q₁)।"}],"solution":["kq/x² = k({=k*k|int}q)/(d − x)² → (d − x)/x = {k}।","x = {d}/{=1+k|int} = {=d/(1 + k)|r1} cm।"],"unit":"cm"}],"concept":["সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 9 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"22.5 cm"},{"key":"b","text":"45 cm"},{"key":"c","text":"9 cm"},{"key":"d","text":"67.5 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 9 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kq/x² = k(9q)/(d − x)² → (d − x)/x = 3।
x = 90/4 = 22.5 cm।

অন্যগুলো কেন নয়:
- **খ:** আধান অসমান।
- **গ:** দূরত্বের অনুপাত √(q₂/q₁)।
- **ঘ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC ও 36 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"15 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"6 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC ও 36 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kq/x² = k(9q)/(d − x)² → (d − x)/x = 3।
x = 60/4 = 15 cm।

অন্যগুলো কেন নয়:
- **ক:** আধান অসমান।
- **গ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **ঘ:** দূরত্বের অনুপাত √(q₂/q₁)।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 60/3 = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের অনুপাত √(q₂/q₁)।
- **খ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **গ:** আধান অসমান।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC ও 18 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"9 cm"},{"key":"b","text":"67.5 cm"},{"key":"c","text":"22.5 cm"},{"key":"d","text":"45 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC ও 18 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$kq/x² = k(9q)/(d − x)² → (d − x)/x = 3।
x = 90/4 = 22.5 cm।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের অনুপাত √(q₂/q₁)।
- **খ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **ঘ:** আধান অসমান।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 60/3 = 20 cm।

অন্যগুলো কেন নয়:
- **খ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **গ:** দূরত্বের অনুপাত √(q₂/q₁)।
- **ঘ:** আধান অসমান।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 4 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 4 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 60/3 = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **গ:** দূরত্বের অনুপাত √(q₂/q₁)।
- **ঘ:** আধান অসমান।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC ও 16 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 60/3 = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **গ:** আধান অসমান।
- **ঘ:** দূরত্বের অনুপাত √(q₂/q₁)।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 μC ও 4 μC দুটি সমধর্মী আধান 30 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"6 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$1 μC ও 4 μC দুটি সমধর্মী আধান 30 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 30/3 = 10 cm।

অন্যগুলো কেন নয়:
- **খ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **গ:** আধান অসমান।
- **ঘ:** দূরত্বের অনুপাত √(q₂/q₁)।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC ও 36 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"67.5 cm"},{"key":"b","text":"9 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"22.5 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC ও 36 μC দুটি সমধর্মী আধান 90 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$kq/x² = k(9q)/(d − x)² → (d − x)/x = 3।
x = 90/4 = 22.5 cm।

অন্যগুলো কেন নয়:
- **ক:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **খ:** দূরত্বের অনুপাত √(q₂/q₁)।
- **গ:** আধান অসমান।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC ও 8 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:AP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC ও 8 μC দুটি সমধর্মী আধান 60 cm দূরে আছে। ছোট আধান থেকে কত cm দূরে তড়িৎ প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$kq/x² = k(4q)/(d − x)² → (d − x)/x = 2।
x = 60/3 = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** আধান অসমান।
- **গ:** নিরপেক্ষ বিন্দু ছোট আধানের কাছে।
- **ঘ:** দূরত্বের অনুপাত √(q₂/q₁)।

> সমধর্মী আধানে নিরপেক্ষ বিন্দু দুটির মাঝে, ছোটটির কাছে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.1.t001', pg_temp.tid('phy2', 2, 1), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.1.t001","topic":1,"level":4,"vars":{"q1":{"set":[2,4,6]},"q3":{"set":[1,3,5]},"q":{"set":[1,2]},"r":{"set":[10,20]}},"variants":[{"stems":["একটি সরলরেখায় A বিন্দুতে +{q1} μC, B-তে +{q} μC ও C-তে +{q3} μC আধান আছে; AB = BC = {r} cm। B-এর আধানের উপর লব্ধি বলের মান কত N?"],"answer":"9e9*q*1e-6*abs(q1 - q3)*1e-6/(r/100)^2","format":"r2","positive":true,"distractors":[{"expr":"9e9*q*1e-6*(q1 + q3)*1e-6/(r/100)^2","why":"দুই পাশের বল বিপরীতমুখী।"},{"expr":"9e9*q*1e-6*abs(q1 - q3)*1e-6/(r/100)","why":"দূরত্বের বর্গ।"},{"expr":"9e9*q*1e-6*abs(q1 - q3)*1e-6/(2*r/100)^2","why":"প্রতিটি আধান B থেকে r দূরে।"}],"solution":["A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।","≈ {=9e9*q*1e-6*abs(q1 - q3)*1e-6/(r/100)^2|r2} N।"],"unit":"N"}],"concept":["একাধিক আধানের বল ভেক্টর যোগে।"],"constraints":["q1 != q3"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +2 μC, B-তে +2 μC ও C-তে +1 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.11 N"},{"key":"b","text":"1.35 N"},{"key":"c","text":"0.09 N"},{"key":"d","text":"0.45 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +2 μC, B-তে +2 μC ও C-তে +1 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.45 N।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি আধান B থেকে r দূরে।
- **খ:** দুই পাশের বল বিপরীতমুখী।
- **গ:** দূরত্বের বর্গ।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.4 N"},{"key":"b","text":"0.54 N"},{"key":"c","text":"1.35 N"},{"key":"d","text":"9 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 5.4 N।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের বর্গ।
- **গ:** প্রতিটি আধান B থেকে r দূরে।
- **ঘ:** দুই পাশের বল বিপরীতমুখী।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.7 N"},{"key":"b","text":"4.5 N"},{"key":"c","text":"0.67 N"},{"key":"d","text":"0.27 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 2.7 N।

অন্যগুলো কেন নয়:
- **খ:** দুই পাশের বল বিপরীতমুখী।
- **গ:** প্রতিটি আধান B থেকে r দূরে।
- **ঘ:** দূরত্বের বর্গ।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +5 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.8 N"},{"key":"b","text":"16.2 N"},{"key":"c","text":"0.18 N"},{"key":"d","text":"0.45 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +5 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 1.8 N।

অন্যগুলো কেন নয়:
- **খ:** দুই পাশের বল বিপরীতমুখী।
- **গ:** দূরত্বের বর্গ।
- **ঘ:** প্রতিটি আধান B থেকে r দূরে।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.04 N"},{"key":"b","text":"1.57 N"},{"key":"c","text":"0.22 N"},{"key":"d","text":"0.06 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.22 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের বর্গ।
- **খ:** দুই পাশের বল বিপরীতমুখী।
- **ঘ:** প্রতিটি আধান B থেকে r দূরে।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +5 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4.05 N"},{"key":"b","text":"0.11 N"},{"key":"c","text":"0.09 N"},{"key":"d","text":"0.45 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +5 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.45 N।

অন্যগুলো কেন নয়:
- **ক:** দুই পাশের বল বিপরীতমুখী।
- **খ:** প্রতিটি আধান B থেকে r দূরে।
- **গ:** দূরত্বের বর্গ।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.27 N"},{"key":"b","text":"0.67 N"},{"key":"c","text":"4.5 N"},{"key":"d","text":"2.7 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 10 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 2.7 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের বর্গ।
- **খ:** প্রতিটি আধান B থেকে r দূরে।
- **গ:** দুই পাশের বল বিপরীতমুখী।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.11 N"},{"key":"b","text":"0.45 N"},{"key":"c","text":"3.15 N"},{"key":"d","text":"0.09 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +2 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.45 N।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি আধান B থেকে r দূরে।
- **গ:** দুই পাশের বল বিপরীতমুখী।
- **ঘ:** দূরত্বের বর্গ।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +2 μC, B-তে +1 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.04 N"},{"key":"b","text":"0.22 N"},{"key":"c","text":"0.06 N"},{"key":"d","text":"1.12 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +2 μC, B-তে +1 μC ও C-তে +3 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.22 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের বর্গ।
- **গ:** প্রতিটি আধান B থেকে r দূরে।
- **ঘ:** দুই পাশের বল বিপরীতমুখী।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.13 N"},{"key":"b","text":"0.67 N"},{"key":"c","text":"0.17 N"},{"key":"d","text":"1.12 N"}]$j$::jsonb, 'engine:AP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$একটি সরলরেখায় A বিন্দুতে +4 μC, B-তে +1 μC ও C-তে +1 μC আধান আছে; AB = BC = 20 cm। B-এর আধানের উপর লব্ধি বলের মান কত N?$j$ and x.source_note = 'engine:AP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A-এর বল ডানে, C-এর বল বামে; লব্ধি = kq|q₁ − q₃|/r²।
≈ 0.67 N।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের বর্গ।
- **গ:** প্রতিটি আধান B থেকে r দূরে।
- **ঘ:** দুই পাশের বল বিপরীতমুখী।

> একাধিক আধানের বল ভেক্টর যোগে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.3.t001', pg_temp.tid('phy2', 2, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.3.t001","topic":3,"level":3,"vars":{"Q":{"set":[2,4,5]},"q":{"set":[1,2]},"r1":{"set":[10,20]},"r2":{"set":[40,50]}},"variants":[{"stems":["+{Q} μC আধান থেকে {r2} cm দূরের বিন্দু থেকে {r1} cm দূরের বিন্দুতে +{q} μC আধান আনতে কত J কাজ করতে হবে?"],"answer":"9e9*Q*1e-6*q*1e-6*(100/r1 - 100/r2)","format":"r2","positive":true,"distractors":[{"expr":"9e9*Q*1e-6*q*1e-6*100/r1","why":"শুরুর বিন্দুর বিভবও বিয়োগ করো।"},{"expr":"9e9*Q*1e-6*q*1e-6*(1e4/(r1*r1) - 1e4/(r2*r2))","why":"বিভবে 1/r, বর্গ নয়।"},{"expr":"9e9*Q*1e-6*q*1e-6*(100/r1 + 100/r2)","why":"W = q(V_B − V_A)।"}],"solution":["V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।","= 9×10⁹ × {Q}×10⁻⁶ × {q}×10⁻⁶ × (1/{=r1/100|r2} − 1/{=r2/100|r2}) ≈ {=9e9*Q*1e-6*q*1e-6*(100/r1 - 100/r2)|r2} J।"],"unit":"J"}],"concept":["সমধর্মী আধানকে কাছে আনতে কাজ লাগে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+2 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.18 J"},{"key":"b","text":"0.13 J"},{"key":"c","text":"1.69 J"},{"key":"d","text":"0.22 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+2 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 2×10⁻⁶ × 1×10⁻⁶ × (1/0.1 − 1/0.4) ≈ 0.13 J।

অন্যগুলো কেন নয়:
- **ক:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** বিভবে 1/r, বর্গ নয়।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.36 J"},{"key":"b","text":"0.29 J"},{"key":"c","text":"3.46 J"},{"key":"d","text":"0.43 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 4×10⁻⁶ × 1×10⁻⁶ × (1/0.1 − 1/0.5) ≈ 0.29 J।

অন্যগুলো কেন নয়:
- **ক:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** বিভবে 1/r, বর্গ নয়।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+4 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.37 J"},{"key":"b","text":"0.36 J"},{"key":"c","text":"0.45 J"},{"key":"d","text":"0.27 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+4 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 4×10⁻⁶ × 1×10⁻⁶ × (1/0.1 − 1/0.4) ≈ 0.27 J।

অন্যগুলো কেন নয়:
- **ক:** বিভবে 1/r, বর্গ নয়।
- **খ:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.18 J"},{"key":"b","text":"0.76 J"},{"key":"c","text":"0.11 J"},{"key":"d","text":"0.25 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 4×10⁻⁶ × 1×10⁻⁶ × (1/0.2 − 1/0.5) ≈ 0.11 J।

অন্যগুলো কেন নয়:
- **ক:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **খ:** বিভবে 1/r, বর্গ নয়।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+2 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.11 J"},{"key":"b","text":"0.76 J"},{"key":"c","text":"0.18 J"},{"key":"d","text":"0.25 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+2 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 2×10⁻⁶ × 2×10⁻⁶ × (1/0.2 − 1/0.5) ≈ 0.11 J।

অন্যগুলো কেন নয়:
- **খ:** বিভবে 1/r, বর্গ নয়।
- **গ:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.22 J"},{"key":"b","text":"0.36 J"},{"key":"c","text":"1.51 J"},{"key":"d","text":"0.5 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+4 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 4×10⁻⁶ × 2×10⁻⁶ × (1/0.2 − 1/0.5) ≈ 0.22 J।

অন্যগুলো কেন নয়:
- **খ:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** বিভবে 1/r, বর্গ নয়।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+2 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.18 J"},{"key":"b","text":"0.11 J"},{"key":"c","text":"0.76 J"},{"key":"d","text":"0.25 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+2 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 2×10⁻⁶ × 2×10⁻⁶ × (1/0.2 − 1/0.5) ≈ 0.11 J।

অন্যগুলো কেন নয়:
- **ক:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** বিভবে 1/r, বর্গ নয়।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+5 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.32 J"},{"key":"b","text":"0.54 J"},{"key":"c","text":"0.36 J"},{"key":"d","text":"0.45 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+5 μC আধান থেকে 50 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 5×10⁻⁶ × 1×10⁻⁶ × (1/0.1 − 1/0.5) ≈ 0.36 J।

অন্যগুলো কেন নয়:
- **ক:** বিভবে 1/r, বর্গ নয়।
- **খ:** W = q(V_B − V_A)।
- **ঘ:** শুরুর বিন্দুর বিভবও বিয়োগ করো।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+2 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.37 J"},{"key":"b","text":"0.36 J"},{"key":"c","text":"0.27 J"},{"key":"d","text":"0.45 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+2 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 10 cm দূরের বিন্দুতে +2 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 2×10⁻⁶ × 2×10⁻⁶ × (1/0.1 − 1/0.4) ≈ 0.27 J।

অন্যগুলো কেন নয়:
- **ক:** বিভবে 1/r, বর্গ নয়।
- **খ:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **ঘ:** W = q(V_B − V_A)।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$+4 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.18 J"},{"key":"b","text":"0.09 J"},{"key":"c","text":"0.27 J"},{"key":"d","text":"0.68 J"}]$j$::jsonb, 'engine:AP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$+4 μC আধান থেকে 40 cm দূরের বিন্দু থেকে 20 cm দূরের বিন্দুতে +1 μC আধান আনতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kQ/r; W = q(V₁ − V₂) = kQq(1/r₁ − 1/r₂)।
= 9×10⁹ × 4×10⁻⁶ × 1×10⁻⁶ × (1/0.2 − 1/0.4) ≈ 0.09 J।

অন্যগুলো কেন নয়:
- **ক:** শুরুর বিন্দুর বিভবও বিয়োগ করো।
- **গ:** W = q(V_B − V_A)।
- **ঘ:** বিভবে 1/r, বর্গ নয়।

> সমধর্মী আধানকে কাছে আনতে কাজ লাগে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.6.t001', pg_temp.tid('phy2', 2, 6), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.6.t001","topic":6,"level":4,"vars":{"C1":{"set":[2,3,4]},"C2":{"set":[4,6]},"V1":{"set":[100,200]},"V2":{"set":[0,50]}},"variants":[{"stems":["{C1} μF ধারক {V1} V ও {C2} μF ধারক {V2} V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?"],"answer":"C1*C2*(V1 - V2)^2/(2*(C1 + C2))/1000","format":"r2","positive":true,"distractors":[{"expr":"C1*C2*(V1 - V2)^2/(C1 + C2)/1000","why":"সূত্রে ½।"},{"expr":"(C1*V1*V1 + C2*V2*V2)/2/1000","why":"এটা মোট আদি শক্তি।"},{"expr":"C1*C2*(V1 + V2)^2/(2*(C1 + C2))/1000","why":"সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।"}],"solution":["সাধারণ বিভব V = ({C1}×{V1} + {C2}×{V2})/{=C1+C2|int} ≈ {=(C1*V1 + C2*V2)/(C1 + C2)|r1} V।","ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ {=C1*C2*(V1 - V2)^2/(2*(C1 + C2))/1000|r2} mJ।"],"unit":"mJ"}],"concept":["আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।"],"constraints":["C1 != C2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ধারক 200 V ও 4 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"68.57 mJ"},{"key":"b","text":"17.14 mJ"},{"key":"c","text":"60 mJ"},{"key":"d","text":"34.29 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ধারক 200 V ও 4 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাধারণ বিভব V = (3×200 + 4×0)/7 ≈ 85.7 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 34.29 mJ।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারক 100 V ও 4 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6.67 mJ"},{"key":"b","text":"13.33 mJ"},{"key":"c","text":"3.33 mJ"},{"key":"d","text":"10 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারক 100 V ও 4 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ বিভব V = (2×100 + 4×0)/6 ≈ 33.3 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 6.67 mJ।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে ½।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μF ধারক 200 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"27 mJ"},{"key":"b","text":"54 mJ"},{"key":"c","text":"75 mJ"},{"key":"d","text":"87.5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$4 μF ধারক 200 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ বিভব V = (4×200 + 6×50)/10 ≈ 110 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 27 mJ।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে ½।
- **গ:** সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।
- **ঘ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"60 mJ"},{"key":"b","text":"15 mJ"},{"key":"c","text":"40 mJ"},{"key":"d","text":"30 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সাধারণ বিভব V = (2×200 + 6×0)/8 ≈ 50 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 30 mJ।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ধারক 100 V ও 4 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"20 mJ"},{"key":"b","text":"19.29 mJ"},{"key":"c","text":"2.14 mJ"},{"key":"d","text":"4.29 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ধারক 100 V ও 4 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাধারণ বিভব V = (3×100 + 4×50)/7 ≈ 71.4 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 2.14 mJ।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট আদি শক্তি।
- **খ:** সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।
- **ঘ:** সূত্রে ½।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6 mJ"},{"key":"b","text":"27.5 mJ"},{"key":"c","text":"3 mJ"},{"key":"d","text":"27 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$4 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাধারণ বিভব V = (4×100 + 6×50)/10 ≈ 70 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 3 mJ।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½।
- **খ:** এটা মোট আদি শক্তি।
- **ঘ:** সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"40 mJ"},{"key":"b","text":"20 mJ"},{"key":"c","text":"80 mJ"},{"key":"d","text":"60 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ বিভব V = (3×200 + 6×0)/9 ≈ 66.7 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 40 mJ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সূত্রে ½।
- **ঘ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6 mJ"},{"key":"b","text":"27 mJ"},{"key":"c","text":"3 mJ"},{"key":"d","text":"27.5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$4 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সাধারণ বিভব V = (4×100 + 6×50)/10 ≈ 70 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 3 mJ।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½।
- **খ:** সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।
- **ঘ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.88 mJ"},{"key":"b","text":"17.5 mJ"},{"key":"c","text":"3.75 mJ"},{"key":"d","text":"16.88 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারক 100 V ও 6 μF ধারক 50 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সাধারণ বিভব V = (2×100 + 6×50)/8 ≈ 62.5 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 1.88 mJ।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট আদি শক্তি।
- **গ:** সূত্রে ½।
- **ঘ:** সমধর্মী পাত — বিভব পার্থক্য V₁ − V₂।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"96 mJ"},{"key":"b","text":"48 mJ"},{"key":"c","text":"24 mJ"},{"key":"d","text":"80 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$4 μF ধারক 200 V ও 6 μF ধারক 0 V-এ আহিত। সমধর্মী পাত জুড়ে দিলে শক্তি ক্ষয় কত mJ?$j$ and x.source_note = 'engine:AP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সাধারণ বিভব V = (4×200 + 6×0)/10 ≈ 80 V।
ক্ষয় = C₁C₂(V₁ − V₂)²/[2(C₁ + C₂)] ≈ 48 mJ।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ½।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা মোট আদি শক্তি।

> আধান সংরক্ষিত, কিন্তু তাপ ও বিকিরণে শক্তি ক্ষয় হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.6.t002', pg_temp.tid('phy2', 2, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.6.t002","topic":6,"level":3,"vars":{"C":{"set":[2,5,10]},"V":{"set":[50,100]},"k":{"set":[2,4,5]}},"variants":[{"stems":["{C} μF বায়ু-ধারক {V} V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে {k} পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?"],"answer":"k*C*V*V/2/1000","format":"r2","positive":true,"distractors":[{"expr":"C*V*V/2/1000","why":"মাধ্যমে ধারকত্ব k গুণ হয়।"},{"expr":"C*V*V/(2*k)/1000","why":"ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।"},{"expr":"k*C*V*V/1000","why":"U = ½CV²।"}],"solution":["নতুন ধারকত্ব = {k}×{C} = {=k*C|int} μF, V = {V} V (ব্যাটারি যুক্ত)।","U = ½ × {=k*C|int}×10⁻⁶ × {V}² = {=k*C*V*V/2/1000|r2} mJ।"],"unit":"mJ"}],"concept":["ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 mJ"},{"key":"b","text":"10 mJ"},{"key":"c","text":"2.5 mJ"},{"key":"d","text":"1.25 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন ধারকত্ব = 2×2 = 4 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 4×10⁻⁶ × 50² = 5 mJ।

অন্যগুলো কেন নয়:
- **খ:** U = ½CV²।
- **গ:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **ঘ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 mJ"},{"key":"b","text":"2.5 mJ"},{"key":"c","text":"1.25 mJ"},{"key":"d","text":"5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন ধারকত্ব = 2×2 = 4 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 4×10⁻⁶ × 50² = 5 mJ।

অন্যগুলো কেন নয়:
- **ক:** U = ½CV²।
- **খ:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **গ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 mJ"},{"key":"b","text":"2.5 mJ"},{"key":"c","text":"62.5 mJ"},{"key":"d","text":"125 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$10 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন ধারকত্ব = 5×10 = 50 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 50×10⁻⁶ × 50² = 62.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **খ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **ঘ:** U = ½CV²।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 mJ"},{"key":"b","text":"100 mJ"},{"key":"c","text":"50 mJ"},{"key":"d","text":"12.5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন ধারকত্ব = 2×5 = 10 μF, V = 100 V (ব্যাটারি যুক্ত)।
U = ½ × 10×10⁻⁶ × 100² = 50 mJ।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **খ:** U = ½CV²।
- **ঘ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 mJ"},{"key":"b","text":"2.5 mJ"},{"key":"c","text":"125 mJ"},{"key":"d","text":"62.5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$10 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন ধারকত্ব = 5×10 = 50 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 50×10⁻⁶ × 50² = 62.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **খ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **গ:** U = ½CV²।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 4 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 mJ"},{"key":"b","text":"1.56 mJ"},{"key":"c","text":"6.25 mJ"},{"key":"d","text":"50 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 4 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$নতুন ধারকত্ব = 4×5 = 20 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 20×10⁻⁶ × 50² = 25 mJ।

অন্যগুলো কেন নয়:
- **খ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **গ:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **ঘ:** U = ½CV²।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 mJ"},{"key":"b","text":"200 mJ"},{"key":"c","text":"50 mJ"},{"key":"d","text":"100 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$10 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$নতুন ধারকত্ব = 2×10 = 20 μF, V = 100 V (ব্যাটারি যুক্ত)।
U = ½ × 20×10⁻⁶ × 100² = 100 mJ।

অন্যগুলো কেন নয়:
- **ক:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **খ:** U = ½CV²।
- **গ:** মাধ্যমে ধারকত্ব k গুণ হয়।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.25 mJ"},{"key":"b","text":"31.25 mJ"},{"key":"c","text":"6.25 mJ"},{"key":"d","text":"62.5 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF বায়ু-ধারক 50 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 5 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন ধারকত্ব = 5×5 = 25 μF, V = 50 V (ব্যাটারি যুক্ত)।
U = ½ × 25×10⁻⁶ × 50² = 31.25 mJ।

অন্যগুলো কেন নয়:
- **ক:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **গ:** মাধ্যমে ধারকত্ব k গুণ হয়।
- **ঘ:** U = ½CV²।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 mJ"},{"key":"b","text":"40 mJ"},{"key":"c","text":"20 mJ"},{"key":"d","text":"10 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নতুন ধারকত্ব = 2×2 = 4 μF, V = 100 V (ব্যাটারি যুক্ত)।
U = ½ × 4×10⁻⁶ × 100² = 20 mJ।

অন্যগুলো কেন নয়:
- **ক:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **খ:** U = ½CV²।
- **ঘ:** মাধ্যমে ধারকত্ব k গুণ হয়।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 mJ"},{"key":"b","text":"20 mJ"},{"key":"c","text":"5 mJ"},{"key":"d","text":"10 mJ"}]$j$::jsonb, 'engine:AP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF বায়ু-ধারক 100 V ব্যাটারির সাথে যুক্ত অবস্থায় পাতের মাঝে 2 পরাবৈদ্যুতিক ধ্রুবকের মাধ্যম ঢোকানো হলো। সঞ্চিত শক্তি কত mJ হবে?$j$ and x.source_note = 'engine:AP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$নতুন ধারকত্ব = 2×2 = 4 μF, V = 100 V (ব্যাটারি যুক্ত)।
U = ½ × 4×10⁻⁶ × 100² = 20 mJ।

অন্যগুলো কেন নয়:
- **ক:** U = ½CV²।
- **গ:** ব্যাটারি যুক্ত — V ধ্রুব, শক্তি বাড়ে।
- **ঘ:** মাধ্যমে ধারকত্ব k গুণ হয়।

> ব্যাটারি বিচ্ছিন্ন থাকলে Q ধ্রুব থাকে — তখন শক্তি k গুণ কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.2.3.t002', pg_temp.tid('phy2', 2, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.2.3.t002","topic":3,"level":3,"vars":{"V":{"set":[100,200,500,1000]}},"variants":[{"stems":["স্থির অবস্থা থেকে একটি ইলেকট্রন {V} V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)"],"answer":"sqrt(2*1.6e-19*V/9.1e-31)/1e6","format":"r2","positive":true,"distractors":[{"expr":"sqrt(1.6e-19*V/9.1e-31)/1e6","why":"½mv² = eV → v = √(2eV/m)।"},{"expr":"2*1.6e-19*V/9.1e-31/1e12","why":"বর্গমূল নাও।"},{"expr":"sqrt(2*1.6e-19*V/1.67e-27)/1e6","why":"এটা প্রোটনের ভর।"}],"solution":["½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × {V}/9.1×10⁻³¹)।","≈ {=sqrt(2*1.6e-19*V/9.1e-31)/1e6|r2} ×10⁶ m/s।"],"unit":"×10⁶ m/s"}],"concept":["1 eV = 1.6×10⁻¹⁹ J।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 500 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.31 ×10⁶ m/s"},{"key":"b","text":"13.26 ×10⁶ m/s"},{"key":"c","text":"9.38 ×10⁶ m/s"},{"key":"d","text":"175.82 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 500 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 500/9.1×10⁻³¹)।
≈ 13.26 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **গ:** ½mv² = eV → v = √(2eV/m)।
- **ঘ:** বর্গমূল নাও।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 100 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.19 ×10⁶ m/s"},{"key":"b","text":"35.16 ×10⁶ m/s"},{"key":"c","text":"0.14 ×10⁶ m/s"},{"key":"d","text":"5.93 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 100 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 100/9.1×10⁻³¹)।
≈ 5.93 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ½mv² = eV → v = √(2eV/m)।
- **খ:** বর্গমূল নাও।
- **গ:** এটা প্রোটনের ভর।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.93 ×10⁶ m/s"},{"key":"b","text":"8.39 ×10⁶ m/s"},{"key":"c","text":"70.33 ×10⁶ m/s"},{"key":"d","text":"0.2 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 200/9.1×10⁻³¹)।
≈ 8.39 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ½mv² = eV → v = √(2eV/m)।
- **গ:** বর্গমূল নাও।
- **ঘ:** এটা প্রোটনের ভর।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"351.65 ×10⁶ m/s"},{"key":"b","text":"0.44 ×10⁶ m/s"},{"key":"c","text":"18.75 ×10⁶ m/s"},{"key":"d","text":"13.26 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 1000/9.1×10⁻³¹)।
≈ 18.75 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** এটা প্রোটনের ভর।
- **ঘ:** ½mv² = eV → v = √(2eV/m)।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.26 ×10⁶ m/s"},{"key":"b","text":"351.65 ×10⁶ m/s"},{"key":"c","text":"0.44 ×10⁶ m/s"},{"key":"d","text":"18.75 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 1000/9.1×10⁻³¹)।
≈ 18.75 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ½mv² = eV → v = √(2eV/m)।
- **খ:** বর্গমূল নাও।
- **গ:** এটা প্রোটনের ভর।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70.33 ×10⁶ m/s"},{"key":"b","text":"5.93 ×10⁶ m/s"},{"key":"c","text":"0.2 ×10⁶ m/s"},{"key":"d","text":"8.39 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 200/9.1×10⁻³¹)।
≈ 8.39 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** ½mv² = eV → v = √(2eV/m)।
- **গ:** এটা প্রোটনের ভর।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 100 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.14 ×10⁶ m/s"},{"key":"b","text":"4.19 ×10⁶ m/s"},{"key":"c","text":"5.93 ×10⁶ m/s"},{"key":"d","text":"35.16 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 100 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 100/9.1×10⁻³¹)।
≈ 5.93 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **খ:** ½mv² = eV → v = √(2eV/m)।
- **ঘ:** বর্গমূল নাও।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2 ×10⁶ m/s"},{"key":"b","text":"8.39 ×10⁶ m/s"},{"key":"c","text":"70.33 ×10⁶ m/s"},{"key":"d","text":"5.93 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 200 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 200/9.1×10⁻³¹)।
≈ 8.39 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **গ:** বর্গমূল নাও।
- **ঘ:** ½mv² = eV → v = √(2eV/m)।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 500 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.31 ×10⁶ m/s"},{"key":"b","text":"9.38 ×10⁶ m/s"},{"key":"c","text":"175.82 ×10⁶ m/s"},{"key":"d","text":"13.26 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 500 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 500/9.1×10⁻³¹)।
≈ 13.26 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **খ:** ½mv² = eV → v = √(2eV/m)।
- **গ:** বর্গমূল নাও।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"351.65 ×10⁶ m/s"},{"key":"b","text":"18.75 ×10⁶ m/s"},{"key":"c","text":"13.26 ×10⁶ m/s"},{"key":"d","text":"0.44 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে একটি ইলেকট্রন 1000 V বিভব পার্থক্যে ত্বরিত হলো। এর চূড়ান্ত দ্রুতি কত ×10⁶ m/s? (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$j$ and x.source_note = 'engine:AP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$½mv² = eV → v = √(2 × 1.6×10⁻¹⁹ × 1000/9.1×10⁻³¹)।
≈ 18.75 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** ½mv² = eV → v = √(2eV/m)।
- **ঘ:** এটা প্রোটনের ভর।

> 1 eV = 1.6×10⁻¹⁹ J।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.1.t001', pg_temp.tid('phy2', 3, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.1.t001","topic":1,"level":3,"vars":{"I":{"set":[1,2,5]},"A":{"set":[1,2,0.5]}},"variants":[{"stems":["{A} mm² প্রস্থচ্ছেদের একটি তামার তারে {I} A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)"],"answer":"I/(8.5e28*A*1e-6*1.6e-19)*1000","format":"sig3","positive":true,"distractors":[{"expr":"I/(8.5e28*A*1e-6*1.6e-19)","why":"m/s → mm/s এ 1000 গুণ।"},{"expr":"I/(8.5e28*A*1.6e-19)*1000","why":"mm² → 10⁻⁶ m²।"},{"expr":"I*8.5e28*A*1e-6*1.6e-19/1000","why":"v = I/(nAe)।"}],"solution":["v = I/(nAe) = {I}/(8.5×10²⁸ × {A}×10⁻⁶ × 1.6×10⁻¹⁹)।","≈ {=I/(8.5e28*A*1e-6*1.6e-19)*1000|sig3} mm/s।"],"unit":"mm/s"}],"concept":["তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$7.35\\times10^{-7}$ mm/s"},{"key":"b","text":"34 mm/s"},{"key":"c","text":"0.735 mm/s"},{"key":"d","text":"$7.35\\times10^{-4}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = I/(nAe) = 5/(8.5×10²⁸ × 0.5×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.735 mm/s।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **খ:** v = I/(nAe)।
- **ঘ:** m/s → mm/s এ 1000 গুণ।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$3.68\\times10^{-5}$ mm/s"},{"key":"b","text":"$3.68\\times10^{-8}$ mm/s"},{"key":"c","text":"27.2 mm/s"},{"key":"d","text":"0.0368 mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = I/(nAe) = 1/(8.5×10²⁸ × 2×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.0368 mm/s।

অন্যগুলো কেন নয়:
- **ক:** m/s → mm/s এ 1000 গুণ।
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** v = I/(nAe)।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$3.68\\times10^{-4}$ mm/s"},{"key":"b","text":"0.368 mm/s"},{"key":"c","text":"68 mm/s"},{"key":"d","text":"$3.68\\times10^{-7}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$1 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = I/(nAe) = 5/(8.5×10²⁸ × 1×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.368 mm/s।

অন্যগুলো কেন নয়:
- **ক:** m/s → mm/s এ 1000 গুণ।
- **গ:** v = I/(nAe)।
- **ঘ:** mm² → 10⁻⁶ m²।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.0735 mm/s"},{"key":"b","text":"$7.35\\times10^{-8}$ mm/s"},{"key":"c","text":"$7.35\\times10^{-5}$ mm/s"},{"key":"d","text":"54.4 mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = I/(nAe) = 2/(8.5×10²⁸ × 2×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.0735 mm/s।

অন্যগুলো কেন নয়:
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** m/s → mm/s এ 1000 গুণ।
- **ঘ:** v = I/(nAe)।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.6 mm/s"},{"key":"b","text":"0.294 mm/s"},{"key":"c","text":"$2.94\\times10^{-4}$ mm/s"},{"key":"d","text":"$2.94\\times10^{-7}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = I/(nAe) = 2/(8.5×10²⁸ × 0.5×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.294 mm/s।

অন্যগুলো কেন নয়:
- **ক:** v = I/(nAe)।
- **গ:** m/s → mm/s এ 1000 গুণ।
- **ঘ:** mm² → 10⁻⁶ m²।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$1.84\\times10^{-7}$ mm/s"},{"key":"b","text":"$1.84\\times10^{-4}$ mm/s"},{"key":"c","text":"0.184 mm/s"},{"key":"d","text":"136 mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = I/(nAe) = 5/(8.5×10²⁸ × 2×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.184 mm/s।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **খ:** m/s → mm/s এ 1000 গুণ।
- **ঘ:** v = I/(nAe)।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"$1.47\\times10^{-7}$ mm/s"},{"key":"b","text":"0.147 mm/s"},{"key":"c","text":"6.8 mm/s"},{"key":"d","text":"$1.47\\times10^{-4}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = I/(nAe) = 1/(8.5×10²⁸ × 0.5×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.147 mm/s।

অন্যগুলো কেন নয়:
- **ক:** mm² → 10⁻⁶ m²।
- **গ:** v = I/(nAe)।
- **ঘ:** m/s → mm/s এ 1000 গুণ।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.735 mm/s"},{"key":"b","text":"34 mm/s"},{"key":"c","text":"$7.35\\times10^{-4}$ mm/s"},{"key":"d","text":"$7.35\\times10^{-7}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$0.5 mm² প্রস্থচ্ছেদের একটি তামার তারে 5 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = I/(nAe) = 5/(8.5×10²⁸ × 0.5×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.735 mm/s।

অন্যগুলো কেন নয়:
- **খ:** v = I/(nAe)।
- **গ:** m/s → mm/s এ 1000 গুণ।
- **ঘ:** mm² → 10⁻⁶ m²।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.0735 mm/s"},{"key":"b","text":"$7.35\\times10^{-8}$ mm/s"},{"key":"c","text":"54.4 mm/s"},{"key":"d","text":"$7.35\\times10^{-5}$ mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 2 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = I/(nAe) = 2/(8.5×10²⁸ × 2×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.0735 mm/s।

অন্যগুলো কেন নয়:
- **খ:** mm² → 10⁻⁶ m²।
- **গ:** v = I/(nAe)।
- **ঘ:** m/s → mm/s এ 1000 গুণ।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"27.2 mm/s"},{"key":"b","text":"$3.68\\times10^{-5}$ mm/s"},{"key":"c","text":"$3.68\\times10^{-8}$ mm/s"},{"key":"d","text":"0.0368 mm/s"}]$j$::jsonb, 'engine:AP2.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$2 mm² প্রস্থচ্ছেদের একটি তামার তারে 1 A প্রবাহ চলছে। তামায় প্রতি ঘনমিটারে মুক্ত ইলেকট্রন 8.5×10²⁸ টি হলে তাড়ন বেগ কত mm/s? (e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = I/(nAe) = 1/(8.5×10²⁸ × 2×10⁻⁶ × 1.6×10⁻¹⁹)।
≈ 0.0368 mm/s।

অন্যগুলো কেন নয়:
- **ক:** v = I/(nAe)।
- **খ:** m/s → mm/s এ 1000 গুণ।
- **গ:** mm² → 10⁻⁶ m²।

> তাড়ন বেগ খুব কম, কিন্তু তড়িৎক্ষেত্র প্রায় আলোর বেগে ছড়ায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.3.t001', pg_temp.tid('phy2', 3, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.3.t001","topic":3,"level":3,"vars":{"E":{"set":[6,9,12,24]},"r":{"set":[0.5,1,2,3]}},"variants":[{"stems":["তড়িচ্চালক শক্তি {E} V ও অভ্যন্তরীণ রোধ {r} Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?"],"answer":"E*E/(4*r)","format":"r2","positive":true,"distractors":[{"expr":"E*E/r","why":"সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।"},{"expr":"E*E/(2*r)","why":"I = E/2r, P = I²r।"},{"expr":"E*E/(4*r)*2","why":"বাহ্যিক রোধে অর্ধেক শক্তি যায়।"}],"solution":["R = r হলে I = E/2r = {=E/(2*r)|r2} A।","P = I²R = E²/4r = {=E*E/(4*r)|r2} W।"],"unit":"W"}],"concept":["সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48 W"},{"key":"b","text":"96 W"},{"key":"c","text":"24 W"},{"key":"d","text":"192 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = r হলে I = E/2r = 4 A।
P = I²R = E²/4r = 48 W।

অন্যগুলো কেন নয়:
- **খ:** I = E/2r, P = I²r।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"144 W"},{"key":"b","text":"72 W"},{"key":"c","text":"288 W"},{"key":"d","text":"36 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = r হলে I = E/2r = 6 A।
P = I²R = E²/4r = 72 W।

অন্যগুলো কেন নয়:
- **ক:** I = E/2r, P = I²r।
- **গ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 W"},{"key":"b","text":"9 W"},{"key":"c","text":"72 W"},{"key":"d","text":"18 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 12 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = r হলে I = E/2r = 3 A।
P = I²R = E²/4r = 18 W।

অন্যগুলো কেন নয়:
- **ক:** I = E/2r, P = I²r।
- **খ:** A common slip value — recheck each step.
- **গ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.13 W"},{"key":"b","text":"81 W"},{"key":"c","text":"20.25 W"},{"key":"d","text":"40.5 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 1 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = r হলে I = E/2r = 4.5 A।
P = I²R = E²/4r = 20.25 W।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।
- **ঘ:** I = E/2r, P = I²r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.13 W"},{"key":"b","text":"20.25 W"},{"key":"c","text":"40.5 W"},{"key":"d","text":"5.06 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = r হলে I = E/2r = 2.25 A।
P = I²R = E²/4r = 10.13 W।

অন্যগুলো কেন নয়:
- **খ:** I = E/2r, P = I²r।
- **গ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.75 W"},{"key":"b","text":"13.5 W"},{"key":"c","text":"3.38 W"},{"key":"d","text":"27 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = r হলে I = E/2r = 1.5 A।
P = I²R = E²/4r = 6.75 W।

অন্যগুলো কেন নয়:
- **খ:** I = E/2r, P = I²r।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40.5 W"},{"key":"b","text":"20.25 W"},{"key":"c","text":"10.13 W"},{"key":"d","text":"5.06 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 9 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = r হলে I = E/2r = 2.25 A।
P = I²R = E²/4r = 10.13 W।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।
- **খ:** I = E/2r, P = I²r।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"144 W"},{"key":"b","text":"36 W"},{"key":"c","text":"288 W"},{"key":"d","text":"72 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = r হলে I = E/2r = 6 A।
P = I²R = E²/4r = 72 W।

অন্যগুলো কেন নয়:
- **ক:** I = E/2r, P = I²r।
- **খ:** A common slip value — recheck each step.
- **গ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.5 W"},{"key":"b","text":"2.25 W"},{"key":"c","text":"9 W"},{"key":"d","text":"18 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 6 V ও অভ্যন্তরীণ রোধ 2 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = r হলে I = E/2r = 1.5 A।
P = I²R = E²/4r = 4.5 W।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** I = E/2r, P = I²r।
- **ঘ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24 W"},{"key":"b","text":"48 W"},{"key":"c","text":"96 W"},{"key":"d","text":"192 W"}]$j$::jsonb, 'engine:AP2.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$তড়িচ্চালক শক্তি 24 V ও অভ্যন্তরীণ রোধ 3 Ω এর একটি কোষ থেকে বাহ্যিক রোধে সর্বোচ্চ কত W ক্ষমতা পাওয়া যাবে?$j$ and x.source_note = 'engine:AP2.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = r হলে I = E/2r = 4 A।
P = I²R = E²/4r = 48 W।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** I = E/2r, P = I²r।
- **ঘ:** সর্বোচ্চ ক্ষমতা R = r হলে — E²/4r।

> সর্বোচ্চ ক্ষমতা স্থানান্তরে দক্ষতা মাত্র 50%।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.3.t002', pg_temp.tid('phy2', 3, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.3.t002","topic":3,"level":4,"vars":{"n":{"set":[4,6,8]},"E":{"set":[1.5,2]},"r":{"set":[0.5,1]},"R":{"set":[2,4,10]}},"variants":[{"stems":["প্রতিটি {E} V ও {r} Ω এর {n}টি কোষ শ্রেণিতে জুড়ে {R} Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?"],"answer":"(n - 2)*E/(R + n*r)","format":"r2","positive":true,"distractors":[{"expr":"(n - 1)*E/(R + n*r)","why":"উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।"},{"expr":"n*E/(R + n*r)","why":"উল্টো কোষের প্রভাব বাদ পড়েছে।"},{"expr":"(n - 2)*E/(R + (n - 2)*r)","why":"উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।"}],"solution":["কার্যকর EMF = ({n} − 2) × {E} = {=(n - 2)*E|r1} V; মোট রোধ = {R} + {n}×{r} = {=R + n*r|r1} Ω।","I ≈ {=(n - 2)*E/(R + n*r)|r2} A।"],"unit":"A"}],"concept":["উল্টো কোষ মোট EMF থেকে 2E কমায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 1.5 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 10 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.25 A"},{"key":"b","text":"0.5 A"},{"key":"c","text":"0.27 A"},{"key":"d","text":"0.38 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 1.5 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 10 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কার্যকর EMF = (4 − 2) × 1.5 = 3 V; মোট রোধ = 10 + 4×0.5 = 12 Ω।
I ≈ 0.25 A।

অন্যগুলো কেন নয়:
- **খ:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **গ:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।
- **ঘ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 1.5 V ও 1 Ω এর 8টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"0.9 A"},{"key":"c","text":"0.88 A"},{"key":"d","text":"0.75 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 1.5 V ও 1 Ω এর 8টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কার্যকর EMF = (8 − 2) × 1.5 = 9 V; মোট রোধ = 4 + 8×1 = 12 Ω।
I ≈ 0.75 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **খ:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।
- **গ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 1 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"0.67 A"},{"key":"c","text":"0.33 A"},{"key":"d","text":"1.33 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 1 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কার্যকর EMF = (4 − 2) × 2 = 4 V; মোট রোধ = 2 + 4×1 = 6 Ω।
I ≈ 0.67 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** উল্টো কোষের প্রভাব বাদ পড়েছে।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 1.5 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.5 A"},{"key":"b","text":"1.13 A"},{"key":"c","text":"0.75 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 1.5 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কার্যকর EMF = (4 − 2) × 1.5 = 3 V; মোট রোধ = 2 + 4×0.5 = 4 Ω।
I ≈ 0.75 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **খ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।
- **ঘ:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 0.5 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.6 A"},{"key":"b","text":"2.4 A"},{"key":"c","text":"2 A"},{"key":"d","text":"3.2 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 0.5 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কার্যকর EMF = (6 − 2) × 2 = 8 V; মোট রোধ = 2 + 6×0.5 = 5 Ω।
I ≈ 1.6 A।

অন্যগুলো কেন নয়:
- **খ:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **গ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।
- **ঘ:** A common slip value — recheck each step.

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 1.5 V ও 1 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.13 A"},{"key":"b","text":"0.94 A"},{"key":"c","text":"0.75 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 1.5 V ও 1 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কার্যকর EMF = (6 − 2) × 1.5 = 6 V; মোট রোধ = 2 + 6×1 = 8 Ω।
I ≈ 0.75 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **খ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।
- **ঘ:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 1 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"0.8 A"},{"key":"c","text":"1.6 A"},{"key":"d","text":"1.2 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 1 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কার্যকর EMF = (6 − 2) × 2 = 8 V; মোট রোধ = 4 + 6×1 = 10 Ω।
I ≈ 0.8 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।
- **গ:** A common slip value — recheck each step.
- **ঘ:** উল্টো কোষের প্রভাব বাদ পড়েছে।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.8 A"},{"key":"b","text":"1.33 A"},{"key":"c","text":"1 A"},{"key":"d","text":"0.67 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 0.5 Ω এর 4টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কার্যকর EMF = (4 − 2) × 2 = 4 V; মোট রোধ = 4 + 4×0.5 = 6 Ω।
I ≈ 0.67 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।
- **খ:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **গ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 0.5 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.33 A"},{"key":"b","text":"1.71 A"},{"key":"c","text":"1.43 A"},{"key":"d","text":"1.14 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 0.5 Ω এর 6টি কোষ শ্রেণিতে জুড়ে 4 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কার্যকর EMF = (6 − 2) × 2 = 8 V; মোট রোধ = 4 + 6×0.5 = 7 Ω।
I ≈ 1.14 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।
- **খ:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **গ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিটি 2 V ও 0.5 Ω এর 8টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.67 A"},{"key":"b","text":"2 A"},{"key":"c","text":"2.4 A"},{"key":"d","text":"2.33 A"}]$j$::jsonb, 'engine:AP2.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 3) and not exists (select 1 from questions x where x.body = $j$প্রতিটি 2 V ও 0.5 Ω এর 8টি কোষ শ্রেণিতে জুড়ে 2 Ω রোধে লাগানো হলো। একটি কোষ ভুল করে উল্টো লাগানো থাকলে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কার্যকর EMF = (8 − 2) × 2 = 12 V; মোট রোধ = 2 + 8×0.5 = 6 Ω।
I ≈ 2 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো কোষের প্রভাব বাদ পড়েছে।
- **গ:** উল্টো কোষের অভ্যন্তরীণ রোধও বর্তনীতে থাকে।
- **ঘ:** উল্টো কোষ নিজেরটা বাদ দেয় ও একটা বিপরীত দেয় — n − 2।

> উল্টো কোষ মোট EMF থেকে 2E কমায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.5.t001', pg_temp.tid('phy2', 3, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.5.t001","topic":5,"level":3,"vars":{"l1":{"set":[300,400,500]},"f":{"set":[0.7,0.8,0.9]},"R":{"set":[5,10,20]}},"variants":[{"stems":["পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য {l1} cm। কোষটির সাথে {R} Ω রোধ জুড়লে সাম্য দৈর্ঘ্য {=l1*f|r0} cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?"],"answer":"R*(1/f - 1)","format":"r2","positive":true,"distractors":[{"expr":"R*(1 - f)","why":"r = R(l₁/l₂ − 1)।"},{"expr":"R*f/(1 - f)","why":"অনুপাত উল্টে গেছে।"},{"expr":"R/f","why":"এক বিয়োগ করো।"}],"solution":["r = R(l₁/l₂ − 1) = {R}({l1}/{=l1*f|r0} − 1)।","≈ {=R*(1/f - 1)|r2} Ω।"],"unit":"Ω"}],"concept":["পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 350 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 Ω"},{"key":"b","text":"46.67 Ω"},{"key":"c","text":"28.57 Ω"},{"key":"d","text":"8.57 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 350 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 20(500/350 − 1)।
≈ 8.57 Ω।

অন্যগুলো কেন নয়:
- **ক:** r = R(l₁/l₂ − 1)।
- **খ:** অনুপাত উল্টে গেছে।
- **গ:** এক বিয়োগ করো।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 270 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 Ω"},{"key":"b","text":"0.56 Ω"},{"key":"c","text":"45 Ω"},{"key":"d","text":"5.56 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 270 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(300/270 − 1)।
≈ 0.56 Ω।

অন্যগুলো কেন নয়:
- **ক:** r = R(l₁/l₂ − 1)।
- **গ:** অনুপাত উল্টে গেছে।
- **ঘ:** এক বিয়োগ করো।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 450 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.56 Ω"},{"key":"b","text":"0.56 Ω"},{"key":"c","text":"0.5 Ω"},{"key":"d","text":"45 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 450 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(500/450 − 1)।
≈ 0.56 Ω।

অন্যগুলো কেন নয়:
- **ক:** এক বিয়োগ করো।
- **গ:** r = R(l₁/l₂ − 1)।
- **ঘ:** অনুপাত উল্টে গেছে।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 240 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 Ω"},{"key":"b","text":"6.25 Ω"},{"key":"c","text":"1.25 Ω"},{"key":"d","text":"1 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 240 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(300/240 − 1)।
≈ 1.25 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত উল্টে গেছে।
- **খ:** এক বিয়োগ করো।
- **ঘ:** r = R(l₁/l₂ − 1)।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 280 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.5 Ω"},{"key":"b","text":"2.14 Ω"},{"key":"c","text":"7.14 Ω"},{"key":"d","text":"11.67 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 280 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(400/280 − 1)।
≈ 2.14 Ω।

অন্যগুলো কেন নয়:
- **ক:** r = R(l₁/l₂ − 1)।
- **গ:** এক বিয়োগ করো।
- **ঘ:** অনুপাত উল্টে গেছে।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 210 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.67 Ω"},{"key":"b","text":"1.5 Ω"},{"key":"c","text":"7.14 Ω"},{"key":"d","text":"2.14 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 210 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(300/210 − 1)।
≈ 2.14 Ω।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত উল্টে গেছে।
- **খ:** r = R(l₁/l₂ − 1)।
- **গ:** এক বিয়োগ করো।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 240 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 Ω"},{"key":"b","text":"4 Ω"},{"key":"c","text":"80 Ω"},{"key":"d","text":"5 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 300 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 240 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 20(300/240 − 1)।
≈ 5 Ω।

অন্যগুলো কেন নয়:
- **ক:** এক বিয়োগ করো।
- **খ:** r = R(l₁/l₂ − 1)।
- **গ:** অনুপাত উল্টে গেছে।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 360 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.56 Ω"},{"key":"b","text":"0.56 Ω"},{"key":"c","text":"0.5 Ω"},{"key":"d","text":"45 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 360 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(400/360 − 1)।
≈ 0.56 Ω।

অন্যগুলো কেন নয়:
- **ক:** এক বিয়োগ করো।
- **গ:** r = R(l₁/l₂ − 1)।
- **ঘ:** অনুপাত উল্টে গেছে।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 400 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 Ω"},{"key":"b","text":"20 Ω"},{"key":"c","text":"1.25 Ω"},{"key":"d","text":"6.25 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 500 cm। কোষটির সাথে 5 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 400 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 5(500/400 − 1)।
≈ 1.25 Ω।

অন্যগুলো কেন নয়:
- **ক:** r = R(l₁/l₂ − 1)।
- **খ:** অনুপাত উল্টে গেছে।
- **ঘ:** এক বিয়োগ করো।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 360 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 Ω"},{"key":"b","text":"180 Ω"},{"key":"c","text":"22.22 Ω"},{"key":"d","text":"2.22 Ω"}]$j$::jsonb, 'engine:AP2.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 5) and not exists (select 1 from questions x where x.body = $j$পোটেনশিওমিটারে একটি কোষের খোলা বর্তনীতে সাম্য দৈর্ঘ্য 400 cm। কোষটির সাথে 20 Ω রোধ জুড়লে সাম্য দৈর্ঘ্য 360 cm হয়। কোষের অভ্যন্তরীণ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$r = R(l₁/l₂ − 1) = 20(400/360 − 1)।
≈ 2.22 Ω।

অন্যগুলো কেন নয়:
- **ক:** r = R(l₁/l₂ − 1)।
- **খ:** অনুপাত উল্টে গেছে।
- **গ:** এক বিয়োগ করো।

> পোটেনশিওমিটার কোষ থেকে প্রবাহ না নিয়ে EMF মাপে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.1.t002', pg_temp.tid('phy2', 3, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.1.t002","topic":1,"level":3,"vars":{"R1":{"set":[10,20,50]},"t1":{"set":[0,20]},"t2":{"set":[80,100]},"a":{"set":[0.004,0.0039]}},"variants":[{"stems":["একটি তামার তারের রোধ {t1}°C-এ {R1} Ω। রোধের উষ্ণতা সহগ {a} /°C হলে {t2}°C-এ রোধ কত Ω?"],"answer":"R1*(1 + a*t2)/(1 + a*t1)","format":"r2","positive":true,"distractors":[{"expr":"R1*(1 + a*(t2 - t1))","why":"সঠিক সূত্রে R₀ ভিত্তি (0°C)।"},{"expr":"R1*(1 + a*t2)","why":"R₁ 0°C-এর রোধ নয়।"},{"expr":"R1*a*t2","why":"R = R₀(1 + αt)।"}],"solution":["R₂/R₁ = (1 + αt₂)/(1 + αt₁)।","R₂ = {R1} × (1 + {a}×{t2})/(1 + {a}×{t1}) ≈ {=R1*(1 + a*t2)/(1 + a*t1)|r2} Ω।"],"unit":"Ω"}],"concept":["ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।"],"constraints":["t1 > 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.12 Ω"},{"key":"b","text":"12.89 Ω"},{"key":"c","text":"3.9 Ω"},{"key":"d","text":"13.9 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 10 × (1 + $3.9\times10^{-3}$×100)/(1 + $3.9\times10^{-3}$×20) ≈ 12.89 Ω।

অন্যগুলো কেন নয়:
- **ক:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **গ:** R = R₀(1 + αt)।
- **ঘ:** R₁ 0°C-এর রোধ নয়।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 20 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"26.24 Ω"},{"key":"b","text":"6.24 Ω"},{"key":"c","text":"24.34 Ω"},{"key":"d","text":"24.68 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 20 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 20 × (1 + $3.9\times10^{-3}$×80)/(1 + $3.9\times10^{-3}$×20) ≈ 24.34 Ω।

অন্যগুলো কেন নয়:
- **ক:** R₁ 0°C-এর রোধ নয়।
- **খ:** R = R₀(1 + αt)।
- **ঘ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60.85 Ω"},{"key":"b","text":"15.6 Ω"},{"key":"c","text":"61.7 Ω"},{"key":"d","text":"65.6 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 50 × (1 + $3.9\times10^{-3}$×80)/(1 + $3.9\times10^{-3}$×20) ≈ 60.85 Ω।

অন্যগুলো কেন নয়:
- **খ:** R = R₀(1 + αt)।
- **গ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **ঘ:** R₁ 0°C-এর রোধ নয়।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"61.7 Ω"},{"key":"b","text":"65.6 Ω"},{"key":"c","text":"15.6 Ω"},{"key":"d","text":"60.85 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 50 × (1 + $3.9\times10^{-3}$×80)/(1 + $3.9\times10^{-3}$×20) ≈ 60.85 Ω।

অন্যগুলো কেন নয়:
- **ক:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **খ:** R₁ 0°C-এর রোধ নয়।
- **গ:** R = R₀(1 + αt)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 Ω"},{"key":"b","text":"12.96 Ω"},{"key":"c","text":"13.2 Ω"},{"key":"d","text":"4 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 10 × (1 + $4\times10^{-3}$×100)/(1 + $4\times10^{-3}$×20) ≈ 12.96 Ω।

অন্যগুলো কেন নয়:
- **ক:** R₁ 0°C-এর রোধ নয়।
- **গ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **ঘ:** R = R₀(1 + αt)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"70 Ω"},{"key":"b","text":"64.81 Ω"},{"key":"c","text":"66 Ω"},{"key":"d","text":"20 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 50 × (1 + $4\times10^{-3}$×100)/(1 + $4\times10^{-3}$×20) ≈ 64.81 Ω।

অন্যগুলো কেন নয়:
- **ক:** R₁ 0°C-এর রোধ নয়।
- **গ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **ঘ:** R = R₀(1 + αt)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 Ω"},{"key":"b","text":"14 Ω"},{"key":"c","text":"12.96 Ω"},{"key":"d","text":"13.2 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $4\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 10 × (1 + $4\times10^{-3}$×100)/(1 + $4\times10^{-3}$×20) ≈ 12.96 Ω।

অন্যগুলো কেন নয়:
- **ক:** R = R₀(1 + αt)।
- **খ:** R₁ 0°C-এর রোধ নয়।
- **ঘ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"65.6 Ω"},{"key":"b","text":"69.5 Ω"},{"key":"c","text":"64.47 Ω"},{"key":"d","text":"19.5 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 50 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 50 × (1 + $3.9\times10^{-3}$×100)/(1 + $3.9\times10^{-3}$×20) ≈ 64.47 Ω।

অন্যগুলো কেন নয়:
- **ক:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **খ:** R₁ 0°C-এর রোধ নয়।
- **ঘ:** R = R₀(1 + αt)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.9 Ω"},{"key":"b","text":"13.12 Ω"},{"key":"c","text":"12.89 Ω"},{"key":"d","text":"3.9 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 100°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 10 × (1 + $3.9\times10^{-3}$×100)/(1 + $3.9\times10^{-3}$×20) ≈ 12.89 Ω।

অন্যগুলো কেন নয়:
- **ক:** R₁ 0°C-এর রোধ নয়।
- **খ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।
- **ঘ:** R = R₀(1 + αt)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.17 Ω"},{"key":"b","text":"3.12 Ω"},{"key":"c","text":"13.12 Ω"},{"key":"d","text":"12.34 Ω"}]$j$::jsonb, 'engine:AP2.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি তামার তারের রোধ 20°C-এ 10 Ω। রোধের উষ্ণতা সহগ $3.9\times10^{-3}$ /°C হলে 80°C-এ রোধ কত Ω?$j$ and x.source_note = 'engine:AP2.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R₂/R₁ = (1 + αt₂)/(1 + αt₁)।
R₂ = 10 × (1 + $3.9\times10^{-3}$×80)/(1 + $3.9\times10^{-3}$×20) ≈ 12.17 Ω।

অন্যগুলো কেন নয়:
- **খ:** R = R₀(1 + αt)।
- **গ:** R₁ 0°C-এর রোধ নয়।
- **ঘ:** সঠিক সূত্রে R₀ ভিত্তি (0°C)।

> ধাতুর α ধনাত্মক — উত্তাপে রোধ বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.6.t001', pg_temp.tid('phy2', 3, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.6.t001","topic":6,"level":3,"vars":{"m":{"set":[1,2]},"P":{"set":[1000,1500,2000]},"e":{"set":[80,90]}},"variants":[{"stems":["{P} W এর একটি কেটলিতে {m} kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা {e}%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।"],"answer":"m*4200*75/(P*e/100)/60","format":"r1","positive":true,"distractors":[{"expr":"m*4200*75/P/60","why":"দক্ষতা বিবেচনা করো।"},{"expr":"m*4200*100/(P*e/100)/60","why":"তাপমাত্রা বৃদ্ধি 75°C।"},{"expr":"m*4200*75/(P*e/100)","why":"সেকেন্ড → মিনিট।"}],"solution":["প্রয়োজনীয় তাপ = {m}×4200×75 = {=m*4200*75|sig3} J; কার্যকর ক্ষমতা = {=P*e/100|int} W।","t ≈ {=m*4200*75/(P*e/100)/60|r1} মিনিট।"],"unit":"মিনিট"}],"concept":["H = Pt × দক্ষতা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.8 মিনিট"},{"key":"b","text":"525 মিনিট"},{"key":"c","text":"7 মিনিট"},{"key":"d","text":"11.7 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1200 W।
t ≈ 8.8 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** সেকেন্ড → মিনিট।
- **গ:** দক্ষতা বিবেচনা করো।
- **ঘ:** তাপমাত্রা বৃদ্ধি 75°C।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.8 মিনিট"},{"key":"b","text":"7 মিনিট"},{"key":"c","text":"525 মিনিট"},{"key":"d","text":"11.7 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1200 W।
t ≈ 8.8 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** দক্ষতা বিবেচনা করো।
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** তাপমাত্রা বৃদ্ধি 75°C।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 মিনিট"},{"key":"b","text":"7.8 মিনিট"},{"key":"c","text":"466.7 মিনিট"},{"key":"d","text":"10.4 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1350 W।
t ≈ 7.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা বিবেচনা করো।
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** তাপমাত্রা বৃদ্ধি 75°C।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"350 মিনিট"},{"key":"b","text":"5.3 মিনিট"},{"key":"c","text":"5.8 মিনিট"},{"key":"d","text":"7.8 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1800 W।
t ≈ 5.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ড → মিনিট।
- **খ:** দক্ষতা বিবেচনা করো।
- **ঘ:** তাপমাত্রা বৃদ্ধি 75°C।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2000 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.4 মিনিট"},{"key":"b","text":"3.3 মিনিট"},{"key":"c","text":"196.9 মিনিট"},{"key":"d","text":"2.6 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$2000 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রয়োজনীয় তাপ = 1×4200×75 = $3.15\times10^{5}$ J; কার্যকর ক্ষমতা = 1600 W।
t ≈ 3.3 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বৃদ্ধি 75°C।
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** দক্ষতা বিবেচনা করো।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"393.8 মিনিট"},{"key":"b","text":"8.8 মিনিট"},{"key":"c","text":"6.6 মিনিট"},{"key":"d","text":"5.3 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1600 W।
t ≈ 6.6 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ড → মিনিট।
- **খ:** তাপমাত্রা বৃদ্ধি 75°C।
- **ঘ:** দক্ষতা বিবেচনা করো।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.3 মিনিট"},{"key":"b","text":"350 মিনিট"},{"key":"c","text":"5.8 মিনিট"},{"key":"d","text":"7.8 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$2000 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1800 W।
t ≈ 5.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা বিবেচনা করো।
- **খ:** সেকেন্ড → মিনিট।
- **ঘ:** তাপমাত্রা বৃদ্ধি 75°C।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 মিনিট"},{"key":"b","text":"10.4 মিনিট"},{"key":"c","text":"466.7 মিনিট"},{"key":"d","text":"7.8 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি কেটলিতে 2 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রয়োজনীয় তাপ = 2×4200×75 = $6.3\times10^{5}$ J; কার্যকর ক্ষমতা = 1350 W।
t ≈ 7.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা বিবেচনা করো।
- **খ:** তাপমাত্রা বৃদ্ধি 75°C।
- **গ:** সেকেন্ড → মিনিট।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2000 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.4 মিনিট"},{"key":"b","text":"2.6 মিনিট"},{"key":"c","text":"196.9 মিনিট"},{"key":"d","text":"3.3 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$2000 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 80%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রয়োজনীয় তাপ = 1×4200×75 = $3.15\times10^{5}$ J; কার্যকর ক্ষমতা = 1600 W।
t ≈ 3.3 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** তাপমাত্রা বৃদ্ধি 75°C।
- **খ:** দক্ষতা বিবেচনা করো।
- **গ:** সেকেন্ড → মিনিট।

> H = Pt × দক্ষতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"233.3 মিনিট"},{"key":"b","text":"5.2 মিনিট"},{"key":"c","text":"3.9 মিনিট"},{"key":"d","text":"3.5 মিনিট"}]$j$::jsonb, 'engine:AP2.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 6) and not exists (select 1 from questions x where x.body = $j$1500 W এর একটি কেটলিতে 1 kg পানি 25°C থেকে 100°C করতে কত মিনিট লাগবে? দক্ষতা 90%, পানির আপেক্ষিক তাপ 4200 J kg⁻¹ K⁻¹।$j$ and x.source_note = 'engine:AP2.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় তাপ = 1×4200×75 = $3.15\times10^{5}$ J; কার্যকর ক্ষমতা = 1350 W।
t ≈ 3.9 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ড → মিনিট।
- **খ:** তাপমাত্রা বৃদ্ধি 75°C।
- **ঘ:** দক্ষতা বিবেচনা করো।

> H = Pt × দক্ষতা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.3.4.t001', pg_temp.tid('phy2', 3, 4), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.3.4.t001","topic":4,"level":4,"vars":{"E1":{"set":[6,12]},"E2":{"set":[4,9]},"r1":{"set":[1,2]},"r2":{"set":[1,3]},"R":{"set":[4,6]}},"variants":[{"stems":["E₁ = {E1} V (r₁ = {r1} Ω) ও E₂ = {E2} V (r₂ = {r2} Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে {R} Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?"],"answer":"(E1/r1 + E2/r2)/(1/r1 + 1/r2 + 1/R)/R","format":"r2","positive":true,"distractors":[{"expr":"(E1 + E2)/(R + r1 + r2)","why":"এটা শ্রেণি সংযোগের মতো।"},{"expr":"(E1/r1 + E2/r2)/(1/r1 + 1/r2 + 1/R)","why":"এটা রোধের দুই প্রান্তের বিভব (V)।"},{"expr":"E1/(R + r1)","why":"দুটি কোষই প্রবাহ দেয়।"}],"solution":["কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ {=(E1/r1 + E2/r2)/(1/r1 + 1/r2 + 1/R)|r2} V।","I = V/R ≈ {=(E1/r1 + E2/r2)/(1/r1 + 1/r2 + 1/R)/R|r2} A।"],"unit":"A"}],"concept":["অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।"],"constraints":["E1 != E2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.43 A"},{"key":"b","text":"5.71 A"},{"key":"c","text":"2 A"},{"key":"d","text":"2.29 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 5.71 V।
I = V/R ≈ 1.43 A।

অন্যগুলো কেন নয়:
- **খ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **গ:** দুটি কোষই প্রবাহ দেয়।
- **ঘ:** এটা শ্রেণি সংযোগের মতো।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.11 A"},{"key":"b","text":"4 A"},{"key":"c","text":"1 A"},{"key":"d","text":"2 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 4 V।
I = V/R ≈ 1 A।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগের মতো।
- **খ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **ঘ:** A common slip value — recheck each step.

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2 A"},{"key":"b","text":"4 A"},{"key":"c","text":"1.11 A"},{"key":"d","text":"1 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 4 V।
I = V/R ≈ 1 A।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **গ:** এটা শ্রেণি সংযোগের মতো।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"0.86 A"},{"key":"c","text":"4.89 A"},{"key":"d","text":"0.81 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 4.89 V।
I = V/R ≈ 0.81 A।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগের মতো।
- **খ:** দুটি কোষই প্রবাহ দেয়।
- **গ:** এটা রোধের দুই প্রান্তের বিভব (V)।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.67 A"},{"key":"b","text":"1.11 A"},{"key":"c","text":"4.44 A"},{"key":"d","text":"1.2 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 4.44 V।
I = V/R ≈ 1.11 A।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগের মতো।
- **গ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **ঘ:** দুটি কোষই প্রবাহ দেয়।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 9 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.91 A"},{"key":"b","text":"1.5 A"},{"key":"c","text":"9 A"},{"key":"d","text":"3 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 9 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 9 V।
I = V/R ≈ 1.5 A।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগের মতো।
- **গ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **ঘ:** A common slip value — recheck each step.

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V (r₁ = 1 Ω) ও E₂ = 9 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"9.69 A"},{"key":"b","text":"2.63 A"},{"key":"c","text":"1.71 A"},{"key":"d","text":"1.62 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V (r₁ = 1 Ω) ও E₂ = 9 V (r₂ = 1 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 6 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 9.69 V।
I = V/R ≈ 1.62 A।

অন্যগুলো কেন নয়:
- **ক:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **খ:** এটা শ্রেণি সংযোগের মতো।
- **গ:** দুটি কোষই প্রবাহ দেয়।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.78 A"},{"key":"b","text":"6.77 A"},{"key":"c","text":"2 A"},{"key":"d","text":"1.69 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V (r₁ = 2 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 6.77 V।
I = V/R ≈ 1.69 A।

অন্যগুলো কেন নয়:
- **ক:** এটা শ্রেণি সংযোগের মতো।
- **খ:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **গ:** দুটি কোষই প্রবাহ দেয়।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 12 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8.42 A"},{"key":"b","text":"2.4 A"},{"key":"c","text":"2 A"},{"key":"d","text":"2.11 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 12 V (r₁ = 1 Ω) ও E₂ = 4 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 8.42 V।
I = V/R ≈ 2.11 A।

অন্যগুলো কেন নয়:
- **ক:** এটা রোধের দুই প্রান্তের বিভব (V)।
- **খ:** দুটি কোষই প্রবাহ দেয়।
- **গ:** এটা শ্রেণি সংযোগের মতো।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 9 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1.42 A"},{"key":"b","text":"1.2 A"},{"key":"c","text":"1.88 A"},{"key":"d","text":"5.68 A"}]$j$::jsonb, 'engine:AP2.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 3, 4) and not exists (select 1 from questions x where x.body = $j$E₁ = 6 V (r₁ = 1 Ω) ও E₂ = 9 V (r₂ = 3 Ω) দুটি কোষ সমান্তরালে (ধনাত্মক প্রান্ত একসাথে) যুক্ত করে 4 Ω রোধে লাগানো হলো। রোধে প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কির্শফ (নোড পদ্ধতি): V = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂ + 1/R) ≈ 5.68 V।
I = V/R ≈ 1.42 A।

অন্যগুলো কেন নয়:
- **খ:** দুটি কোষই প্রবাহ দেয়।
- **গ:** এটা শ্রেণি সংযোগের মতো।
- **ঘ:** এটা রোধের দুই প্রান্তের বিভব (V)।

> অসমান কোষ সমান্তরালে জুড়লে কোষদের মধ্যেও প্রবাহ চলে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.1.t001', pg_temp.tid('phy2', 4, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.1.t001","topic":1,"level":3,"vars":{"I1":{"set":[10,15,20]},"I2":{"set":[4,5,8]},"d":{"set":[10,20]}},"variants":[{"stems":["দুটি লম্বা সমান্তরাল তারে একই দিকে {I1} A ও {I2} A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব {d} cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)"],"answer":"2e-7*(I1 - I2)/(d/200)*1e6","format":"r1","positive":true,"distractors":[{"expr":"2e-7*(I1 + I2)/(d/200)*1e6","why":"একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।"},{"expr":"2e-7*(I1 - I2)/(d/100)*1e6","why":"মাঝের বিন্দু d/2 দূরে।"},{"expr":"4e-7*(I1 - I2)/(d/200)*1e6","why":"B = μ₀I/2πr = 2×10⁻⁷ I/r।"}],"solution":["প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = {=d/200|r2} m; দিক বিপরীত।","B = 2×10⁻⁷ × ({I1} − {I2})/{=d/200|r2} ≈ {=2e-7*(I1 - I2)/(d/200)*1e6|r1} μT।"],"unit":"μT"}],"concept":["বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।"],"constraints":["I1 > I2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 μT"},{"key":"b","text":"50 μT"},{"key":"c","text":"15 μT"},{"key":"d","text":"60 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.1 m; দিক বিপরীত।
B = 2×10⁻⁷ × (20 − 5)/0.1 ≈ 30 μT।

অন্যগুলো কেন নয়:
- **খ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **গ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 μT"},{"key":"b","text":"4 μT"},{"key":"c","text":"8 μT"},{"key":"d","text":"72 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 8)/0.05 ≈ 8 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **খ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 μT"},{"key":"b","text":"20 μT"},{"key":"c","text":"10 μT"},{"key":"d","text":"5 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.1 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 5)/0.1 ≈ 10 μT।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **খ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **ঘ:** মাঝের বিন্দু d/2 দূরে।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 15 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"80 μT"},{"key":"b","text":"40 μT"},{"key":"c","text":"20 μT"},{"key":"d","text":"40.1 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 15 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (15 − 5)/0.05 ≈ 40 μT।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **গ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** A common slip value — recheck each step.

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48 μT"},{"key":"b","text":"96 μT"},{"key":"c","text":"24 μT"},{"key":"d","text":"112 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (20 − 8)/0.05 ≈ 48 μT।

অন্যগুলো কেন নয়:
- **খ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **গ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 μT"},{"key":"b","text":"56 μT"},{"key":"c","text":"48 μT"},{"key":"d","text":"24 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 4 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 4)/0.05 ≈ 24 μT।

অন্যগুলো কেন নয়:
- **ক:** মাঝের বিন্দু d/2 দূরে।
- **খ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **গ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 μT"},{"key":"b","text":"36 μT"},{"key":"c","text":"8 μT"},{"key":"d","text":"2 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 8 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 20 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.1 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 8)/0.1 ≈ 4 μT।

অন্যগুলো কেন নয়:
- **খ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **গ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **ঘ:** মাঝের বিন্দু d/2 দূরে।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 μT"},{"key":"b","text":"10 μT"},{"key":"c","text":"20 μT"},{"key":"d","text":"60 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 5)/0.05 ≈ 20 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **খ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 4 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"128 μT"},{"key":"b","text":"32 μT"},{"key":"c","text":"64 μT"},{"key":"d","text":"96 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 20 A ও 4 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (20 − 4)/0.05 ≈ 64 μT।

অন্যগুলো কেন নয়:
- **ক:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **খ:** মাঝের বিন্দু d/2 দূরে।
- **ঘ:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 μT"},{"key":"b","text":"20 μT"},{"key":"c","text":"40 μT"},{"key":"d","text":"10 μT"}]$j$::jsonb, 'engine:AP2.4.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 1) and not exists (select 1 from questions x where x.body = $j$দুটি লম্বা সমান্তরাল তারে একই দিকে 10 A ও 5 A প্রবাহ চলছে; তারদ্বয়ের দূরত্ব 10 cm। ঠিক মাঝের বিন্দুতে চৌম্বক ক্ষেত্র কত μT? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.4.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতিটির ক্ষেত্র 2×10⁻⁷ I/r, r = 0.05 m; দিক বিপরীত।
B = 2×10⁻⁷ × (10 − 5)/0.05 ≈ 20 μT।

অন্যগুলো কেন নয়:
- **ক:** একই দিকে প্রবাহ — মাঝে ক্ষেত্র বিপরীতমুখী।
- **গ:** B = μ₀I/2πr = 2×10⁻⁷ I/r।
- **ঘ:** মাঝের বিন্দু d/2 দূরে।

> বিপরীত দিকের প্রবাহে মাঝখানে ক্ষেত্র যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.3.t001', pg_temp.tid('phy2', 4, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.3.t001","topic":3,"level":4,"vars":{"K":{"set":[100,500,1000]},"B":{"set":[0.01,0.02,0.05]}},"variants":[{"stems":["{K} eV গতিশক্তির একটি ইলেকট্রন {B} T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)"],"answer":"sqrt(2*9.1e-31*K*1.6e-19)/(1.6e-19*B)*1000","format":"r2","positive":true,"distractors":[{"expr":"sqrt(2*9.1e-31*K)/(1.6e-19*B)*1000","why":"eV → J।"},{"expr":"sqrt(9.1e-31*K*1.6e-19)/(1.6e-19*B)*1000","why":"p = √(2mK)।"},{"expr":"sqrt(2*9.1e-31*K*1.6e-19)/(1.6e-19*B)","why":"m → mm।"}],"solution":["p = √(2mK) = √(2 × 9.1×10⁻³¹ × {K}×1.6×10⁻¹⁹)।","r = p/(eB) ≈ {=sqrt(2*9.1e-31*K*1.6e-19)/(1.6e-19*B)*1000|r2} mm।"],"unit":"mm"}],"concept":["চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"7.54 mm"},{"key":"b","text":"5.33 mm"},{"key":"c","text":"15.08 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 500×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 7.54 mm।

অন্যগুলো কেন নয়:
- **খ:** p = √(2mK)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** m → mm।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 mm"},{"key":"b","text":"10.67 mm"},{"key":"c","text":"3.77 mm"},{"key":"d","text":"5.33 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 1000×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 5.33 mm।

অন্যগুলো কেন নয়:
- **ক:** m → mm।
- **খ:** A common slip value — recheck each step.
- **গ:** p = √(2mK)।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 eV গতিশক্তির একটি ইলেকট্রন 0.05 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.67 mm"},{"key":"b","text":"0.48 mm"},{"key":"c","text":"1.35 mm"},{"key":"d","text":"0.34 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$100 eV গতিশক্তির একটি ইলেকট্রন 0.05 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 100×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 0.67 mm।

অন্যগুলো কেন নয়:
- **খ:** p = √(2mK)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 mm"},{"key":"b","text":"10.67 mm"},{"key":"c","text":"7.54 mm"},{"key":"d","text":"21.33 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 1000×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 10.67 mm।

অন্যগুলো কেন নয়:
- **ক:** m → mm।
- **গ:** p = √(2mK)।
- **ঘ:** A common slip value — recheck each step.

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"7.54 mm"},{"key":"b","text":"15.08 mm"},{"key":"c","text":"0.01 mm"},{"key":"d","text":"5.33 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 500×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 7.54 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** m → mm।
- **ঘ:** p = √(2mK)।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"15.08 mm"},{"key":"b","text":"5.33 mm"},{"key":"c","text":"7.54 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 500×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 7.54 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** p = √(2mK)।
- **ঘ:** m → mm।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10.67 mm"},{"key":"b","text":"0.01 mm"},{"key":"c","text":"3.77 mm"},{"key":"d","text":"5.33 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 1000×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 5.33 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** m → mm।
- **গ:** p = √(2mK)।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.05 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3.02 mm"},{"key":"b","text":"1.07 mm"},{"key":"c","text":"0.75 mm"},{"key":"d","text":"1.51 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.05 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 500×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 1.51 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** p = √(2mK)।
- **গ:** A common slip value — recheck each step.

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.33 mm"},{"key":"b","text":"10.67 mm"},{"key":"c","text":"3.77 mm"},{"key":"d","text":"0.01 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$1000 eV গতিশক্তির একটি ইলেকট্রন 0.02 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 1000×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 5.33 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** p = √(2mK)।
- **ঘ:** m → mm।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"15.08 mm"},{"key":"b","text":"5.33 mm"},{"key":"c","text":"0.01 mm"},{"key":"d","text":"7.54 mm"}]$j$::jsonb, 'engine:AP2.4.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$500 eV গতিশক্তির একটি ইলেকট্রন 0.01 T চৌম্বক ক্ষেত্রে লম্বভাবে প্রবেশ করল। বৃত্তপথের ব্যাসার্ধ কত mm? (m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2mK) = √(2 × 9.1×10⁻³¹ × 500×1.6×10⁻¹⁹)।
r = p/(eB) ≈ 7.54 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** p = √(2mK)।
- **গ:** m → mm।

> চৌম্বক বল কাজ করে না — দ্রুতি অপরিবর্তিত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.3.t002', pg_temp.tid('phy2', 4, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.3.t002","topic":3,"level":3,"vars":{"B":{"set":[0.5,1,1.5,2]}},"variants":[{"stems":["একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র {B} T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)"],"answer":"1.6e-19*B/(2*pi*1.67e-27)/1e6","format":"r2","positive":true,"distractors":[{"expr":"1.6e-19*B/1.67e-27/1e6","why":"এটা কৌণিক কম্পাঙ্ক ω।"},{"expr":"1.6e-19*B/(2*pi*9.1e-31)/1e6","why":"প্রোটনের ভর নাও।"},{"expr":"2*pi*1.67e-27/(1.6e-19*B)/1e6","why":"f = qB/2πm।"}],"solution":["f = qB/(2πm) = 1.6×10⁻¹⁹ × {B}/(2π × 1.67×10⁻²⁷)।","≈ {=1.6e-19*B/(2*pi*1.67e-27)/1e6|r2} MHz।"],"unit":"MHz"}],"concept":["সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45.75 MHz"},{"key":"b","text":"143.71 MHz"},{"key":"c","text":"22.87 MHz"},{"key":"d","text":"41974.93 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 1.5/(2π × 1.67×10⁻²⁷)।
≈ 22.87 MHz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা কৌণিক কম্পাঙ্ক ω।
- **ঘ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"95.81 MHz"},{"key":"b","text":"15.25 MHz"},{"key":"c","text":"30.5 MHz"},{"key":"d","text":"27983.29 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 1/(2π × 1.67×10⁻²⁷)।
≈ 15.25 MHz।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক কম্পাঙ্ক ω।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"95.81 MHz"},{"key":"b","text":"30.5 MHz"},{"key":"c","text":"27983.29 MHz"},{"key":"d","text":"15.25 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 1/(2π × 1.67×10⁻²⁷)।
≈ 15.25 MHz।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক কম্পাঙ্ক ω।
- **খ:** A common slip value — recheck each step.
- **গ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.25 MHz"},{"key":"b","text":"13991.64 MHz"},{"key":"c","text":"47.9 MHz"},{"key":"d","text":"7.62 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 0.5/(2π × 1.67×10⁻²⁷)।
≈ 7.62 MHz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রোটনের ভর নাও।
- **গ:** এটা কৌণিক কম্পাঙ্ক ω।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 2 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60.99 MHz"},{"key":"b","text":"55966.57 MHz"},{"key":"c","text":"30.5 MHz"},{"key":"d","text":"191.62 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 2 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 2/(2π × 1.67×10⁻²⁷)।
≈ 30.5 MHz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রোটনের ভর নাও।
- **ঘ:** এটা কৌণিক কম্পাঙ্ক ω।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45.75 MHz"},{"key":"b","text":"143.71 MHz"},{"key":"c","text":"41974.93 MHz"},{"key":"d","text":"22.87 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 1.5/(2π × 1.67×10⁻²⁷)।
≈ 22.87 MHz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা কৌণিক কম্পাঙ্ক ω।
- **গ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.25 MHz"},{"key":"b","text":"13991.64 MHz"},{"key":"c","text":"7.62 MHz"},{"key":"d","text":"47.9 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 0.5/(2π × 1.67×10⁻²⁷)।
≈ 7.62 MHz।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রোটনের ভর নাও।
- **ঘ:** এটা কৌণিক কম্পাঙ্ক ω।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.25 MHz"},{"key":"b","text":"27983.29 MHz"},{"key":"c","text":"30.5 MHz"},{"key":"d","text":"95.81 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 1 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 1/(2π × 1.67×10⁻²⁷)।
≈ 15.25 MHz।

অন্যগুলো কেন নয়:
- **খ:** প্রোটনের ভর নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা কৌণিক কম্পাঙ্ক ω।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.62 MHz"},{"key":"b","text":"47.9 MHz"},{"key":"c","text":"15.25 MHz"},{"key":"d","text":"13991.64 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 0.5/(2π × 1.67×10⁻²⁷)।
≈ 7.62 MHz।

অন্যগুলো কেন নয়:
- **খ:** এটা কৌণিক কম্পাঙ্ক ω।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"47.9 MHz"},{"key":"b","text":"15.25 MHz"},{"key":"c","text":"13991.64 MHz"},{"key":"d","text":"7.62 MHz"}]$j$::jsonb, 'engine:AP2.4.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি সাইক্লোট্রনে চৌম্বক ক্ষেত্র 0.5 T। প্রোটনের ঘূর্ণন কম্পাঙ্ক কত MHz? (m = 1.67×10⁻²⁷ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.4.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$f = qB/(2πm) = 1.6×10⁻¹⁹ × 0.5/(2π × 1.67×10⁻²⁷)।
≈ 7.62 MHz।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক কম্পাঙ্ক ω।
- **খ:** A common slip value — recheck each step.
- **গ:** প্রোটনের ভর নাও।

> সাইক্লোট্রন কম্পাঙ্ক বেগের উপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.3.t003', pg_temp.tid('phy2', 4, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.3.t003","topic":3,"level":3,"vars":{"E":{"set":[10000,20000,50000]},"B":{"set":[0.01,0.02,0.05]}},"variants":[{"stems":["একটি বেগ নির্বাচকে তড়িৎক্ষেত্র {E} V/m ও চৌম্বক ক্ষেত্র {B} T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?"],"answer":"E/B/1e6","format":"r2","positive":true,"distractors":[{"expr":"B/E/1e6","why":"qE = qvB → v = E/B।"},{"expr":"E*B/1e6","why":"v = E/B।"},{"expr":"E/B/1e5","why":"×10⁶ এককে।"}],"solution":["qE = qvB → v = E/B।","= {E}/{B} = {=E/B/1e6|r2} ×10⁶ m/s।"],"unit":"×10⁶ m/s"}],"concept":["আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।"],"constraints":["E/B < 2e8"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25 ×10⁶ m/s"},{"key":"b","text":"1 ×10⁶ m/s"},{"key":"c","text":"0.5 ×10⁶ m/s"},{"key":"d","text":"5 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$qE = qvB → v = E/B।
= 10000/0.02 = 0.5 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** ×10⁶ এককে।

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 ×10⁶ m/s"},{"key":"b","text":"1 ×10⁶ m/s"},{"key":"c","text":"0.5 ×10⁶ m/s"},{"key":"d","text":"10 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$qE = qvB → v = E/B।
= $2\times10^{4}$/0.02 = 1 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ×10⁶ এককে।

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.05 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.4 ×10⁶ m/s"},{"key":"b","text":"2 ×10⁶ m/s"},{"key":"c","text":"0.1 ×10⁶ m/s"},{"key":"d","text":"0.2 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.05 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$qE = qvB → v = E/B।
= 10000/0.05 = 0.2 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ×10⁶ এককে।
- **গ:** A common slip value — recheck each step.

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.05 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 ×10⁶ m/s"},{"key":"b","text":"1 ×10⁶ m/s"},{"key":"c","text":"2 ×10⁶ m/s"},{"key":"d","text":"0.5 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.05 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$qE = qvB → v = E/B।
= $5\times10^{4}$/0.05 = 1 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ×10⁶ এককে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 ×10⁶ m/s"},{"key":"b","text":"0.5 ×10⁶ m/s"},{"key":"c","text":"10 ×10⁶ m/s"},{"key":"d","text":"1 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$qE = qvB → v = E/B।
= $2\times10^{4}$/0.02 = 1 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** ×10⁶ এককে।

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 ×10⁶ m/s"},{"key":"b","text":"2.5 ×10⁶ m/s"},{"key":"c","text":"5 ×10⁶ m/s"},{"key":"d","text":"50 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$qE = qvB → v = E/B।
= $5\times10^{4}$/0.01 = 5 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** ×10⁶ এককে।

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 ×10⁶ m/s"},{"key":"b","text":"0.25 ×10⁶ m/s"},{"key":"c","text":"0.5 ×10⁶ m/s"},{"key":"d","text":"5 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$qE = qvB → v = E/B।
= 10000/0.02 = 0.5 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** ×10⁶ এককে।

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 ×10⁶ m/s"},{"key":"b","text":"10 ×10⁶ m/s"},{"key":"c","text":"1 ×10⁶ m/s"},{"key":"d","text":"0.5 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র 10000 V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$qE = qvB → v = E/B।
= 10000/0.01 = 1 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ×10⁶ এককে।
- **ঘ:** A common slip value — recheck each step.

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 ×10⁶ m/s"},{"key":"b","text":"5 ×10⁶ m/s"},{"key":"c","text":"2.5 ×10⁶ m/s"},{"key":"d","text":"1.25 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $5\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.02 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$qE = qvB → v = E/B।
= $5\times10^{4}$/0.02 = 2.5 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ×10⁶ এককে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 ×10⁶ m/s"},{"key":"b","text":"1 ×10⁶ m/s"},{"key":"c","text":"4 ×10⁶ m/s"},{"key":"d","text":"2 ×10⁶ m/s"}]$j$::jsonb, 'engine:AP2.4.3.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 3) and not exists (select 1 from questions x where x.body = $j$একটি বেগ নির্বাচকে তড়িৎক্ষেত্র $2\times10^{4}$ V/m ও চৌম্বক ক্ষেত্র 0.01 T পরস্পর লম্ব। কত বেগের ইলেকট্রন বিচ্যুত না হয়ে সোজা চলে যাবে (×10⁶ m/s)?$j$ and x.source_note = 'engine:AP2.4.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$qE = qvB → v = E/B।
= $2\times10^{4}$/0.01 = 2 ×10⁶ m/s।

অন্যগুলো কেন নয়:
- **ক:** ×10⁶ এককে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> আধান বা ভরের উপর নির্ভর করে না — শুধু বেগ বাছাই হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.5.t001', pg_temp.tid('phy2', 4, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.5.t001","topic":5,"level":3,"vars":{"G":{"set":[20,50,100]},"Ig":{"set":[1,2,5]},"I":{"set":[1,5,10]}},"variants":[{"stems":["{G} Ω রোধের একটি গ্যালভানোমিটারে {Ig} mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে {I} A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?"],"answer":"Ig/1000*G/(I - Ig/1000)*1000","format":"r2","positive":true,"distractors":[{"expr":"Ig/1000*G/I*1000*0.9","why":"শান্টে প্রবাহ I − Ig।"},{"expr":"G*(I - Ig/1000)/(Ig/1000)*1000","why":"উল্টো অনুপাত — এটা খুব বড়।"},{"expr":"Ig/1000*G/(I - Ig/1000)","why":"Ω → mΩ।"}],"solution":["S = IgG/(I − Ig) = {=Ig/1000|sig3}×{G}/({I} − {=Ig/1000|sig3})।","≈ {=Ig/1000*G/(I - Ig/1000)*1000|r2} mΩ।"],"unit":"mΩ"}],"concept":["শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 mΩ"},{"key":"b","text":"2 mΩ"},{"key":"c","text":"4 mΩ"},{"key":"d","text":"1.8 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 0.001×20/(10 − 0.001)।
≈ 2 mΩ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** শান্টে প্রবাহ I − Ig।

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 5 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.6 mΩ"},{"key":"b","text":"2 mΩ"},{"key":"c","text":"4 mΩ"},{"key":"d","text":"8 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 5 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 0.001×20/(5 − 0.001)।
≈ 4 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9 mΩ"},{"key":"b","text":"0.01 mΩ"},{"key":"c","text":"10.01 mΩ"},{"key":"d","text":"20.01 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 0.005×20/(10 − 0.005)।
≈ 10.01 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **খ:** Ω → mΩ।
- **ঘ:** A common slip value — recheck each step.

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 5 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.6 mΩ"},{"key":"b","text":"4 mΩ"},{"key":"c","text":"2 mΩ"},{"key":"d","text":"8 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 5 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 0.001×20/(5 − 0.001)।
≈ 4 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"450 mΩ"},{"key":"b","text":"502.51 mΩ"},{"key":"c","text":"0.5 mΩ"},{"key":"d","text":"1005.03 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 0.005×100/(1 − 0.005)।
≈ 502.51 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **গ:** Ω → mΩ।
- **ঘ:** A common slip value — recheck each step.

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"45 mΩ"},{"key":"b","text":"100.1 mΩ"},{"key":"c","text":"0.05 mΩ"},{"key":"d","text":"50.05 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটারে 1 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$S = IgG/(I − Ig) = 0.001×50/(1 − 0.001)।
≈ 50.05 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **খ:** A common slip value — recheck each step.
- **গ:** Ω → mΩ।

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 mΩ"},{"key":"b","text":"3980000 mΩ"},{"key":"c","text":"100.5 mΩ"},{"key":"d","text":"0.1 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 1 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 0.005×20/(1 − 0.005)।
≈ 100.5 mΩ।

অন্যগুলো কেন নয়:
- **ক:** শান্টে প্রবাহ I − Ig।
- **খ:** উল্টো অনুপাত — এটা খুব বড়।
- **ঘ:** Ω → mΩ।

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 Ω রোধের একটি গ্যালভানোমিটারে 2 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 mΩ"},{"key":"b","text":"3.6 mΩ"},{"key":"c","text":"8 mΩ"},{"key":"d","text":"2 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$20 Ω রোধের একটি গ্যালভানোমিটারে 2 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$S = IgG/(I − Ig) = 0.002×20/(10 − 0.002)।
≈ 4 mΩ।

অন্যগুলো কেন নয়:
- **খ:** শান্টে প্রবাহ I − Ig।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.05 mΩ"},{"key":"b","text":"50.03 mΩ"},{"key":"c","text":"100.05 mΩ"},{"key":"d","text":"45 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$100 Ω রোধের একটি গ্যালভানোমিটারে 5 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$S = IgG/(I − Ig) = 0.005×100/(10 − 0.005)।
≈ 50.03 mΩ।

অন্যগুলো কেন নয়:
- **ক:** Ω → mΩ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** শান্টে প্রবাহ I − Ig।

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Ω রোধের একটি গ্যালভানোমিটারে 2 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 mΩ"},{"key":"b","text":"20 mΩ"},{"key":"c","text":"10 mΩ"},{"key":"d","text":"9 mΩ"}]$j$::jsonb, 'engine:AP2.4.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 5) and not exists (select 1 from questions x where x.body = $j$50 Ω রোধের একটি গ্যালভানোমিটারে 2 mA প্রবাহে পূর্ণ বিক্ষেপ হয়। একে 10 A অ্যামিটারে রূপান্তর করতে কত mΩ শান্ট লাগবে?$j$ and x.source_note = 'engine:AP2.4.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$S = IgG/(I − Ig) = 0.002×50/(10 − 0.002)।
≈ 10 mΩ।

অন্যগুলো কেন নয়:
- **ক:** Ω → mΩ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** শান্টে প্রবাহ I − Ig।

> শান্ট সমান্তরালে, ছোট রোধ — বেশির ভাগ প্রবাহ পাশ দিয়ে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.4.4.t001', pg_temp.tid('phy2', 4, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.4.4.t001","topic":4,"level":3,"vars":{"N":{"set":[50,100,200]},"I":{"set":[0.5,1,2]},"a":{"set":[4,5,10]},"B":{"set":[0.1,0.2,0.5]},"th":{"set":[30,60,90]}},"variants":[{"stems":["{N} পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল {a} cm²) {B} T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে {th}° কোণে। {I} A প্রবাহে টর্ক কত ×10⁻³ N m?"],"answer":"N*I*a*1e-4*B*sin(th)*1000","format":"r2","positive":true,"distractors":[{"expr":"N*I*a*1e-4*B*cos(th)*1000","why":"τ = NIAB sinθ (θ অভিলম্বের সাথে)।"},{"expr":"I*a*1e-4*B*sin(th)*1000","why":"পাক সংখ্যা গুণ করো।"},{"expr":"N*I*a*1e-2*B*sin(th)*1000","why":"cm² → 10⁻⁴ m²।"}],"solution":["τ = NIAB sinθ = {N}×{I}×{a}×10⁻⁴×{B}×sin{th}°।","≈ {=N*I*a*1e-4*B*sin(th)*1000|r2} ×10⁻³ N m।"],"unit":"×10⁻³ N m"}],"concept":["চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।"],"constraints":["th != 90"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"433.01 ×10⁻³ N m"},{"key":"b","text":"4.33 ×10⁻³ N m"},{"key":"c","text":"0.04 ×10⁻³ N m"},{"key":"d","text":"2.5 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = NIAB sinθ = 100×1×5×10⁻⁴×0.1×sin60°।
≈ 4.33 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 0.5 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"500 ×10⁻³ N m"},{"key":"b","text":"5 ×10⁻³ N m"},{"key":"c","text":"8.66 ×10⁻³ N m"},{"key":"d","text":"0.05 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 0.5 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = NIAB sinθ = 100×0.5×4×10⁻⁴×0.5×sin30°।
≈ 5 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **গ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।
- **ঘ:** পাক সংখ্যা গুণ করো।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 10 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 ×10⁻³ N m"},{"key":"b","text":"500 ×10⁻³ N m"},{"key":"c","text":"8.66 ×10⁻³ N m"},{"key":"d","text":"0.05 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 10 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$τ = NIAB sinθ = 100×1×10×10⁻⁴×0.1×sin30°।
≈ 5 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।
- **ঘ:** পাক সংখ্যা গুণ করো।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 10 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 ×10⁻³ N m"},{"key":"b","text":"0.17 ×10⁻³ N m"},{"key":"c","text":"34.64 ×10⁻³ N m"},{"key":"d","text":"3464.1 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 10 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$τ = NIAB sinθ = 200×2×10×10⁻⁴×0.1×sin60°।
≈ 34.64 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।
- **খ:** পাক সংখ্যা গুণ করো।
- **ঘ:** cm² → 10⁻⁴ m²।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.09 ×10⁻³ N m"},{"key":"b","text":"433.01 ×10⁻³ N m"},{"key":"c","text":"2.5 ×10⁻³ N m"},{"key":"d","text":"4.33 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = NIAB sinθ = 50×2×5×10⁻⁴×0.1×sin60°।
≈ 4.33 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.2 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.66 ×10⁻³ N m"},{"key":"b","text":"0.05 ×10⁻³ N m"},{"key":"c","text":"500 ×10⁻³ N m"},{"key":"d","text":"5 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.2 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = NIAB sinθ = 100×1×5×10⁻⁴×0.2×sin30°।
≈ 5 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।
- **খ:** পাক সংখ্যা গুণ করো।
- **গ:** cm² → 10⁻⁴ m²।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2165.06 ×10⁻³ N m"},{"key":"b","text":"0.22 ×10⁻³ N m"},{"key":"c","text":"12.5 ×10⁻³ N m"},{"key":"d","text":"21.65 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 60° কোণে। 1 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = NIAB sinθ = 100×1×5×10⁻⁴×0.5×sin60°।
≈ 21.65 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **খ:** পাক সংখ্যা গুণ করো।
- **গ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 0.5 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.05 ×10⁻³ N m"},{"key":"b","text":"10 ×10⁻³ N m"},{"key":"c","text":"1000 ×10⁻³ N m"},{"key":"d","text":"17.32 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.5 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 0.5 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = NIAB sinθ = 200×0.5×4×10⁻⁴×0.5×sin30°।
≈ 10 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **গ:** cm² → 10⁻⁴ m²।
- **ঘ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.2 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.08 ×10⁻³ N m"},{"key":"b","text":"4 ×10⁻³ N m"},{"key":"c","text":"400 ×10⁻³ N m"},{"key":"d","text":"6.93 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 4 cm²) 0.2 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$τ = NIAB sinθ = 50×2×4×10⁻⁴×0.2×sin30°।
≈ 4 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **গ:** cm² → 10⁻⁴ m²।
- **ঘ:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.32 ×10⁻³ N m"},{"key":"b","text":"1000 ×10⁻³ N m"},{"key":"c","text":"0.05 ×10⁻³ N m"},{"key":"d","text":"10 ×10⁻³ N m"}]$j$::jsonb, 'engine:AP2.4.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 4, 4) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি আয়তাকার কুণ্ডলী (ক্ষেত্রফল 5 cm²) 0.1 T চৌম্বক ক্ষেত্রে আছে; কুণ্ডলীর তলের অভিলম্ব ক্ষেত্রের সাথে 30° কোণে। 2 A প্রবাহে টর্ক কত ×10⁻³ N m?$j$ and x.source_note = 'engine:AP2.4.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$τ = NIAB sinθ = 200×2×5×10⁻⁴×0.1×sin30°।
≈ 10 ×10⁻³ N m।

অন্যগুলো কেন নয়:
- **ক:** τ = NIAB sinθ (θ অভিলম্বের সাথে)।
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** পাক সংখ্যা গুণ করো।

> চলকুণ্ডলী গ্যালভানোমিটার ও মোটর এই টর্কে চলে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.1.t001', pg_temp.tid('phy2', 5, 1), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.1.t001","topic":1,"level":4,"vars":{"B":{"set":[0.2,0.5,1]},"l":{"set":[0.2,0.5]},"v":{"set":[2,4,5]},"R":{"set":[0.5,1,2]}},"variants":[{"stems":["{l} m লম্বা একটি পরিবাহী দণ্ড {B} T চৌম্বক ক্ষেত্রে লম্বভাবে {v} m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ {R} Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?"],"answer":"B*B*l*l*v/R","format":"r2","positive":true,"distractors":[{"expr":"B*l*v/R","why":"এটা প্রবাহ (A), বল নয়।"},{"expr":"B*l*v","why":"এটা আবিষ্ট EMF।"},{"expr":"B*l*l*v/R","why":"F = BIl, I = Blv/R → B²l²v/R।"}],"solution":["e = Blv = {=B*l*v|r2} V, I = e/R = {=B*l*v/R|r2} A।","F = BIl = B²l²v/R ≈ {=B*B*l*l*v/R|r2} N।"],"unit":"N"}],"concept":["লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.8 N"},{"key":"b","text":"0.4 N"},{"key":"c","text":"0.16 N"},{"key":"d","text":"0.08 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = Blv = 0.8 V, I = e/R = 0.4 A।
F = BIl = B²l²v/R ≈ 0.08 N।

অন্যগুলো কেন নয়:
- **ক:** এটা আবিষ্ট EMF।
- **খ:** এটা প্রবাহ (A), বল নয়।
- **গ:** A common slip value — recheck each step.

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"1 N"},{"key":"c","text":"4 N"},{"key":"d","text":"2.01 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = Blv = 2 V, I = e/R = 4 A।
F = BIl = B²l²v/R ≈ 2 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা প্রবাহ (A), বল নয়।
- **ঘ:** A common slip value — recheck each step.

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.08 N"},{"key":"b","text":"0.04 N"},{"key":"c","text":"0.4 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = Blv = 0.2 V, I = e/R = 0.4 A।
F = BIl = B²l²v/R ≈ 0.04 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা প্রবাহ (A), বল নয়।
- **ঘ:** এটা আবিষ্ট EMF।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 5 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 1 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"1 N"},{"key":"c","text":"0.2 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 5 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 1 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$e = Blv = 1 V, I = e/R = 1 A।
F = BIl = B²l²v/R ≈ 0.2 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা প্রবাহ (A), বল নয়।
- **ঘ:** A common slip value — recheck each step.

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"0.05 N"},{"key":"d","text":"0.2 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = Blv = 0.2 V, I = e/R = 0.1 A।
F = BIl = B²l²v/R ≈ 0.01 N।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রবাহ (A), বল নয়।
- **গ:** F = BIl, I = Blv/R → B²l²v/R।
- **ঘ:** এটা আবিষ্ট EMF।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.13 N"},{"key":"b","text":"0.25 N"},{"key":"c","text":"0.06 N"},{"key":"d","text":"0.5 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 2 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$e = Blv = 0.5 V, I = e/R = 0.25 A।
F = BIl = B²l²v/R ≈ 0.06 N।

অন্যগুলো কেন নয়:
- **ক:** F = BIl, I = Blv/R → B²l²v/R।
- **খ:** এটা প্রবাহ (A), বল নয়।
- **ঘ:** এটা আবিষ্ট EMF।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.08 N"},{"key":"b","text":"0.8 N"},{"key":"c","text":"0.16 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 0.2 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 0.5 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = Blv = 0.4 V, I = e/R = 0.8 A।
F = BIl = B²l²v/R ≈ 0.08 N।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রবাহ (A), বল নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা আবিষ্ট EMF।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.4 N"},{"key":"b","text":"0.2 N"},{"key":"c","text":"0.04 N"},{"key":"d","text":"0.02 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e = Blv = 0.4 V, I = e/R = 0.2 A।
F = BIl = B²l²v/R ≈ 0.02 N।

অন্যগুলো কেন নয়:
- **ক:** এটা আবিষ্ট EMF।
- **খ:** এটা প্রবাহ (A), বল নয়।
- **গ:** F = BIl, I = Blv/R → B²l²v/R।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 1 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.04 N"},{"key":"b","text":"0.02 N"},{"key":"c","text":"0.08 N"},{"key":"d","text":"0.4 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি পরিবাহী দণ্ড 0.5 T চৌম্বক ক্ষেত্রে লম্বভাবে 4 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 1 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e = Blv = 0.4 V, I = e/R = 0.4 A।
F = BIl = B²l²v/R ≈ 0.04 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** F = BIl, I = Blv/R → B²l²v/R।
- **ঘ:** এটা প্রবাহ (A), বল নয়।

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 5 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.5 N"},{"key":"b","text":"0.63 N"},{"key":"c","text":"1.25 N"},{"key":"d","text":"0.31 N"}]$j$::jsonb, 'engine:AP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি পরিবাহী দণ্ড 1 T চৌম্বক ক্ষেত্রে লম্বভাবে 5 m/s সমবেগে মসৃণ রেলের উপর চলছে; বর্তনীর মোট রোধ 2 Ω। সমবেগ বজায় রাখতে কত N বল লাগবে?$j$ and x.source_note = 'engine:AP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e = Blv = 2.5 V, I = e/R = 1.25 A।
F = BIl = B²l²v/R ≈ 0.63 N।

অন্যগুলো কেন নয়:
- **ক:** এটা আবিষ্ট EMF।
- **গ:** এটা প্রবাহ (A), বল নয়।
- **ঘ:** A common slip value — recheck each step.

> লেঞ্জের সূত্র: আবিষ্ট প্রবাহ গতিকে বাধা দেয় — তাই বল লাগে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.1.t002', pg_temp.tid('phy2', 5, 1), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.1.t002","topic":1,"level":4,"vars":{"N":{"set":[100,200,500]},"A":{"set":[10,20,50]},"B":{"set":[0.1,0.2,0.5]},"R":{"set":[5,10,20]}},"variants":[{"stems":["{N} পাকের একটি কুণ্ডলীর ক্ষেত্রফল {A} cm² ও রোধ {R} Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র {B} T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?"],"answer":"N*B*A*1e-4/R*1000","format":"r2","positive":true,"distractors":[{"expr":"N*B*A*1e-4*1000","why":"রোধ দিয়ে ভাগ — q = NΔΦ/R।"},{"expr":"B*A*1e-4/R*1000","why":"পাক সংখ্যা গুণ করো।"},{"expr":"N*B*A*1e-2/R*1000","why":"cm² → 10⁻⁴ m²।"}],"solution":["q = NΔΦ/R = {N} × {B} × {A}×10⁻⁴/{R}।","= {=N*B*A*1e-4/R*1000|r2} mC।"],"unit":"mC"}],"concept":["মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"500 mC"},{"key":"b","text":"50 mC"},{"key":"c","text":"5 mC"},{"key":"d","text":"0.05 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.5 × 10×10⁻⁴/10।
= 5 mC।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **খ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **ঘ:** পাক সংখ্যা গুণ করো।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 20 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8 mC"},{"key":"b","text":"800 mC"},{"key":"c","text":"40 mC"},{"key":"d","text":"0.08 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 20 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.2 × 20×10⁻⁴/5।
= 8 mC।

অন্যগুলো কেন নয়:
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **ঘ:** পাক সংখ্যা গুণ করো।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 20 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"100 mC"},{"key":"b","text":"10000 mC"},{"key":"c","text":"0.2 mC"},{"key":"d","text":"500 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 20 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$q = NΔΦ/R = 500 × 0.5 × 20×10⁻⁴/5।
= 100 mC।

অন্যগুলো কেন নয়:
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.1 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.05 mC"},{"key":"b","text":"50 mC"},{"key":"c","text":"5 mC"},{"key":"d","text":"500 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.1 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.1 × 50×10⁻⁴/10।
= 5 mC।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **ঘ:** cm² → 10⁻⁴ m²।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.04 mC"},{"key":"b","text":"400 mC"},{"key":"c","text":"4 mC"},{"key":"d","text":"20 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.2 × 10×10⁻⁴/5।
= 4 mC।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** cm² → 10⁻⁴ m²।
- **ঘ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.1 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2000 mC"},{"key":"b","text":"100 mC"},{"key":"c","text":"0.1 mC"},{"key":"d","text":"20 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.1 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q = NΔΦ/R = 200 × 0.1 × 50×10⁻⁴/5।
= 20 mC।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **খ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **গ:** পাক সংখ্যা গুণ করো।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 20 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 mC"},{"key":"b","text":"40 mC"},{"key":"c","text":"2 mC"},{"key":"d","text":"200 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 10 cm² ও রোধ 20 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q = NΔΦ/R = 200 × 0.2 × 10×10⁻⁴/20।
= 2 mC।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **ঘ:** cm² → 10⁻⁴ m²।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"100 mC"},{"key":"b","text":"0.1 mC"},{"key":"c","text":"1000 mC"},{"key":"d","text":"10 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 10 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.2 × 50×10⁻⁴/10।
= 10 mC।

অন্যগুলো কেন নয়:
- **ক:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **খ:** পাক সংখ্যা গুণ করো।
- **গ:** cm² → 10⁻⁴ m²।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5000 mC"},{"key":"b","text":"250 mC"},{"key":"c","text":"50 mC"},{"key":"d","text":"0.5 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.5 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.5 × 50×10⁻⁴/5।
= 50 mC।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **খ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।
- **ঘ:** পাক সংখ্যা গুণ করো।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.2 mC"},{"key":"b","text":"2000 mC"},{"key":"c","text":"100 mC"},{"key":"d","text":"20 mC"}]$j$::jsonb, 'engine:AP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর ক্ষেত্রফল 50 cm² ও রোধ 5 Ω। কুণ্ডলীর লম্ব চৌম্বক ক্ষেত্র 0.2 T থেকে শূন্যে নামানো হলো। কুণ্ডলী দিয়ে মোট কত mC আধান প্রবাহিত হবে?$j$ and x.source_note = 'engine:AP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$q = NΔΦ/R = 100 × 0.2 × 50×10⁻⁴/5।
= 20 mC।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** রোধ দিয়ে ভাগ — q = NΔΦ/R।

> মোট আধান ফ্লাক্স পরিবর্তনের হারের উপর নয়, পরিবর্তনের পরিমাণের উপর নির্ভর করে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.2.t001', pg_temp.tid('phy2', 5, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.2.t001","topic":2,"level":3,"vars":{"N":{"set":[500,1000,2000]},"A":{"set":[5,10]},"l":{"set":[20,50]}},"variants":[{"stems":["{l} cm লম্বা, {A} cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে {N} পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)"],"answer":"4*pi*1e-7*N*N*A*1e-4/(l/100)*1000","format":"r2","positive":true,"distractors":[{"expr":"4*pi*1e-7*N*A*1e-4/(l/100)*1000","why":"L ∝ N²।"},{"expr":"4*pi*1e-7*N*N*A*1e-4*(l/100)*1000","why":"দৈর্ঘ্য হরে।"},{"expr":"4*pi*1e-7*N*N*A*1e-2/(l/100)*1000","why":"cm² → 10⁻⁴ m²।"}],"solution":["L = μ₀N²A/l = 4π×10⁻⁷ × {N}² × {A}×10⁻⁴/{=l/100|r2}।","≈ {=4*pi*1e-7*N*N*A*1e-4/(l/100)*1000|r2} mH।"],"unit":"mH"}],"concept":["লোহার কোর দিলে L বহুগুণ বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 500 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.57 mH"},{"key":"b","text":"0.03 mH"},{"key":"c","text":"0.79 mH"},{"key":"d","text":"78.54 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 500 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 500² × 5×10⁻⁴/0.2।
≈ 0.79 mH।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দৈর্ঘ্য হরে।
- **ঘ:** cm² → 10⁻⁴ m²।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1005.31 mH"},{"key":"b","text":"0.01 mH"},{"key":"c","text":"2.51 mH"},{"key":"d","text":"10.05 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$50 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 2000² × 10×10⁻⁴/0.5।
≈ 10.05 mH।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m²।
- **খ:** L ∝ N²।
- **গ:** দৈর্ঘ্য হরে।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 500 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.14 mH"},{"key":"b","text":"1.57 mH"},{"key":"c","text":"0.06 mH"},{"key":"d","text":"157.08 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 500 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 500² × 10×10⁻⁴/0.2।
≈ 1.57 mH।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** দৈর্ঘ্য হরে।
- **ঘ:** cm² → 10⁻⁴ m²।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 mH"},{"key":"b","text":"0.01 mH"},{"key":"c","text":"12.57 mH"},{"key":"d","text":"1256.64 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 2000² × 5×10⁻⁴/0.2।
≈ 12.57 mH।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য হরে।
- **খ:** L ∝ N²।
- **ঘ:** cm² → 10⁻⁴ m²।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 mH"},{"key":"b","text":"25.13 mH"},{"key":"c","text":"1.01 mH"},{"key":"d","text":"2513.27 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 2000² × 10×10⁻⁴/0.2।
≈ 25.13 mH।

অন্যগুলো কেন নয়:
- **ক:** L ∝ N²।
- **গ:** দৈর্ঘ্য হরে।
- **ঘ:** cm² → 10⁻⁴ m²।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.13 mH"},{"key":"b","text":"314.16 mH"},{"key":"c","text":"6.28 mH"},{"key":"d","text":"3.14 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 1000² × 5×10⁻⁴/0.2।
≈ 3.14 mH।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য হরে।
- **খ:** cm² → 10⁻⁴ m²।
- **গ:** A common slip value — recheck each step.

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.13 mH"},{"key":"b","text":"3.14 mH"},{"key":"c","text":"314.16 mH"},{"key":"d","text":"6.28 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 1000² × 5×10⁻⁴/0.2।
≈ 3.14 mH।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য হরে।
- **গ:** cm² → 10⁻⁴ m²।
- **ঘ:** A common slip value — recheck each step.

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.26 mH"},{"key":"b","text":"502.65 mH"},{"key":"c","text":"5.03 mH"},{"key":"d","text":"10.05 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$50 cm লম্বা, 5 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 2000² × 5×10⁻⁴/0.5।
≈ 5.03 mH।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য হরে।
- **খ:** cm² → 10⁻⁴ m²।
- **ঘ:** A common slip value — recheck each step.

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 mH"},{"key":"b","text":"2513.27 mH"},{"key":"c","text":"25.13 mH"},{"key":"d","text":"1.01 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 2000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 2000² × 10×10⁻⁴/0.2।
≈ 25.13 mH।

অন্যগুলো কেন নয়:
- **ক:** L ∝ N²।
- **খ:** cm² → 10⁻⁴ m²।
- **ঘ:** দৈর্ঘ্য হরে।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 mH"},{"key":"b","text":"628.32 mH"},{"key":"c","text":"6.28 mH"},{"key":"d","text":"0.25 mH"}]$j$::jsonb, 'engine:AP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$20 cm লম্বা, 10 cm² প্রস্থচ্ছেদের একটি বায়ু-কেন্দ্রিক সলিনয়েডে 1000 পাক আছে। স্বকীয় আবেশাঙ্ক কত mH? (μ₀ = 4π×10⁻⁷)$j$ and x.source_note = 'engine:AP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = μ₀N²A/l = 4π×10⁻⁷ × 1000² × 10×10⁻⁴/0.2।
≈ 6.28 mH।

অন্যগুলো কেন নয়:
- **ক:** L ∝ N²।
- **খ:** cm² → 10⁻⁴ m²।
- **ঘ:** দৈর্ঘ্য হরে।

> লোহার কোর দিলে L বহুগুণ বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.4.t001', pg_temp.tid('phy2', 5, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.4.t001","topic":4,"level":3,"vars":{"I0":{"set":[2,5,10]},"R":{"set":[10,20,50]}},"variants":[{"stems":["একটি পরিবর্তী প্রবাহের শীর্ষমান {I0} A। {R} Ω রোধে গড় ক্ষমতা কত W?"],"answer":"I0*I0*R/2","format":"r1","positive":true,"distractors":[{"expr":"I0*I0*R","why":"rms মান = I₀/√2 — ক্ষমতা অর্ধেক।"},{"expr":"I0*I0*R/sqrt(2)","why":"P = I_rms² R = I₀²R/2।"},{"expr":"2*I0*I0*R/pi","why":"এখানে rms মান লাগে, গড় মান নয়।"}],"solution":["I_rms = {I0}/√2।","P = I_rms²R = {I0}²×{R}/2 = {=I0*I0*R/2|r1} W।"],"unit":"W"}],"concept":["তাপ উৎপাদনে rms মান দেখা হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 50 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"625 W"},{"key":"b","text":"1250 W"},{"key":"c","text":"795.8 W"},{"key":"d","text":"883.9 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 50 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I_rms = 5/√2।
P = I_rms²R = 5²×50/2 = 625 W।

অন্যগুলো কেন নয়:
- **খ:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **গ:** এখানে rms মান লাগে, গড় মান নয়।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"80 W"},{"key":"b","text":"50.9 W"},{"key":"c","text":"40 W"},{"key":"d","text":"56.6 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 2/√2।
P = I_rms²R = 2²×20/2 = 40 W।

অন্যগুলো কেন নয়:
- **ক:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **খ:** এখানে rms মান লাগে, গড় মান নয়।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"125 W"},{"key":"b","text":"159.2 W"},{"key":"c","text":"250 W"},{"key":"d","text":"176.8 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I_rms = 5/√2।
P = I_rms²R = 5²×10/2 = 125 W।

অন্যগুলো কেন নয়:
- **খ:** এখানে rms মান লাগে, গড় মান নয়।
- **গ:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1000 W"},{"key":"b","text":"500 W"},{"key":"c","text":"707.1 W"},{"key":"d","text":"636.6 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I_rms = 10/√2।
P = I_rms²R = 10²×10/2 = 500 W।

অন্যগুলো কেন নয়:
- **ক:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **গ:** P = I_rms² R = I₀²R/2।
- **ঘ:** এখানে rms মান লাগে, গড় মান নয়।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 50 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"795.8 W"},{"key":"b","text":"883.9 W"},{"key":"c","text":"625 W"},{"key":"d","text":"1250 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 5 A। 50 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 5/√2।
P = I_rms²R = 5²×50/2 = 625 W।

অন্যগুলো কেন নয়:
- **ক:** এখানে rms মান লাগে, গড় মান নয়।
- **খ:** P = I_rms² R = I₀²R/2।
- **ঘ:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"500 W"},{"key":"b","text":"636.6 W"},{"key":"c","text":"1000 W"},{"key":"d","text":"707.1 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I_rms = 10/√2।
P = I_rms²R = 10²×10/2 = 500 W।

অন্যগুলো কেন নয়:
- **খ:** এখানে rms মান লাগে, গড় মান নয়।
- **গ:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"80 W"},{"key":"b","text":"56.6 W"},{"key":"c","text":"40 W"},{"key":"d","text":"50.9 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 2/√2।
P = I_rms²R = 2²×20/2 = 40 W।

অন্যগুলো কেন নয়:
- **ক:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **খ:** P = I_rms² R = I₀²R/2।
- **ঘ:** এখানে rms মান লাগে, গড় মান নয়।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"636.6 W"},{"key":"b","text":"707.1 W"},{"key":"c","text":"500 W"},{"key":"d","text":"1000 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 10/√2।
P = I_rms²R = 10²×10/2 = 500 W।

অন্যগুলো কেন নয়:
- **ক:** এখানে rms মান লাগে, গড় মান নয়।
- **খ:** P = I_rms² R = I₀²R/2।
- **ঘ:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 W"},{"key":"b","text":"25.5 W"},{"key":"c","text":"20 W"},{"key":"d","text":"28.3 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 2 A। 10 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 2/√2।
P = I_rms²R = 2²×10/2 = 20 W।

অন্যগুলো কেন নয়:
- **ক:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **খ:** এখানে rms মান লাগে, গড় মান নয়।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2000 W"},{"key":"b","text":"1273.2 W"},{"key":"c","text":"1000 W"},{"key":"d","text":"1414.2 W"}]$j$::jsonb, 'engine:AP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী প্রবাহের শীর্ষমান 10 A। 20 Ω রোধে গড় ক্ষমতা কত W?$j$ and x.source_note = 'engine:AP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_rms = 10/√2।
P = I_rms²R = 10²×20/2 = 1000 W।

অন্যগুলো কেন নয়:
- **ক:** rms মান = I₀/√2 — ক্ষমতা অর্ধেক।
- **খ:** এখানে rms মান লাগে, গড় মান নয়।
- **ঘ:** P = I_rms² R = I₀²R/2।

> তাপ উৎপাদনে rms মান দেখা হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.5.t001', pg_temp.tid('phy2', 5, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.5.t001","topic":5,"level":3,"vars":{"Ps":{"set":[100,200,500]},"Vp":{"set":[220]},"e":{"set":[80,90,95]}},"variants":[{"stems":["একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ {Vp} V, গৌণ থেকে {Ps} W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা {e}% হলে প্রাথমিক প্রবাহ কত A?"],"answer":"Ps/(e/100)/Vp","format":"r2","positive":true,"distractors":[{"expr":"Ps/Vp","why":"দক্ষতা বিবেচনা করো।"},{"expr":"Ps*(e/100)/Vp","why":"ইনপুট ক্ষমতা বেশি — ভাগ করো।"},{"expr":"Vp/Ps","why":"I = P/V।"}],"solution":["ইনপুট ক্ষমতা = {Ps}/{=e/100|r2} ≈ {=Ps/(e/100)|r1} W।","Iₚ = ইনপুট/Vₚ ≈ {=Ps/(e/100)/Vp|r2} A।"],"unit":"A"}],"concept":["বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 200 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 95% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.86 A"},{"key":"b","text":"0.96 A"},{"key":"c","text":"1.1 A"},{"key":"d","text":"0.91 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 200 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 95% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ইনপুট ক্ষমতা = 200/0.95 ≈ 210.5 W।
Iₚ = ইনপুট/Vₚ ≈ 0.96 A।

অন্যগুলো কেন নয়:
- **ক:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **গ:** I = P/V।
- **ঘ:** দক্ষতা বিবেচনা করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 200 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.14 A"},{"key":"b","text":"0.91 A"},{"key":"c","text":"1.1 A"},{"key":"d","text":"0.73 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 200 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ইনপুট ক্ষমতা = 200/0.8 ≈ 250 W।
Iₚ = ইনপুট/Vₚ ≈ 1.14 A।

অন্যগুলো কেন নয়:
- **খ:** দক্ষতা বিবেচনা করো।
- **গ:** I = P/V।
- **ঘ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.36 A"},{"key":"b","text":"0.57 A"},{"key":"c","text":"0.45 A"},{"key":"d","text":"2.2 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ইনপুট ক্ষমতা = 100/0.8 ≈ 125 W।
Iₚ = ইনপুট/Vₚ ≈ 0.57 A।

অন্যগুলো কেন নয়:
- **ক:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **গ:** দক্ষতা বিবেচনা করো।
- **ঘ:** I = P/V।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.44 A"},{"key":"b","text":"2.27 A"},{"key":"c","text":"1.82 A"},{"key":"d","text":"2.84 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ইনপুট ক্ষমতা = 500/0.8 ≈ 625 W।
Iₚ = ইনপুট/Vₚ ≈ 2.84 A।

অন্যগুলো কেন নয়:
- **ক:** I = P/V।
- **খ:** দক্ষতা বিবেচনা করো।
- **গ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.84 A"},{"key":"b","text":"0.44 A"},{"key":"c","text":"1.82 A"},{"key":"d","text":"2.27 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ইনপুট ক্ষমতা = 500/0.8 ≈ 625 W।
Iₚ = ইনপুট/Vₚ ≈ 2.84 A।

অন্যগুলো কেন নয়:
- **খ:** I = P/V।
- **গ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **ঘ:** দক্ষতা বিবেচনা করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 90% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.45 A"},{"key":"b","text":"0.51 A"},{"key":"c","text":"0.41 A"},{"key":"d","text":"2.2 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 90% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ইনপুট ক্ষমতা = 100/0.9 ≈ 111.1 W।
Iₚ = ইনপুট/Vₚ ≈ 0.51 A।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা বিবেচনা করো।
- **গ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **ঘ:** I = P/V।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.82 A"},{"key":"b","text":"0.44 A"},{"key":"c","text":"2.27 A"},{"key":"d","text":"2.84 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ইনপুট ক্ষমতা = 500/0.8 ≈ 625 W।
Iₚ = ইনপুট/Vₚ ≈ 2.84 A।

অন্যগুলো কেন নয়:
- **ক:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **খ:** I = P/V।
- **গ:** দক্ষতা বিবেচনা করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 95% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.2 A"},{"key":"b","text":"0.48 A"},{"key":"c","text":"0.43 A"},{"key":"d","text":"0.45 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 100 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 95% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ইনপুট ক্ষমতা = 100/0.95 ≈ 105.3 W।
Iₚ = ইনপুট/Vₚ ≈ 0.48 A।

অন্যগুলো কেন নয়:
- **ক:** I = P/V।
- **গ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **ঘ:** দক্ষতা বিবেচনা করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.27 A"},{"key":"b","text":"1.82 A"},{"key":"c","text":"0.44 A"},{"key":"d","text":"2.84 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ইনপুট ক্ষমতা = 500/0.8 ≈ 625 W।
Iₚ = ইনপুট/Vₚ ≈ 2.84 A।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা বিবেচনা করো।
- **খ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **গ:** I = P/V।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.44 A"},{"key":"b","text":"1.82 A"},{"key":"c","text":"2.84 A"},{"key":"d","text":"2.27 A"}]$j$::jsonb, 'engine:AP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের প্রাথমিক ভোল্টেজ 220 V, গৌণ থেকে 500 W ক্ষমতা নেওয়া হচ্ছে। দক্ষতা 80% হলে প্রাথমিক প্রবাহ কত A?$j$ and x.source_note = 'engine:AP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ইনপুট ক্ষমতা = 500/0.8 ≈ 625 W।
Iₚ = ইনপুট/Vₚ ≈ 2.84 A।

অন্যগুলো কেন নয়:
- **ক:** I = P/V।
- **খ:** ইনপুট ক্ষমতা বেশি — ভাগ করো।
- **ঘ:** দক্ষতা বিবেচনা করো।

> বাস্তব ট্রান্সফরমারে ঘূর্ণি প্রবাহ ও তামার রোধে ক্ষয় হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.5.3.t001', pg_temp.tid('phy2', 5, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.5.3.t001","topic":3,"level":3,"vars":{"N":{"set":[50,100,200]},"A":{"set":[100,200,400]},"B":{"set":[0.1,0.2,0.5]},"f":{"set":[50]}},"variants":[{"stems":["{N} পাক ও {A} cm² ক্ষেত্রফলের একটি কুণ্ডলী {B} T ক্ষেত্রে সেকেন্ডে {f} বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?"],"answer":"N*B*A*1e-4*2*pi*f","format":"r1","positive":true,"distractors":[{"expr":"N*B*A*1e-4*f","why":"ω = 2πf।"},{"expr":"N*B*A*1e-4*2*pi*f/sqrt(2)","why":"এটা rms মান।"},{"expr":"B*A*1e-4*2*pi*f","why":"পাক সংখ্যা গুণ করো।"}],"solution":["e₀ = NBAω = {N}×{B}×{A}×10⁻⁴×2π×{f}।","≈ {=N*B*A*1e-4*2*pi*f|r1} V।"],"unit":"V"}],"concept":["e = e₀ sin ωt — জেনারেটরের আউটপুট।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.1 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"62.8 V"},{"key":"c","text":"44.4 V"},{"key":"d","text":"1.3 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.1 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e₀ = NBAω = 50×0.1×400×10⁻⁴×2π×50।
≈ 62.8 V।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **গ:** এটা rms মান।
- **ঘ:** পাক সংখ্যা গুণ করো।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"355.4 V"},{"key":"b","text":"502.7 V"},{"key":"c","text":"2.5 V"},{"key":"d","text":"80 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$200 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e₀ = NBAω = 200×0.2×400×10⁻⁴×2π×50।
≈ 502.7 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** ω = 2πf।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"157.1 V"},{"key":"b","text":"111.1 V"},{"key":"c","text":"1.6 V"},{"key":"d","text":"25 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e₀ = NBAω = 100×0.5×100×10⁻⁴×2π×50।
≈ 157.1 V।

অন্যগুলো কেন নয়:
- **খ:** এটা rms মান।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** ω = 2πf।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"62.8 V"},{"key":"c","text":"44.4 V"},{"key":"d","text":"0.6 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e₀ = NBAω = 100×0.2×100×10⁻⁴×2π×50।
≈ 62.8 V।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **গ:** এটা rms মান।
- **ঘ:** পাক সংখ্যা গুণ করো।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"314.2 V"},{"key":"b","text":"222.1 V"},{"key":"c","text":"50 V"},{"key":"d","text":"1.6 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$200 পাক ও 100 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e₀ = NBAω = 200×0.5×100×10⁻⁴×2π×50।
≈ 314.2 V।

অন্যগুলো কেন নয়:
- **খ:** এটা rms মান।
- **গ:** ω = 2πf।
- **ঘ:** পাক সংখ্যা গুণ করো।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাক ও 200 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.3 V"},{"key":"b","text":"177.7 V"},{"key":"c","text":"40 V"},{"key":"d","text":"251.3 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$200 পাক ও 200 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e₀ = NBAω = 200×0.2×200×10⁻⁴×2π×50।
≈ 251.3 V।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** এটা rms মান।
- **গ:** ω = 2πf।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"314.2 V"},{"key":"b","text":"222.1 V"},{"key":"c","text":"50 V"},{"key":"d","text":"6.3 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e₀ = NBAω = 50×0.5×400×10⁻⁴×2π×50।
≈ 314.2 V।

অন্যগুলো কেন নয়:
- **খ:** এটা rms মান।
- **গ:** ω = 2πf।
- **ঘ:** পাক সংখ্যা গুণ করো।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.1 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.3 V"},{"key":"b","text":"20 V"},{"key":"c","text":"88.9 V"},{"key":"d","text":"125.7 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.1 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$e₀ = NBAω = 100×0.1×400×10⁻⁴×2π×50।
≈ 125.7 V।

অন্যগুলো কেন নয়:
- **ক:** পাক সংখ্যা গুণ করো।
- **খ:** ω = 2πf।
- **গ:** এটা rms মান।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাক ও 200 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"44.4 V"},{"key":"b","text":"62.8 V"},{"key":"c","text":"1.3 V"},{"key":"d","text":"10 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাক ও 200 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$e₀ = NBAω = 50×0.2×200×10⁻⁴×2π×50।
≈ 62.8 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms মান।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** ω = 2πf।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"251.3 V"},{"key":"b","text":"40 V"},{"key":"c","text":"2.5 V"},{"key":"d","text":"177.7 V"}]$j$::jsonb, 'engine:AP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাক ও 400 cm² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে সেকেন্ডে 50 বার ঘুরছে। সর্বোচ্চ আবিষ্ট EMF কত V?$j$ and x.source_note = 'engine:AP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$e₀ = NBAω = 100×0.2×400×10⁻⁴×2π×50।
≈ 251.3 V।

অন্যগুলো কেন নয়:
- **খ:** ω = 2πf।
- **গ:** পাক সংখ্যা গুণ করো।
- **ঘ:** এটা rms মান।

> e = e₀ sin ωt — জেনারেটরের আউটপুট।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.1.t001', pg_temp.tid('phy2', 6, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.1.t001","topic":1,"level":3,"vars":{"f":{"set":[10,15,20]},"u":{"set":[25,30,40,60]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে {u} cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?"],"answer":"f/(u - f)","format":"r2","positive":true,"distractors":[{"expr":"(u - f)/f","why":"m = v/u, v = uf/(u − f)।"},{"expr":"u/f","why":"আগে v বের করো।"},{"expr":"f/(u + f)","why":"1/v = 1/f − 1/u।"}],"solution":["1/v = 1/{f} − 1/{u} → v = {=u*f/(u - f)|r2} cm।","m = v/u = {=f/(u - f)|r2}।"]}],"concept":["বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।"],"constraints":["u > f","u != 2*f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"0.33"},{"key":"c","text":"4"},{"key":"d","text":"0.2"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/15 − 1/60 → v = 20 cm।
m = v/u = 0.33।

অন্যগুলো কেন নয়:
- **ক:** m = v/u, v = uf/(u − f)।
- **গ:** আগে v বের করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.5"},{"key":"b","text":"2.5"},{"key":"c","text":"0.29"},{"key":"d","text":"0.67"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/10 − 1/25 → v = 16.67 cm।
m = v/u = 0.67।

অন্যগুলো কেন নয়:
- **ক:** m = v/u, v = uf/(u − f)।
- **খ:** আগে v বের করো।
- **গ:** 1/v = 1/f − 1/u।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.67"},{"key":"b","text":"0.67"},{"key":"c","text":"0.38"},{"key":"d","text":"1.5"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/15 − 1/25 → v = 37.5 cm।
m = v/u = 1.5।

অন্যগুলো কেন নয়:
- **ক:** আগে v বের করো।
- **খ:** m = v/u, v = uf/(u − f)।
- **গ:** 1/v = 1/f − 1/u।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.4"},{"key":"b","text":"1.5"},{"key":"c","text":"2"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/30 → v = 60 cm।
m = v/u = 2।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** আগে v বের করো।
- **ঘ:** m = v/u, v = uf/(u − f)।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"0.14"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/60 → v = 12 cm।
m = v/u = 0.2।

অন্যগুলো কেন নয়:
- **খ:** আগে v বের করো।
- **গ:** m = v/u, v = uf/(u − f)।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25"},{"key":"b","text":"3"},{"key":"c","text":"0.5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 60 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/60 → v = 30 cm।
m = v/u = 0.5।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** আগে v বের করো।
- **ঘ:** m = v/u, v = uf/(u − f)।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"0.25"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30 → v = 15 cm।
m = v/u = 0.5।

অন্যগুলো কেন নয়:
- **খ:** 1/v = 1/f − 1/u।
- **গ:** আগে v বের করো।
- **ঘ:** m = v/u, v = uf/(u − f)।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"0.25"},{"key":"c","text":"1.25"},{"key":"d","text":"0.44"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/20 − 1/25 → v = 100 cm।
m = v/u = 4।

অন্যগুলো কেন নয়:
- **খ:** m = v/u, v = uf/(u − f)।
- **গ:** আগে v বের করো।
- **ঘ:** 1/v = 1/f − 1/u।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.5"},{"key":"b","text":"0.4"},{"key":"c","text":"2"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 30 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/30 → v = 60 cm।
m = v/u = 2।

অন্যগুলো কেন নয়:
- **ক:** আগে v বের করো।
- **খ:** 1/v = 1/f − 1/u।
- **ঘ:** m = v/u, v = uf/(u − f)।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5"},{"key":"b","text":"0.29"},{"key":"c","text":"1.5"},{"key":"d","text":"0.67"}]$j$::jsonb, 'engine:AP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 25 cm দূরে বস্তু রাখা হলো। প্রতিবিম্বের বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/10 − 1/25 → v = 16.67 cm।
m = v/u = 0.67।

অন্যগুলো কেন নয়:
- **ক:** আগে v বের করো।
- **খ:** 1/v = 1/f − 1/u।
- **গ:** m = v/u, v = uf/(u − f)।

> বস্তু 2f এর বাইরে থাকলে প্রতিবিম্ব ছোট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.5.t001', pg_temp.tid('phy2', 6, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.5.t001","topic":5,"level":3,"vars":{"f1":{"set":[10,20,25]},"f2":{"set":[-40,-50,40]}},"variants":[{"stems":["{f1} cm ও {f2} cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?"],"answer":"100/f1 + 100/f2","format":"r2","positive":false,"distractors":[{"expr":"100/(f1 + f2)","why":"ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।"},{"expr":"1/f1 + 1/f2","why":"cm → m।"},{"expr":"100/f1 - 100/f2","why":"চিহ্নসহ যোগ।"}],"solution":["P = P₁ + P₂ = 100/{f1} + 100/({f2})।","= {=100/f1 + 100/f2|r2} D।"],"unit":"D"}],"concept":["ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।"],"constraints":["f1 + f2 != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.08 D"},{"key":"b","text":"−3.33 D"},{"key":"c","text":"7.5 D"},{"key":"d","text":"12.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = P₁ + P₂ = 100/10 + 100/(−40)।
= 7.5 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **ঘ:** চিহ্নসহ যোগ।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 D"},{"key":"b","text":"7 D"},{"key":"c","text":"0.03 D"},{"key":"d","text":"−3.33 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = P₁ + P₂ = 100/20 + 100/(−50)।
= 3 D।

অন্যগুলো কেন নয়:
- **খ:** চিহ্নসহ যোগ।
- **গ:** cm → m।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 D"},{"key":"b","text":"2 D"},{"key":"c","text":"0.02 D"},{"key":"d","text":"−4 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = P₁ + P₂ = 100/25 + 100/(−50)।
= 2 D।

অন্যগুলো কেন নয়:
- **ক:** চিহ্নসহ যোগ।
- **গ:** cm → m।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5 D"},{"key":"b","text":"0.03 D"},{"key":"c","text":"−5 D"},{"key":"d","text":"7.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = P₁ + P₂ = 100/20 + 100/(−40)।
= 2.5 D।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **ঘ:** চিহ্নসহ যোগ।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.08 D"},{"key":"b","text":"12.5 D"},{"key":"c","text":"7.5 D"},{"key":"d","text":"−3.33 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = P₁ + P₂ = 100/10 + 100/(−40)।
= 7.5 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** চিহ্নসহ যোগ।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 D"},{"key":"b","text":"−2.5 D"},{"key":"c","text":"12 D"},{"key":"d","text":"0.08 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও −50 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = P₁ + P₂ = 100/10 + 100/(−50)।
= 8 D।

অন্যগুলো কেন নয়:
- **খ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **গ:** চিহ্নসহ যোগ।
- **ঘ:** cm → m।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.02 D"},{"key":"b","text":"−6.67 D"},{"key":"c","text":"1.5 D"},{"key":"d","text":"6.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = P₁ + P₂ = 100/25 + 100/(−40)।
= 1.5 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **ঘ:** চিহ্নসহ যোগ।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও 40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.67 D"},{"key":"b","text":"2.5 D"},{"key":"c","text":"0.08 D"},{"key":"d","text":"7.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও 40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = P₁ + P₂ = 100/20 + 100/(40)।
= 7.5 D।

অন্যগুলো কেন নয়:
- **ক:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **খ:** চিহ্নসহ যোগ।
- **গ:** cm → m।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.02 D"},{"key":"b","text":"6.5 D"},{"key":"c","text":"−6.67 D"},{"key":"d","text":"1.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = P₁ + P₂ = 100/25 + 100/(−40)।
= 1.5 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** চিহ্নসহ যোগ।
- **গ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.5 D"},{"key":"b","text":"0.02 D"},{"key":"c","text":"−6.67 D"},{"key":"d","text":"1.5 D"}]$j$::jsonb, 'engine:AP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও −40 cm ফোকাস দূরত্বের দুটি পাতলা লেন্স গায়ে গায়ে লাগানো। সমন্বয়ের ক্ষমতা কত D?$j$ and x.source_note = 'engine:AP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = P₁ + P₂ = 100/25 + 100/(−40)।
= 1.5 D।

অন্যগুলো কেন নয়:
- **ক:** চিহ্নসহ যোগ।
- **খ:** cm → m।
- **গ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> ক্ষমতা ডায়প্টারে — ফোকাস দূরত্ব মিটারে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.3.t001', pg_temp.tid('phy2', 6, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.3.t001","topic":3,"level":3,"vars":{"n":{"set":[1.33,1.5,1.6,2.42]}},"variants":[{"stems":["একটি মাধ্যমের প্রতিসরাঙ্ক {n}। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?"],"answer":"asin(1/n)","format":"r1","positive":true,"distractors":[{"expr":"acos(1/n)","why":"sinC = 1/n।"},{"expr":"atan(1/n)","why":"sinC = 1/n।"},{"expr":"asin(1/n)/2","why":"অর্ধেক নয়।"}],"solution":["sinC = 1/{n} ≈ {=1/n|r2}।","C ≈ {=asin(1/n)|r1}°।"],"unit":"°"}],"concept":["প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.5 °"},{"key":"b","text":"12.2 °"},{"key":"c","text":"24.4 °"},{"key":"d","text":"65.6 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinC = 1/2.42 ≈ 0.41।
C ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** sinC = 1/n।
- **খ:** অর্ধেক নয়।
- **ঘ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36.9 °"},{"key":"b","text":"48.8 °"},{"key":"c","text":"24.4 °"},{"key":"d","text":"41.2 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinC = 1/1.33 ≈ 0.75।
C ≈ 48.8°।

অন্যগুলো কেন নয়:
- **ক:** sinC = 1/n।
- **গ:** অর্ধেক নয়।
- **ঘ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36.9 °"},{"key":"b","text":"41.2 °"},{"key":"c","text":"24.4 °"},{"key":"d","text":"48.8 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.33। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinC = 1/1.33 ≈ 0.75।
C ≈ 48.8°।

অন্যগুলো কেন নয়:
- **ক:** sinC = 1/n।
- **খ:** sinC = 1/n।
- **গ:** অর্ধেক নয়।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 °"},{"key":"b","text":"19.3 °"},{"key":"c","text":"51.3 °"},{"key":"d","text":"38.7 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinC = 1/1.6 ≈ 0.63।
C ≈ 38.7°।

অন্যগুলো কেন নয়:
- **ক:** sinC = 1/n।
- **খ:** অর্ধেক নয়।
- **গ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.9 °"},{"key":"b","text":"48.2 °"},{"key":"c","text":"41.8 °"},{"key":"d","text":"33.7 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.5। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinC = 1/1.5 ≈ 0.67।
C ≈ 41.8°।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** sinC = 1/n।
- **ঘ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.5 °"},{"key":"b","text":"65.6 °"},{"key":"c","text":"24.4 °"},{"key":"d","text":"12.2 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinC = 1/2.42 ≈ 0.41।
C ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** sinC = 1/n।
- **খ:** sinC = 1/n।
- **ঘ:** অর্ধেক নয়।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19.3 °"},{"key":"b","text":"38.7 °"},{"key":"c","text":"32 °"},{"key":"d","text":"51.3 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinC = 1/1.6 ≈ 0.63।
C ≈ 38.7°।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **গ:** sinC = 1/n।
- **ঘ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.2 °"},{"key":"b","text":"65.6 °"},{"key":"c","text":"22.5 °"},{"key":"d","text":"24.4 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinC = 1/2.42 ≈ 0.41।
C ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** sinC = 1/n।
- **গ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38.7 °"},{"key":"b","text":"32 °"},{"key":"c","text":"51.3 °"},{"key":"d","text":"19.3 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 1.6। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sinC = 1/1.6 ≈ 0.63।
C ≈ 38.7°।

অন্যগুলো কেন নয়:
- **খ:** sinC = 1/n।
- **গ:** sinC = 1/n।
- **ঘ:** অর্ধেক নয়।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.2 °"},{"key":"b","text":"65.6 °"},{"key":"c","text":"24.4 °"},{"key":"d","text":"22.5 °"}]$j$::jsonb, 'engine:AP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যমের প্রতিসরাঙ্ক 2.42। মাধ্যম থেকে বাতাসে যেতে সংকট কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinC = 1/2.42 ≈ 0.41।
C ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** sinC = 1/n।
- **ঘ:** sinC = 1/n।

> প্রতিসরাঙ্ক যত বেশি, সংকট কোণ তত ছোট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.2.t001', pg_temp.tid('phy2', 6, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.2.t001","topic":2,"level":3,"vars":{"h1":{"set":[20,30,40]},"h2":{"set":[15,30,45]}},"variants":[{"stems":["একটি পাত্রে {h1} cm পুরু পানির (n = 4/3) উপর {h2} cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?"],"answer":"h1*3/4 + h2/1.5","format":"r1","positive":true,"distractors":[{"expr":"(h1 + h2)*3/4","why":"প্রতিটি স্তর নিজের n দিয়ে ভাগ।"},{"expr":"h1 + h2","why":"আপাত গভীরতা কম।"},{"expr":"h1*4/3 + h2*1.5","why":"ভাগ করতে হবে, গুণ নয়।"}],"solution":["আপাত গভীরতা = h₁/n₁ + h₂/n₂ = {h1}/(4/3) + {h2}/1.5।","= {=h1*3/4 + h2/1.5|r1} cm।"],"unit":"cm"}],"concept":["প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"42.5 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"85 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 30/(4/3) + 30/1.5।
= 42.5 cm।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **গ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **ঘ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"45 cm"},{"key":"c","text":"85 cm"},{"key":"d","text":"42.5 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 30/(4/3) + 30/1.5।
= 42.5 cm।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **গ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"52.5 cm"},{"key":"c","text":"70 cm"},{"key":"d","text":"98.3 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 40/(4/3) + 30/1.5।
= 50 cm।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **গ:** আপাত গভীরতা কম।
- **ঘ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"37.5 cm"},{"key":"c","text":"35 cm"},{"key":"d","text":"71.7 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 20/(4/3) + 30/1.5।
= 35 cm।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **ঘ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"98.3 cm"},{"key":"b","text":"70 cm"},{"key":"c","text":"52.5 cm"},{"key":"d","text":"50 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 40/(4/3) + 30/1.5।
= 50 cm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে, গুণ নয়।
- **খ:** আপাত গভীরতা কম।
- **গ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 45 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48.8 cm"},{"key":"b","text":"65 cm"},{"key":"c","text":"94.2 cm"},{"key":"d","text":"45 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 45 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 20/(4/3) + 45/1.5।
= 45 cm।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **খ:** আপাত গভীরতা কম।
- **গ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"71.7 cm"},{"key":"c","text":"37.5 cm"},{"key":"d","text":"35 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 20/(4/3) + 30/1.5।
= 35 cm।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** ভাগ করতে হবে, গুণ নয়।
- **গ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"70 cm"},{"key":"c","text":"98.3 cm"},{"key":"d","text":"52.5 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 40 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 40/(4/3) + 30/1.5।
= 50 cm।

অন্যগুলো কেন নয়:
- **খ:** আপাত গভীরতা কম।
- **গ:** ভাগ করতে হবে, গুণ নয়।
- **ঘ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 45 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56.3 cm"},{"key":"b","text":"75 cm"},{"key":"c","text":"52.5 cm"},{"key":"d","text":"107.5 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 30 cm পুরু পানির (n = 4/3) উপর 45 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 30/(4/3) + 45/1.5।
= 52.5 cm।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **খ:** আপাত গভীরতা কম।
- **ঘ:** ভাগ করতে হবে, গুণ নয়।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"35 cm"},{"key":"b","text":"37.5 cm"},{"key":"c","text":"71.7 cm"},{"key":"d","text":"50 cm"}]$j$::jsonb, 'engine:AP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$একটি পাত্রে 20 cm পুরু পানির (n = 4/3) উপর 30 cm পুরু তেলের (n = 1.5) স্তর। উপর থেকে খাড়াভাবে তাকালে তলদেশ কত cm গভীরে মনে হবে?$j$ and x.source_note = 'engine:AP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপাত গভীরতা = h₁/n₁ + h₂/n₂ = 20/(4/3) + 30/1.5।
= 35 cm।

অন্যগুলো কেন নয়:
- **খ:** প্রতিটি স্তর নিজের n দিয়ে ভাগ।
- **গ:** ভাগ করতে হবে, গুণ নয়।
- **ঘ:** আপাত গভীরতা কম।

> প্রতিটি স্তরের আপাত পুরুত্ব যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.4.t001', pg_temp.tid('phy2', 6, 4), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.4.t001","topic":4,"level":4,"vars":{"A":{"set":[60]},"n":{"set":[1.414,1.5,1.6]}},"variants":[{"stems":["{A}° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক {n}। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?"],"answer":"2*asin(n*sin(A/2)) - A","format":"r1","positive":true,"distractors":[{"expr":"(n - 1)*A","why":"এটা শুধু সরু প্রিজমে।"},{"expr":"asin(n*sin(A/2)) - A/2","why":"δm = 2 sin⁻¹(n sin A/2) − A।"},{"expr":"2*asin(n*sin(A/2))","why":"A বিয়োগ করো।"}],"solution":["sin[(A + δm)/2] = n sin(A/2) = {n} × sin{=A/2|int}° ≈ {=n*sin(A/2)|r2}।","δm = 2sin⁻¹({=n*sin(A/2)|r2}) − {A} ≈ {=2*asin(n*sin(A/2)) - A|r1}°।"],"unit":"°"}],"concept":["ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"97.2 °"},{"key":"b","text":"18.6 °"},{"key":"c","text":"37.2 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **ক:** A বিয়োগ করো।
- **খ:** δm = 2 sin⁻¹(n sin A/2) − A।
- **ঘ:** এটা শুধু সরু প্রিজমে।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"36 °"},{"key":"b","text":"106 °"},{"key":"c","text":"23 °"},{"key":"d","text":"46 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.6 × sin30° ≈ 0.8।
δm = 2sin⁻¹(0.8) − 60 ≈ 46°।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু সরু প্রিজমে।
- **খ:** A বিয়োগ করো।
- **গ:** δm = 2 sin⁻¹(n sin A/2) − A।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"18.6 °"},{"key":"b","text":"30 °"},{"key":"c","text":"97.2 °"},{"key":"d","text":"37.2 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **ক:** δm = 2 sin⁻¹(n sin A/2) − A।
- **খ:** এটা শুধু সরু প্রিজমে।
- **গ:** A বিয়োগ করো।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"37.2 °"},{"key":"b","text":"30 °"},{"key":"c","text":"18.6 °"},{"key":"d","text":"97.2 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **খ:** এটা শুধু সরু প্রিজমে।
- **গ:** δm = 2 sin⁻¹(n sin A/2) − A।
- **ঘ:** A বিয়োগ করো।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"97.2 °"},{"key":"b","text":"37.2 °"},{"key":"c","text":"30 °"},{"key":"d","text":"18.6 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **ক:** A বিয়োগ করো।
- **গ:** এটা শুধু সরু প্রিজমে।
- **ঘ:** δm = 2 sin⁻¹(n sin A/2) − A।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"23 °"},{"key":"b","text":"106 °"},{"key":"c","text":"36 °"},{"key":"d","text":"46 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.6 × sin30° ≈ 0.8।
δm = 2sin⁻¹(0.8) − 60 ≈ 46°।

অন্যগুলো কেন নয়:
- **ক:** δm = 2 sin⁻¹(n sin A/2) − A।
- **খ:** A বিয়োগ করো।
- **গ:** এটা শুধু সরু প্রিজমে।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"18.6 °"},{"key":"b","text":"30 °"},{"key":"c","text":"37.2 °"},{"key":"d","text":"97.2 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **ক:** δm = 2 sin⁻¹(n sin A/2) − A।
- **খ:** এটা শুধু সরু প্রিজমে।
- **ঘ:** A বিয়োগ করো।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"37.2 °"},{"key":"b","text":"97.2 °"},{"key":"c","text":"30 °"},{"key":"d","text":"18.6 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.5। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.5 × sin30° ≈ 0.75।
δm = 2sin⁻¹(0.75) − 60 ≈ 37.2°।

অন্যগুলো কেন নয়:
- **খ:** A বিয়োগ করো।
- **গ:** এটা শুধু সরু প্রিজমে।
- **ঘ:** δm = 2 sin⁻¹(n sin A/2) − A।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"106 °"},{"key":"b","text":"36 °"},{"key":"c","text":"46 °"},{"key":"d","text":"23 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.6 × sin30° ≈ 0.8।
δm = 2sin⁻¹(0.8) − 60 ≈ 46°।

অন্যগুলো কেন নয়:
- **ক:** A বিয়োগ করো।
- **খ:** এটা শুধু সরু প্রিজমে।
- **ঘ:** δm = 2 sin⁻¹(n sin A/2) − A।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"106 °"},{"key":"b","text":"36 °"},{"key":"c","text":"23 °"},{"key":"d","text":"46 °"}]$j$::jsonb, 'engine:AP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° প্রিজম কোণের একটি প্রিজমের প্রতিসরাঙ্ক 1.6। ন্যূনতম বিচ্যুতি কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin[(A + δm)/2] = n sin(A/2) = 1.6 × sin30° ≈ 0.8।
δm = 2sin⁻¹(0.8) − 60 ≈ 46°।

অন্যগুলো কেন নয়:
- **ক:** A বিয়োগ করো।
- **খ:** এটা শুধু সরু প্রিজমে।
- **গ:** δm = 2 sin⁻¹(n sin A/2) − A।

> ন্যূনতম বিচ্যুতিতে প্রিজমের ভিতরে রশ্মি ভূমির সমান্তরাল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.5.t002', pg_temp.tid('phy2', 6, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.5.t002","topic":5,"level":3,"vars":{"R":{"set":[10,20,30]},"n":{"set":[1.5,1.6]}},"variants":[{"stems":["দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ {R} cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক {n}। ফোকাস দূরত্ব কত cm?"],"answer":"R/(2*(n - 1))","format":"r2","positive":true,"distractors":[{"expr":"R/(n - 1)","why":"দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।"},{"expr":"R*(n - 1)/2","why":"উল্টে গেছে।"},{"expr":"R/2","why":"এটা n = 2 হলে।"}],"solution":["1/f = (n − 1)(1/R₁ + 1/R₂) = ({n} − 1)(2/{R})।","f = {=R/(2*(n - 1))|r2} cm।"],"unit":"cm"}],"concept":["পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"8.33 cm"},{"key":"c","text":"16.67 cm"},{"key":"d","text":"3 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.6 − 1)(2/10)।
f = 8.33 cm।

অন্যগুলো কেন নয়:
- **ক:** এটা n = 2 হলে।
- **গ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **ঘ:** উল্টে গেছে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.33 cm"},{"key":"b","text":"16.67 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"3 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.6 − 1)(2/10)।
f = 8.33 cm।

অন্যগুলো কেন নয়:
- **খ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **গ:** এটা n = 2 হলে।
- **ঘ:** উল্টে গেছে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16.67 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"33.33 cm"},{"key":"d","text":"6 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.6 − 1)(2/20)।
f = 16.67 cm।

অন্যগুলো কেন নয়:
- **খ:** এটা n = 2 হলে।
- **গ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **ঘ:** উল্টে গেছে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"10 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/20)।
f = 20 cm।

অন্যগুলো কেন নয়:
- **খ:** এটা n = 2 হলে।
- **গ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **ঘ:** উল্টে গেছে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"2.5 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 10 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/10)।
f = 10 cm।

অন্যগুলো কেন নয়:
- **খ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **গ:** উল্টে গেছে।
- **ঘ:** এটা n = 2 হলে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/20)।
f = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** উল্টে গেছে।
- **খ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **ঘ:** এটা n = 2 হলে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/20)।
f = 20 cm।

অন্যগুলো কেন নয়:
- **ক:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **গ:** এটা n = 2 হলে।
- **ঘ:** উল্টে গেছে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 30 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"7.5 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 30 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/30)।
f = 30 cm।

অন্যগুলো কেন নয়:
- **ক:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **খ:** উল্টে গেছে।
- **ঘ:** এটা n = 2 হলে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"40 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 20 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.5। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.5 − 1)(2/20)।
f = 20 cm।

অন্যগুলো কেন নয়:
- **খ:** উল্টে গেছে।
- **গ:** এটা n = 2 হলে।
- **ঘ:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 30 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 cm"},{"key":"b","text":"25 cm"},{"key":"c","text":"9 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:AP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$দুই পৃষ্ঠের বক্রতার ব্যাসার্ধ 30 cm করে এমন একটি উভোত্তল লেন্সের প্রতিসরাঙ্ক 1.6। ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:AP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/f = (n − 1)(1/R₁ + 1/R₂) = (1.6 − 1)(2/30)।
f = 25 cm।

অন্যগুলো কেন নয়:
- **ক:** দুই পৃষ্ঠ — (1/R + 1/R) = 2/R।
- **গ:** উল্টে গেছে।
- **ঘ:** এটা n = 2 হলে।

> পানিতে ডোবালে (n_rel কমে) ফোকাস দূরত্ব বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.6.6.t001', pg_temp.tid('phy2', 6, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.6.6.t001","topic":6,"level":3,"vars":{"fo":{"set":[60,100,150]},"fe":{"set":[2,5,10]}},"variants":[{"stems":["একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব {fo} cm ও {fe} cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?"],"answer":"fo/fe","format":"r1","positive":true,"distractors":[{"expr":"fe/fo","why":"M = fₒ/fₑ।"},{"expr":"fo + fe","why":"এটা নলের দৈর্ঘ্য।"},{"expr":"1 + 25/fe","why":"এটা সরল অণুবীক্ষণের।"}],"solution":["M = fₒ/fₑ = {fo}/{fe}।","= {=fo/fe|r1}।"]}],"concept":["স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60"},{"key":"b","text":"30"},{"key":"c","text":"155"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$M = fₒ/fₑ = 150/5।
= 30।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা নলের দৈর্ঘ্য।
- **ঘ:** এটা সরল অণুবীক্ষণের।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"105"},{"key":"b","text":"20"},{"key":"c","text":"6"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$M = fₒ/fₑ = 100/5।
= 20।

অন্যগুলো কেন নয়:
- **ক:** এটা নলের দৈর্ঘ্য।
- **গ:** এটা সরল অণুবীক্ষণের।
- **ঘ:** M = fₒ/fₑ।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"110"},{"key":"b","text":"3.5"},{"key":"c","text":"10"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = fₒ/fₑ = 100/10।
= 10।

অন্যগুলো কেন নয়:
- **ক:** এটা নলের দৈর্ঘ্য।
- **খ:** এটা সরল অণুবীক্ষণের।
- **ঘ:** M = fₒ/fₑ।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 2 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100"},{"key":"b","text":"13.5"},{"key":"c","text":"50"},{"key":"d","text":"102"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 2 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = fₒ/fₑ = 100/2।
= 50।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা সরল অণুবীক্ষণের।
- **ঘ:** এটা নলের দৈর্ঘ্য।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 60 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1"},{"key":"b","text":"65"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 60 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = fₒ/fₑ = 60/5।
= 12।

অন্যগুলো কেন নয়:
- **ক:** M = fₒ/fₑ।
- **খ:** এটা নলের দৈর্ঘ্য।
- **ঘ:** এটা সরল অণুবীক্ষণের।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 2 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"150"},{"key":"b","text":"152"},{"key":"c","text":"75"},{"key":"d","text":"13.5"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 2 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = fₒ/fₑ = 150/2।
= 75।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা নলের দৈর্ঘ্য।
- **ঘ:** এটা সরল অণুবীক্ষণের।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"110"},{"key":"b","text":"0.1"},{"key":"c","text":"3.5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = fₒ/fₑ = 100/10।
= 10।

অন্যগুলো কেন নয়:
- **ক:** এটা নলের দৈর্ঘ্য।
- **খ:** M = fₒ/fₑ।
- **গ:** এটা সরল অণুবীক্ষণের।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1"},{"key":"b","text":"6"},{"key":"c","text":"20"},{"key":"d","text":"105"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 100 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = fₒ/fₑ = 100/5।
= 20।

অন্যগুলো কেন নয়:
- **ক:** M = fₒ/fₑ।
- **খ:** এটা সরল অণুবীক্ষণের।
- **ঘ:** এটা নলের দৈর্ঘ্য।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"155"},{"key":"c","text":"60"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 5 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = fₒ/fₑ = 150/5।
= 30।

অন্যগুলো কেন নয়:
- **ক:** এটা সরল অণুবীক্ষণের।
- **খ:** এটা নলের দৈর্ঘ্য।
- **গ:** A common slip value — recheck each step.

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"160"},{"key":"b","text":"3.5"},{"key":"c","text":"0.1"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:AP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভো-দূরবীক্ষণের অভিলক্ষ্য ও অভিনেত্রের ফোকাস দূরত্ব 150 cm ও 10 cm। স্বাভাবিক ফোকাসিংয়ে বিবর্ধন কত?$j$ and x.source_note = 'engine:AP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = fₒ/fₑ = 150/10।
= 15।

অন্যগুলো কেন নয়:
- **ক:** এটা নলের দৈর্ঘ্য।
- **খ:** এটা সরল অণুবীক্ষণের।
- **গ:** M = fₒ/fₑ।

> স্বাভাবিক ফোকাসিংয়ে নলের দৈর্ঘ্য fₒ + fₑ।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.2.t001', pg_temp.tid('phy2', 7, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.2.t001","topic":2,"level":3,"vars":{"lam":{"set":[500,589,600,650]},"D":{"set":[1,1.5,2]},"d":{"set":[0.2,0.5,1]}},"variants":[{"stems":["ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য {lam} nm, চিড় থেকে পর্দার দূরত্ব {D} m, চিড়দ্বয়ের দূরত্ব {d} mm। ডোরা প্রস্থ কত mm?"],"answer":"lam*1e-9*D/(d*1e-3)*1000","format":"r2","positive":true,"distractors":[{"expr":"lam*1e-9*d*1e-3/D*1000","why":"β = λD/d।"},{"expr":"lam*1e-9*D/(d*1e-3)","why":"m → mm।"},{"expr":"lam*1e-9*D/(2*d*1e-3)*1000","why":"পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।"}],"solution":["β = λD/d = {lam}×10⁻⁹ × {D}/({d}×10⁻³)।","≈ {=lam*1e-9*D/(d*1e-3)*1000|r2} mm।"],"unit":"mm"}],"concept":["চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 650 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.49 mm"},{"key":"b","text":"0.99 mm"},{"key":"c","text":"0.98 mm"},{"key":"d","text":"1.95 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 650 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = λD/d = 650×10⁻⁹ × 1.5/(1×10⁻³)।
≈ 0.98 mm।

অন্যগুলো কেন নয়:
- **ক:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড় থেকে পর্দার দূরত্ব 2 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.4 mm"},{"key":"b","text":"1.2 mm"},{"key":"c","text":"0.6 mm"},{"key":"d","text":"1.21 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড় থেকে পর্দার দূরত্ব 2 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d = 600×10⁻⁹ × 2/(1×10⁻³)।
≈ 1.2 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 650 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.65 mm"},{"key":"b","text":"0.66 mm"},{"key":"c","text":"0.33 mm"},{"key":"d","text":"1.3 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 650 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 650×10⁻⁹ × 1/(1×10⁻³)।
≈ 0.65 mm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6 mm"},{"key":"b","text":"0.59 mm"},{"key":"c","text":"0.29 mm"},{"key":"d","text":"1.18 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 1/(1×10⁻³)।
≈ 0.59 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 0.2 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.25 mm"},{"key":"b","text":"9 mm"},{"key":"c","text":"4.51 mm"},{"key":"d","text":"4.5 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 600 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 0.2 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d = 600×10⁻⁹ × 1.5/(0.2×10⁻³)।
≈ 4.5 mm।

অন্যগুলো কেন নয়:
- **ক:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 0.5 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.51 mm"},{"key":"b","text":"3 mm"},{"key":"c","text":"0.75 mm"},{"key":"d","text":"1.5 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1.5 m, চিড়দ্বয়ের দূরত্ব 0.5 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 1.5/(0.5×10⁻³)।
≈ 1.5 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 mm"},{"key":"b","text":"0.25 mm"},{"key":"c","text":"0.51 mm"},{"key":"d","text":"1 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 1/(1×10⁻³)।
≈ 0.5 mm।

অন্যগুলো কেন নয়:
- **খ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.59 mm"},{"key":"b","text":"0.29 mm"},{"key":"c","text":"0.6 mm"},{"key":"d","text":"1.18 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 1 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 1/(1×10⁻³)।
≈ 0.59 mm।

অন্যগুলো কেন নয়:
- **খ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 2 m, চিড়দ্বয়ের দূরত্ব 0.5 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.71 mm"},{"key":"b","text":"2.37 mm"},{"key":"c","text":"2.36 mm"},{"key":"d","text":"1.18 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 589 nm, চিড় থেকে পর্দার দূরত্ব 2 m, চিড়দ্বয়ের দূরত্ব 0.5 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = λD/d = 589×10⁻⁹ × 2/(0.5×10⁻³)।
≈ 2.36 mm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 0.2 mm। ডোরা প্রস্থ কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.25 mm"},{"key":"b","text":"5 mm"},{"key":"c","text":"2.5 mm"},{"key":"d","text":"2.51 mm"}]$j$::jsonb, 'engine:AP2.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর দ্বিচিড় পরীক্ষায় তরঙ্গদৈর্ঘ্য 500 nm, চিড় থেকে পর্দার দূরত্ব 1 m, চিড়দ্বয়ের দূরত্ব 0.2 mm। ডোরা প্রস্থ কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = λD/d = 500×10⁻⁹ × 1/(0.2×10⁻³)।
≈ 2.5 mm।

অন্যগুলো কেন নয়:
- **ক:** পাশাপাশি দুটি উজ্জ্বল ডোরার দূরত্ব λD/d।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> চিড় কাছে আনলে বা পর্দা দূরে নিলে ডোরা চওড়া হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.2.t002', pg_temp.tid('phy2', 7, 2), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.2.t002","topic":2,"level":4,"vars":{"lam":{"set":[500,600]},"D":{"set":[1,2]},"d":{"set":[0.5,1]},"n":{"set":[2,3,5]}},"variants":[{"stems":["ইয়ং-এর পরীক্ষায় λ = {lam} nm, D = {D} m, d = {d} mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে {n} তম অন্ধকার ডোরার দূরত্ব কত mm?"],"answer":"(2*n - 1)*lam*1e-9*D/(2*d*1e-3)*1000","format":"r2","positive":true,"distractors":[{"expr":"n*lam*1e-9*D/(d*1e-3)*1000","why":"এটা n তম উজ্জ্বল ডোরা।"},{"expr":"(2*n + 1)*lam*1e-9*D/(2*d*1e-3)*1000","why":"অন্ধকার: (2n − 1)λD/2d।"},{"expr":"(n - 1)*lam*1e-9*D/(d*1e-3)*1000","why":"অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।"}],"solution":["xₙ = (2n − 1)λD/(2d) = {=2*n-1|int} × {lam}×10⁻⁹ × {D}/(2×{d}×10⁻³)।","≈ {=(2*n - 1)*lam*1e-9*D/(2*d*1e-3)*1000|r2} mm।"],"unit":"mm"}],"concept":["প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5 mm"},{"key":"b","text":"4 mm"},{"key":"c","text":"6 mm"},{"key":"d","text":"7 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 5 × 500×10⁻⁹ × 2/(2×0.5×10⁻³)।
≈ 5 mm।

অন্যগুলো কেন নয়:
- **খ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **গ:** এটা n তম উজ্জ্বল ডোরা।
- **ঘ:** অন্ধকার: (2n − 1)λD/2d।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5.4 mm"},{"key":"b","text":"4.8 mm"},{"key":"c","text":"6 mm"},{"key":"d","text":"6.6 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 9 × 600×10⁻⁹ × 2/(2×1×10⁻³)।
≈ 5.4 mm।

অন্যগুলো কেন নয়:
- **খ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **গ:** এটা n তম উজ্জ্বল ডোরা।
- **ঘ:** অন্ধকার: (2n − 1)λD/2d।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 1 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4.8 mm"},{"key":"b","text":"6.6 mm"},{"key":"c","text":"5.4 mm"},{"key":"d","text":"6 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 1 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 9 × 600×10⁻⁹ × 1/(2×0.5×10⁻³)।
≈ 5.4 mm।

অন্যগুলো কেন নয়:
- **ক:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **খ:** অন্ধকার: (2n − 1)λD/2d।
- **ঘ:** এটা n তম উজ্জ্বল ডোরা।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6 mm"},{"key":"b","text":"7.2 mm"},{"key":"c","text":"8.4 mm"},{"key":"d","text":"4.8 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 5 × 600×10⁻⁹ × 2/(2×0.5×10⁻³)।
≈ 6 mm।

অন্যগুলো কেন নয়:
- **খ:** এটা n তম উজ্জ্বল ডোরা।
- **গ:** অন্ধকার: (2n − 1)λD/2d।
- **ঘ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3.5 mm"},{"key":"b","text":"2 mm"},{"key":"c","text":"2.5 mm"},{"key":"d","text":"3 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 5 × 500×10⁻⁹ × 2/(2×1×10⁻³)।
≈ 2.5 mm।

অন্যগুলো কেন নয়:
- **ক:** অন্ধকার: (2n − 1)λD/2d।
- **খ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **ঘ:** এটা n তম উজ্জ্বল ডোরা।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 1 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 2 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.6 mm"},{"key":"b","text":"1.5 mm"},{"key":"c","text":"1.2 mm"},{"key":"d","text":"0.9 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 1 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 2 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 3 × 600×10⁻⁹ × 1/(2×1×10⁻³)।
≈ 0.9 mm।

অন্যগুলো কেন নয়:
- **ক:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **খ:** অন্ধকার: (2n − 1)λD/2d।
- **গ:** এটা n তম উজ্জ্বল ডোরা।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 1 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"2.5 mm"},{"key":"b","text":"2 mm"},{"key":"c","text":"3.5 mm"},{"key":"d","text":"3 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 1 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 5 × 500×10⁻⁹ × 1/(2×0.5×10⁻³)।
≈ 2.5 mm।

অন্যগুলো কেন নয়:
- **খ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **গ:** অন্ধকার: (2n − 1)λD/2d।
- **ঘ:** এটা n তম উজ্জ্বল ডোরা।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4 mm"},{"key":"b","text":"5 mm"},{"key":"c","text":"5.5 mm"},{"key":"d","text":"4.5 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 9 × 500×10⁻⁹ × 2/(2×1×10⁻³)।
≈ 4.5 mm।

অন্যগুলো কেন নয়:
- **ক:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **খ:** এটা n তম উজ্জ্বল ডোরা।
- **গ:** অন্ধকার: (2n − 1)λD/2d।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6 mm"},{"key":"b","text":"7 mm"},{"key":"c","text":"5 mm"},{"key":"d","text":"4 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 500 nm, D = 2 m, d = 0.5 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 3 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 5 × 500×10⁻⁹ × 2/(2×0.5×10⁻³)।
≈ 5 mm।

অন্যগুলো কেন নয়:
- **ক:** এটা n তম উজ্জ্বল ডোরা।
- **খ:** অন্ধকার: (2n − 1)λD/2d।
- **ঘ:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"4.8 mm"},{"key":"b","text":"6 mm"},{"key":"c","text":"5.4 mm"},{"key":"d","text":"6.6 mm"}]$j$::jsonb, 'engine:AP2.7.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 2) and not exists (select 1 from questions x where x.body = $j$ইয়ং-এর পরীক্ষায় λ = 600 nm, D = 2 m, d = 1 mm। কেন্দ্রীয় উজ্জ্বল ডোরা থেকে 5 তম অন্ধকার ডোরার দূরত্ব কত mm?$j$ and x.source_note = 'engine:AP2.7.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$xₙ = (2n − 1)λD/(2d) = 9 × 600×10⁻⁹ × 2/(2×1×10⁻³)।
≈ 5.4 mm।

অন্যগুলো কেন নয়:
- **ক:** অন্ধকার ডোরা দুই উজ্জ্বলের মাঝে।
- **খ:** এটা n তম উজ্জ্বল ডোরা।
- **ঘ:** অন্ধকার: (2n − 1)λD/2d।

> প্রথম অন্ধকার ডোরা কেন্দ্র থেকে β/2 দূরে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.3.t001', pg_temp.tid('phy2', 7, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.3.t001","topic":3,"level":3,"vars":{"N":{"set":[4000,5000,6000]},"lam":{"set":[450,500,600,650]}},"variants":[{"stems":["প্রতি সেন্টিমিটারে {N}টি রেখার একটি গ্রেটিংয়ে {lam} nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?"],"answer":"floor(1e-2/N/(lam*1e-9) - 1e-6)","format":"int","positive":true,"distractors":[{"expr":"floor(1e-2/N/(lam*1e-9) - 1e-6) + 1","why":"sinθ ≤ 1 → n < d/λ।"},{"expr":"floor(1e-2/N/(lam*1e-9) - 1e-6) - 1","why":"পূর্ণসংখ্যা অংশ নাও।"},{"expr":"floor(1e-2/N/(lam*1e-9)*2)","why":"n ≤ d/λ।"}],"solution":["d = 1/{N} cm = {=1e-2/N|sig3} m।","d/λ ≈ {=1e-2/N/(lam*1e-9)|r2} → সর্বোচ্চ ক্রম {=floor(1e-2/N/(lam*1e-9) - 1e-6)|int}।"]}],"concept":["90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 500 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 500 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 4 → সর্বোচ্চ ক্রম 3।

অন্যগুলো কেন নয়:
- **ক:** n ≤ d/λ।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নাও।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/4000 cm = $2.5\times10^{-6}$ m।
d/λ ≈ 4.17 → সর্বোচ্চ ক্রম 4।

অন্যগুলো কেন নয়:
- **ক:** n ≤ d/λ।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নাও।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 450 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 450 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/4000 cm = $2.5\times10^{-6}$ m।
d/λ ≈ 5.56 → সর্বোচ্চ ক্রম 5।

অন্যগুলো কেন নয়:
- **ক:** n ≤ d/λ।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নাও।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 650 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 650 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 3.08 → সর্বোচ্চ ক্রম 3।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণসংখ্যা অংশ নাও।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **গ:** n ≤ d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 450 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 450 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 4.44 → সর্বোচ্চ ক্রম 4।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণসংখ্যা অংশ নাও।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **ঘ:** n ≤ d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 4000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$d = 1/4000 cm = $2.5\times10^{-6}$ m।
d/λ ≈ 4.17 → সর্বোচ্চ ক্রম 4।

অন্যগুলো কেন নয়:
- **ক:** sinθ ≤ 1 → n < d/λ।
- **গ:** পূর্ণসংখ্যা অংশ নাও।
- **ঘ:** n ≤ d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 650 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 650 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 3.08 → সর্বোচ্চ ক্রম 3।

অন্যগুলো কেন নয়:
- **ক:** n ≤ d/λ।
- **খ:** পূর্ণসংখ্যা অংশ নাও।
- **ঘ:** sinθ ≤ 1 → n < d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 500 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"2"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 500 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 4 → সর্বোচ্চ ক্রম 3।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণসংখ্যা অংশ নাও।
- **গ:** sinθ ≤ 1 → n < d/λ।
- **ঘ:** n ≤ d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"4"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$d = 1/5000 cm = $2\times10^{-6}$ m।
d/λ ≈ 3.33 → সর্বোচ্চ ক্রম 3।

অন্যগুলো কেন নয়:
- **খ:** sinθ ≤ 1 → n < d/λ।
- **গ:** n ≤ d/λ।
- **ঘ:** পূর্ণসংখ্যা অংশ নাও।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 6000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:AP2.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 6000টি রেখার একটি গ্রেটিংয়ে 600 nm আলো লম্বভাবে পড়ছে। সর্বোচ্চ কোন ক্রম পর্যন্ত বর্ণালী দেখা যাবে?$j$ and x.source_note = 'engine:AP2.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$d = 1/6000 cm = $1.67\times10^{-6}$ m।
d/λ ≈ 2.78 → সর্বোচ্চ ক্রম 2।

অন্যগুলো কেন নয়:
- **ক:** পূর্ণসংখ্যা অংশ নাও।
- **খ:** sinθ ≤ 1 → n < d/λ।
- **গ:** n ≤ d/λ।

> 90° এ ঠিক পড়া ক্রম পর্দায় দেখা যায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.3.t002', pg_temp.tid('phy2', 7, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.3.t002","topic":3,"level":3,"vars":{"N":{"set":[2000,3000,5000]},"lam":{"set":[500,600]}},"variants":[{"stems":["প্রতি সেন্টিমিটারে {N}টি রেখার গ্রেটিংয়ে {lam} nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?"],"answer":"asin(N*100*lam*1e-9)","format":"r1","positive":true,"distractors":[{"expr":"asin(N*lam*1e-9)","why":"প্রতি cm → প্রতি m (×100)।"},{"expr":"asin(2*N*100*lam*1e-9)","why":"এটা দ্বিতীয় ক্রম।"},{"expr":"atan(N*100*lam*1e-9)","why":"d sinθ = nλ।"}],"solution":["sinθ = λ/d = {lam}×10⁻⁹ × {N}×100 ≈ {=N*100*lam*1e-9|r2}।","θ ≈ {=asin(N*100*lam*1e-9)|r1}°।"],"unit":"°"}],"concept":["রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.7 °"},{"key":"b","text":"11.5 °"},{"key":"c","text":"2.9 °"},{"key":"d","text":"0.1 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 2000×100 ≈ 0.1।
θ ≈ 5.7°।

অন্যগুলো কেন নয়:
- **খ:** এটা দ্বিতীয় ক্রম।
- **গ:** A common slip value — recheck each step.
- **ঘ:** প্রতি cm → প্রতি m (×100)।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 3000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.5 °"},{"key":"b","text":"8.6 °"},{"key":"c","text":"0.1 °"},{"key":"d","text":"8.5 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 3000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 3000×100 ≈ 0.15।
θ ≈ 8.6°।

অন্যগুলো কেন নয়:
- **ক:** এটা দ্বিতীয় ক্রম।
- **গ:** প্রতি cm → প্রতি m (×100)।
- **ঘ:** d sinθ = nλ।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 °"},{"key":"b","text":"2.9 °"},{"key":"c","text":"5.7 °"},{"key":"d","text":"11.5 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 2000×100 ≈ 0.1।
θ ≈ 5.7°।

অন্যগুলো কেন নয়:
- **ক:** প্রতি cm → প্রতি m (×100)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা দ্বিতীয় ক্রম।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 °"},{"key":"b","text":"14 °"},{"key":"c","text":"0.1 °"},{"key":"d","text":"14.5 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 5000×100 ≈ 0.25।
θ ≈ 14.5°।

অন্যগুলো কেন নয়:
- **ক:** এটা দ্বিতীয় ক্রম।
- **খ:** d sinθ = nλ।
- **গ:** প্রতি cm → প্রতি m (×100)।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.5 °"},{"key":"b","text":"30 °"},{"key":"c","text":"14 °"},{"key":"d","text":"0.1 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 5000×100 ≈ 0.25।
θ ≈ 14.5°।

অন্যগুলো কেন নয়:
- **খ:** এটা দ্বিতীয় ক্রম।
- **গ:** d sinθ = nλ।
- **ঘ:** প্রতি cm → প্রতি m (×100)।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 600 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37 °"},{"key":"b","text":"0.2 °"},{"key":"c","text":"16.7 °"},{"key":"d","text":"17.5 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 600 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sinθ = λ/d = 600×10⁻⁹ × 5000×100 ≈ 0.3।
θ ≈ 17.5°।

অন্যগুলো কেন নয়:
- **ক:** এটা দ্বিতীয় ক্রম।
- **খ:** প্রতি cm → প্রতি m (×100)।
- **গ:** d sinθ = nλ।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 600 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.9 °"},{"key":"b","text":"6.8 °"},{"key":"c","text":"13.9 °"},{"key":"d","text":"0.1 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 600 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sinθ = λ/d = 600×10⁻⁹ × 2000×100 ≈ 0.12।
θ ≈ 6.9°।

অন্যগুলো কেন নয়:
- **খ:** d sinθ = nλ।
- **গ:** এটা দ্বিতীয় ক্রম।
- **ঘ:** প্রতি cm → প্রতি m (×100)।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 °"},{"key":"b","text":"14 °"},{"key":"c","text":"14.5 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 5000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 5000×100 ≈ 0.25।
θ ≈ 14.5°।

অন্যগুলো কেন নয়:
- **ক:** প্রতি cm → প্রতি m (×100)।
- **খ:** d sinθ = nλ।
- **ঘ:** এটা দ্বিতীয় ক্রম।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 3000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 °"},{"key":"b","text":"8.6 °"},{"key":"c","text":"17.5 °"},{"key":"d","text":"8.5 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 3000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 3000×100 ≈ 0.15।
θ ≈ 8.6°।

অন্যগুলো কেন নয়:
- **ক:** প্রতি cm → প্রতি m (×100)।
- **গ:** এটা দ্বিতীয় ক্রম।
- **ঘ:** d sinθ = nλ।

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 °"},{"key":"b","text":"5.7 °"},{"key":"c","text":"11.5 °"},{"key":"d","text":"2.9 °"}]$j$::jsonb, 'engine:AP2.7.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 3) and not exists (select 1 from questions x where x.body = $j$প্রতি সেন্টিমিটারে 2000টি রেখার গ্রেটিংয়ে 500 nm আলোর প্রথম ক্রমের অপবর্তন কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sinθ = λ/d = 500×10⁻⁹ × 2000×100 ≈ 0.1।
θ ≈ 5.7°।

অন্যগুলো কেন নয়:
- **ক:** প্রতি cm → প্রতি m (×100)।
- **গ:** এটা দ্বিতীয় ক্রম।
- **ঘ:** A common slip value — recheck each step.

> রেখা ঘন হলে বর্ণালী বেশি ছড়ায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.4.t001', pg_temp.tid('phy2', 7, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.4.t001","topic":4,"level":3,"vars":{"I0":{"set":[16,32,64]},"th":{"set":[30,45,60]}},"variants":[{"stems":["{I0} W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ {th}°। নির্গত তীব্রতা কত W/m²?"],"answer":"I0/2*cos(th)^2","format":"r2","positive":true,"distractors":[{"expr":"I0*cos(th)^2","why":"প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।"},{"expr":"I0/2*cos(th)","why":"ম্যালাসের সূত্রে cos²θ।"},{"expr":"I0/2","why":"দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।"}],"solution":["প্রথমটির পর I₀/2 = {=I0/2|r1}।","দ্বিতীয়টির পর {=I0/2|r1} × cos²{th}° = {=I0/2*cos(th)^2|r2} W/m²।"],"unit":"W/m²"}],"concept":["অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 30°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.93 W/m²"},{"key":"b","text":"12 W/m²"},{"key":"c","text":"8 W/m²"},{"key":"d","text":"6 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 30°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথমটির পর I₀/2 = 8।
দ্বিতীয়টির পর 8 × cos²30° = 6 W/m²।

অন্যগুলো কেন নয়:
- **ক:** ম্যালাসের সূত্রে cos²θ।
- **খ:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **গ:** দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 W/m²"},{"key":"b","text":"8 W/m²"},{"key":"c","text":"2 W/m²"},{"key":"d","text":"4 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথমটির পর I₀/2 = 8।
দ্বিতীয়টির পর 8 × cos²60° = 2 W/m²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।
- **ঘ:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 W/m²"},{"key":"b","text":"8 W/m²"},{"key":"c","text":"11.31 W/m²"},{"key":"d","text":"4 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথমটির পর I₀/2 = 16।
দ্বিতীয়টির পর 16 × cos²45° = 8 W/m²।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **গ:** ম্যালাসের সূত্রে cos²θ।
- **ঘ:** A common slip value — recheck each step.

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 W/m²"},{"key":"b","text":"2 W/m²"},{"key":"c","text":"4 W/m²"},{"key":"d","text":"16 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথমটির পর I₀/2 = 16।
দ্বিতীয়টির পর 16 × cos²60° = 4 W/m²।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 30°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 W/m²"},{"key":"b","text":"12 W/m²"},{"key":"c","text":"8 W/m²"},{"key":"d","text":"6.93 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 30°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথমটির পর I₀/2 = 8।
দ্বিতীয়টির পর 8 × cos²30° = 6 W/m²।

অন্যগুলো কেন নয়:
- **খ:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **গ:** দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।
- **ঘ:** ম্যালাসের সূত্রে cos²θ।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$64 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.63 W/m²"},{"key":"b","text":"8 W/m²"},{"key":"c","text":"32 W/m²"},{"key":"d","text":"16 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$64 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথমটির পর I₀/2 = 32।
দ্বিতীয়টির পর 32 × cos²45° = 16 W/m²।

অন্যগুলো কেন নয়:
- **ক:** ম্যালাসের সূত্রে cos²θ।
- **খ:** A common slip value — recheck each step.
- **গ:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 W/m²"},{"key":"b","text":"8 W/m²"},{"key":"c","text":"4 W/m²"},{"key":"d","text":"11.31 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথমটির পর I₀/2 = 16।
দ্বিতীয়টির পর 16 × cos²45° = 8 W/m²।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** ম্যালাসের সূত্রে cos²θ।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.31 W/m²"},{"key":"b","text":"16 W/m²"},{"key":"c","text":"4 W/m²"},{"key":"d","text":"8 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথমটির পর I₀/2 = 16।
দ্বিতীয়টির পর 16 × cos²45° = 8 W/m²।

অন্যগুলো কেন নয়:
- **ক:** ম্যালাসের সূত্রে cos²θ।
- **খ:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **গ:** A common slip value — recheck each step.

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 W/m²"},{"key":"b","text":"2 W/m²"},{"key":"c","text":"16 W/m²"},{"key":"d","text":"4 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$32 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 60°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথমটির পর I₀/2 = 16।
দ্বিতীয়টির পর 16 × cos²60° = 4 W/m²।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **খ:** A common slip value — recheck each step.
- **গ:** দ্বিতীয় পোলারয়েডও তীব্রতা কমায়।

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 W/m²"},{"key":"b","text":"5.66 W/m²"},{"key":"c","text":"4 W/m²"},{"key":"d","text":"2 W/m²"}]$j$::jsonb, 'engine:AP2.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$16 W/m² তীব্রতার অসমবর্তিত আলো পরপর দুটি পোলারয়েড দিয়ে গেল; তাদের অক্ষের মধ্যবর্তী কোণ 45°। নির্গত তীব্রতা কত W/m²?$j$ and x.source_note = 'engine:AP2.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথমটির পর I₀/2 = 8।
দ্বিতীয়টির পর 8 × cos²45° = 4 W/m²।

অন্যগুলো কেন নয়:
- **ক:** প্রথম পোলারয়েডে তীব্রতা অর্ধেক হয়।
- **খ:** ম্যালাসের সূত্রে cos²θ।
- **ঘ:** A common slip value — recheck each step.

> অক্ষ লম্ব হলে আলো একেবারে আটকে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.7.4.t002', pg_temp.tid('phy2', 7, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.7.4.t002","topic":4,"level":3,"vars":{"n":{"set":[1.33,1.5,1.6,1.73]}},"variants":[{"stems":["প্রতিসরাঙ্ক {n} এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?"],"answer":"atan(n)","format":"r1","positive":true,"distractors":[{"expr":"asin(1/n)","why":"এটা সংকট কোণ।"},{"expr":"atan(1/n)","why":"tanθ_p = n।"},{"expr":"acos(1/n)","why":"tanθ_p = n।"}],"solution":["tanθ_p = {n}।","θ_p ≈ {=atan(n)|r1}°।"],"unit":"°"}],"concept":["ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"53.1 °"},{"key":"b","text":"41.2 °"},{"key":"c","text":"48.8 °"},{"key":"d","text":"36.9 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ_p = 1.33।
θ_p ≈ 53.1°।

অন্যগুলো কেন নয়:
- **খ:** tanθ_p = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.5 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"33.7 °"},{"key":"b","text":"56.3 °"},{"key":"c","text":"41.8 °"},{"key":"d","text":"48.2 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.5 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ_p = 1.5।
θ_p ≈ 56.3°।

অন্যগুলো কেন নয়:
- **ক:** tanθ_p = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"54.7 °"},{"key":"b","text":"35.3 °"},{"key":"c","text":"30 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ_p = 1.73।
θ_p ≈ 60°।

অন্যগুলো কেন নয়:
- **ক:** tanθ_p = n।
- **খ:** এটা সংকট কোণ।
- **গ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.6 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"58 °"},{"key":"b","text":"32 °"},{"key":"c","text":"38.7 °"},{"key":"d","text":"51.3 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.6 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ_p = 1.6।
θ_p ≈ 58°।

অন্যগুলো কেন নয়:
- **খ:** tanθ_p = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.6 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 °"},{"key":"b","text":"58 °"},{"key":"c","text":"38.7 °"},{"key":"d","text":"51.3 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.6 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$tanθ_p = 1.6।
θ_p ≈ 58°।

অন্যগুলো কেন নয়:
- **ক:** tanθ_p = n।
- **গ:** এটা সংকট কোণ।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48.8 °"},{"key":"b","text":"41.2 °"},{"key":"c","text":"36.9 °"},{"key":"d","text":"53.1 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$tanθ_p = 1.33।
θ_p ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** এটা সংকট কোণ।
- **খ:** tanθ_p = n।
- **গ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.2 °"},{"key":"b","text":"36.9 °"},{"key":"c","text":"53.1 °"},{"key":"d","text":"48.8 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ_p = 1.33।
θ_p ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** tanθ_p = n।
- **খ:** tanθ_p = n।
- **ঘ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"30 °"},{"key":"c","text":"54.7 °"},{"key":"d","text":"35.3 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$tanθ_p = 1.73।
θ_p ≈ 60°।

অন্যগুলো কেন নয়:
- **খ:** tanθ_p = n।
- **গ:** tanθ_p = n।
- **ঘ:** এটা সংকট কোণ।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"54.7 °"},{"key":"b","text":"35.3 °"},{"key":"c","text":"60 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.73 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ_p = 1.73।
θ_p ≈ 60°।

অন্যগুলো কেন নয়:
- **ক:** tanθ_p = n।
- **খ:** এটা সংকট কোণ।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48.8 °"},{"key":"b","text":"41.2 °"},{"key":"c","text":"53.1 °"},{"key":"d","text":"36.9 °"}]$j$::jsonb, 'engine:AP2.7.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 7, 4) and not exists (select 1 from questions x where x.body = $j$প্রতিসরাঙ্ক 1.33 এর একটি মাধ্যমের ব্রুস্টার কোণ কত ডিগ্রি?$j$ and x.source_note = 'engine:AP2.7.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$tanθ_p = 1.33।
θ_p ≈ 53.1°।

অন্যগুলো কেন নয়:
- **ক:** এটা সংকট কোণ।
- **খ:** tanθ_p = n।
- **ঘ:** tanθ_p = n।

> ব্রুস্টার কোণে প্রতিফলিত ও প্রতিসৃত রশ্মি পরস্পর লম্ব।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.5.t001', pg_temp.tid('phy2', 8, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.5.t001","topic":5,"level":3,"vars":{"lam":{"set":[200,250,300,400]},"phi":{"set":[2,2.3,3.2]}},"variants":[{"stems":["{phi} eV কার্যাপেক্ষকের একটি ধাতুতে {lam} nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)"],"answer":"1240/lam - phi","format":"r2","positive":true,"distractors":[{"expr":"1240/lam","why":"কার্যাপেক্ষক বিয়োগ করো।"},{"expr":"1240/lam + phi","why":"Kmax = hf − φ।"},{"expr":"lam/1240 - phi","why":"E = hc/λ।"}],"solution":["ফোটনের শক্তি = 1240/{lam} ≈ {=1240/lam|r2} eV।","Kmax = {=1240/lam|r2} − {phi} ≈ {=1240/lam - phi|r2} eV।"],"unit":"eV"}],"concept":["তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।"],"constraints":["1240/lam > phi + 0.2"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.5 eV"},{"key":"b","text":"3.9 eV"},{"key":"c","text":"7.8 eV"},{"key":"d","text":"6.2 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ফোটনের শক্তি = 1240/200 ≈ 6.2 eV।
Kmax = 6.2 − 2.3 ≈ 3.9 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − φ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** কার্যাপেক্ষক বিয়োগ করো।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 400 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.6 eV"},{"key":"b","text":"0.8 eV"},{"key":"c","text":"3.1 eV"},{"key":"d","text":"5.4 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 400 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ফোটনের শক্তি = 1240/400 ≈ 3.1 eV।
Kmax = 3.1 − 2.3 ≈ 0.8 eV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** কার্যাপেক্ষক বিয়োগ করো।
- **ঘ:** Kmax = hf − φ।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 300 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.93 eV"},{"key":"b","text":"4.13 eV"},{"key":"c","text":"7.33 eV"},{"key":"d","text":"1.87 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 300 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ফোটনের শক্তি = 1240/300 ≈ 4.13 eV।
Kmax = 4.13 − 3.2 ≈ 0.93 eV।

অন্যগুলো কেন নয়:
- **খ:** কার্যাপেক্ষক বিয়োগ করো।
- **গ:** Kmax = hf − φ।
- **ঘ:** A common slip value — recheck each step.

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.2 eV"},{"key":"b","text":"6.2 eV"},{"key":"c","text":"8.4 eV"},{"key":"d","text":"8.2 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ফোটনের শক্তি = 1240/200 ≈ 6.2 eV।
Kmax = 6.2 − 2 ≈ 4.2 eV।

অন্যগুলো কেন নয়:
- **খ:** কার্যাপেক্ষক বিয়োগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** Kmax = hf − φ।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 250 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.96 eV"},{"key":"b","text":"2.96 eV"},{"key":"c","text":"5.92 eV"},{"key":"d","text":"4.96 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 250 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ফোটনের শক্তি = 1240/250 ≈ 4.96 eV।
Kmax = 4.96 − 2 ≈ 2.96 eV।

অন্যগুলো কেন নয়:
- **ক:** Kmax = hf − φ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** কার্যাপেক্ষক বিয়োগ করো।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 400 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.1 eV"},{"key":"b","text":"5.1 eV"},{"key":"c","text":"2.2 eV"},{"key":"d","text":"3.1 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2 eV কার্যাপেক্ষকের একটি ধাতুতে 400 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ফোটনের শক্তি = 1240/400 ≈ 3.1 eV।
Kmax = 3.1 − 2 ≈ 1.1 eV।

অন্যগুলো কেন নয়:
- **খ:** Kmax = hf − φ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** কার্যাপেক্ষক বিয়োগ করো।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 250 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.96 eV"},{"key":"b","text":"1.76 eV"},{"key":"c","text":"8.16 eV"},{"key":"d","text":"3.52 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 250 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ফোটনের শক্তি = 1240/250 ≈ 4.96 eV।
Kmax = 4.96 − 3.2 ≈ 1.76 eV।

অন্যগুলো কেন নয়:
- **ক:** কার্যাপেক্ষক বিয়োগ করো।
- **গ:** Kmax = hf − φ।
- **ঘ:** A common slip value — recheck each step.

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 eV"},{"key":"b","text":"9.4 eV"},{"key":"c","text":"6.2 eV"},{"key":"d","text":"3 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ফোটনের শক্তি = 1240/200 ≈ 6.2 eV।
Kmax = 6.2 − 3.2 ≈ 3 eV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** Kmax = hf − φ।
- **গ:** কার্যাপেক্ষক বিয়োগ করো।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.2 eV"},{"key":"b","text":"7.8 eV"},{"key":"c","text":"3.9 eV"},{"key":"d","text":"8.5 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$2.3 eV কার্যাপেক্ষকের একটি ধাতুতে 200 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ফোটনের শক্তি = 1240/200 ≈ 6.2 eV।
Kmax = 6.2 − 2.3 ≈ 3.9 eV।

অন্যগুলো কেন নয়:
- **ক:** কার্যাপেক্ষক বিয়োগ করো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** Kmax = hf − φ।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 300 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.87 eV"},{"key":"b","text":"4.13 eV"},{"key":"c","text":"0.93 eV"},{"key":"d","text":"7.33 eV"}]$j$::jsonb, 'engine:AP2.8.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$3.2 eV কার্যাপেক্ষকের একটি ধাতুতে 300 nm আলো পড়লে নিঃসৃত ইলেকট্রনের সর্বোচ্চ গতিশক্তি কত eV? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ফোটনের শক্তি = 1240/300 ≈ 4.13 eV।
Kmax = 4.13 − 3.2 ≈ 0.93 eV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** কার্যাপেক্ষক বিয়োগ করো।
- **ঘ:** Kmax = hf − φ।

> তীব্রতা নয়, কম্পাঙ্ক বাড়ালে Kmax বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.5.t002', pg_temp.tid('phy2', 8, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.5.t002","topic":5,"level":3,"vars":{"phi":{"set":[1.8,2,2.5,4.1]}},"variants":[{"stems":["একটি ধাতুর কার্যাপেক্ষক {phi} eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)"],"answer":"1240/phi","format":"r0","positive":true,"distractors":[{"expr":"phi*1240/1000","why":"λ₀ = hc/φ।"},{"expr":"1240/phi/2","why":"অর্ধেক নয়।"},{"expr":"1240*phi","why":"ভাগ করতে হবে।"}],"solution":["λ₀ = hc/φ = 1240/{phi}।","≈ {=1240/phi|r0} nm।"],"unit":"nm"}],"concept":["λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 1.8 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"689 nm"},{"key":"b","text":"344 nm"},{"key":"c","text":"2232 nm"},{"key":"d","text":"2 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 1.8 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/φ = 1240/1.8।
≈ 689 nm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ₀ = hc/φ।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 1.8 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 nm"},{"key":"b","text":"2232 nm"},{"key":"c","text":"689 nm"},{"key":"d","text":"344 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 1.8 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/φ = 1240/1.8।
≈ 689 nm।

অন্যগুলো কেন নয়:
- **ক:** λ₀ = hc/φ।
- **খ:** ভাগ করতে হবে।
- **ঘ:** অর্ধেক নয়।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4.1 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"302 nm"},{"key":"b","text":"5 nm"},{"key":"c","text":"5084 nm"},{"key":"d","text":"151 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4.1 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/φ = 1240/4.1।
≈ 302 nm।

অন্যগুলো কেন নয়:
- **খ:** λ₀ = hc/φ।
- **গ:** ভাগ করতে হবে।
- **ঘ:** অর্ধেক নয়।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 nm"},{"key":"b","text":"620 nm"},{"key":"c","text":"2480 nm"},{"key":"d","text":"310 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ₀ = hc/φ = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **ক:** λ₀ = hc/φ।
- **গ:** ভাগ করতে হবে।
- **ঘ:** অর্ধেক নয়।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"620 nm"},{"key":"b","text":"310 nm"},{"key":"c","text":"2 nm"},{"key":"d","text":"2480 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/φ = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** λ₀ = hc/φ।
- **ঘ:** ভাগ করতে হবে।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2480 nm"},{"key":"b","text":"2 nm"},{"key":"c","text":"620 nm"},{"key":"d","text":"310 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ₀ = hc/φ = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ করতে হবে।
- **খ:** λ₀ = hc/φ।
- **ঘ:** অর্ধেক নয়।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"620 nm"},{"key":"b","text":"310 nm"},{"key":"c","text":"2480 nm"},{"key":"d","text":"2 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ₀ = hc/φ = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** ভাগ করতে হবে।
- **ঘ:** λ₀ = hc/φ।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"248 nm"},{"key":"b","text":"3100 nm"},{"key":"c","text":"3 nm"},{"key":"d","text":"496 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ₀ = hc/φ = 1240/2.5।
≈ 496 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** ভাগ করতে হবে।
- **গ:** λ₀ = hc/φ।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 4.1 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"151 nm"},{"key":"b","text":"5 nm"},{"key":"c","text":"5084 nm"},{"key":"d","text":"302 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 4.1 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ₀ = hc/φ = 1240/4.1।
≈ 302 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** λ₀ = hc/φ।
- **গ:** ভাগ করতে হবে।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"248 nm"},{"key":"b","text":"496 nm"},{"key":"c","text":"3 nm"},{"key":"d","text":"3100 nm"}]$j$::jsonb, 'engine:AP2.8.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 5) and not exists (select 1 from questions x where x.body = $j$একটি ধাতুর কার্যাপেক্ষক 2.5 eV। সূচন তরঙ্গদৈর্ঘ্য কত nm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.8.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ₀ = hc/φ = 1240/2.5।
≈ 496 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **গ:** λ₀ = hc/φ।
- **ঘ:** ভাগ করতে হবে।

> λ₀-এর চেয়ে লম্বা তরঙ্গে ইলেকট্রন বের হয় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.2.t001', pg_temp.tid('phy2', 8, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.2.t001","topic":2,"level":3,"vars":{"v":{"set":[0.6,0.8,0.9,0.99]},"t0":{"set":[1,2,5,10]}},"variants":[{"stems":["একটি মহাকাশযান {v}c বেগে চলছে। যানের ভিতরের ঘড়িতে {t0} বছর কাটলে পৃথিবীতে কত বছর কাটবে?"],"answer":"t0/sqrt(1 - v*v)","format":"r2","positive":true,"distractors":[{"expr":"t0*sqrt(1 - v*v)","why":"চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।"},{"expr":"t0/(1 - v*v)","why":"বর্গমূল লাগবে।"},{"expr":"t0*(1 + v)","why":"γ = 1/√(1 − v²/c²)।"}],"solution":["γ = 1/√(1 − {v}²) ≈ {=1/sqrt(1 - v*v)|r2}।","t = γt₀ ≈ {=t0/sqrt(1 - v*v)|r2} বছর।"],"unit":"বছর"}],"concept":["কাল দীর্ঘায়ন: t = γt₀।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.8c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 বছর"},{"key":"b","text":"13.89 বছর"},{"key":"c","text":"9 বছর"},{"key":"d","text":"8.33 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.8c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$γ = 1/√(1 − 0.8²) ≈ 1.67।
t = γt₀ ≈ 8.33 বছর।

অন্যগুলো কেন নয়:
- **ক:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।
- **খ:** বর্গমূল লাগবে।
- **গ:** γ = 1/√(1 − v²/c²)।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 1 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.56 বছর"},{"key":"b","text":"1.25 বছর"},{"key":"c","text":"1.6 বছর"},{"key":"d","text":"0.8 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 1 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1/√(1 − 0.6²) ≈ 1.25।
t = γt₀ ≈ 1.25 বছর।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** γ = 1/√(1 − v²/c²)।
- **ঘ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.9c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.47 বছর"},{"key":"b","text":"2.18 বছর"},{"key":"c","text":"26.32 বছর"},{"key":"d","text":"9.5 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.9c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$γ = 1/√(1 − 0.9²) ≈ 2.29।
t = γt₀ ≈ 11.47 বছর।

অন্যগুলো কেন নয়:
- **খ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** γ = 1/√(1 − v²/c²)।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বছর"},{"key":"b","text":"7.81 বছর"},{"key":"c","text":"6.25 বছর"},{"key":"d","text":"4 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$γ = 1/√(1 − 0.6²) ≈ 1.25।
t = γt₀ ≈ 6.25 বছর।

অন্যগুলো কেন নয়:
- **ক:** γ = 1/√(1 − v²/c²)।
- **খ:** বর্গমূল লাগবে।
- **ঘ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.8c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.6 বছর"},{"key":"b","text":"5.56 বছর"},{"key":"c","text":"1.2 বছর"},{"key":"d","text":"3.33 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.8c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$γ = 1/√(1 − 0.8²) ≈ 1.67।
t = γt₀ ≈ 3.33 বছর।

অন্যগুলো কেন নয়:
- **ক:** γ = 1/√(1 − v²/c²)।
- **খ:** বর্গমূল লাগবে।
- **গ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.9c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.53 বছর"},{"key":"b","text":"0.87 বছর"},{"key":"c","text":"3.8 বছর"},{"key":"d","text":"4.59 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.9c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$γ = 1/√(1 − 0.9²) ≈ 2.29।
t = γt₀ ≈ 4.59 বছর।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **খ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।
- **গ:** γ = 1/√(1 − v²/c²)।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.99c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"35.44 বছর"},{"key":"b","text":"0.71 বছর"},{"key":"c","text":"251.26 বছর"},{"key":"d","text":"9.95 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.99c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$γ = 1/√(1 − 0.99²) ≈ 7.09।
t = γt₀ ≈ 35.44 বছর।

অন্যগুলো কেন নয়:
- **খ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** γ = 1/√(1 − v²/c²)।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.99c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.98 বছর"},{"key":"b","text":"14.18 বছর"},{"key":"c","text":"100.5 বছর"},{"key":"d","text":"0.28 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.99c বেগে চলছে। যানের ভিতরের ঘড়িতে 2 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$γ = 1/√(1 − 0.99²) ≈ 7.09।
t = γt₀ ≈ 14.18 বছর।

অন্যগুলো কেন নয়:
- **ক:** γ = 1/√(1 − v²/c²)।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 10 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 বছর"},{"key":"b","text":"15.63 বছর"},{"key":"c","text":"12.5 বছর"},{"key":"d","text":"8 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 10 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$γ = 1/√(1 − 0.6²) ≈ 1.25।
t = γt₀ ≈ 12.5 বছর।

অন্যগুলো কেন নয়:
- **ক:** γ = 1/√(1 − v²/c²)।
- **খ:** বর্গমূল লাগবে।
- **ঘ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বছর"},{"key":"b","text":"4 বছর"},{"key":"c","text":"7.81 বছর"},{"key":"d","text":"6.25 বছর"}]$j$::jsonb, 'engine:AP2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি মহাকাশযান 0.6c বেগে চলছে। যানের ভিতরের ঘড়িতে 5 বছর কাটলে পৃথিবীতে কত বছর কাটবে?$j$ and x.source_note = 'engine:AP2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$γ = 1/√(1 − 0.6²) ≈ 1.25।
t = γt₀ ≈ 6.25 বছর।

অন্যগুলো কেন নয়:
- **ক:** γ = 1/√(1 − v²/c²)।
- **খ:** চলমান ঘড়ি ধীরে চলে — পৃথিবীতে বেশি সময়।
- **গ:** বর্গমূল লাগবে।

> কাল দীর্ঘায়ন: t = γt₀।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.2.t002', pg_temp.tid('phy2', 8, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.2.t002","topic":2,"level":3,"vars":{"v":{"set":[0.6,0.8,0.866]},"L0":{"set":[10,50,100]}},"variants":[{"stems":["{L0} m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর {v}c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?"],"answer":"L0*sqrt(1 - v*v)","format":"r2","positive":true,"distractors":[{"expr":"L0/sqrt(1 - v*v)","why":"চলমান দণ্ড ছোট দেখায়।"},{"expr":"L0*(1 - v*v)","why":"বর্গমূল লাগবে।"},{"expr":"L0*(1 - v)","why":"L = L₀√(1 − v²/c²)।"}],"solution":["L = L₀√(1 − v²/c²) = {L0}√(1 − {v}²)।","≈ {=L0*sqrt(1 - v*v)|r2} m।"],"unit":"m"}],"concept":["গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 m"},{"key":"b","text":"10 m"},{"key":"c","text":"83.33 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 50√(1 − 0.8²)।
≈ 30 m।

অন্যগুলো কেন নয়:
- **খ:** L = L₀√(1 − v²/c²)।
- **গ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"36 m"},{"key":"b","text":"60 m"},{"key":"c","text":"166.67 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 100√(1 − 0.8²)।
≈ 60 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** L = L₀√(1 − v²/c²)।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.6 m"},{"key":"b","text":"6 m"},{"key":"c","text":"2 m"},{"key":"d","text":"16.67 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 10√(1 − 0.8²)।
≈ 6 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** L = L₀√(1 − v²/c²)।
- **ঘ:** চলমান দণ্ড ছোট দেখায়।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"40 m"},{"key":"c","text":"80 m"},{"key":"d","text":"64 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 100√(1 − 0.6²)।
≈ 80 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **খ:** L = L₀√(1 − v²/c²)।
- **ঘ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30 m"},{"key":"b","text":"83.33 m"},{"key":"c","text":"10 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 50√(1 − 0.8²)।
≈ 30 m।

অন্যগুলো কেন নয়:
- **খ:** চলমান দণ্ড ছোট দেখায়।
- **গ:** L = L₀√(1 − v²/c²)।
- **ঘ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 m"},{"key":"b","text":"166.67 m"},{"key":"c","text":"20 m"},{"key":"d","text":"36 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.8c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 100√(1 − 0.8²)।
≈ 60 m।

অন্যগুলো কেন নয়:
- **খ:** চলমান দণ্ড ছোট দেখায়।
- **গ:** L = L₀√(1 − v²/c²)।
- **ঘ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"32 m"},{"key":"c","text":"62.5 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 50√(1 − 0.6²)।
≈ 40 m।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল লাগবে।
- **গ:** চলমান দণ্ড ছোট দেখায়।
- **ঘ:** L = L₀√(1 − v²/c²)।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 m"},{"key":"b","text":"20 m"},{"key":"c","text":"62.5 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 50√(1 − 0.6²)।
≈ 40 m।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **খ:** L = L₀√(1 − v²/c²)।
- **গ:** চলমান দণ্ড ছোট দেখায়।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"80 m"},{"key":"c","text":"40 m"},{"key":"d","text":"64 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$100 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 100√(1 − 0.6²)।
≈ 80 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **গ:** L = L₀√(1 − v²/c²)।
- **ঘ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"62.5 m"},{"key":"b","text":"20 m"},{"key":"c","text":"32 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:AP2.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 2) and not exists (select 1 from questions x where x.body = $j$50 m লম্বা একটি দণ্ড দৈর্ঘ্য বরাবর 0.6c বেগে চলছে। স্থির পর্যবেক্ষকের কাছে দৈর্ঘ্য কত m?$j$ and x.source_note = 'engine:AP2.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$L = L₀√(1 − v²/c²) = 50√(1 − 0.6²)।
≈ 40 m।

অন্যগুলো কেন নয়:
- **ক:** চলমান দণ্ড ছোট দেখায়।
- **খ:** L = L₀√(1 − v²/c²)।
- **গ:** বর্গমূল লাগবে।

> গতির লম্ব দিকে দৈর্ঘ্য বদলায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.6.t001', pg_temp.tid('phy2', 8, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.6.t001","topic":6,"level":3,"vars":{"V":{"set":[50,100,150,400]}},"variants":[{"stems":["স্থির অবস্থা থেকে {V} V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)"],"answer":"6.63e-34/sqrt(2*9.1e-31*1.6e-19*V)*1e12","format":"r1","positive":true,"distractors":[{"expr":"6.63e-34/sqrt(9.1e-31*1.6e-19*V)*1e12","why":"p = √(2meV)।"},{"expr":"6.63e-34/(2*9.1e-31*1.6e-19*V)*1e12","why":"বর্গমূল লাগবে।"},{"expr":"6.63e-34/sqrt(2*1.67e-27*1.6e-19*V)*1e12","why":"এটা প্রোটনের ভর।"}],"solution":["p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × {V})।","λ = h/p ≈ {=6.63e-34/sqrt(2*9.1e-31*1.6e-19*V)*1e12|r1} pm।"],"unit":"pm"}],"concept":["λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 400 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.4 pm"},{"key":"b","text":"122.9 pm"},{"key":"c","text":"86.9 pm"},{"key":"d","text":"61.4 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 400 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 400)।
λ = h/p ≈ 61.4 pm।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **খ:** A common slip value — recheck each step.
- **গ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"245.7 pm"},{"key":"b","text":"4.1 pm"},{"key":"c","text":"173.8 pm"},{"key":"d","text":"347.5 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 50)।
λ = h/p ≈ 173.8 pm।

অন্যগুলো কেন নয়:
- **ক:** p = √(2meV)।
- **খ:** এটা প্রোটনের ভর।
- **ঘ:** A common slip value — recheck each step.

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"173.8 pm"},{"key":"b","text":"245.7 pm"},{"key":"c","text":"4.1 pm"},{"key":"d","text":"347.5 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 50)।
λ = h/p ≈ 173.8 pm।

অন্যগুলো কেন নয়:
- **খ:** p = √(2meV)।
- **গ:** এটা প্রোটনের ভর।
- **ঘ:** A common slip value — recheck each step.

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"347.5 pm"},{"key":"b","text":"173.8 pm"},{"key":"c","text":"4.1 pm"},{"key":"d","text":"245.7 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 50)।
λ = h/p ≈ 173.8 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা প্রোটনের ভর।
- **ঘ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 400 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"86.9 pm"},{"key":"b","text":"61.4 pm"},{"key":"c","text":"122.9 pm"},{"key":"d","text":"1.4 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 400 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 400)।
λ = h/p ≈ 61.4 pm।

অন্যগুলো কেন নয়:
- **ক:** p = √(2meV)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা প্রোটনের ভর।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"173.8 pm"},{"key":"b","text":"2.9 pm"},{"key":"c","text":"245.7 pm"},{"key":"d","text":"122.9 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 100)।
λ = h/p ≈ 122.9 pm।

অন্যগুলো কেন নয়:
- **ক:** p = √(2meV)।
- **খ:** এটা প্রোটনের ভর।
- **গ:** A common slip value — recheck each step.

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 150 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100.3 pm"},{"key":"b","text":"200.6 pm"},{"key":"c","text":"2.3 pm"},{"key":"d","text":"141.9 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 150 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 150)।
λ = h/p ≈ 100.3 pm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা প্রোটনের ভর।
- **ঘ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.9 pm"},{"key":"b","text":"122.9 pm"},{"key":"c","text":"245.7 pm"},{"key":"d","text":"173.8 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 100)।
λ = h/p ≈ 122.9 pm।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **গ:** A common slip value — recheck each step.
- **ঘ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"122.9 pm"},{"key":"b","text":"2.9 pm"},{"key":"c","text":"245.7 pm"},{"key":"d","text":"173.8 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 100 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 100)।
λ = h/p ≈ 122.9 pm।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রোটনের ভর।
- **গ:** A common slip value — recheck each step.
- **ঘ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.1 pm"},{"key":"b","text":"347.5 pm"},{"key":"c","text":"245.7 pm"},{"key":"d","text":"173.8 pm"}]$j$::jsonb, 'engine:AP2.8.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 6) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 50 V বিভবে ত্বরিত ইলেকট্রনের দ্য ব্রগলি তরঙ্গদৈর্ঘ্য কত pm? (h = 6.63×10⁻³⁴ J s, m = 9.1×10⁻³¹ kg, e = 1.6×10⁻¹⁹ C)$j$ and x.source_note = 'engine:AP2.8.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$p = √(2meV) = √(2 × 9.1×10⁻³¹ × 1.6×10⁻¹⁹ × 50)।
λ = h/p ≈ 173.8 pm।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রোটনের ভর।
- **খ:** A common slip value — recheck each step.
- **গ:** p = √(2meV)।

> λ ∝ 1/√V — বিভব 4 গুণে তরঙ্গদৈর্ঘ্য অর্ধেক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.3.t001', pg_temp.tid('phy2', 8, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.3.t001","topic":3,"level":3,"vars":{"dm":{"set":[0.01,0.02,0.0304,0.1]}},"variants":[{"stems":["একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি {dm} u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)"],"answer":"dm*931.5","format":"r2","positive":true,"distractors":[{"expr":"dm*931.5/1000","why":"MeV এককেই।"},{"expr":"dm*9e16","why":"এটা kg-এর জন্য J-এ।"},{"expr":"dm*931.5*2","why":"E = Δm × 931.5।"}],"solution":["E = {dm} × 931.5।","≈ {=dm*931.5|r2} MeV।"],"unit":"MeV"}],"concept":["সামান্য ভর ঘাটতিতেও বিশাল শক্তি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.02 MeV"},{"key":"b","text":"9.32 MeV"},{"key":"c","text":"18.63 MeV"},{"key":"d","text":"37.26 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = 0.02 × 931.5।
≈ 18.63 MeV।

অন্যগুলো কেন নয়:
- **ক:** MeV এককেই।
- **খ:** A common slip value — recheck each step.
- **ঘ:** E = Δm × 931.5।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.26 MeV"},{"key":"b","text":"0.02 MeV"},{"key":"c","text":"9.32 MeV"},{"key":"d","text":"18.63 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = 0.02 × 931.5।
≈ 18.63 MeV।

অন্যগুলো কেন নয়:
- **ক:** E = Δm × 931.5।
- **খ:** MeV এককেই।
- **গ:** A common slip value — recheck each step.

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"46.58 MeV"},{"key":"b","text":"0.09 MeV"},{"key":"c","text":"186.3 MeV"},{"key":"d","text":"93.15 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = 0.1 × 931.5।
≈ 93.15 MeV।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** MeV এককেই।
- **গ:** E = Δm × 931.5।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.26 MeV"},{"key":"b","text":"9.32 MeV"},{"key":"c","text":"18.63 MeV"},{"key":"d","text":"0.02 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = 0.02 × 931.5।
≈ 18.63 MeV।

অন্যগুলো কেন নয়:
- **ক:** E = Δm × 931.5।
- **খ:** A common slip value — recheck each step.
- **ঘ:** MeV এককেই।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.09 MeV"},{"key":"b","text":"46.58 MeV"},{"key":"c","text":"186.3 MeV"},{"key":"d","text":"93.15 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = 0.1 × 931.5।
≈ 93.15 MeV।

অন্যগুলো কেন নয়:
- **ক:** MeV এককেই।
- **খ:** A common slip value — recheck each step.
- **গ:** E = Δm × 931.5।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.01 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.32 MeV"},{"key":"b","text":"4.66 MeV"},{"key":"c","text":"18.63 MeV"},{"key":"d","text":"0.01 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.01 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = 0.01 × 931.5।
≈ 9.32 MeV।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** E = Δm × 931.5।
- **ঘ:** MeV এককেই।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.01 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.63 MeV"},{"key":"b","text":"0.01 MeV"},{"key":"c","text":"4.66 MeV"},{"key":"d","text":"9.32 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.01 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = 0.01 × 931.5।
≈ 9.32 MeV।

অন্যগুলো কেন নয়:
- **ক:** E = Δm × 931.5।
- **খ:** MeV এককেই।
- **গ:** A common slip value — recheck each step.

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"186.3 MeV"},{"key":"b","text":"0.09 MeV"},{"key":"c","text":"46.58 MeV"},{"key":"d","text":"93.15 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.1 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$E = 0.1 × 931.5।
≈ 93.15 MeV।

অন্যগুলো কেন নয়:
- **ক:** E = Δm × 931.5।
- **খ:** MeV এককেই।
- **গ:** A common slip value — recheck each step.

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.63 MeV"},{"key":"b","text":"37.26 MeV"},{"key":"c","text":"9.32 MeV"},{"key":"d","text":"0.02 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = 0.02 × 931.5।
≈ 18.63 MeV।

অন্যগুলো কেন নয়:
- **খ:** E = Δm × 931.5।
- **গ:** A common slip value — recheck each step.
- **ঘ:** MeV এককেই।

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.26 MeV"},{"key":"b","text":"0.02 MeV"},{"key":"c","text":"18.63 MeV"},{"key":"d","text":"9.32 MeV"}]$j$::jsonb, 'engine:AP2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়ার বিক্রিয়ায় ভর ঘাটতি 0.02 u। মুক্ত শক্তি কত MeV? (1 u = 931.5 MeV)$j$ and x.source_note = 'engine:AP2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = 0.02 × 931.5।
≈ 18.63 MeV।

অন্যগুলো কেন নয়:
- **ক:** E = Δm × 931.5।
- **খ:** MeV এককেই।
- **ঘ:** A common slip value — recheck each step.

> সামান্য ভর ঘাটতিতেও বিশাল শক্তি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.8.4.t001', pg_temp.tid('phy2', 8, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.8.4.t001","topic":4,"level":3,"vars":{"T":{"set":[3000,5800,6000,10000]}},"variants":[{"stems":["একটি তারার পৃষ্ঠের তাপমাত্রা {T} K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)"],"answer":"2.9e-3/T*1e9","format":"r0","positive":true,"distractors":[{"expr":"2.9e-3*T*1e9/1e7","why":"λmax = b/T।"},{"expr":"2.9e-3/T*1e6","why":"m → nm (10⁹)।"},{"expr":"2.9e-3/T*1e9*2","why":"λmax T = b।"}],"solution":["λmax = 2.9×10⁻³/{T}।","≈ {=2.9e-3/T*1e9|r0} nm।"],"unit":"nm"}],"concept":["গরম তারা নীলাভ, ঠান্ডা তারা লালচে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1740 nm"},{"key":"b","text":"483 nm"},{"key":"c","text":"242 nm"},{"key":"d","text":"967 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = 2.9×10⁻³/6000।
≈ 483 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax = b/T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λmax T = b।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"145 nm"},{"key":"b","text":"290 nm"},{"key":"c","text":"580 nm"},{"key":"d","text":"2900 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = 2.9×10⁻³/10000।
≈ 290 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** λmax T = b।
- **ঘ:** λmax = b/T।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"483 nm"},{"key":"b","text":"1740 nm"},{"key":"c","text":"242 nm"},{"key":"d","text":"967 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmax = 2.9×10⁻³/6000।
≈ 483 nm।

অন্যগুলো কেন নয়:
- **খ:** λmax = b/T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λmax T = b।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"500 nm"},{"key":"b","text":"1682 nm"},{"key":"c","text":"1000 nm"},{"key":"d","text":"1 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmax = 2.9×10⁻³/5800।
≈ 500 nm।

অন্যগুলো কেন নয়:
- **খ:** λmax = b/T।
- **গ:** λmax T = b।
- **ঘ:** m → nm (10⁹)।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1000 nm"},{"key":"b","text":"500 nm"},{"key":"c","text":"1682 nm"},{"key":"d","text":"1 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = 2.9×10⁻³/5800।
≈ 500 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **গ:** λmax = b/T।
- **ঘ:** m → nm (10⁹)।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"967 nm"},{"key":"b","text":"483 nm"},{"key":"c","text":"242 nm"},{"key":"d","text":"1740 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = 2.9×10⁻³/6000।
≈ 483 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **গ:** A common slip value — recheck each step.
- **ঘ:** λmax = b/T।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"580 nm"},{"key":"b","text":"2900 nm"},{"key":"c","text":"145 nm"},{"key":"d","text":"290 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmax = 2.9×10⁻³/10000।
≈ 290 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **খ:** λmax = b/T।
- **গ:** A common slip value — recheck each step.

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"967 nm"},{"key":"b","text":"242 nm"},{"key":"c","text":"483 nm"},{"key":"d","text":"1740 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 6000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmax = 2.9×10⁻³/6000।
≈ 483 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **খ:** A common slip value — recheck each step.
- **ঘ:** λmax = b/T।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1000 nm"},{"key":"b","text":"1 nm"},{"key":"c","text":"500 nm"},{"key":"d","text":"1682 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 5800 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmax = 2.9×10⁻³/5800।
≈ 500 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **খ:** m → nm (10⁹)।
- **ঘ:** λmax = b/T।

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"580 nm"},{"key":"b","text":"290 nm"},{"key":"c","text":"2900 nm"},{"key":"d","text":"145 nm"}]$j$::jsonb, 'engine:AP2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 8, 4) and not exists (select 1 from questions x where x.body = $j$একটি তারার পৃষ্ঠের তাপমাত্রা 10000 K। কত nm তরঙ্গদৈর্ঘ্যে এটি সর্বোচ্চ বিকিরণ করে? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = 2.9×10⁻³/10000।
≈ 290 nm।

অন্যগুলো কেন নয়:
- **ক:** λmax T = b।
- **গ:** λmax = b/T।
- **ঘ:** A common slip value — recheck each step.

> গরম তারা নীলাভ, ঠান্ডা তারা লালচে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.2.t001', pg_temp.tid('phy2', 9, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.2.t001","topic":2,"level":3,"vars":{"n1":{"set":[1,2,3]},"dn":{"set":[1,2,3]}},"variants":[{"stems":["হাইড্রোজেন পরমাণুতে ইলেকট্রন n = {=n1+dn|int} থেকে n = {n1} কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)"],"answer":"1e9/(1.097e7*(1/(n1*n1) - 1/((n1 + dn)*(n1 + dn))))","format":"r1","positive":true,"distractors":[{"expr":"1e9/(1.097e7*(1/n1 - 1/(n1 + dn)))","why":"কক্ষ সংখ্যার বর্গ লাগবে।"},{"expr":"1.097e7*(1/(n1*n1) - 1/((n1 + dn)*(n1 + dn)))/1e9*1e9","why":"1/λ বের করে উল্টাও।"},{"expr":"1e9/(1.097e7*(1/(n1*n1) + 1/((n1 + dn)*(n1 + dn))))","why":"পার্থক্য নাও।"}],"solution":["1/λ = R(1/{n1}² − 1/{=n1+dn|int}²)।","λ ≈ {=1e9/(1.097e7*(1/(n1*n1) - 1/((n1 + dn)*(n1 + dn))))|r1} nm।"],"unit":"nm"}],"concept":["n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 6 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"914166.7 nm"},{"key":"b","text":"656.3 nm"},{"key":"c","text":"1093.9 nm"},{"key":"d","text":"546.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 6 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/λ = R(1/3² − 1/6²)।
λ ≈ 1093.9 nm।

অন্যগুলো কেন নয়:
- **ক:** 1/λ বের করে উল্টাও।
- **খ:** পার্থক্য নাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"434.1 nm"},{"key":"b","text":"314.3 nm"},{"key":"c","text":"2303700 nm"},{"key":"d","text":"303.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/λ = R(1/2² − 1/5²)।
λ ≈ 434.1 nm।

অন্যগুলো কেন নয়:
- **খ:** পার্থক্য নাও।
- **গ:** 1/λ বের করে উল্টাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"314.3 nm"},{"key":"b","text":"434.1 nm"},{"key":"c","text":"303.9 nm"},{"key":"d","text":"2303700 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/λ = R(1/2² − 1/5²)।
λ ≈ 434.1 nm।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য নাও।
- **গ:** কক্ষ সংখ্যার বর্গ লাগবে।
- **ঘ:** 1/λ বের করে উল্টাও।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 4 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"97.2 nm"},{"key":"b","text":"121.5 nm"},{"key":"c","text":"194.5 nm"},{"key":"d","text":"85.8 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 4 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/λ = R(1/1² − 1/4²)।
λ ≈ 97.2 nm।

অন্যগুলো কেন নয়:
- **খ:** কক্ষ সংখ্যার বর্গ লাগবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পার্থক্য নাও।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 4 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"525.1 nm"},{"key":"b","text":"1875.2 nm"},{"key":"c","text":"533263.9 nm"},{"key":"d","text":"1093.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 4 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/λ = R(1/3² − 1/4²)।
λ ≈ 1875.2 nm।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য নাও।
- **গ:** 1/λ বের করে উল্টাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 3 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9751111.1 nm"},{"key":"b","text":"82 nm"},{"key":"c","text":"102.6 nm"},{"key":"d","text":"136.7 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 3 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/λ = R(1/1² − 1/3²)।
λ ≈ 102.6 nm।

অন্যগুলো কেন নয়:
- **ক:** 1/λ বের করে উল্টাও।
- **খ:** পার্থক্য নাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"434.1 nm"},{"key":"b","text":"2303700 nm"},{"key":"c","text":"314.3 nm"},{"key":"d","text":"303.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 2 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/λ = R(1/2² − 1/5²)।
λ ≈ 434.1 nm।

অন্যগুলো কেন নয়:
- **খ:** 1/λ বের করে উল্টাও।
- **গ:** পার্থক্য নাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 2 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"182.3 nm"},{"key":"b","text":"121.5 nm"},{"key":"c","text":"8227500 nm"},{"key":"d","text":"72.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 2 থেকে n = 1 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/λ = R(1/1² − 1/2²)।
λ ≈ 121.5 nm।

অন্যগুলো কেন নয়:
- **ক:** কক্ষ সংখ্যার বর্গ লাগবে।
- **গ:** 1/λ বের করে উল্টাও।
- **ঘ:** পার্থক্য নাও।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 6 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"914166.7 nm"},{"key":"b","text":"1093.9 nm"},{"key":"c","text":"656.3 nm"},{"key":"d","text":"546.9 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 6 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/λ = R(1/3² − 1/6²)।
λ ≈ 1093.9 nm।

অন্যগুলো কেন নয়:
- **ক:** 1/λ বের করে উল্টাও।
- **গ:** পার্থক্য নাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"603.2 nm"},{"key":"b","text":"1281.9 nm"},{"key":"c","text":"780088.9 nm"},{"key":"d","text":"683.7 nm"}]$j$::jsonb, 'engine:AP2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 2) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুতে ইলেকট্রন n = 5 থেকে n = 3 কক্ষে নামলে নিঃসৃত আলোর তরঙ্গদৈর্ঘ্য কত nm? (R = 1.097×10⁷ m⁻¹)$j$ and x.source_note = 'engine:AP2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/λ = R(1/3² − 1/5²)।
λ ≈ 1281.9 nm।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য নাও।
- **গ:** 1/λ বের করে উল্টাও।
- **ঘ:** কক্ষ সংখ্যার বর্গ লাগবে।

> n₁ = 1 লাইম্যান (UV), 2 বামার (দৃশ্যমান), 3 পাশেন (IR)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.1.t001', pg_temp.tid('phy2', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.1.t001","topic":1,"level":3,"vars":{"n1":{"set":[1,2]},"n2":{"set":[3,4,5]}},"variants":[{"stems":["হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = {n1} থেকে n = {n2} কক্ষে তুলতে কত eV শক্তি লাগবে?"],"answer":"13.6*(1/(n1*n1) - 1/(n2*n2))","format":"r2","positive":true,"distractors":[{"expr":"13.6*(1/n1 - 1/n2)","why":"Eₙ ∝ 1/n²।"},{"expr":"13.6/(n2*n2)","why":"দুই কক্ষের শক্তির পার্থক্য।"},{"expr":"13.6*(1/(n1*n1) + 1/(n2*n2))","why":"পার্থক্য, যোগ নয়।"}],"solution":["ΔE = 13.6(1/{n1}² − 1/{n2}²)।","≈ {=13.6*(1/(n1*n1) - 1/(n2*n2))|r2} eV।"],"unit":"eV"}],"concept":["উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.75 eV"},{"key":"b","text":"0.85 eV"},{"key":"c","text":"14.45 eV"},{"key":"d","text":"10.2 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/1² − 1/4²)।
≈ 12.75 eV।

অন্যগুলো কেন নয়:
- **খ:** দুই কক্ষের শক্তির পার্থক্য।
- **গ:** পার্থক্য, যোগ নয়।
- **ঘ:** Eₙ ∝ 1/n²।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.4 eV"},{"key":"b","text":"4.25 eV"},{"key":"c","text":"2.55 eV"},{"key":"d","text":"0.85 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/2² − 1/4²)।
≈ 2.55 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ ∝ 1/n²।
- **খ:** পার্থক্য, যোগ নয়।
- **ঘ:** দুই কক্ষের শক্তির পার্থক্য।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.08 eV"},{"key":"b","text":"3.94 eV"},{"key":"c","text":"2.86 eV"},{"key":"d","text":"0.54 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/2² − 1/5²)।
≈ 2.86 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ ∝ 1/n²।
- **খ:** পার্থক্য, যোগ নয়।
- **ঘ:** দুই কক্ষের শক্তির পার্থক্য।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.11 eV"},{"key":"b","text":"12.09 eV"},{"key":"c","text":"1.51 eV"},{"key":"d","text":"9.07 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/1² − 1/3²)।
≈ 12.09 eV।

অন্যগুলো কেন নয়:
- **ক:** পার্থক্য, যোগ নয়।
- **গ:** দুই কক্ষের শক্তির পার্থক্য।
- **ঘ:** Eₙ ∝ 1/n²।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.51 eV"},{"key":"b","text":"4.91 eV"},{"key":"c","text":"1.89 eV"},{"key":"d","text":"2.27 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/2² − 1/3²)।
≈ 1.89 eV।

অন্যগুলো কেন নয়:
- **ক:** দুই কক্ষের শক্তির পার্থক্য।
- **খ:** পার্থক্য, যোগ নয়।
- **ঘ:** Eₙ ∝ 1/n²।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.07 eV"},{"key":"b","text":"1.51 eV"},{"key":"c","text":"12.09 eV"},{"key":"d","text":"15.11 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/1² − 1/3²)।
≈ 12.09 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ ∝ 1/n²।
- **খ:** দুই কক্ষের শক্তির পার্থক্য।
- **ঘ:** পার্থক্য, যোগ নয়।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.86 eV"},{"key":"b","text":"3.94 eV"},{"key":"c","text":"4.08 eV"},{"key":"d","text":"0.54 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/2² − 1/5²)।
≈ 2.86 eV।

অন্যগুলো কেন নয়:
- **খ:** পার্থক্য, যোগ নয়।
- **গ:** Eₙ ∝ 1/n²।
- **ঘ:** দুই কক্ষের শক্তির পার্থক্য।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.2 eV"},{"key":"b","text":"0.85 eV"},{"key":"c","text":"12.75 eV"},{"key":"d","text":"14.45 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 4 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔE = 13.6(1/1² − 1/4²)।
≈ 12.75 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ ∝ 1/n²।
- **খ:** দুই কক্ষের শক্তির পার্থক্য।
- **ঘ:** পার্থক্য, যোগ নয়।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.06 eV"},{"key":"b","text":"0.54 eV"},{"key":"c","text":"14.14 eV"},{"key":"d","text":"10.88 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 1 থেকে n = 5 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔE = 13.6(1/1² − 1/5²)।
≈ 13.06 eV।

অন্যগুলো কেন নয়:
- **খ:** দুই কক্ষের শক্তির পার্থক্য।
- **গ:** পার্থক্য, যোগ নয়।
- **ঘ:** Eₙ ∝ 1/n²।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.27 eV"},{"key":"b","text":"1.89 eV"},{"key":"c","text":"1.51 eV"},{"key":"d","text":"4.91 eV"}]$j$::jsonb, 'engine:AP2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 1) and not exists (select 1 from questions x where x.body = $j$হাইড্রোজেন পরমাণুর ইলেকট্রনকে n = 2 থেকে n = 3 কক্ষে তুলতে কত eV শক্তি লাগবে?$j$ and x.source_note = 'engine:AP2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔE = 13.6(1/2² − 1/3²)।
≈ 1.89 eV।

অন্যগুলো কেন নয়:
- **ক:** Eₙ ∝ 1/n²।
- **গ:** দুই কক্ষের শক্তির পার্থক্য।
- **ঘ:** পার্থক্য, যোগ নয়।

> উচ্চ কক্ষে শক্তির ব্যবধান কমে আসে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.4.t001', pg_temp.tid('phy2', 9, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.4.t001","topic":4,"level":3,"vars":{"T":{"set":[2,5,8]},"k":{"set":[3,4,5]}},"variants":[{"stems":["একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু {T} দিন। {=k*T|int} দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?"],"answer":"100/2^k","format":"r2","positive":true,"distractors":[{"expr":"100/(2*k)","why":"প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।"},{"expr":"100 - 100/2^k","why":"এটা ক্ষয়প্রাপ্ত অংশ।"},{"expr":"100/k","why":"সূচকীয় ক্ষয়।"}],"solution":["অর্ধায়ু সংখ্যা = {=k*T|int}/{T} = {k}।","অবশিষ্ট = 100 ÷ (2-এর ঘাত {k}) = {=100/2^k|r2}%।"],"unit":"%"}],"concept":["N = N₀(½)^(t/T½)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 8 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 %"},{"key":"b","text":"25 %"},{"key":"c","text":"6.25 %"},{"key":"d","text":"93.75 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 8 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 8/2 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **ক:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **খ:** সূচকীয় ক্ষয়।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 8 দিন। 32 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.25 %"},{"key":"b","text":"12.5 %"},{"key":"c","text":"93.75 %"},{"key":"d","text":"25 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 8 দিন। 32 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 32/8 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **গ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **ঘ:** সূচকীয় ক্ষয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"87.5 %"},{"key":"b","text":"33.33 %"},{"key":"c","text":"12.5 %"},{"key":"d","text":"16.67 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 6 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 6/2 = 3।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 3) = 12.5%।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষয়প্রাপ্ত অংশ।
- **খ:** সূচকীয় ক্ষয়।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 25 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 %"},{"key":"b","text":"3.13 %"},{"key":"c","text":"10 %"},{"key":"d","text":"96.88 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 25 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 25/5 = 5।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 5) = 3.13%।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয় ক্ষয়।
- **গ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **ঘ:** এটা ক্ষয়প্রাপ্ত অংশ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 20 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"93.75 %"},{"key":"b","text":"12.5 %"},{"key":"c","text":"25 %"},{"key":"d","text":"6.25 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 20 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 20/5 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষয়প্রাপ্ত অংশ।
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **গ:** সূচকীয় ক্ষয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 8 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 %"},{"key":"b","text":"93.75 %"},{"key":"c","text":"6.25 %"},{"key":"d","text":"25 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 8 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 8/2 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **ক:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **ঘ:** সূচকীয় ক্ষয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 8 দিন। 32 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.25 %"},{"key":"b","text":"25 %"},{"key":"c","text":"93.75 %"},{"key":"d","text":"12.5 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 8 দিন। 32 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 32/8 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **খ:** সূচকীয় ক্ষয়।
- **গ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 10 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.13 %"},{"key":"b","text":"96.88 %"},{"key":"c","text":"10 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 2 দিন। 10 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 10/2 = 5।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 5) = 3.13%।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **ঘ:** সূচকীয় ক্ষয়।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 20 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.25 %"},{"key":"b","text":"93.75 %"},{"key":"c","text":"25 %"},{"key":"d","text":"12.5 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 20 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 20/5 = 4।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 4) = 6.25%।

অন্যগুলো কেন নয়:
- **খ:** এটা ক্ষয়প্রাপ্ত অংশ।
- **গ:** সূচকীয় ক্ষয়।
- **ঘ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।

> N = N₀(½)^(t/T½)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 15 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"87.5 %"},{"key":"b","text":"16.67 %"},{"key":"c","text":"12.5 %"},{"key":"d","text":"33.33 %"}]$j$::jsonb, 'engine:AP2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু 5 দিন। 15 দিন পর মূল পরিমাণের শতকরা কত অবশিষ্ট থাকবে?$j$ and x.source_note = 'engine:AP2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অর্ধায়ু সংখ্যা = 15/5 = 3।
অবশিষ্ট = 100 ÷ (2-এর ঘাত 3) = 12.5%।

অন্যগুলো কেন নয়:
- **ক:** এটা ক্ষয়প্রাপ্ত অংশ।
- **খ:** প্রতি অর্ধায়ুতে অর্ধেক — 2ⁿ।
- **ঘ:** সূচকীয় ক্ষয়।

> N = N₀(½)^(t/T½)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.4.t002', pg_temp.tid('phy2', 9, 4), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.4.t002","topic":4,"level":4,"vars":{"f":{"set":[25,12.5,6.25]},"T":{"set":[5730]}},"variants":[{"stems":["একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের {f}%। কাঠটির বয়স কত বছর? (অর্ধায়ু {T} বছর)"],"answer":"T*lg(100/f)/lg(2)","format":"r0","positive":true,"distractors":[{"expr":"T*100/f","why":"সূচকীয়: t = T × log₂(N₀/N)।"},{"expr":"T*lg(100/f)","why":"log₂ নিতে lg2 দিয়ে ভাগ।"},{"expr":"T*(100 - f)/50","why":"রৈখিক নয়।"}],"solution":["N/N₀ = (½)^(t/T) → t = T log₂(100/{f})।","= {T} × {=lg(100/f)/lg(2)|r0} = {=T*lg(100/f)/lg(2)|r0} বছর।"],"unit":"বছর"}],"concept":["কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6900 বছর"},{"key":"b","text":"91680 বছর"},{"key":"c","text":"22920 বছর"},{"key":"d","text":"10744 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/6.25)।
= 5730 × 4 = 22920 বছর।

অন্যগুলো কেন নয়:
- **ক:** log₂ নিতে lg2 দিয়ে ভাগ।
- **খ:** সূচকীয়: t = T × log₂(N₀/N)।
- **ঘ:** রৈখিক নয়।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"3450 বছর"},{"key":"b","text":"22920 বছর"},{"key":"c","text":"8595 বছর"},{"key":"d","text":"11460 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/25)।
= 5730 × 2 = 11460 বছর।

অন্যগুলো কেন নয়:
- **ক:** log₂ নিতে lg2 দিয়ে ভাগ।
- **খ:** সূচকীয়: t = T × log₂(N₀/N)।
- **গ:** রৈখিক নয়।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10744 বছর"},{"key":"b","text":"22920 বছর"},{"key":"c","text":"91680 বছর"},{"key":"d","text":"6900 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/6.25)।
= 5730 × 4 = 22920 বছর।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক নয়।
- **গ:** সূচকীয়: t = T × log₂(N₀/N)।
- **ঘ:** log₂ নিতে lg2 দিয়ে ভাগ।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"91680 বছর"},{"key":"b","text":"6900 বছর"},{"key":"c","text":"22920 বছর"},{"key":"d","text":"10744 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/6.25)।
= 5730 × 4 = 22920 বছর।

অন্যগুলো কেন নয়:
- **ক:** সূচকীয়: t = T × log₂(N₀/N)।
- **খ:** log₂ নিতে lg2 দিয়ে ভাগ।
- **ঘ:** রৈখিক নয়।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10744 বছর"},{"key":"b","text":"6900 বছর"},{"key":"c","text":"22920 বছর"},{"key":"d","text":"91680 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 6.25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/6.25)।
= 5730 × 4 = 22920 বছর।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক নয়।
- **খ:** log₂ নিতে lg2 দিয়ে ভাগ।
- **ঘ:** সূচকীয়: t = T × log₂(N₀/N)।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 12.5%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"10028 বছর"},{"key":"b","text":"45840 বছর"},{"key":"c","text":"5175 বছর"},{"key":"d","text":"17190 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 12.5%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/12.5)।
= 5730 × 3 = 17190 বছর।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক নয়।
- **খ:** সূচকীয়: t = T × log₂(N₀/N)।
- **গ:** log₂ নিতে lg2 দিয়ে ভাগ।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"11460 বছর"},{"key":"b","text":"22920 বছর"},{"key":"c","text":"8595 বছর"},{"key":"d","text":"3450 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/25)।
= 5730 × 2 = 11460 বছর।

অন্যগুলো কেন নয়:
- **খ:** সূচকীয়: t = T × log₂(N₀/N)।
- **গ:** রৈখিক নয়।
- **ঘ:** log₂ নিতে lg2 দিয়ে ভাগ।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8595 বছর"},{"key":"b","text":"3450 বছর"},{"key":"c","text":"11460 বছর"},{"key":"d","text":"22920 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/25)।
= 5730 × 2 = 11460 বছর।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক নয়।
- **খ:** log₂ নিতে lg2 দিয়ে ভাগ।
- **ঘ:** সূচকীয়: t = T × log₂(N₀/N)।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"11460 বছর"},{"key":"b","text":"8595 বছর"},{"key":"c","text":"3450 বছর"},{"key":"d","text":"22920 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/25)।
= 5730 × 2 = 11460 বছর।

অন্যগুলো কেন নয়:
- **খ:** রৈখিক নয়।
- **গ:** log₂ নিতে lg2 দিয়ে ভাগ।
- **ঘ:** সূচকীয়: t = T × log₂(N₀/N)।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"8595 বছর"},{"key":"b","text":"22920 বছর"},{"key":"c","text":"3450 বছর"},{"key":"d","text":"11460 বছর"}]$j$::jsonb, 'engine:AP2.9.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 4) and not exists (select 1 from questions x where x.body = $j$একটি প্রাচীন কাঠের নমুনায় C-14 এর পরিমাণ জীবন্ত গাছের 25%। কাঠটির বয়স কত বছর? (অর্ধায়ু 5730 বছর)$j$ and x.source_note = 'engine:AP2.9.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N/N₀ = (½)^(t/T) → t = T log₂(100/25)।
= 5730 × 2 = 11460 বছর।

অন্যগুলো কেন নয়:
- **ক:** রৈখিক নয়।
- **খ:** সূচকীয়: t = T × log₂(N₀/N)।
- **গ:** log₂ নিতে lg2 দিয়ে ভাগ।

> কার্বন ডেটিং জীবিত বস্তুর জন্য, ~50000 বছর পর্যন্ত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.5.t001', pg_temp.tid('phy2', 9, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.5.t001","topic":5,"level":3,"vars":{"dm":{"set":[0.0304,0.0989,0.5]},"A":{"set":[4,12,56]}},"variants":[{"stems":["একটি নিউক্লিয়াসের ভর ত্রুটি {dm} u এবং নিউক্লিয়ন সংখ্যা {A}। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?"],"answer":"dm*931.5/A","format":"r2","positive":true,"distractors":[{"expr":"dm*931.5","why":"এটা মোট বন্ধন শক্তি।"},{"expr":"dm/A","why":"931.5 দিয়ে গুণ।"},{"expr":"dm*931.5*A","why":"A দিয়ে ভাগ।"}],"solution":["মোট বন্ধন শক্তি = {dm}×931.5 ≈ {=dm*931.5|r2} MeV।","প্রতি নিউক্লিয়নে ≈ {=dm*931.5/A|r2} MeV।"],"unit":"MeV"}],"concept":["প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 MeV"},{"key":"b","text":"8.32 MeV"},{"key":"c","text":"465.75 MeV"},{"key":"d","text":"26082 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 8.32 MeV।

অন্যগুলো কেন নয়:
- **ক:** 931.5 দিয়ে গুণ।
- **গ:** এটা মোট বন্ধন শক্তি।
- **ঘ:** A দিয়ে ভাগ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.32 MeV"},{"key":"b","text":"465.75 MeV"},{"key":"c","text":"0.01 MeV"},{"key":"d","text":"26082 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 8.32 MeV।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট বন্ধন শক্তি।
- **গ:** 931.5 দিয়ে গুণ।
- **ঘ:** A দিয়ে ভাগ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5589 MeV"},{"key":"b","text":"38.81 MeV"},{"key":"c","text":"0.04 MeV"},{"key":"d","text":"465.75 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 38.81 MeV।

অন্যগুলো কেন নয়:
- **ক:** A দিয়ে ভাগ।
- **গ:** 931.5 দিয়ে গুণ।
- **ঘ:** এটা মোট বন্ধন শক্তি।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.04 MeV"},{"key":"b","text":"5589 MeV"},{"key":"c","text":"38.81 MeV"},{"key":"d","text":"465.75 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 38.81 MeV।

অন্যগুলো কেন নয়:
- **ক:** 931.5 দিয়ে গুণ।
- **খ:** A দিয়ে ভাগ।
- **ঘ:** এটা মোট বন্ধন শক্তি।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5589 MeV"},{"key":"b","text":"0.04 MeV"},{"key":"c","text":"465.75 MeV"},{"key":"d","text":"38.81 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 38.81 MeV।

অন্যগুলো কেন নয়:
- **ক:** A দিয়ে ভাগ।
- **খ:** 931.5 দিয়ে গুণ।
- **গ:** এটা মোট বন্ধন শক্তি।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"465.75 MeV"},{"key":"b","text":"1863 MeV"},{"key":"c","text":"116.44 MeV"},{"key":"d","text":"0.13 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 116.44 MeV।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট বন্ধন শক্তি।
- **খ:** A দিয়ে ভাগ।
- **ঘ:** 931.5 দিয়ে গুণ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"465.75 MeV"},{"key":"b","text":"1863 MeV"},{"key":"c","text":"0.13 MeV"},{"key":"d","text":"116.44 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 116.44 MeV।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট বন্ধন শক্তি।
- **খ:** A দিয়ে ভাগ।
- **গ:** 931.5 দিয়ে গুণ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"38.81 MeV"},{"key":"b","text":"465.75 MeV"},{"key":"c","text":"5589 MeV"},{"key":"d","text":"0.04 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 12। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 38.81 MeV।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট বন্ধন শক্তি।
- **গ:** A দিয়ে ভাগ।
- **ঘ:** 931.5 দিয়ে গুণ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"26082 MeV"},{"key":"b","text":"8.32 MeV"},{"key":"c","text":"465.75 MeV"},{"key":"d","text":"0.01 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 56। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 8.32 MeV।

অন্যগুলো কেন নয়:
- **ক:** A দিয়ে ভাগ।
- **গ:** এটা মোট বন্ধন শক্তি।
- **ঘ:** 931.5 দিয়ে গুণ।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1863 MeV"},{"key":"b","text":"0.13 MeV"},{"key":"c","text":"465.75 MeV"},{"key":"d","text":"116.44 MeV"}]$j$::jsonb, 'engine:AP2.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি নিউক্লিয়াসের ভর ত্রুটি 0.5 u এবং নিউক্লিয়ন সংখ্যা 4। প্রতি নিউক্লিয়নে বন্ধন শক্তি কত MeV?$j$ and x.source_note = 'engine:AP2.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মোট বন্ধন শক্তি = 0.5×931.5 ≈ 465.75 MeV।
প্রতি নিউক্লিয়নে ≈ 116.44 MeV।

অন্যগুলো কেন নয়:
- **ক:** A দিয়ে ভাগ।
- **খ:** 931.5 দিয়ে গুণ।
- **গ:** এটা মোট বন্ধন শক্তি।

> প্রতি নিউক্লিয়নে বন্ধন শক্তি বেশি মানে বেশি স্থিতিশীল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.9.3.t001', pg_temp.tid('phy2', 9, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.9.3.t001","topic":3,"level":3,"vars":{"V":{"set":[20,30,40,50]}},"variants":[{"stems":["{V} kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)"],"answer":"1240/(V*1000)*1000","format":"r1","positive":true,"distractors":[{"expr":"1240/V","why":"kV → V।"},{"expr":"1240/(V*1000)","why":"nm → pm (×1000)।"},{"expr":"1240*V/1000","why":"λmin = hc/eV।"}],"solution":["λmin = 1240/({V}×10³) nm।","≈ {=1240/(V*1000)*1000|r1} pm।"],"unit":"pm"}],"concept":["বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.8 pm"},{"key":"b","text":"12.4 pm"},{"key":"c","text":"49.6 pm"},{"key":"d","text":"62 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λmin = hc/eV।

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.8 pm"},{"key":"b","text":"62 pm"},{"key":"c","text":"12.4 pm"},{"key":"d","text":"49.6 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **খ:** λmin = hc/eV।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.5 pm"},{"key":"b","text":"62 pm"},{"key":"c","text":"49.6 pm"},{"key":"d","text":"31 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$40 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmin = 1240/(40×10³) nm।
≈ 31 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** λmin = hc/eV।

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"41.3 pm"},{"key":"b","text":"20.7 pm"},{"key":"c","text":"37.2 pm"},{"key":"d","text":"82.7 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$30 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmin = 1240/(30×10³) nm।
≈ 41.3 pm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** λmin = hc/eV।
- **ঘ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.4 pm"},{"key":"b","text":"24.8 pm"},{"key":"c","text":"62 pm"},{"key":"d","text":"49.6 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** λmin = hc/eV।
- **ঘ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"62 pm"},{"key":"b","text":"24.8 pm"},{"key":"c","text":"12.4 pm"},{"key":"d","text":"49.6 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** λmin = hc/eV।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.2 pm"},{"key":"b","text":"41.3 pm"},{"key":"c","text":"82.7 pm"},{"key":"d","text":"20.7 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$30 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmin = 1240/(30×10³) nm।
≈ 41.3 pm।

অন্যগুলো কেন নয়:
- **ক:** λmin = hc/eV।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"49.6 pm"},{"key":"b","text":"62 pm"},{"key":"c","text":"12.4 pm"},{"key":"d","text":"24.8 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λmin = hc/eV।
- **গ:** A common slip value — recheck each step.

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.4 pm"},{"key":"b","text":"49.6 pm"},{"key":"c","text":"24.8 pm"},{"key":"d","text":"62 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$50 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmin = 1240/(50×10³) nm।
≈ 24.8 pm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** λmin = hc/eV।

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.8 pm"},{"key":"b","text":"124 pm"},{"key":"c","text":"62 pm"},{"key":"d","text":"0.1 pm"}]$j$::jsonb, 'engine:AP2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 9, 3) and not exists (select 1 from questions x where x.body = $j$20 kV বিভবে চালিত এক্স-রে নলে উৎপন্ন এক্স-রের ন্যূনতম তরঙ্গদৈর্ঘ্য কত pm? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmin = 1240/(20×10³) nm।
≈ 62 pm।

অন্যগুলো কেন নয়:
- **ক:** λmin = hc/eV।
- **খ:** A common slip value — recheck each step.
- **ঘ:** nm → pm (×1000)।

> বিভব বাড়ালে এক্স-রে আরও ভেদনক্ষম।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.4.t001', pg_temp.tid('phy2', 10, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.10.4.t001","topic":4,"level":3,"vars":{"a":{"set":[0.95,0.98,0.99,0.995]}},"variants":[{"stems":["একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = {a}। সাধারণ নিঃসারক প্রবাহ লাভ β কত?"],"answer":"a/(1 - a)","format":"r1","positive":true,"distractors":[{"expr":"(1 - a)/a","why":"β = α/(1 − α)।"},{"expr":"1/(1 - a)","why":"লবে α।"},{"expr":"a/(1 + a)","why":"হরে 1 − α।"}],"solution":["β = α/(1 − α) = {a}/(1 − {a})।","≈ {=a/(1 - a)|r1}।"]}],"concept":["α সামান্য বদলালে β অনেক বদলায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.98। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"50"},{"key":"c","text":"98"},{"key":"d","text":"49"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.98। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.98/(1 − 0.98)।
≈ 49।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 − α।
- **খ:** লবে α।
- **গ:** A common slip value — recheck each step.

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1"},{"key":"b","text":"0.5"},{"key":"c","text":"20"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.95/(1 − 0.95)।
≈ 19।

অন্যগুলো কেন নয়:
- **ক:** β = α/(1 − α)।
- **খ:** হরে 1 − α।
- **গ:** লবে α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"20"},{"key":"c","text":"19"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.95/(1 − 0.95)।
≈ 19।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 − α।
- **খ:** লবে α।
- **ঘ:** β = α/(1 − α)।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"198"},{"key":"b","text":"100"},{"key":"c","text":"99"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.99/(1 − 0.99)।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লবে α।
- **ঘ:** হরে 1 − α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"0.1"},{"key":"c","text":"20"},{"key":"d","text":"19"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$β = α/(1 − α) = 0.95/(1 − 0.95)।
≈ 19।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 − α।
- **খ:** β = α/(1 − α)।
- **গ:** লবে α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100"},{"key":"b","text":"99"},{"key":"c","text":"0.5"},{"key":"d","text":"198"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = α/(1 − α) = 0.99/(1 − 0.99)।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** লবে α।
- **গ:** হরে 1 − α।
- **ঘ:** A common slip value — recheck each step.

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"99"},{"key":"c","text":"100"},{"key":"d","text":"198"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = α/(1 − α) = 0.99/(1 − 0.99)।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** হরে 1 − α।
- **গ:** লবে α।
- **ঘ:** A common slip value — recheck each step.

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100"},{"key":"b","text":"198"},{"key":"c","text":"99"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$β = α/(1 − α) = 0.99/(1 − 0.99)।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** লবে α।
- **খ:** A common slip value — recheck each step.
- **ঘ:** হরে 1 − α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"198"},{"key":"b","text":"99"},{"key":"c","text":"100"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.99। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$β = α/(1 − α) = 0.99/(1 − 0.99)।
≈ 99।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** লবে α।
- **ঘ:** হরে 1 − α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"19"},{"key":"b","text":"0.1"},{"key":"c","text":"20"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:AP2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরের সাধারণ ভূমি প্রবাহ লাভ α = 0.95। সাধারণ নিঃসারক প্রবাহ লাভ β কত?$j$ and x.source_note = 'engine:AP2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$β = α/(1 − α) = 0.95/(1 − 0.95)।
≈ 19।

অন্যগুলো কেন নয়:
- **খ:** β = α/(1 − α)।
- **গ:** লবে α।
- **ঘ:** হরে 1 − α।

> α সামান্য বদলালে β অনেক বদলায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.4.t002', pg_temp.tid('phy2', 10, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.10.4.t002","topic":4,"level":3,"vars":{"IB":{"set":[10,20,40]},"b":{"set":[50,100,150]}},"variants":[{"stems":["একটি ট্রানজিস্টরে ভূমি প্রবাহ {IB} μA ও β = {b}। নিঃসারক প্রবাহ কত mA?"],"answer":"IB*(b + 1)/1000","format":"r2","positive":true,"distractors":[{"expr":"IB*b/1000","why":"এটা সংগ্রাহক প্রবাহ।"},{"expr":"IB*(b - 1)/1000","why":"I_E = I_B + I_C।"},{"expr":"IB*(b + 1)","why":"μA → mA।"}],"solution":["I_C = βI_B = {=IB*b/1000|r2} mA।","I_E = I_B + I_C = {=IB*(b + 1)/1000|r2} mA।"],"unit":"mA"}],"concept":["I_E = I_B + I_C সবসময়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.02 mA"},{"key":"b","text":"2 mA"},{"key":"c","text":"1.98 mA"},{"key":"d","text":"2020 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$I_C = βI_B = 2 mA।
I_E = I_B + I_C = 2.02 mA।

অন্যগুলো কেন নয়:
- **খ:** এটা সংগ্রাহক প্রবাহ।
- **গ:** I_E = I_B + I_C।
- **ঘ:** μA → mA।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1020 mA"},{"key":"b","text":"1 mA"},{"key":"c","text":"1.02 mA"},{"key":"d","text":"0.98 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$I_C = βI_B = 1 mA।
I_E = I_B + I_C = 1.02 mA।

অন্যগুলো কেন নয়:
- **ক:** μA → mA।
- **খ:** এটা সংগ্রাহক প্রবাহ।
- **ঘ:** I_E = I_B + I_C।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.98 mA"},{"key":"b","text":"2020 mA"},{"key":"c","text":"2 mA"},{"key":"d","text":"2.02 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I_C = βI_B = 2 mA।
I_E = I_B + I_C = 2.02 mA।

অন্যগুলো কেন নয়:
- **ক:** I_E = I_B + I_C।
- **খ:** μA → mA।
- **গ:** এটা সংগ্রাহক প্রবাহ।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 mA"},{"key":"b","text":"3020 mA"},{"key":"c","text":"2.98 mA"},{"key":"d","text":"3.02 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I_C = βI_B = 3 mA।
I_E = I_B + I_C = 3.02 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা সংগ্রাহক প্রবাহ।
- **খ:** μA → mA।
- **গ:** I_E = I_B + I_C।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 mA"},{"key":"b","text":"1020 mA"},{"key":"c","text":"0.98 mA"},{"key":"d","text":"1.02 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I_C = βI_B = 1 mA।
I_E = I_B + I_C = 1.02 mA।

অন্যগুলো কেন নয়:
- **ক:** এটা সংগ্রাহক প্রবাহ।
- **খ:** μA → mA।
- **গ:** I_E = I_B + I_C।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 10 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.49 mA"},{"key":"b","text":"0.51 mA"},{"key":"c","text":"510 mA"},{"key":"d","text":"0.5 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 10 μA ও β = 50। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I_C = βI_B = 0.5 mA।
I_E = I_B + I_C = 0.51 mA।

অন্যগুলো কেন নয়:
- **ক:** I_E = I_B + I_C।
- **গ:** μA → mA।
- **ঘ:** এটা সংগ্রাহক প্রবাহ।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3020 mA"},{"key":"b","text":"2.98 mA"},{"key":"c","text":"3 mA"},{"key":"d","text":"3.02 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I_C = βI_B = 3 mA।
I_E = I_B + I_C = 3.02 mA।

অন্যগুলো কেন নয়:
- **ক:** μA → mA।
- **খ:** I_E = I_B + I_C।
- **গ:** এটা সংগ্রাহক প্রবাহ।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 40 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.96 mA"},{"key":"b","text":"6.04 mA"},{"key":"c","text":"6 mA"},{"key":"d","text":"6040 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 40 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I_C = βI_B = 6 mA।
I_E = I_B + I_C = 6.04 mA।

অন্যগুলো কেন নয়:
- **ক:** I_E = I_B + I_C।
- **গ:** এটা সংগ্রাহক প্রবাহ।
- **ঘ:** μA → mA।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 10 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.99 mA"},{"key":"b","text":"1.01 mA"},{"key":"c","text":"1 mA"},{"key":"d","text":"1010 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 10 μA ও β = 100। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$I_C = βI_B = 1 mA।
I_E = I_B + I_C = 1.01 mA।

অন্যগুলো কেন নয়:
- **ক:** I_E = I_B + I_C।
- **গ:** এটা সংগ্রাহক প্রবাহ।
- **ঘ:** μA → mA।

> I_E = I_B + I_C সবসময়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3020 mA"},{"key":"b","text":"3 mA"},{"key":"c","text":"2.98 mA"},{"key":"d","text":"3.02 mA"}]$j$::jsonb, 'engine:AP2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি ট্রানজিস্টরে ভূমি প্রবাহ 20 μA ও β = 150। নিঃসারক প্রবাহ কত mA?$j$ and x.source_note = 'engine:AP2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$I_C = βI_B = 3 mA।
I_E = I_B + I_C = 3.02 mA।

অন্যগুলো কেন নয়:
- **ক:** μA → mA।
- **খ:** এটা সংগ্রাহক প্রবাহ।
- **গ:** I_E = I_B + I_C।

> I_E = I_B + I_C সবসময়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.3.t001', pg_temp.tid('phy2', 10, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.10.3.t001","topic":3,"level":3,"vars":{"V":{"set":[6,12,18,24]}},"variants":[{"stems":["{V} V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?"],"answer":"2*V*sqrt(2)/pi","format":"r2","positive":true,"distractors":[{"expr":"V*sqrt(2)/pi","why":"এটা অর্ধ-তরঙ্গে।"},{"expr":"2*V/pi","why":"আগে শীর্ষমান V₀ = √2 V_rms।"},{"expr":"V*sqrt(2)","why":"এটা শীর্ষমান।"}],"solution":["V₀ = √2 × {V} ≈ {=V*sqrt(2)|r2} V।","V_dc = 2V₀/π ≈ {=2*V*sqrt(2)/pi|r2} V।"],"unit":"V"}],"concept":["পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.1 V"},{"key":"b","text":"25.46 V"},{"key":"c","text":"16.21 V"},{"key":"d","text":"11.46 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₀ = √2 × 18 ≈ 25.46 V।
V_dc = 2V₀/π ≈ 16.21 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অর্ধ-তরঙ্গে।
- **খ:** এটা শীর্ষমান।
- **ঘ:** আগে শীর্ষমান V₀ = √2 V_rms।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.61 V"},{"key":"b","text":"15.28 V"},{"key":"c","text":"33.94 V"},{"key":"d","text":"10.8 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V₀ = √2 × 24 ≈ 33.94 V।
V_dc = 2V₀/π ≈ 21.61 V।

অন্যগুলো কেন নয়:
- **খ:** আগে শীর্ষমান V₀ = √2 V_rms।
- **গ:** এটা শীর্ষমান।
- **ঘ:** এটা অর্ধ-তরঙ্গে।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16.97 V"},{"key":"b","text":"5.4 V"},{"key":"c","text":"10.8 V"},{"key":"d","text":"7.64 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$12 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₀ = √2 × 12 ≈ 16.97 V।
V_dc = 2V₀/π ≈ 10.8 V।

অন্যগুলো কেন নয়:
- **ক:** এটা শীর্ষমান।
- **খ:** এটা অর্ধ-তরঙ্গে।
- **ঘ:** আগে শীর্ষমান V₀ = √2 V_rms।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.1 V"},{"key":"b","text":"25.46 V"},{"key":"c","text":"11.46 V"},{"key":"d","text":"16.21 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₀ = √2 × 18 ≈ 25.46 V।
V_dc = 2V₀/π ≈ 16.21 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অর্ধ-তরঙ্গে।
- **খ:** এটা শীর্ষমান।
- **গ:** আগে শীর্ষমান V₀ = √2 V_rms।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16.97 V"},{"key":"b","text":"5.4 V"},{"key":"c","text":"7.64 V"},{"key":"d","text":"10.8 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$12 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₀ = √2 × 12 ≈ 16.97 V।
V_dc = 2V₀/π ≈ 10.8 V।

অন্যগুলো কেন নয়:
- **ক:** এটা শীর্ষমান।
- **খ:** এটা অর্ধ-তরঙ্গে।
- **গ:** আগে শীর্ষমান V₀ = √2 V_rms।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.61 V"},{"key":"b","text":"15.28 V"},{"key":"c","text":"10.8 V"},{"key":"d","text":"33.94 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V₀ = √2 × 24 ≈ 33.94 V।
V_dc = 2V₀/π ≈ 21.61 V।

অন্যগুলো কেন নয়:
- **খ:** আগে শীর্ষমান V₀ = √2 V_rms।
- **গ:** এটা অর্ধ-তরঙ্গে।
- **ঘ:** এটা শীর্ষমান।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.4 V"},{"key":"b","text":"8.49 V"},{"key":"c","text":"3.82 V"},{"key":"d","text":"2.7 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$6 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V₀ = √2 × 6 ≈ 8.49 V।
V_dc = 2V₀/π ≈ 5.4 V।

অন্যগুলো কেন নয়:
- **খ:** এটা শীর্ষমান।
- **গ:** আগে শীর্ষমান V₀ = √2 V_rms।
- **ঘ:** এটা অর্ধ-তরঙ্গে।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25.46 V"},{"key":"b","text":"11.46 V"},{"key":"c","text":"8.1 V"},{"key":"d","text":"16.21 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$18 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₀ = √2 × 18 ≈ 25.46 V।
V_dc = 2V₀/π ≈ 16.21 V।

অন্যগুলো কেন নয়:
- **ক:** এটা শীর্ষমান।
- **খ:** আগে শীর্ষমান V₀ = √2 V_rms।
- **গ:** এটা অর্ধ-তরঙ্গে।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.61 V"},{"key":"b","text":"33.94 V"},{"key":"c","text":"15.28 V"},{"key":"d","text":"10.8 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V₀ = √2 × 24 ≈ 33.94 V।
V_dc = 2V₀/π ≈ 21.61 V।

অন্যগুলো কেন নয়:
- **খ:** এটা শীর্ষমান।
- **গ:** আগে শীর্ষমান V₀ = √2 V_rms।
- **ঘ:** এটা অর্ধ-তরঙ্গে।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.28 V"},{"key":"b","text":"33.94 V"},{"key":"c","text":"21.61 V"},{"key":"d","text":"10.8 V"}]$j$::jsonb, 'engine:AP2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 3) and not exists (select 1 from questions x where x.body = $j$24 V (rms) পরিবর্তী ভোল্টেজ একটি আদর্শ পূর্ণ-তরঙ্গ রেক্টিফায়ারে দেওয়া হলো। আউটপুটের গড় DC ভোল্টেজ কত V?$j$ and x.source_note = 'engine:AP2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₀ = √2 × 24 ≈ 33.94 V।
V_dc = 2V₀/π ≈ 21.61 V।

অন্যগুলো কেন নয়:
- **ক:** আগে শীর্ষমান V₀ = √2 V_rms।
- **খ:** এটা শীর্ষমান।
- **ঘ:** এটা অর্ধ-তরঙ্গে।

> পূর্ণ-তরঙ্গের গড় অর্ধ-তরঙ্গের দ্বিগুণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.1.t001', pg_temp.tid('phy2', 10, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.10.1.t001","topic":1,"level":3,"vars":{"Eg":{"set":[0.7,1.1,1.4,2]}},"variants":[{"stems":["একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান {Eg} eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)"],"answer":"1240/Eg","format":"r0","positive":true,"distractors":[{"expr":"1240*Eg","why":"λ = hc/E।"},{"expr":"1240/Eg/2","why":"অর্ধেক নয়।"},{"expr":"Eg*1000","why":"λ = 1240/E।"}],"solution":["λmax = hc/Eg = 1240/{Eg}।","≈ {=1240/Eg|r0} nm।"],"unit":"nm"}],"concept":["সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2480 nm"},{"key":"b","text":"620 nm"},{"key":"c","text":"310 nm"},{"key":"d","text":"2000 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = hc/Eg = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = hc/E।
- **গ:** অর্ধেক নয়।
- **ঘ:** λ = 1240/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2000 nm"},{"key":"b","text":"620 nm"},{"key":"c","text":"2480 nm"},{"key":"d","text":"310 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = hc/Eg = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = 1240/E।
- **গ:** λ = hc/E।
- **ঘ:** অর্ধেক নয়।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"620 nm"},{"key":"b","text":"310 nm"},{"key":"c","text":"2000 nm"},{"key":"d","text":"2480 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmax = hc/Eg = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** λ = 1240/E।
- **ঘ:** λ = hc/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 0.7 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"700 nm"},{"key":"b","text":"886 nm"},{"key":"c","text":"1771 nm"},{"key":"d","text":"868 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 0.7 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmax = hc/Eg = 1240/0.7।
≈ 1771 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = 1240/E।
- **খ:** অর্ধেক নয়।
- **ঘ:** λ = hc/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"564 nm"},{"key":"b","text":"1364 nm"},{"key":"c","text":"1100 nm"},{"key":"d","text":"1127 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmax = hc/Eg = 1240/1.1।
≈ 1127 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** λ = hc/E।
- **গ:** λ = 1240/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1364 nm"},{"key":"b","text":"1100 nm"},{"key":"c","text":"564 nm"},{"key":"d","text":"1127 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λmax = hc/Eg = 1240/1.1।
≈ 1127 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = hc/E।
- **খ:** λ = 1240/E।
- **গ:** অর্ধেক নয়।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1127 nm"},{"key":"b","text":"1100 nm"},{"key":"c","text":"564 nm"},{"key":"d","text":"1364 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.1 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmax = hc/Eg = 1240/1.1।
≈ 1127 nm।

অন্যগুলো কেন নয়:
- **খ:** λ = 1240/E।
- **গ:** অর্ধেক নয়।
- **ঘ:** λ = hc/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.4 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1400 nm"},{"key":"b","text":"1736 nm"},{"key":"c","text":"886 nm"},{"key":"d","text":"443 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 1.4 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λmax = hc/Eg = 1240/1.4।
≈ 886 nm।

অন্যগুলো কেন নয়:
- **ক:** λ = 1240/E।
- **খ:** λ = hc/E।
- **ঘ:** অর্ধেক নয়।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"310 nm"},{"key":"b","text":"620 nm"},{"key":"c","text":"2480 nm"},{"key":"d","text":"2000 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 2 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λmax = hc/Eg = 1240/2।
≈ 620 nm।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **গ:** λ = hc/E।
- **ঘ:** λ = 1240/E।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 0.7 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1771 nm"},{"key":"b","text":"700 nm"},{"key":"c","text":"868 nm"},{"key":"d","text":"886 nm"}]$j$::jsonb, 'engine:AP2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি অর্ধপরিবাহীর নিষিদ্ধ শক্তি ব্যবধান 0.7 eV। কত nm-এর চেয়ে লম্বা তরঙ্গদৈর্ঘ্যের আলো এতে ইলেকট্রন-হোল জোড় তৈরি করতে পারবে না? (hc = 1240 eV nm)$j$ and x.source_note = 'engine:AP2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λmax = hc/Eg = 1240/0.7।
≈ 1771 nm।

অন্যগুলো কেন নয়:
- **খ:** λ = 1240/E।
- **গ:** λ = hc/E।
- **ঘ:** অর্ধেক নয়।

> সোলার সেলের জন্য দৃশ্যমান আলো শোষণ করার মতো ব্যবধান দরকার।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.6.p001', pg_temp.tid('phy2', 10, 6), 'statement_pool', 3, 'admission', 'bn', $j${"kind":"statement_pool","id":"AP2.10.6.p001","topic":6,"level":3,"stems":{"pick_true":["বুলিয়ান বীজগণিতে কোনটি সঠিক?"],"pick_false":["বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?"]},"true":[{"text":"A + AB = A","why":"শোষণ সূত্র।"},{"text":"A + Ā = 1","why":"পূরক সূত্র।"},{"text":"(A + B)' = A'B'","why":"ডি মরগান।"},{"text":"A·A = A","why":"সমবায়ী (idempotent)।"},{"text":"AB + AB' = A","why":"B + B' = 1।"}],"false":[{"text":"A + 1 = A","why":"A + 1 = 1।"},{"text":"A·0 = A","why":"A·0 = 0।"},{"text":"(AB)' = A'B'","why":"ডি মরগান: A' + B'।"},{"text":"1 + 1 = 2","why":"বুলিয়ানে 1 + 1 = 1।"},{"text":"A + A = 2A","why":"A + A = A।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·0 = A"},{"key":"b","text":"1 + 1 = 2"},{"key":"c","text":"(AB)' = A'B'"},{"key":"d","text":"AB + AB' = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: B + B' = 1।

অন্যগুলো কেন নয়:
- **ক:** False: A·0 = 0।
- **খ:** False: বুলিয়ানে 1 + 1 = 1।
- **গ:** False: ডি মরগান: A' + B'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·0 = A"},{"key":"b","text":"A + 1 = A"},{"key":"c","text":"A + AB = A"},{"key":"d","text":"1 + 1 = 2"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: A·0 = 0।
- **খ:** False: A + 1 = 1।
- **ঘ:** False: বুলিয়ানে 1 + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·0 = A"},{"key":"b","text":"(AB)' = A'B'"},{"key":"c","text":"A·A = A"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সমবায়ী (idempotent)।

অন্যগুলো কেন নয়:
- **ক:** False: A·0 = 0।
- **খ:** False: ডি মরগান: A' + B'।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·0 = A"},{"key":"b","text":"A + 1 = A"},{"key":"c","text":"A + AB = A"},{"key":"d","text":"A + A = 2A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: A·0 = 0।
- **খ:** False: A + 1 = 1।
- **ঘ:** False: A + A = A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·0 = A"},{"key":"b","text":"1 + 1 = 2"},{"key":"c","text":"A + AB = A"},{"key":"d","text":"A + A = 2A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: A·0 = 0।
- **খ:** False: বুলিয়ানে 1 + 1 = 1।
- **ঘ:** False: A + A = A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + 1 = A"},{"key":"b","text":"AB + AB' = A"},{"key":"c","text":"A + AB = A"},{"key":"d","text":"A + Ā = 1"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: A + 1 = 1।

অন্যগুলো কেন নয়:
- **খ:** True: B + B' = 1।
- **গ:** True: শোষণ সূত্র।
- **ঘ:** True: পূরক সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + AB = A"},{"key":"b","text":"1 + 1 = 2"},{"key":"c","text":"AB + AB' = A"},{"key":"d","text":"A + Ā = 1"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: বুলিয়ানে 1 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** True: শোষণ সূত্র।
- **গ:** True: B + B' = 1।
- **ঘ:** True: পূরক সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"(AB)' = A'B'"},{"key":"b","text":"A + AB = A"},{"key":"c","text":"A + 1 = A"},{"key":"d","text":"1 + 1 = 2"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: ডি মরগান: A' + B'।
- **গ:** False: A + 1 = 1।
- **ঘ:** False: বুলিয়ানে 1 + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + Ā = 1"},{"key":"b","text":"A·A = A"},{"key":"c","text":"(A + B)' = A'B'"},{"key":"d","text":"A·0 = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: A·0 = 0।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক সূত্র।
- **খ:** True: সমবায়ী (idempotent)।
- **গ:** True: ডি মরগান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + AB = A"},{"key":"b","text":"1 + 1 = 2"},{"key":"c","text":"(AB)' = A'B'"},{"key":"d","text":"A + 1 = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: বুলিয়ানে 1 + 1 = 1।
- **গ:** False: ডি মরগান: A' + B'।
- **ঘ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"(AB)' = A'B'"},{"key":"b","text":"A·0 = A"},{"key":"c","text":"A + 1 = A"},{"key":"d","text":"A + Ā = 1"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পূরক সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: ডি মরগান: A' + B'।
- **খ:** False: A·0 = 0।
- **গ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + 1 = A"},{"key":"b","text":"(A + B)' = A'B'"},{"key":"c","text":"1 + 1 = 2"},{"key":"d","text":"(AB)' = A'B'"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ডি মরগান।

অন্যগুলো কেন নয়:
- **ক:** False: A + 1 = 1।
- **গ:** False: বুলিয়ানে 1 + 1 = 1।
- **ঘ:** False: ডি মরগান: A' + B'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"(A + B)' = A'B'"},{"key":"b","text":"A + A = 2A"},{"key":"c","text":"AB + AB' = A"},{"key":"d","text":"A + Ā = 1"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: A + A = A।

অন্যগুলো কেন নয়:
- **ক:** True: ডি মরগান।
- **গ:** True: B + B' = 1।
- **ঘ:** True: পূরক সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"AB + AB' = A"},{"key":"b","text":"A·A = A"},{"key":"c","text":"1 + 1 = 2"},{"key":"d","text":"A + AB = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বুলিয়ানে 1 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** True: B + B' = 1।
- **খ:** True: সমবায়ী (idempotent)।
- **ঘ:** True: শোষণ সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 + 1 = 2"},{"key":"b","text":"(AB)' = A'B'"},{"key":"c","text":"A + 1 = A"},{"key":"d","text":"A + AB = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শোষণ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: বুলিয়ানে 1 + 1 = 1।
- **খ:** False: ডি মরগান: A' + B'।
- **গ:** False: A + 1 = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + Ā = 1"},{"key":"b","text":"A + AB = A"},{"key":"c","text":"A·A = A"},{"key":"d","text":"1 + 1 = 2"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বুলিয়ানে 1 + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক সূত্র।
- **খ:** True: শোষণ সূত্র।
- **গ:** True: সমবায়ী (idempotent)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"(A + B)' = A'B'"},{"key":"b","text":"A + AB = A"},{"key":"c","text":"A + 1 = A"},{"key":"d","text":"A·A = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A + 1 = 1।

অন্যগুলো কেন নয়:
- **ক:** True: ডি মরগান।
- **খ:** True: শোষণ সূত্র।
- **ঘ:** True: সমবায়ী (idempotent)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A + 1 = A"},{"key":"b","text":"(AB)' = A'B'"},{"key":"c","text":"A + A = 2A"},{"key":"d","text":"AB + AB' = A"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: B + B' = 1।

অন্যগুলো কেন নয়:
- **ক:** False: A + 1 = 1।
- **খ:** False: ডি মরগান: A' + B'।
- **গ:** False: A + A = A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"A·A = A"},{"key":"b","text":"A + AB = A"},{"key":"c","text":"(AB)' = A'B'"},{"key":"d","text":"(A + B)' = A'B'"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: ডি মরগান: A' + B'।

অন্যগুলো কেন নয়:
- **ক:** True: সমবায়ী (idempotent)।
- **খ:** True: শোষণ সূত্র।
- **ঘ:** True: ডি মরগান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"AB + AB' = A"},{"key":"b","text":"A + A = 2A"},{"key":"c","text":"A + AB = A"},{"key":"d","text":"A + Ā = 1"}]$j$::jsonb, 'engine:AP2.10.6.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$বুলিয়ান বীজগণিতে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: A + A = A।

অন্যগুলো কেন নয়:
- **ক:** True: B + B' = 1।
- **গ:** True: শোষণ সূত্র।
- **ঘ:** True: পূরক সূত্র।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.6.p002', pg_temp.tid('phy2', 10, 6), 'statement_pool', 3, 'admission', 'bn', $j${"kind":"statement_pool","id":"AP2.10.6.p002","topic":6,"level":3,"stems":{"pick_true":["লজিক গেট সম্পর্কে কোনটি সঠিক?"],"pick_false":["লজিক গেট সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"NAND ও NOR সার্বজনীন গেট।","why":"এদের দিয়ে সব গেট বানানো যায়।"},{"text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।","why":"সংজ্ঞা।"},{"text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।","why":"S = A⊕B, C = AB।"},{"text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।","why":"OR-এর বিপরীত।"}],"false":[{"text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।","why":"এটা OR।"},{"text":"NOT গেটে দুটি ইনপুট থাকে।","why":"একটি ইনপুট।"},{"text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।","why":"তখন আউটপুট 0।"},{"text":"XOR গেট একটি সার্বজনীন গেট।","why":"সার্বজনীন NAND ও NOR।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"b","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"c","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"d","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **খ:** False: একটি ইনপুট।
- **গ:** False: সার্বজনীন NAND ও NOR।
- **ঘ:** False: তখন আউটপুট 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"b","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"c","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"d","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: OR-এর বিপরীত।

অন্যগুলো কেন নয়:
- **খ:** False: একটি ইনপুট।
- **গ:** False: সার্বজনীন NAND ও NOR।
- **ঘ:** False: তখন আউটপুট 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"b","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"c","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"d","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: তখন আউটপুট 0।
- **খ:** False: একটি ইনপুট।
- **ঘ:** False: এটা OR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"b","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"c","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"d","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: একটি ইনপুট।
- **খ:** False: তখন আউটপুট 0।
- **ঘ:** False: এটা OR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"},{"key":"b","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"c","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"d","text":"XOR গেট একটি সার্বজনীন গেট।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সার্বজনীন NAND ও NOR।

অন্যগুলো কেন নয়:
- **ক:** True: S = A⊕B, C = AB।
- **খ:** True: এদের দিয়ে সব গেট বানানো যায়।
- **গ:** True: OR-এর বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"b","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"c","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"d","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: S = A⊕B, C = AB।

অন্যগুলো কেন নয়:
- **ক:** False: সার্বজনীন NAND ও NOR।
- **খ:** False: একটি ইনপুট।
- **গ:** False: তখন আউটপুট 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"b","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"c","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"d","text":"XOR গেট একটি সার্বজনীন গেট।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সার্বজনীন NAND ও NOR।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: OR-এর বিপরীত।
- **গ:** True: এদের দিয়ে সব গেট বানানো যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"b","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"c","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"d","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: তখন আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: এদের দিয়ে সব গেট বানানো যায়।
- **ঘ:** True: S = A⊕B, C = AB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"b","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"c","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"d","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: সার্বজনীন NAND ও NOR।
- **খ:** False: একটি ইনপুট।
- **গ:** False: তখন আউটপুট 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"b","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"},{"key":"c","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"d","text":"XOR গেট একটি সার্বজনীন গেট।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: এদের দিয়ে সব গেট বানানো যায়।

অন্যগুলো কেন নয়:
- **ক:** False: তখন আউটপুট 0।
- **খ:** False: এটা OR।
- **ঘ:** False: সার্বজনীন NAND ও NOR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"b","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"c","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"},{"key":"d","text":"NOT গেটে দুটি ইনপুট থাকে।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: একটি ইনপুট।

অন্যগুলো কেন নয়:
- **ক:** True: OR-এর বিপরীত।
- **খ:** True: সংজ্ঞা।
- **গ:** True: S = A⊕B, C = AB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"b","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"c","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"},{"key":"d","text":"NOT গেটে দুটি ইনপুট থাকে।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: তখন আউটপুট 0।
- **গ:** False: এটা OR।
- **ঘ:** False: একটি ইনপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"b","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"},{"key":"c","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"d","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: S = A⊕B, C = AB।

অন্যগুলো কেন নয়:
- **ক:** False: সার্বজনীন NAND ও NOR।
- **গ:** False: তখন আউটপুট 0।
- **ঘ:** False: এটা OR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"b","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"c","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"d","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: একটি ইনপুট।

অন্যগুলো কেন নয়:
- **খ:** True: OR-এর বিপরীত।
- **গ:** True: এদের দিয়ে সব গেট বানানো যায়।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"},{"key":"b","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"c","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"},{"key":"d","text":"XOR গেট একটি সার্বজনীন গেট।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: OR-এর বিপরীত।

অন্যগুলো কেন নয়:
- **ক:** False: এটা OR।
- **খ:** False: তখন আউটপুট 0।
- **ঘ:** False: সার্বজনীন NAND ও NOR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"b","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"c","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"d","text":"NOT গেটে দুটি ইনপুট থাকে।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: এদের দিয়ে সব গেট বানানো যায়।

অন্যগুলো কেন নয়:
- **খ:** False: সার্বজনীন NAND ও NOR।
- **গ:** False: তখন আউটপুট 0।
- **ঘ:** False: একটি ইনপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"b","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"c","text":"NOT গেটে দুটি ইনপুট থাকে।"},{"key":"d","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: তখন আউটপুট 0।
- **গ:** False: একটি ইনপুট।
- **ঘ:** False: এটা OR।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"AND গেটের যেকোনো একটি ইনপুট 1 হলেই আউটপুট 1।"},{"key":"b","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"c","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"d","text":"NOT গেটে দুটি ইনপুট থাকে।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: এদের দিয়ে সব গেট বানানো যায়।

অন্যগুলো কেন নয়:
- **ক:** False: এটা OR।
- **গ:** False: তখন আউটপুট 0।
- **ঘ:** False: একটি ইনপুট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"},{"key":"b","text":"XOR গেট একটি সার্বজনীন গেট।"},{"key":"c","text":"NAND ও NOR সার্বজনীন গেট।"},{"key":"d","text":"NOR গেটের সব ইনপুট 0 হলেই আউটপুট 1।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সার্বজনীন NAND ও NOR।

অন্যগুলো কেন নয়:
- **ক:** True: S = A⊕B, C = AB।
- **গ:** True: এদের দিয়ে সব গেট বানানো যায়।
- **ঘ:** True: OR-এর বিপরীত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"অর্ধ-যোজকের যোগফল XOR, হাতে থাকা AND।"},{"key":"b","text":"NAND গেটের সব ইনপুট 1 হলে আউটপুট 1।"},{"key":"c","text":"XOR গেটের দুই ইনপুট ভিন্ন হলে আউটপুট 1।"},{"key":"d","text":"NAND ও NOR সার্বজনীন গেট।"}]$j$::jsonb, 'engine:AP2.10.6.p002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 6) and not exists (select 1 from questions x where x.body = $j$লজিক গেট সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:AP2.10.6.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: তখন আউটপুট 0।

অন্যগুলো কেন নয়:
- **ক:** True: S = A⊕B, C = AB।
- **গ:** True: সংজ্ঞা।
- **ঘ:** True: এদের দিয়ে সব গেট বানানো যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.5.q001', pg_temp.tid('phy2', 10, 5), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AP2.10.5.q001","topic":5,"level":3,"stems":["(2F)₁₆ সংখ্যাটির বাইনারি রূপ কোনটি?"],"options":["101111","110001","100111","101011"],"answer":0,"why_wrong":{"1":"2 = 0010, F = 1111।","2":"F = 15 = 1111।","3":"শেষ চার বিট 1111 হবে।"},"explanation":["প্রতিটি হেক্স অঙ্ক = 4 বিট: 2 → 0010, F → 1111 → 00101111 = 101111।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(2F)₁₆ সংখ্যাটির বাইনারি রূপ কোনটি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"101111"},{"key":"b","text":"110001"},{"key":"c","text":"100111"},{"key":"d","text":"101011"}]$j$::jsonb, 'engine:AP2.10.5.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$(2F)₁₆ সংখ্যাটির বাইনারি রূপ কোনটি?$j$ and x.source_note = 'engine:AP2.10.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটি হেক্স অঙ্ক = 4 বিট: 2 → 0010, F → 1111 → 00101111 = 101111।

অন্যগুলো কেন নয়:
- **খ:** 2 = 0010, F = 1111।
- **গ:** F = 15 = 1111।
- **ঘ:** শেষ চার বিট 1111 হবে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.10.5.q002', pg_temp.tid('phy2', 10, 5), 'theory', 3, 'admission', 'bn', $j${"kind":"theory","id":"AP2.10.5.q002","topic":5,"level":3,"stems":["(1011.101)₂ এর দশমিক মান কত?"],"options":["11.625","11.5","13.625","11.375"],"answer":0,"why_wrong":{"1":"দশমিকের পর .101 = 0.5 + 0.125।","2":"1011 = 11, 13 নয়।","3":".101 = 0.625।"},"explanation":["1011 = 8 + 2 + 1 = 11; .101 = ½ + ⅛ = 0.625।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$(1011.101)₂ এর দশমিক মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.375"},{"key":"b","text":"11.5"},{"key":"c","text":"13.625"},{"key":"d","text":"11.625"}]$j$::jsonb, 'engine:AP2.10.5.q002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 10, 5) and not exists (select 1 from questions x where x.body = $j$(1011.101)₂ এর দশমিক মান কত?$j$ and x.source_note = 'engine:AP2.10.5.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1011 = 8 + 2 + 1 = 11; .101 = ½ + ⅛ = 0.625।

অন্যগুলো কেন নয়:
- **ক:** .101 = 0.625।
- **খ:** দশমিকের পর .101 = 0.5 + 0.125।
- **গ:** 1011 = 11, 13 নয়।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.11.1.t001', pg_temp.tid('phy2', 11, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.11.1.t001","topic":1,"level":3,"vars":{"d":{"set":[50,100,200,400]},"H":{"set":[68,70,72]}},"variants":[{"stems":["হাবল ধ্রুবক {H} km s⁻¹ Mpc⁻¹ হলে {d} Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?"],"answer":"H*d","format":"r0","positive":true,"distractors":[{"expr":"H/d","why":"v = H₀d।"},{"expr":"d/H","why":"গুণ করতে হবে।"},{"expr":"H*d/1000","why":"একক km/s-এ মিলে যায়।"}],"solution":["v = H₀d = {H}×{d}।","= {=H*d|r0} km/s।"],"unit":"km/s"}],"concept":["দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 70 km s⁻¹ Mpc⁻¹ হলে 50 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 km/s"},{"key":"b","text":"4 km/s"},{"key":"c","text":"7000 km/s"},{"key":"d","text":"3500 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 70 km s⁻¹ Mpc⁻¹ হলে 50 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = H₀d = 70×50।
= 3500 km/s।

অন্যগুলো কেন নয়:
- **ক:** v = H₀d।
- **খ:** একক km/s-এ মিলে যায়।
- **গ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"28800 km/s"},{"key":"b","text":"6 km/s"},{"key":"c","text":"29 km/s"},{"key":"d","text":"57600 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = H₀d = 72×400।
= 28800 km/s।

অন্যগুলো কেন নয়:
- **খ:** গুণ করতে হবে।
- **গ:** একক km/s-এ মিলে যায়।
- **ঘ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13600 km/s"},{"key":"b","text":"6800 km/s"},{"key":"c","text":"1 km/s"},{"key":"d","text":"7 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = H₀d = 68×100।
= 6800 km/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** v = H₀d।
- **ঘ:** একক km/s-এ মিলে যায়।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 km/s"},{"key":"b","text":"14400 km/s"},{"key":"c","text":"1 km/s"},{"key":"d","text":"7200 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = H₀d = 72×100।
= 7200 km/s।

অন্যগুলো কেন নয়:
- **ক:** একক km/s-এ মিলে যায়।
- **খ:** A common slip value — recheck each step.
- **গ:** v = H₀d।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13600 km/s"},{"key":"b","text":"7 km/s"},{"key":"c","text":"1 km/s"},{"key":"d","text":"6800 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = H₀d = 68×100।
= 6800 km/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** একক km/s-এ মিলে যায়।
- **গ:** v = H₀d।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 200 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14 km/s"},{"key":"b","text":"27200 km/s"},{"key":"c","text":"3 km/s"},{"key":"d","text":"13600 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 200 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = H₀d = 68×200।
= 13600 km/s।

অন্যগুলো কেন নয়:
- **ক:** একক km/s-এ মিলে যায়।
- **খ:** A common slip value — recheck each step.
- **গ:** গুণ করতে হবে।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 70 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"56000 km/s"},{"key":"b","text":"28000 km/s"},{"key":"c","text":"28 km/s"},{"key":"d","text":"6 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 70 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = H₀d = 70×400।
= 28000 km/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একক km/s-এ মিলে যায়।
- **ঘ:** গুণ করতে হবে।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14400 km/s"},{"key":"b","text":"1 km/s"},{"key":"c","text":"7 km/s"},{"key":"d","text":"7200 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 100 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = H₀d = 72×100।
= 7200 km/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = H₀d।
- **গ:** একক km/s-এ মিলে যায়।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 200 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 km/s"},{"key":"b","text":"14400 km/s"},{"key":"c","text":"14 km/s"},{"key":"d","text":"28800 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 72 km s⁻¹ Mpc⁻¹ হলে 200 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = H₀d = 72×200।
= 14400 km/s।

অন্যগুলো কেন নয়:
- **ক:** গুণ করতে হবে।
- **গ:** একক km/s-এ মিলে যায়।
- **ঘ:** A common slip value — recheck each step.

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"27 km/s"},{"key":"b","text":"54400 km/s"},{"key":"c","text":"27200 km/s"},{"key":"d","text":"6 km/s"}]$j$::jsonb, 'engine:AP2.11.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 1) and not exists (select 1 from questions x where x.body = $j$হাবল ধ্রুবক 68 km s⁻¹ Mpc⁻¹ হলে 400 Mpc দূরের একটি ছায়াপথ কত km/s বেগে দূরে সরছে?$j$ and x.source_note = 'engine:AP2.11.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = H₀d = 68×400।
= 27200 km/s।

অন্যগুলো কেন নয়:
- **ক:** একক km/s-এ মিলে যায়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** গুণ করতে হবে।

> দূরের ছায়াপথ দ্রুত সরে — মহাবিশ্ব প্রসারিত হচ্ছে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.11.4.t001', pg_temp.tid('phy2', 11, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.11.4.t001","topic":4,"level":3,"vars":{"M":{"set":[1,3,10,20]}},"variants":[{"stems":["সূর্যের {M} গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)"],"answer":"2*6.67e-11*M*2e30/9e16/1000","format":"r2","positive":true,"distractors":[{"expr":"6.67e-11*M*2e30/9e16/1000","why":"R = 2GM/c²।"},{"expr":"2*6.67e-11*M*2e30/3e8/1000","why":"c² লাগবে।"},{"expr":"2*6.67e-11*M*2e30/9e16","why":"m → km।"}],"solution":["R = 2GM/c² = 2 × 6.67×10⁻¹¹ × {M} × 2×10³⁰/(9×10¹⁶)।","≈ {=2*6.67e-11*M*2e30/9e16/1000|r2} km।"],"unit":"km"}],"concept":["শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"59.29 km"},{"key":"b","text":"118.58 km"},{"key":"c","text":"29.64 km"},{"key":"d","text":"59288.89 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 20 × 2×10³⁰/(9×10¹⁶)।
≈ 59.29 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = 2GM/c²।
- **ঘ:** m → km।

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.89 km"},{"key":"b","text":"4.45 km"},{"key":"c","text":"8893.33 km"},{"key":"d","text":"17.79 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 3 × 2×10³⁰/(9×10¹⁶)।
≈ 8.89 km।

অন্যগুলো কেন নয়:
- **খ:** R = 2GM/c²।
- **গ:** m → km।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.96 km"},{"key":"b","text":"2964.44 km"},{"key":"c","text":"1.48 km"},{"key":"d","text":"5.93 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 1 × 2×10³⁰/(9×10¹⁶)।
≈ 2.96 km।

অন্যগুলো কেন নয়:
- **খ:** m → km।
- **গ:** R = 2GM/c²।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.45 km"},{"key":"b","text":"8.89 km"},{"key":"c","text":"8893.33 km"},{"key":"d","text":"17.79 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 3 × 2×10³⁰/(9×10¹⁶)।
≈ 8.89 km।

অন্যগুলো কেন নয়:
- **ক:** R = 2GM/c²।
- **গ:** m → km।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"59288.89 km"},{"key":"b","text":"29.64 km"},{"key":"c","text":"59.29 km"},{"key":"d","text":"118.58 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 20 × 2×10³⁰/(9×10¹⁶)।
≈ 59.29 km।

অন্যগুলো কেন নয়:
- **ক:** m → km।
- **খ:** R = 2GM/c²।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.96 km"},{"key":"b","text":"5.93 km"},{"key":"c","text":"2964.44 km"},{"key":"d","text":"1.48 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 1 × 2×10³⁰/(9×10¹⁶)।
≈ 2.96 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** m → km।
- **ঘ:** R = 2GM/c²।

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"29.64 km"},{"key":"b","text":"59.29 km"},{"key":"c","text":"59288.89 km"},{"key":"d","text":"118.58 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 20 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 20 × 2×10³⁰/(9×10¹⁶)।
≈ 59.29 km।

অন্যগুলো কেন নয়:
- **ক:** R = 2GM/c²।
- **গ:** m → km।
- **ঘ:** A common slip value — recheck each step.

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.96 km"},{"key":"b","text":"5.93 km"},{"key":"c","text":"1.48 km"},{"key":"d","text":"2964.44 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 1 × 2×10³⁰/(9×10¹⁶)।
≈ 2.96 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = 2GM/c²।
- **ঘ:** m → km।

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.48 km"},{"key":"b","text":"5.93 km"},{"key":"c","text":"2964.44 km"},{"key":"d","text":"2.96 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 1 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 1 × 2×10³⁰/(9×10¹⁶)।
≈ 2.96 km।

অন্যগুলো কেন নয়:
- **ক:** R = 2GM/c²।
- **খ:** A common slip value — recheck each step.
- **গ:** m → km।

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.89 km"},{"key":"b","text":"17.79 km"},{"key":"c","text":"4.45 km"},{"key":"d","text":"8893.33 km"}]$j$::jsonb, 'engine:AP2.11.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 4) and not exists (select 1 from questions x where x.body = $j$সূর্যের 3 গুণ ভরের একটি কৃষ্ণগহ্বরের শোয়ার্জশিল্ড ব্যাসার্ধ কত km? (সূর্যের ভর 2×10³⁰ kg, G = 6.67×10⁻¹¹, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = 2GM/c² = 2 × 6.67×10⁻¹¹ × 3 × 2×10³⁰/(9×10¹⁶)।
≈ 8.89 km।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** R = 2GM/c²।
- **ঘ:** m → km।

> শোয়ার্জশিল্ড ব্যাসার্ধ ভরের সমানুপাতিক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.11.2.t001', pg_temp.tid('phy2', 11, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.11.2.t001","topic":2,"level":3,"vars":{"d":{"set":[1,1.52,5.2,9.5]}},"variants":[{"stems":["সূর্য থেকে {d} AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)"],"answer":"d*1.5e11/3e8/60","format":"r1","positive":true,"distractors":[{"expr":"d*1.5e11/3e8","why":"সেকেন্ড → মিনিট।"},{"expr":"d*1.5e11/3e8/3600","why":"মিনিট চাওয়া হয়েছে।"},{"expr":"1.5e11/3e8/60/d","why":"দূরত্বের সমানুপাতিক।"}],"solution":["t = d/c = {d}×1.5×10¹¹/(3×10⁸) = {=d*1.5e11/3e8|r0} s।","≈ {=d*1.5e11/3e8/60|r1} মিনিট।"],"unit":"মিনিট"}],"concept":["আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.3 মিনিট"},{"key":"b","text":"16.7 মিনিট"},{"key":"c","text":"500 মিনিট"},{"key":"d","text":"0.1 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/c = 1×1.5×10¹¹/(3×10⁸) = 500 s।
≈ 8.3 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** মিনিট চাওয়া হয়েছে।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2 মিনিট"},{"key":"b","text":"5.5 মিনিট"},{"key":"c","text":"12.7 মিনিট"},{"key":"d","text":"760 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = d/c = 1.52×1.5×10¹¹/(3×10⁸) = 760 s।
≈ 12.7 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** মিনিট চাওয়া হয়েছে।
- **খ:** দূরত্বের সমানুপাতিক।
- **ঘ:** সেকেন্ড → মিনিট।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.3 মিনিট"},{"key":"b","text":"0.1 মিনিট"},{"key":"c","text":"500 মিনিট"},{"key":"d","text":"16.7 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/c = 1×1.5×10¹¹/(3×10⁸) = 500 s।
≈ 8.3 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** মিনিট চাওয়া হয়েছে।
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** A common slip value — recheck each step.

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 5.2 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2600 মিনিট"},{"key":"b","text":"43.3 মিনিট"},{"key":"c","text":"0.7 মিনিট"},{"key":"d","text":"1.6 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 5.2 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = d/c = 5.2×1.5×10¹¹/(3×10⁸) = 2600 s।
≈ 43.3 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ড → মিনিট।
- **গ:** মিনিট চাওয়া হয়েছে।
- **ঘ:** দূরত্বের সমানুপাতিক।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.7 মিনিট"},{"key":"b","text":"760 মিনিট"},{"key":"c","text":"5.5 মিনিট"},{"key":"d","text":"0.2 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/c = 1.52×1.5×10¹¹/(3×10⁸) = 760 s।
≈ 12.7 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** সেকেন্ড → মিনিট।
- **গ:** দূরত্বের সমানুপাতিক।
- **ঘ:** মিনিট চাওয়া হয়েছে।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 5.2 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"43.3 মিনিট"},{"key":"b","text":"2600 মিনিট"},{"key":"c","text":"0.7 মিনিট"},{"key":"d","text":"1.6 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 5.2 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/c = 5.2×1.5×10¹¹/(3×10⁸) = 2600 s।
≈ 43.3 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** সেকেন্ড → মিনিট।
- **গ:** মিনিট চাওয়া হয়েছে।
- **ঘ:** দূরত্বের সমানুপাতিক।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2 মিনিট"},{"key":"b","text":"12.7 মিনিট"},{"key":"c","text":"5.5 মিনিট"},{"key":"d","text":"760 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = d/c = 1.52×1.5×10¹¹/(3×10⁸) = 760 s।
≈ 12.7 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** মিনিট চাওয়া হয়েছে।
- **গ:** দূরত্বের সমানুপাতিক।
- **ঘ:** সেকেন্ড → মিনিট।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 9.5 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.9 মিনিট"},{"key":"b","text":"4750 মিনিট"},{"key":"c","text":"1.3 মিনিট"},{"key":"d","text":"79.2 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 9.5 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$t = d/c = 9.5×1.5×10¹¹/(3×10⁸) = 4750 s।
≈ 79.2 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের সমানুপাতিক।
- **খ:** সেকেন্ড → মিনিট।
- **গ:** মিনিট চাওয়া হয়েছে।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.5 মিনিট"},{"key":"b","text":"0.2 মিনিট"},{"key":"c","text":"12.7 মিনিট"},{"key":"d","text":"760 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = d/c = 1.52×1.5×10¹¹/(3×10⁸) = 760 s।
≈ 12.7 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের সমানুপাতিক।
- **খ:** মিনিট চাওয়া হয়েছে।
- **ঘ:** সেকেন্ড → মিনিট।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.7 মিনিট"},{"key":"b","text":"0.2 মিনিট"},{"key":"c","text":"760 মিনিট"},{"key":"d","text":"5.5 মিনিট"}]$j$::jsonb, 'engine:AP2.11.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 2) and not exists (select 1 from questions x where x.body = $j$সূর্য থেকে 1.52 AU দূরের একটি গ্রহে সূর্যের আলো পৌঁছাতে কত মিনিট লাগে? (1 AU = 1.5×10¹¹ m, c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:AP2.11.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/c = 1.52×1.5×10¹¹/(3×10⁸) = 760 s।
≈ 12.7 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** মিনিট চাওয়া হয়েছে।
- **গ:** সেকেন্ড → মিনিট।
- **ঘ:** দূরত্বের সমানুপাতিক।

> আমরা সূর্যকে প্রায় 8 মিনিট আগের অবস্থায় দেখি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP2.11.3.t001', pg_temp.tid('phy2', 11, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP2.11.3.t001","topic":3,"level":3,"vars":{"lam":{"set":[290,400,500,725]}},"variants":[{"stems":["একটি তারার বিকিরণ {lam} nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)"],"answer":"2.9e-3/(lam*1e-9)","format":"r0","positive":true,"distractors":[{"expr":"2.9e-3*lam*1e-9","why":"T = b/λmax।"},{"expr":"2.9e-3/lam","why":"nm → m।"},{"expr":"2.9e-3/(lam*1e-9)/2","why":"λT = b।"}],"solution":["T = b/λmax = 2.9×10⁻³/({lam}×10⁻⁹)।","≈ {=2.9e-3/(lam*1e-9)|r0} K।"],"unit":"K"}],"concept":["নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3625 K"},{"key":"b","text":"14500 K"},{"key":"c","text":"7251 K"},{"key":"d","text":"7250 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(400×10⁻⁹)।
≈ 7250 K।

অন্যগুলো কেন নয়:
- **ক:** λT = b।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8000 K"},{"key":"b","text":"4000 K"},{"key":"c","text":"4001 K"},{"key":"d","text":"2000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(725×10⁻⁹)।
≈ 4000 K।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λT = b।

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7251 K"},{"key":"b","text":"3625 K"},{"key":"c","text":"7250 K"},{"key":"d","text":"14500 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(400×10⁻⁹)।
≈ 7250 K।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λT = b।
- **ঘ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4000 K"},{"key":"b","text":"4001 K"},{"key":"c","text":"8000 K"},{"key":"d","text":"2000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(725×10⁻⁹)।
≈ 4000 K।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λT = b।

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2000 K"},{"key":"b","text":"4000 K"},{"key":"c","text":"4001 K"},{"key":"d","text":"8000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(725×10⁻⁹)।
≈ 4000 K।

অন্যগুলো কেন নয়:
- **ক:** λT = b।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8000 K"},{"key":"b","text":"2000 K"},{"key":"c","text":"4000 K"},{"key":"d","text":"4001 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(725×10⁻⁹)।
≈ 4000 K।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λT = b।
- **ঘ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4000 K"},{"key":"b","text":"8000 K"},{"key":"c","text":"4001 K"},{"key":"d","text":"2000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 725 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(725×10⁻⁹)।
≈ 4000 K।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** λT = b।

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7250 K"},{"key":"b","text":"14500 K"},{"key":"c","text":"3625 K"},{"key":"d","text":"7251 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 400 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(400×10⁻⁹)।
≈ 7250 K।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** λT = b।
- **ঘ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 290 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20000 K"},{"key":"b","text":"5000 K"},{"key":"c","text":"10001 K"},{"key":"d","text":"10000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 290 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(290×10⁻⁹)।
≈ 10000 K।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** λT = b।
- **গ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তারার বিকিরণ 290 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10000 K"},{"key":"b","text":"5000 K"},{"key":"c","text":"10001 K"},{"key":"d","text":"20000 K"}]$j$::jsonb, 'engine:AP2.11.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 11, 3) and not exists (select 1 from questions x where x.body = $j$একটি তারার বিকিরণ 290 nm তরঙ্গদৈর্ঘ্যে সর্বোচ্চ। পৃষ্ঠের তাপমাত্রা কত K? (ভীনের ধ্রুবক 2.9×10⁻³ m K)$j$ and x.source_note = 'engine:AP2.11.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = b/λmax = 2.9×10⁻³/(290×10⁻⁹)।
≈ 10000 K।

অন্যগুলো কেন নয়:
- **খ:** λT = b।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> নীল তারা গরম, লাল তারা তুলনামূলক ঠান্ডা।$j$ from q;
