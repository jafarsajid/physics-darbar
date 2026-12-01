-- HSC Physics 2nd paper ch1 (thermodynamics) + ch2 (static electricity): board-standard engine items, bank snapshots and CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.1.t001', pg_temp.tid('phy2', 1, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.1.t001","topic":1,"level":2,"vars":{"Q":{"set":[500,800,1000,1200]},"W":{"set":[200,300,400]}},"variants":[{"stems":["একটি গ্যাসে {Q} J তাপ দেওয়া হলো এবং গ্যাসটি {W} J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?"],"answer":"Q - W","format":"int","distractors":[{"expr":"Q + W","why":"dQ = dU + dW → dU = dQ − dW।"},{"expr":"W - Q","why":"চিহ্ন উল্টো।"},{"expr":"Q","why":"কাজ বাদ দিতে হবে।"}],"solution":["প্রথম সূত্র: dQ = dU + dW।","dU = {Q} − {W} = {=Q-W} J।"],"unit":"J"}],"concept":["সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"600 J"},{"key":"b","text":"800 J"},{"key":"c","text":"−600 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 800 − 200 = 600 J।

অন্যগুলো কেন নয়:
- **খ:** কাজ বাদ দিতে হবে।
- **গ:** চিহ্ন উল্টো।
- **ঘ:** dQ = dU + dW → dU = dQ − dW।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 300 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−500 J"},{"key":"b","text":"1100 J"},{"key":"c","text":"500 J"},{"key":"d","text":"800 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 300 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 800 − 300 = 500 J।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন উল্টো।
- **খ:** dQ = dU + dW → dU = dQ − dW।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"600 J"},{"key":"b","text":"−600 J"},{"key":"c","text":"1400 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1000 − 400 = 600 J।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন উল্টো।
- **গ:** dQ = dU + dW → dU = dQ − dW।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1400 J"},{"key":"b","text":"1000 J"},{"key":"c","text":"600 J"},{"key":"d","text":"−600 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1000 − 400 = 600 J।

অন্যগুলো কেন নয়:
- **ক:** dQ = dU + dW → dU = dQ − dW।
- **খ:** কাজ বাদ দিতে হবে।
- **ঘ:** চিহ্ন উল্টো।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−800 J"},{"key":"b","text":"800 J"},{"key":"c","text":"1200 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1000 − 200 = 800 J।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন উল্টো।
- **গ:** dQ = dU + dW → dU = dQ − dW।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1400 J"},{"key":"b","text":"600 J"},{"key":"c","text":"−600 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1000 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1000 − 400 = 600 J।

অন্যগুলো কেন নয়:
- **ক:** dQ = dU + dW → dU = dQ − dW।
- **গ:** চিহ্ন উল্টো।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 J"},{"key":"b","text":"−600 J"},{"key":"c","text":"600 J"},{"key":"d","text":"800 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 800 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 800 − 200 = 600 J।

অন্যগুলো কেন নয়:
- **ক:** dQ = dU + dW → dU = dQ − dW।
- **খ:** চিহ্ন উল্টো।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 500 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"700 J"},{"key":"b","text":"500 J"},{"key":"c","text":"300 J"},{"key":"d","text":"−300 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 500 J তাপ দেওয়া হলো এবং গ্যাসটি 200 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 500 − 200 = 300 J।

অন্যগুলো কেন নয়:
- **ক:** dQ = dU + dW → dU = dQ − dW।
- **খ:** কাজ বাদ দিতে হবে।
- **ঘ:** চিহ্ন উল্টো।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1200 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"800 J"},{"key":"b","text":"1600 J"},{"key":"c","text":"−800 J"},{"key":"d","text":"1200 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1200 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1200 − 400 = 800 J।

অন্যগুলো কেন নয়:
- **খ:** dQ = dU + dW → dU = dQ − dW।
- **গ:** চিহ্ন উল্টো।
- **ঘ:** কাজ বাদ দিতে হবে।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসে 1200 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1600 J"},{"key":"b","text":"800 J"},{"key":"c","text":"1200 J"},{"key":"d","text":"−800 J"}]$j$::jsonb, 'engine:HP2.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসে 1200 J তাপ দেওয়া হলো এবং গ্যাসটি 400 J কাজ সম্পন্ন করল। অভ্যন্তরীণ শক্তির পরিবর্তন কত?$j$ and x.source_note = 'engine:HP2.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রথম সূত্র: dQ = dU + dW।
dU = 1200 − 400 = 800 J।

অন্যগুলো কেন নয়:
- **ক:** dQ = dU + dW → dU = dQ − dW।
- **গ:** কাজ বাদ দিতে হবে।
- **ঘ:** চিহ্ন উল্টো।

> সিস্টেমে তাপ যোগ ধনাত্মক, সিস্টেম কর্তৃক কাজ ধনাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.1.t002', pg_temp.tid('phy2', 1, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.1.t002","topic":1,"level":2,"vars":{"P":{"set":[1,2,3]},"V1":{"set":[2,3,4]},"dV":{"set":[1,2,3]}},"variants":[{"stems":["{P}×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন {V1} L থেকে {=V1+dV} L হলো। গ্যাস কর্তৃক কৃতকাজ কত?"],"answer":"P*dV*100","format":"int","distractors":[{"expr":"P*dV","why":"L → 10⁻³ m³ ও ×10⁵ Pa।"},{"expr":"P*(V1+dV)*100","why":"আয়তনের পরিবর্তন নিতে হবে।"},{"expr":"P*dV*1000","why":"10⁵ × 10⁻³ = 100।"}],"solution":["W = PΔV = {P}×10⁵ × {dV}×10⁻³।","= {=P*dV*100} J।"],"unit":"J"}],"concept":["স্থির চাপে W = PΔV।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"400 J"},{"key":"c","text":"4000 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = PΔV = 2×10⁵ × 2×10⁻³।
= 400 J।

অন্যগুলো কেন নয়:
- **ক:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **গ:** 10⁵ × 10⁻³ = 100।
- **ঘ:** আয়তনের পরিবর্তন নিতে হবে।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 J"},{"key":"b","text":"200 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = PΔV = 2×10⁵ × 1×10⁻³।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ × 10⁻³ = 100।
- **গ:** আয়তনের পরিবর্তন নিতে হবে।
- **ঘ:** L → 10⁻³ m³ ও ×10⁵ Pa।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 J"},{"key":"b","text":"6000 J"},{"key":"c","text":"1500 J"},{"key":"d","text":"600 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = PΔV = 3×10⁵ × 2×10⁻³।
= 600 J।

অন্যগুলো কেন নয়:
- **ক:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **খ:** 10⁵ × 10⁻³ = 100।
- **গ:** আয়তনের পরিবর্তন নিতে হবে।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 7 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"900 J"},{"key":"b","text":"9000 J"},{"key":"c","text":"2100 J"},{"key":"d","text":"9 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 7 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = PΔV = 3×10⁵ × 3×10⁻³।
= 900 J।

অন্যগুলো কেন নয়:
- **খ:** 10⁵ × 10⁻³ = 100।
- **গ:** আয়তনের পরিবর্তন নিতে হবে।
- **ঘ:** L → 10⁻³ m³ ও ×10⁵ Pa।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"200 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"2000 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = PΔV = 2×10⁵ × 1×10⁻³।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **গ:** আয়তনের পরিবর্তন নিতে হবে।
- **ঘ:** 10⁵ × 10⁻³ = 100।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 6 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3000 J"},{"key":"b","text":"600 J"},{"key":"c","text":"3 J"},{"key":"d","text":"300 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 3 L থেকে 6 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = PΔV = 1×10⁵ × 3×10⁻³।
= 300 J।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ × 10⁻³ = 100।
- **খ:** আয়তনের পরিবর্তন নিতে হবে।
- **গ:** L → 10⁻³ m³ ও ×10⁵ Pa।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 7 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 J"},{"key":"b","text":"2100 J"},{"key":"c","text":"9000 J"},{"key":"d","text":"900 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$3×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 7 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = PΔV = 3×10⁵ × 3×10⁻³।
= 900 J।

অন্যগুলো কেন নয়:
- **ক:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **খ:** আয়তনের পরিবর্তন নিতে হবে।
- **গ:** 10⁵ × 10⁻³ = 100।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 J"},{"key":"b","text":"2000 J"},{"key":"c","text":"2 J"},{"key":"d","text":"200 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = PΔV = 2×10⁵ × 1×10⁻³।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** আয়তনের পরিবর্তন নিতে হবে।
- **খ:** 10⁵ × 10⁻³ = 100।
- **গ:** L → 10⁻³ m³ ও ×10⁵ Pa।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 2 L থেকে 4 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 J"},{"key":"b","text":"2 J"},{"key":"c","text":"200 J"},{"key":"d","text":"400 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 2 L থেকে 4 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = PΔV = 1×10⁵ × 2×10⁻³।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ × 10⁻³ = 100।
- **খ:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **ঘ:** আয়তনের পরিবর্তন নিতে হবে।

> স্থির চাপে W = PΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 J"},{"key":"b","text":"2 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"200 J"}]$j$::jsonb, 'engine:HP2.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa স্থির চাপে একটি গ্যাসের আয়তন 4 L থেকে 5 L হলো। গ্যাস কর্তৃক কৃতকাজ কত?$j$ and x.source_note = 'engine:HP2.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = PΔV = 2×10⁵ × 1×10⁻³।
= 200 J।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ × 10⁻³ = 100।
- **খ:** L → 10⁻³ m³ ও ×10⁵ Pa।
- **গ:** আয়তনের পরিবর্তন নিতে হবে।

> স্থির চাপে W = PΔV।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.2.t001', pg_temp.tid('phy2', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.2.t001","topic":2,"level":2,"vars":{"n":{"set":[1,2,3]},"T":{"set":[300,400,500]}},"contexts":[{"r":2,"L":0.693},{"r":3,"L":1.099},{"r":4,"L":1.386}],"variants":[{"stems":["{n} mol আদর্শ গ্যাস {T} K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন {r} গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)"],"answer":"n*8.31*T*L","format":"r0","unit":"J","distractors":[{"expr":"n*8.31*T*r","why":"W = nRT ln(V₂/V₁) — ln নিতে হবে।"},{"expr":"n*8.31*T","why":"ln(V₂/V₁) গুণ বাকি।"},{"expr":"n*8.31*T*L/2","why":"অর্ধেক নয়।"}],"solution":["W = nRT ln(V₂/V₁) = {n} × 8.31 × {T} × ln {r}।","≈ {=n*8.31*T*L|r0} J।"]}],"concept":["সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3324 J"},{"key":"b","text":"1827 J"},{"key":"c","text":"3653 J"},{"key":"d","text":"9972 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1 × 8.31 × 400 × ln 3।
≈ 3653 J।

অন্যগুলো কেন নয়:
- **ক:** ln(V₂/V₁) গুণ বাকি।
- **খ:** অর্ধেক নয়।
- **ঘ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24930 J"},{"key":"b","text":"8310 J"},{"key":"c","text":"9133 J"},{"key":"d","text":"4566 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 2 × 8.31 × 500 × ln 3।
≈ 9133 J।

অন্যগুলো কেন নয়:
- **ক:** W = nRT ln(V₂/V₁) — ln নিতে হবে।
- **খ:** ln(V₂/V₁) গুণ বাকি।
- **ঘ:** অর্ধেক নয়।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8219 J"},{"key":"b","text":"4110 J"},{"key":"c","text":"22437 J"},{"key":"d","text":"7479 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3 × 8.31 × 300 × ln 3।
≈ 8219 J।

অন্যগুলো কেন নয়:
- **খ:** অর্ধেক নয়।
- **গ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।
- **ঘ:** ln(V₂/V₁) গুণ বাকি।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3455 J"},{"key":"b","text":"9972 J"},{"key":"c","text":"19944 J"},{"key":"d","text":"6911 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 400 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3 × 8.31 × 400 × ln 2।
≈ 6911 J।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** ln(V₂/V₁) গুণ বাকি।
- **গ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2493 J"},{"key":"b","text":"1370 J"},{"key":"c","text":"7479 J"},{"key":"d","text":"2740 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1 × 8.31 × 300 × ln 3।
≈ 2740 J।

অন্যগুলো কেন নয়:
- **ক:** ln(V₂/V₁) গুণ বাকি।
- **খ:** অর্ধেক নয়।
- **গ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13699 J"},{"key":"b","text":"37395 J"},{"key":"c","text":"12465 J"},{"key":"d","text":"6850 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$3 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 3 × 8.31 × 500 × ln 3।
≈ 13699 J।

অন্যগুলো কেন নয়:
- **খ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।
- **গ:** ln(V₂/V₁) গুণ বাকি।
- **ঘ:** অর্ধেক নয়।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2879 J"},{"key":"b","text":"16620 J"},{"key":"c","text":"8310 J"},{"key":"d","text":"5759 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 2 × 8.31 × 500 × ln 2।
≈ 5759 J।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **খ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।
- **গ:** ln(V₂/V₁) গুণ বাকি।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2493 J"},{"key":"b","text":"2740 J"},{"key":"c","text":"7479 J"},{"key":"d","text":"1370 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 3 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1 × 8.31 × 300 × ln 3।
≈ 2740 J।

অন্যগুলো কেন নয়:
- **ক:** ln(V₂/V₁) গুণ বাকি।
- **গ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।
- **ঘ:** অর্ধেক নয়।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2879 J"},{"key":"b","text":"5759 J"},{"key":"c","text":"4155 J"},{"key":"d","text":"16620 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$1 mol আদর্শ গ্যাস 500 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 4 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 1 × 8.31 × 500 × ln 4।
≈ 5759 J।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক নয়।
- **গ:** ln(V₂/V₁) গুণ বাকি।
- **ঘ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4986 J"},{"key":"b","text":"3455 J"},{"key":"c","text":"1728 J"},{"key":"d","text":"9972 J"}]$j$::jsonb, 'engine:HP2.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$2 mol আদর্শ গ্যাস 300 K তাপমাত্রায় সমোষ্ণ প্রক্রিয়ায় প্রসারিত হয়ে আয়তন 2 গুণ হলো। কৃতকাজ কত? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = nRT ln(V₂/V₁) = 2 × 8.31 × 300 × ln 2।
≈ 3455 J।

অন্যগুলো কেন নয়:
- **ক:** ln(V₂/V₁) গুণ বাকি।
- **গ:** অর্ধেক নয়।
- **ঘ:** W = nRT ln(V₂/V₁) — ln নিতে হবে।

> সমোষ্ণ প্রক্রিয়ায় ΔU = 0, তাই Q = W = nRT ln(V₂/V₁)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.2.t002', pg_temp.tid('phy2', 1, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.2.t002","topic":2,"level":2,"vars":{"P":{"set":[1,2]},"k":{"set":[2,4]}},"variants":[{"stems":["একটি আদর্শ গ্যাসের চাপ {P}×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন {k} গুণ করলে নতুন চাপ কত ×10⁵ Pa?"],"answer":"P/k","format":"dec2","distractors":[{"expr":"P*k","why":"PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।"},{"expr":"P/(k*k)","why":"রুদ্ধতাপীয় নয়।"},{"expr":"P","why":"চাপ বদলাবে।"}],"solution":["P₁V₁ = P₂V₂ → P₂ = P₁/{k}।","= {=P/k} ×10⁵ Pa।"],"unit":"×10⁵ Pa"}],"concept":["বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 ×10⁵ Pa"},{"key":"b","text":"1 ×10⁵ Pa"},{"key":"c","text":"2 ×10⁵ Pa"},{"key":"d","text":"0.5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 0.5 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় নয়।
- **খ:** চাপ বদলাবে।
- **গ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 ×10⁵ Pa"},{"key":"b","text":"0.5 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"0.25 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/4।
= 0.25 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** চাপ বদলাবে।
- **খ:** A common slip value — recheck each step.
- **গ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"0.5 ×10⁵ Pa"},{"key":"d","text":"1 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 0.5 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় নয়।
- **খ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **ঘ:** চাপ বদলাবে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"1 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 1 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় নয়।
- **খ:** চাপ বদলাবে।
- **গ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 ×10⁵ Pa"},{"key":"b","text":"1 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"0.25 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/4।
= 0.25 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** চাপ বদলাবে।
- **গ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 ×10⁵ Pa"},{"key":"b","text":"1 ×10⁵ Pa"},{"key":"c","text":"4 ×10⁵ Pa"},{"key":"d","text":"2 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 1 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় নয়।
- **গ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **ঘ:** চাপ বদলাবে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"0.25 ×10⁵ Pa"},{"key":"d","text":"1 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 0.5 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **খ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **গ:** রুদ্ধতাপীয় নয়।
- **ঘ:** চাপ বদলাবে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"0.5 ×10⁵ Pa"},{"key":"d","text":"0.25 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 1×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 0.5 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** চাপ বদলাবে।
- **খ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **ঘ:** রুদ্ধতাপীয় নয়।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 ×10⁵ Pa"},{"key":"b","text":"2 ×10⁵ Pa"},{"key":"c","text":"1 ×10⁵ Pa"},{"key":"d","text":"0.5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 2 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/2।
= 1 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **খ:** চাপ বদলাবে।
- **ঘ:** রুদ্ধতাপীয় নয়।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 ×10⁵ Pa"},{"key":"b","text":"8 ×10⁵ Pa"},{"key":"c","text":"2 ×10⁵ Pa"},{"key":"d","text":"0.5 ×10⁵ Pa"}]$j$::jsonb, 'engine:HP2.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ গ্যাসের চাপ 2×10⁵ Pa। সমোষ্ণ প্রক্রিয়ায় আয়তন 4 গুণ করলে নতুন চাপ কত ×10⁵ Pa?$j$ and x.source_note = 'engine:HP2.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂ → P₂ = P₁/4।
= 0.5 ×10⁵ Pa।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** PV = ধ্রুবক → আয়তন বাড়লে চাপ কমে।
- **গ:** চাপ বদলাবে।

> বয়েলের সূত্র: সমোষ্ণে PV = ধ্রুবক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.2.t003', pg_temp.tid('phy2', 1, 2), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.1.2.t003","topic":2,"level":3,"vars":{"T":{"set":[300,400,600]}},"contexts":[{"k":2,"f":0.758,"g":"1.4","kind":"দ্বিপরমাণুক"},{"k":4,"f":0.574,"g":"1.4","kind":"দ্বিপরমাণুক"},{"k":8,"f":0.435,"g":"1.4","kind":"দ্বিপরমাণুক"}],"variants":[{"stems":["{T} K তাপমাত্রার একটি {kind} গ্যাসকে (γ = {g}) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন {k} গুণ করা হলো। শেষ তাপমাত্রা কত K?"],"answer":"T*f","format":"r0","unit":"K","distractors":[{"expr":"T/k","why":"সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।"},{"expr":"T","why":"রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।"},{"expr":"T/f","why":"প্রসারণে ঠান্ডা হয়।"}],"solution":["TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/{k})^0.4।","≈ {=T*f|r0} K।"]}],"concept":["রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"523 K"},{"key":"b","text":"300 K"},{"key":"c","text":"172 K"},{"key":"d","text":"75 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/4)^0.4।
≈ 172 K।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণে ঠান্ডা হয়।
- **খ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **ঘ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"100 K"},{"key":"b","text":"230 K"},{"key":"c","text":"400 K"},{"key":"d","text":"697 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/4)^0.4।
≈ 230 K।

অন্যগুলো কেন নয়:
- **ক:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।
- **গ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **ঘ:** প্রসারণে ঠান্ডা হয়।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"455 K"},{"key":"b","text":"300 K"},{"key":"c","text":"600 K"},{"key":"d","text":"792 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/2)^0.4।
≈ 455 K।

অন্যগুলো কেন নয়:
- **খ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।
- **গ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **ঘ:** প্রসারণে ঠান্ডা হয়।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 8 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"300 K"},{"key":"b","text":"690 K"},{"key":"c","text":"131 K"},{"key":"d","text":"38 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 8 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/8)^0.4।
≈ 131 K।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **খ:** প্রসারণে ঠান্ডা হয়।
- **ঘ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1045 K"},{"key":"b","text":"150 K"},{"key":"c","text":"344 K"},{"key":"d","text":"600 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/4)^0.4।
≈ 344 K।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণে ঠান্ডা হয়।
- **খ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।
- **ঘ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"600 K"},{"key":"b","text":"300 K"},{"key":"c","text":"792 K"},{"key":"d","text":"455 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/2)^0.4।
≈ 455 K।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **খ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।
- **গ:** প্রসারণে ঠান্ডা হয়।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"792 K"},{"key":"b","text":"455 K"},{"key":"c","text":"600 K"},{"key":"d","text":"300 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/2)^0.4।
≈ 455 K।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণে ঠান্ডা হয়।
- **গ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **ঘ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"400 K"},{"key":"b","text":"230 K"},{"key":"c","text":"697 K"},{"key":"d","text":"100 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 4 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/4)^0.4।
≈ 230 K।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **গ:** প্রসারণে ঠান্ডা হয়।
- **ঘ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"400 K"},{"key":"b","text":"303 K"},{"key":"c","text":"200 K"},{"key":"d","text":"528 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/2)^0.4।
≈ 303 K।

অন্যগুলো কেন নয়:
- **ক:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **গ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।
- **ঘ:** প্রসারণে ঠান্ডা হয়।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"396 K"},{"key":"b","text":"300 K"},{"key":"c","text":"227 K"},{"key":"d","text":"150 K"}]$j$::jsonb, 'engine:HP2.1.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রার একটি দ্বিপরমাণুক গ্যাসকে (γ = 1.4) রুদ্ধতাপীয়ভাবে প্রসারিত করে আয়তন 2 গুণ করা হলো। শেষ তাপমাত্রা কত K?$j$ and x.source_note = 'engine:HP2.1.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$TV^(γ−1) = ধ্রুবক → T₂ = T₁ (1/2)^0.4।
≈ 227 K।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণে ঠান্ডা হয়।
- **খ:** রুদ্ধতাপীয় প্রসারণে তাপমাত্রা কমে।
- **ঘ:** সমোষ্ণ বা বয়েল নয় — TV^{γ−1} ধ্রুবক।

> রুদ্ধতাপীয়: PV^γ = ধ্রুবক, TV^(γ−1) = ধ্রুবক; প্রসারণে শীতল হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.3.t001', pg_temp.tid('phy2', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.3.t001","topic":3,"level":2,"vars":{"n":{"set":[1,2,3]},"dT":{"set":[10,20,50]}},"variants":[{"stems":["{n} mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে {dT} K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)"],"answer":"1.5*n*8.31*dT","format":"r0","distractors":[{"expr":"2.5*n*8.31*dT","why":"স্থির আয়তনে Cv = 3R/2, Cp নয়।"},{"expr":"n*8.31*dT","why":"Cv = 3R/2।"},{"expr":"0.5*n*8.31*dT","why":"3টি স্বাধীনতার মাত্রা।"}],"solution":["Q = nCvΔT, একপরমাণুকে Cv = 3R/2।","= 1.5 × {n} × 8.31 × {dT} ≈ {=1.5*n*8.31*dT|r0} J।"],"unit":"J"}],"concept":["Cp − Cv = R; একপরমাণুক γ = 5/3।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1247 J"},{"key":"b","text":"3116 J"},{"key":"c","text":"1870 J"},{"key":"d","text":"623 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 50 ≈ 1870 J।

অন্যগুলো কেন নয়:
- **ক:** Cv = 3R/2।
- **খ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।
- **ঘ:** 3টি স্বাধীনতার মাত্রা।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"83 J"},{"key":"b","text":"249 J"},{"key":"c","text":"166 J"},{"key":"d","text":"416 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$1 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 1 × 8.31 × 20 ≈ 249 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি স্বাধীনতার মাত্রা।
- **গ:** Cv = 3R/2।
- **ঘ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"623 J"},{"key":"b","text":"374 J"},{"key":"c","text":"249 J"},{"key":"d","text":"125 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 10 ≈ 374 J।

অন্যগুলো কেন নয়:
- **ক:** স্থির আয়তনে Cv = 3R/2, Cp নয়।
- **গ:** Cv = 3R/2।
- **ঘ:** 3টি স্বাধীনতার মাত্রা।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"249 J"},{"key":"b","text":"499 J"},{"key":"c","text":"1247 J"},{"key":"d","text":"748 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 20 ≈ 748 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি স্বাধীনতার মাত্রা।
- **খ:** Cv = 3R/2।
- **গ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1247 J"},{"key":"b","text":"2078 J"},{"key":"c","text":"416 J"},{"key":"d","text":"831 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 2 × 8.31 × 50 ≈ 1247 J।

অন্যগুলো কেন নয়:
- **খ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।
- **গ:** 3টি স্বাধীনতার মাত্রা।
- **ঘ:** Cv = 3R/2।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"416 J"},{"key":"b","text":"83 J"},{"key":"c","text":"166 J"},{"key":"d","text":"249 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 2 × 8.31 × 10 ≈ 249 J।

অন্যগুলো কেন নয়:
- **ক:** স্থির আয়তনে Cv = 3R/2, Cp নয়।
- **খ:** 3টি স্বাধীনতার মাত্রা।
- **গ:** Cv = 3R/2।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1247 J"},{"key":"b","text":"249 J"},{"key":"c","text":"748 J"},{"key":"d","text":"499 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 20 ≈ 748 J।

অন্যগুলো কেন নয়:
- **ক:** স্থির আয়তনে Cv = 3R/2, Cp নয়।
- **খ:** 3টি স্বাধীনতার মাত্রা।
- **ঘ:** Cv = 3R/2।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"831 J"},{"key":"b","text":"1247 J"},{"key":"c","text":"416 J"},{"key":"d","text":"2078 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$2 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 50 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 2 × 8.31 × 50 ≈ 1247 J।

অন্যগুলো কেন নয়:
- **ক:** Cv = 3R/2।
- **গ:** 3টি স্বাধীনতার মাত্রা।
- **ঘ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"249 J"},{"key":"b","text":"499 J"},{"key":"c","text":"748 J"},{"key":"d","text":"1247 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 20 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 20 ≈ 748 J।

অন্যগুলো কেন নয়:
- **ক:** 3টি স্বাধীনতার মাত্রা।
- **খ:** Cv = 3R/2।
- **ঘ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"249 J"},{"key":"b","text":"374 J"},{"key":"c","text":"125 J"},{"key":"d","text":"623 J"}]$j$::jsonb, 'engine:HP2.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$3 mol একপরমাণুক আদর্শ গ্যাসকে স্থির আয়তনে 10 K উত্তপ্ত করতে কত তাপ লাগবে? (R = 8.31 J/mol·K)$j$ and x.source_note = 'engine:HP2.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Q = nCvΔT, একপরমাণুকে Cv = 3R/2।
= 1.5 × 3 × 8.31 × 10 ≈ 374 J।

অন্যগুলো কেন নয়:
- **ক:** Cv = 3R/2।
- **গ:** 3টি স্বাধীনতার মাত্রা।
- **ঘ:** স্থির আয়তনে Cv = 3R/2, Cp নয়।

> Cp − Cv = R; একপরমাণুক γ = 5/3।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.3.q001', pg_temp.tid('phy2', 1, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.1.3.q001","topic":3,"level":2,"stems":["দ্বিপরমাণুক গ্যাসের জন্য γ = Cp/Cv এর মান —"],"options":["1.40","1.67","1.33","1.00"],"answer":0,"why_wrong":{"1":"একপরমাণুকের মান।","2":"বহুপরমাণুকের মান।","3":"γ সর্বদা 1 এর বেশি।"},"explanation":["দ্বিপরমাণুক: Cv = 5R/2, Cp = 7R/2 → γ = 7/5 = 1.4।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দ্বিপরমাণুক গ্যাসের জন্য γ = Cp/Cv এর মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.00"},{"key":"b","text":"1.40"},{"key":"c","text":"1.67"},{"key":"d","text":"1.33"}]$j$::jsonb, 'engine:HP2.1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 3) and not exists (select 1 from questions x where x.body = $j$দ্বিপরমাণুক গ্যাসের জন্য γ = Cp/Cv এর মান —$j$ and x.source_note = 'engine:HP2.1.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্বিপরমাণুক: Cv = 5R/2, Cp = 7R/2 → γ = 7/5 = 1.4।

অন্যগুলো কেন নয়:
- **ক:** γ সর্বদা 1 এর বেশি।
- **গ:** একপরমাণুকের মান।
- **ঘ:** বহুপরমাণুকের মান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.5.t001', pg_temp.tid('phy2', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.5.t001","topic":5,"level":2,"vars":{"T1":{"set":[400,500,600,800]},"T2":{"set":[300,200]}},"variants":[{"stems":["একটি কার্নো ইঞ্জিন {T1} K উৎস ও {T2} K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?"],"answer":"(1 - T2/T1)*100","format":"r1","distractors":[{"expr":"T2/T1*100","why":"η = 1 − T₂/T₁।"},{"expr":"(1 - T1/T2)*100","why":"উল্টো অনুপাত।"},{"expr":"(T1-T2)/T2*100","why":"উৎসের তাপমাত্রা দিয়ে ভাগ।"}],"solution":["η = 1 − T₂/T₁ = 1 − {T2}/{T1}।","≈ {=(1-T2/T1)*100|r1}%।"],"unit":"%"}],"concept":["কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 500 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 %"},{"key":"b","text":"150 %"},{"key":"c","text":"−150 %"},{"key":"d","text":"40 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 500 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 200/500।
≈ 60%।

অন্যগুলো কেন নয়:
- **খ:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **গ:** উল্টো অনুপাত।
- **ঘ:** η = 1 − T₂/T₁।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.3 %"},{"key":"b","text":"75 %"},{"key":"c","text":"25 %"},{"key":"d","text":"−33.3 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 300/400।
≈ 25%।

অন্যগুলো কেন নয়:
- **ক:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **খ:** η = 1 − T₂/T₁।
- **ঘ:** উল্টো অনুপাত।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 %"},{"key":"b","text":"50 %"},{"key":"c","text":"−100 %"},{"key":"d","text":"100 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 200/400।
≈ 50%।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** উল্টো অনুপাত।
- **ঘ:** উৎসের তাপমাত্রা দিয়ে ভাগ।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 600 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−200 %"},{"key":"b","text":"66.7 %"},{"key":"c","text":"200 %"},{"key":"d","text":"33.3 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 600 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 200/600।
≈ 66.7%।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **ঘ:** η = 1 − T₂/T₁।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 800 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−166.7 %"},{"key":"b","text":"37.5 %"},{"key":"c","text":"62.5 %"},{"key":"d","text":"166.7 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 800 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 300/800।
≈ 62.5%।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** η = 1 − T₂/T₁।
- **ঘ:** উৎসের তাপমাত্রা দিয়ে ভাগ।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 %"},{"key":"b","text":"−100 %"},{"key":"c","text":"25 %"},{"key":"d","text":"50 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 200/400।
≈ 50%।

অন্যগুলো কেন নয়:
- **ক:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **খ:** উল্টো অনুপাত।
- **গ:** A common slip value — recheck each step.

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 500 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−66.7 %"},{"key":"b","text":"40 %"},{"key":"c","text":"66.7 %"},{"key":"d","text":"60 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 500 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 300/500।
≈ 40%।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **ঘ:** η = 1 − T₂/T₁।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 800 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"166.7 %"},{"key":"b","text":"37.5 %"},{"key":"c","text":"62.5 %"},{"key":"d","text":"−166.7 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 800 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 300/800।
≈ 62.5%।

অন্যগুলো কেন নয়:
- **ক:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **খ:** η = 1 − T₂/T₁।
- **ঘ:** উল্টো অনুপাত।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 600 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 %"},{"key":"b","text":"25 %"},{"key":"c","text":"−100 %"},{"key":"d","text":"100 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 600 K উৎস ও 300 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 300/600।
≈ 50%।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** উল্টো অনুপাত।
- **ঘ:** উৎসের তাপমাত্রা দিয়ে ভাগ।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 %"},{"key":"b","text":"25 %"},{"key":"c","text":"−100 %"},{"key":"d","text":"50 %"}]$j$::jsonb, 'engine:HP2.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি কার্নো ইঞ্জিন 400 K উৎস ও 200 K তাপগ্রাহকের মধ্যে কাজ করে। ইঞ্জিনের দক্ষতা কত %?$j$ and x.source_note = 'engine:HP2.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$η = 1 − T₂/T₁ = 1 − 200/400।
≈ 50%।

অন্যগুলো কেন নয়:
- **ক:** উৎসের তাপমাত্রা দিয়ে ভাগ।
- **খ:** A common slip value — recheck each step.
- **গ:** উল্টো অনুপাত।

> কার্নো দক্ষতা শুধু দুই তাপমাত্রার উপর নির্ভর করে, কার্যকর বস্তুর উপর নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.5.t002', pg_temp.tid('phy2', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.5.t002","topic":5,"level":2,"vars":{"Q1":{"set":[1000,2000,5000]},"e":{"set":[20,25,40,50]}},"variants":[{"stems":["একটি তাপ ইঞ্জিনের দক্ষতা {e}%। উৎস থেকে {Q1} J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?"],"answer":"Q1*(1 - e/100)","format":"int","distractors":[{"expr":"Q1*e/100","why":"এটা কৃতকাজ।"},{"expr":"Q1","why":"কিছু তাপ কাজে রূপান্তরিত হয়।"},{"expr":"Q1*(1 + e/100)","why":"বর্জিত তাপ গৃহীত তাপের চেয়ে কম।"}],"solution":["W = ηQ₁ = {=Q1*e/100} J।","Q₂ = Q₁ − W = {=Q1*(1-e/100)} J।"],"unit":"J"}],"concept":["Q₁ = W + Q₂।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"2500 J"},{"key":"c","text":"2000 J"},{"key":"d","text":"1500 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ηQ₁ = 500 J।
Q₂ = Q₁ − W = 1500 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৃতকাজ।
- **খ:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **গ:** কিছু তাপ কাজে রূপান্তরিত হয়।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 J"},{"key":"b","text":"1500 J"},{"key":"c","text":"500 J"},{"key":"d","text":"2000 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ηQ₁ = 500 J।
Q₂ = Q₁ − W = 1500 J।

অন্যগুলো কেন নয়:
- **ক:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **গ:** এটা কৃতকাজ।
- **ঘ:** কিছু তাপ কাজে রূপান্তরিত হয়।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 J"},{"key":"b","text":"500 J"},{"key":"c","text":"1500 J"},{"key":"d","text":"2000 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ηQ₁ = 500 J।
Q₂ = Q₁ − W = 1500 J।

অন্যগুলো কেন নয়:
- **ক:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **খ:** এটা কৃতকাজ।
- **ঘ:** কিছু তাপ কাজে রূপান্তরিত হয়।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 50%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 J"},{"key":"b","text":"2000 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"3000 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 50%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ηQ₁ = 1000 J।
Q₂ = Q₁ − W = 1000 J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** কিছু তাপ কাজে রূপান্তরিত হয়।
- **ঘ:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 5000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5000 J"},{"key":"b","text":"1250 J"},{"key":"c","text":"6250 J"},{"key":"d","text":"3750 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 5000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ηQ₁ = 1250 J।
Q₂ = Q₁ − W = 3750 J।

অন্যগুলো কেন নয়:
- **ক:** কিছু তাপ কাজে রূপান্তরিত হয়।
- **খ:** এটা কৃতকাজ।
- **গ:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 50%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3000 J"},{"key":"b","text":"500 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"2000 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 50%। উৎস থেকে 2000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ηQ₁ = 1000 J।
Q₂ = Q₁ − W = 1000 J।

অন্যগুলো কেন নয়:
- **ক:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **খ:** A common slip value — recheck each step.
- **ঘ:** কিছু তাপ কাজে রূপান্তরিত হয়।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1250 J"},{"key":"b","text":"250 J"},{"key":"c","text":"1000 J"},{"key":"d","text":"750 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 25%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ηQ₁ = 250 J।
Q₂ = Q₁ − W = 750 J।

অন্যগুলো কেন নয়:
- **ক:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **খ:** এটা কৃতকাজ।
- **গ:** কিছু তাপ কাজে রূপান্তরিত হয়।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 20%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"1000 J"},{"key":"c","text":"1200 J"},{"key":"d","text":"800 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 20%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ηQ₁ = 200 J।
Q₂ = Q₁ − W = 800 J।

অন্যগুলো কেন নয়:
- **ক:** এটা কৃতকাজ।
- **খ:** কিছু তাপ কাজে রূপান্তরিত হয়।
- **গ:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 20%। উৎস থেকে 5000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4000 J"},{"key":"b","text":"6000 J"},{"key":"c","text":"5000 J"},{"key":"d","text":"1000 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 20%। উৎস থেকে 5000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ηQ₁ = 1000 J।
Q₂ = Q₁ − W = 4000 J।

অন্যগুলো কেন নয়:
- **খ:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **গ:** কিছু তাপ কাজে রূপান্তরিত হয়।
- **ঘ:** এটা কৃতকাজ।

> Q₁ = W + Q₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি তাপ ইঞ্জিনের দক্ষতা 40%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1400 J"},{"key":"b","text":"1000 J"},{"key":"c","text":"600 J"},{"key":"d","text":"400 J"}]$j$::jsonb, 'engine:HP2.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি তাপ ইঞ্জিনের দক্ষতা 40%। উৎস থেকে 1000 J তাপ নিলে তাপগ্রাহকে কত তাপ বর্জন করে?$j$ and x.source_note = 'engine:HP2.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ηQ₁ = 400 J।
Q₂ = Q₁ − W = 600 J।

অন্যগুলো কেন নয়:
- **ক:** বর্জিত তাপ গৃহীত তাপের চেয়ে কম।
- **খ:** কিছু তাপ কাজে রূপান্তরিত হয়।
- **ঘ:** এটা কৃতকাজ।

> Q₁ = W + Q₂।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.5.t003', pg_temp.tid('phy2', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.5.t003","topic":5,"level":2,"vars":{"T1":{"set":[300,310]},"T2":{"set":[250,260,270]}},"variants":[{"stems":["একটি আদর্শ রেফ্রিজারেটর {T2} K শীতল কক্ষ থেকে তাপ নিয়ে {T1} K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?"],"answer":"T2/(T1-T2)","format":"r2","distractors":[{"expr":"T1/(T1-T2)","why":"এটা হিট পাম্পের সহগ।"},{"expr":"(T1-T2)/T1","why":"এটা ইঞ্জিনের দক্ষতা।"},{"expr":"T2/T1","why":"সূত্র: T₂/(T₁ − T₂)।"}],"solution":["COP = T₂/(T₁ − T₂) = {T2}/{=T1-T2}।","≈ {=T2/(T1-T2)|r2}।"]}],"concept":["রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.5"},{"key":"b","text":"0.87"},{"key":"c","text":"7.5"},{"key":"d","text":"0.13"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 260/40।
≈ 6.5।

অন্যগুলো কেন নয়:
- **খ:** সূত্র: T₂/(T₁ − T₂)।
- **গ:** এটা হিট পাম্পের সহগ।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.9"},{"key":"c","text":"9"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 270/30।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** এটা হিট পাম্পের সহগ।
- **খ:** সূত্র: T₂/(T₁ − T₂)।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.9"},{"key":"c","text":"0.1"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 270/30।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** এটা হিট পাম্পের সহগ।
- **খ:** সূত্র: T₂/(T₁ − T₂)।
- **গ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1"},{"key":"b","text":"9"},{"key":"c","text":"10"},{"key":"d","text":"0.9"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 270 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 270/30।
≈ 9।

অন্যগুলো কেন নয়:
- **ক:** এটা ইঞ্জিনের দক্ষতা।
- **গ:** এটা হিট পাম্পের সহগ।
- **ঘ:** সূত্র: T₂/(T₁ − T₂)।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.81"},{"key":"b","text":"4.17"},{"key":"c","text":"5.17"},{"key":"d","text":"0.19"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 250/60।
≈ 4.17।

অন্যগুলো কেন নয়:
- **ক:** সূত্র: T₂/(T₁ − T₂)।
- **গ:** এটা হিট পাম্পের সহগ।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5"},{"key":"b","text":"6.5"},{"key":"c","text":"0.87"},{"key":"d","text":"0.13"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 260/40।
≈ 6.5।

অন্যগুলো কেন নয়:
- **ক:** এটা হিট পাম্পের সহগ।
- **গ:** সূত্র: T₂/(T₁ − T₂)।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.81"},{"key":"b","text":"0.19"},{"key":"c","text":"5.17"},{"key":"d","text":"4.17"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 250/60।
≈ 4.17।

অন্যগুলো কেন নয়:
- **ক:** সূত্র: T₂/(T₁ − T₂)।
- **খ:** এটা ইঞ্জিনের দক্ষতা।
- **গ:** এটা হিট পাম্পের সহগ।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0.83"},{"key":"c","text":"5"},{"key":"d","text":"0.17"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 300 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 250/50।
≈ 5।

অন্যগুলো কেন নয়:
- **ক:** এটা হিট পাম্পের সহগ।
- **খ:** সূত্র: T₂/(T₁ − T₂)।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.2"},{"key":"b","text":"0.84"},{"key":"c","text":"5.2"},{"key":"d","text":"0.16"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 260 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 260/50।
≈ 5.2।

অন্যগুলো কেন নয়:
- **ক:** এটা হিট পাম্পের সহগ।
- **খ:** সূত্র: T₂/(T₁ − T₂)।
- **ঘ:** এটা ইঞ্জিনের দক্ষতা।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.19"},{"key":"b","text":"5.17"},{"key":"c","text":"4.17"},{"key":"d","text":"0.81"}]$j$::jsonb, 'engine:HP2.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 5) and not exists (select 1 from questions x where x.body = $j$একটি আদর্শ রেফ্রিজারেটর 250 K শীতল কক্ষ থেকে তাপ নিয়ে 310 K পরিবেশে ছাড়ে। এর কার্যসম্পাদন সহগ (COP) কত?$j$ and x.source_note = 'engine:HP2.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$COP = T₂/(T₁ − T₂) = 250/60।
≈ 4.17।

অন্যগুলো কেন নয়:
- **ক:** এটা ইঞ্জিনের দক্ষতা।
- **খ:** এটা হিট পাম্পের সহগ।
- **ঘ:** সূত্র: T₂/(T₁ − T₂)।

> রেফ্রিজারেটরের COP 1 এর বেশি হতে পারে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.6.t001', pg_temp.tid('phy2', 1, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.1.6.t001","topic":6,"level":2,"vars":{"m":{"set":[1,2,3]}},"contexts":[{"L":336000,"Lt":"3.36×10⁵","T":273,"what":"0 °C এর বরফ গলে 0 °C এর পানি"},{"L":2260000,"Lt":"2.26×10⁶","T":373,"what":"100 °C এর পানি বাষ্প"}],"variants":[{"stems":["{m} kg {what} হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ {Lt} J/kg)"],"answer":"m*L/T","format":"r0","unit":"J/K","distractors":[{"expr":"m*L/(T-273+100)","why":"কেলভিন স্কেলে নিতে হবে।"},{"expr":"m*L/(2*T)","why":"ΔS = Q/T, অর্ধেক নয়।"},{"expr":"-m*L/T","why":"তাপ গ্রহণে এনট্রপি বাড়ে।"}],"solution":["ΔS = Q/T = mL/T = {m} × {Lt}/{T}।","≈ {=m*L/T|r0} J/K।"]}],"concept":["স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3692 J/K"},{"key":"b","text":"3692 J/K"},{"key":"c","text":"10080 J/K"},{"key":"d","text":"1846 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$3 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔS = Q/T = mL/T = 3 × 3.36×10⁵/273।
≈ 3692 J/K।

অন্যগুলো কেন নয়:
- **ক:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **গ:** কেলভিন স্কেলে নিতে হবে।
- **ঘ:** ΔS = Q/T, অর্ধেক নয়।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1846 J/K"},{"key":"b","text":"−3692 J/K"},{"key":"c","text":"10080 J/K"},{"key":"d","text":"3692 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$3 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔS = Q/T = mL/T = 3 × 3.36×10⁵/273।
≈ 3692 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = Q/T, অর্ধেক নয়।
- **খ:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **গ:** কেলভিন স্কেলে নিতে হবে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6059 J/K"},{"key":"b","text":"−12118 J/K"},{"key":"c","text":"12118 J/K"},{"key":"d","text":"22600 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$2 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔS = Q/T = mL/T = 2 × 2.26×10⁶/373।
≈ 12118 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = Q/T, অর্ধেক নয়।
- **খ:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **ঘ:** কেলভিন স্কেলে নিতে হবে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3029 J/K"},{"key":"b","text":"−6059 J/K"},{"key":"c","text":"11300 J/K"},{"key":"d","text":"6059 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 2.26×10⁶/373।
≈ 6059 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = Q/T, অর্ধেক নয়।
- **খ:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **গ:** কেলভিন স্কেলে নিতে হবে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6059 J/K"},{"key":"b","text":"6059 J/K"},{"key":"c","text":"11300 J/K"},{"key":"d","text":"3029 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 2.26×10⁶/373।
≈ 6059 J/K।

অন্যগুলো কেন নয়:
- **ক:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **গ:** কেলভিন স্কেলে নিতে হবে।
- **ঘ:** ΔS = Q/T, অর্ধেক নয়।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"615 J/K"},{"key":"b","text":"3360 J/K"},{"key":"c","text":"−1231 J/K"},{"key":"d","text":"1231 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 3.36×10⁵/273।
≈ 1231 J/K।

অন্যগুলো কেন নয়:
- **ক:** ΔS = Q/T, অর্ধেক নয়।
- **খ:** কেলভিন স্কেলে নিতে হবে।
- **গ:** তাপ গ্রহণে এনট্রপি বাড়ে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1231 J/K"},{"key":"b","text":"615 J/K"},{"key":"c","text":"−1231 J/K"},{"key":"d","text":"3360 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 3.36×10⁵/273।
≈ 1231 J/K।

অন্যগুলো কেন নয়:
- **খ:** ΔS = Q/T, অর্ধেক নয়।
- **গ:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **ঘ:** কেলভিন স্কেলে নিতে হবে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1231 J/K"},{"key":"b","text":"−1231 J/K"},{"key":"c","text":"615 J/K"},{"key":"d","text":"3360 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 3.36×10⁵/273।
≈ 1231 J/K।

অন্যগুলো কেন নয়:
- **খ:** তাপ গ্রহণে এনট্রপি বাড়ে।
- **গ:** ΔS = Q/T, অর্ধেক নয়।
- **ঘ:** কেলভিন স্কেলে নিতে হবে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1231 J/K"},{"key":"b","text":"3360 J/K"},{"key":"c","text":"615 J/K"},{"key":"d","text":"−1231 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$1 kg 0 °C এর বরফ গলে 0 °C এর পানি হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 3.36×10⁵ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔS = Q/T = mL/T = 1 × 3.36×10⁵/273।
≈ 1231 J/K।

অন্যগুলো কেন নয়:
- **খ:** কেলভিন স্কেলে নিতে হবে।
- **গ:** ΔS = Q/T, অর্ধেক নয়।
- **ঘ:** তাপ গ্রহণে এনট্রপি বাড়ে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22600 J/K"},{"key":"b","text":"6059 J/K"},{"key":"c","text":"12118 J/K"},{"key":"d","text":"−12118 J/K"}]$j$::jsonb, 'engine:HP2.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 6) and not exists (select 1 from questions x where x.body = $j$2 kg 100 °C এর পানি বাষ্প হলে এনট্রপির পরিবর্তন কত J/K? (সুপ্ত তাপ 2.26×10⁶ J/kg)$j$ and x.source_note = 'engine:HP2.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔS = Q/T = mL/T = 2 × 2.26×10⁶/373।
≈ 12118 J/K।

অন্যগুলো কেন নয়:
- **ক:** কেলভিন স্কেলে নিতে হবে।
- **খ:** ΔS = Q/T, অর্ধেক নয়।
- **ঘ:** তাপ গ্রহণে এনট্রপি বাড়ে।

> স্থির তাপমাত্রায় অবস্থার পরিবর্তনে ΔS = mL/T; তাপ গ্রহণে এনট্রপি বৃদ্ধি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.4.p001', pg_temp.tid('phy2', 1, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.1.4.p001","topic":4,"level":2,"stems":{"pick_true":["তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?"],"pick_false":["তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?"]},"true":[{"text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।","why":"কেলভিন-প্ল্যাঙ্ক বিবৃতি।"},{"text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।","why":"ক্লসিয়াস বিবৃতি।"},{"text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।","why":"এনট্রপি নীতি।"},{"text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।","why":"কার্নো উপপাদ্য।"}],"false":[{"text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।","why":"দ্বিতীয় সূত্র ভঙ্গ।"},{"text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।","why":"কমে না।"},{"text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।","why":"বাইরের কাজ লাগে।"},{"text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।","why":"শুধু তাপমাত্রার উপর।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"b","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"},{"key":"c","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"d","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: এনট্রপি নীতি।

অন্যগুলো কেন নয়:
- **ক:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **গ:** False: বাইরের কাজ লাগে।
- **ঘ:** False: শুধু তাপমাত্রার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"b","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"c","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"},{"key":"d","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: কমে না।

অন্যগুলো কেন নয়:
- **খ:** True: ক্লসিয়াস বিবৃতি।
- **গ:** True: কার্নো উপপাদ্য।
- **ঘ:** True: এনট্রপি নীতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"},{"key":"b","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"c","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"d","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কার্নো উপপাদ্য।

অন্যগুলো কেন নয়:
- **খ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **গ:** False: শুধু তাপমাত্রার উপর।
- **ঘ:** False: বাইরের কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"b","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"c","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"d","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দ্বিতীয় সূত্র ভঙ্গ।

অন্যগুলো কেন নয়:
- **খ:** True: ক্লসিয়াস বিবৃতি।
- **গ:** True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।
- **ঘ:** True: এনট্রপি নীতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"b","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"c","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"d","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কার্নো উপপাদ্য।

অন্যগুলো কেন নয়:
- **ক:** False: কমে না।
- **খ:** False: বাইরের কাজ লাগে।
- **গ:** False: শুধু তাপমাত্রার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"b","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"c","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"d","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।

অন্যগুলো কেন নয়:
- **খ:** False: কমে না।
- **গ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **ঘ:** False: বাইরের কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"b","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"d","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: এনট্রপি নীতি।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু তাপমাত্রার উপর।
- **গ:** False: কমে না।
- **ঘ:** False: দ্বিতীয় সূত্র ভঙ্গ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"b","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"d","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ক্লসিয়াস বিবৃতি।

অন্যগুলো কেন নয়:
- **ক:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **খ:** False: বাইরের কাজ লাগে।
- **গ:** False: কমে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"b","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"},{"key":"c","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"d","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বাইরের কাজ লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।
- **খ:** True: কার্নো উপপাদ্য।
- **ঘ:** True: ক্লসিয়াস বিবৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"b","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"c","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"d","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কার্নো উপপাদ্য।

অন্যগুলো কেন নয়:
- **ক:** False: বাইরের কাজ লাগে।
- **খ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **গ:** False: শুধু তাপমাত্রার উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"b","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"c","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"d","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।

অন্যগুলো কেন নয়:
- **ক:** False: বাইরের কাজ লাগে।
- **গ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **ঘ:** False: কমে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"},{"key":"b","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"c","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"d","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কার্নো উপপাদ্য।

অন্যগুলো কেন নয়:
- **খ:** False: বাইরের কাজ লাগে।
- **গ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **ঘ:** False: কমে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"b","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"d","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ক্লসিয়াস বিবৃতি।

অন্যগুলো কেন নয়:
- **খ:** False: শুধু তাপমাত্রার উপর।
- **গ:** False: কমে না।
- **ঘ:** False: বাইরের কাজ লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"},{"key":"b","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"},{"key":"d","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শুধু তাপমাত্রার উপর।

অন্যগুলো কেন নয়:
- **খ:** True: ক্লসিয়াস বিবৃতি।
- **গ:** True: এনট্রপি নীতি।
- **ঘ:** True: কার্নো উপপাদ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"b","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"c","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"d","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কমে না।

অন্যগুলো কেন নয়:
- **ক:** True: ক্লসিয়াস বিবৃতি।
- **গ:** True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।
- **ঘ:** True: কার্নো উপপাদ্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"b","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"d","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: এনট্রপি নীতি।

অন্যগুলো কেন নয়:
- **ক:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **খ:** False: বাইরের কাজ লাগে।
- **গ:** False: কমে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"b","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"},{"key":"c","text":"একই দুই তাপমাত্রার মধ্যে কার্নো ইঞ্জিনের দক্ষতা সর্বোচ্চ।"},{"key":"d","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: কমে না।

অন্যগুলো কেন নয়:
- **খ:** True: ক্লসিয়াস বিবৃতি।
- **গ:** True: কার্নো উপপাদ্য।
- **ঘ:** True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"b","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"},{"key":"c","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"},{"key":"d","text":"বাইরের কাজ ছাড়া তাপ ঠান্ডা বস্তু থেকে গরম বস্তুতে যায় না।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বাইরের কাজ লাগে।

অন্যগুলো কেন নয়:
- **খ:** True: এনট্রপি নীতি।
- **গ:** True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।
- **ঘ:** True: ক্লসিয়াস বিবৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"b","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমের এনট্রপি নিজে থেকে কমতে পারে।"},{"key":"d","text":"কোনো ইঞ্জিনের দক্ষতা 100% হতে পারে না।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কেলভিন-প্ল্যাঙ্ক বিবৃতি।

অন্যগুলো কেন নয়:
- **ক:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **খ:** False: বাইরের কাজ লাগে।
- **গ:** False: কমে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রেফ্রিজারেটর কাজ ছাড়াই চলতে পারে।"},{"key":"b","text":"উপযুক্ত ইঞ্জিনে সব তাপ কাজে রূপান্তর সম্ভব।"},{"key":"c","text":"বিচ্ছিন্ন সিস্টেমে স্বতঃস্ফূর্ত প্রক্রিয়ায় এনট্রপি বাড়ে।"},{"key":"d","text":"কার্নো দক্ষতা কার্যকর বস্তুর উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP2.1.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 4) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার দ্বিতীয় সূত্র অনুসারে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: এনট্রপি নীতি।

অন্যগুলো কেন নয়:
- **ক:** False: বাইরের কাজ লাগে।
- **খ:** False: দ্বিতীয় সূত্র ভঙ্গ।
- **ঘ:** False: শুধু তাপমাত্রার উপর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.2.p001', pg_temp.tid('phy2', 1, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.1.2.p001","topic":2,"level":2,"stems":{"pick_true":["রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?"],"pick_false":["রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।","why":"dQ = 0।"},{"text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।","why":"কাজ অভ্যন্তরীণ শক্তি থেকে।"},{"text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।","why":"দ্রুত প্রসারণ।"},{"text":"PV^γ = ধ্রুবক।","why":"রুদ্ধতাপীয় সমীকরণ।"}],"false":[{"text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।","why":"এটা সমোষ্ণ।"},{"text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।","why":"উত্তপ্ত হয়।"},{"text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।","why":"বেশি খাড়া (γ গুণ)।"},{"text":"প্রক্রিয়াটি খুব ধীরে ঘটে।","why":"দ্রুত ঘটে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"c","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"d","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: dQ = 0।

অন্যগুলো কেন নয়:
- **ক:** False: এটা সমোষ্ণ।
- **খ:** False: উত্তপ্ত হয়।
- **গ:** False: দ্রুত ঘটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"d","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: রুদ্ধতাপীয় সমীকরণ।

অন্যগুলো কেন নয়:
- **ক:** False: উত্তপ্ত হয়।
- **গ:** False: দ্রুত ঘটে।
- **ঘ:** False: এটা সমোষ্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"d","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: এটা সমোষ্ণ।

অন্যগুলো কেন নয়:
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।
- **ঘ:** True: দ্রুত প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"d","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: এটা সমোষ্ণ।

অন্যগুলো কেন নয়:
- **ক:** True: dQ = 0।
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: দ্রুত প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"d","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: উত্তপ্ত হয়।

অন্যগুলো কেন নয়:
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: দ্রুত প্রসারণ।
- **ঘ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"c","text":"PV^γ = ধ্রুবক।"},{"key":"d","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: এটা সমোষ্ণ।

অন্যগুলো কেন নয়:
- **খ:** True: দ্রুত প্রসারণ।
- **গ:** True: রুদ্ধতাপীয় সমীকরণ।
- **ঘ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"c","text":"PV^γ = ধ্রুবক।"},{"key":"d","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: রুদ্ধতাপীয় সমীকরণ।

অন্যগুলো কেন নয়:
- **ক:** False: এটা সমোষ্ণ।
- **খ:** False: দ্রুত ঘটে।
- **ঘ:** False: উত্তপ্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"},{"key":"b","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"c","text":"PV^γ = ধ্রুবক।"},{"key":"d","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: রুদ্ধতাপীয় সমীকরণ।

অন্যগুলো কেন নয়:
- **ক:** False: বেশি খাড়া (γ গুণ)।
- **খ:** False: দ্রুত ঘটে।
- **ঘ:** False: উত্তপ্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"},{"key":"b","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"c","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"},{"key":"d","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: dQ = 0।

অন্যগুলো কেন নয়:
- **খ:** False: উত্তপ্ত হয়।
- **গ:** False: বেশি খাড়া (γ গুণ)।
- **ঘ:** False: দ্রুত ঘটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"},{"key":"d","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: দ্রুত ঘটে।

অন্যগুলো কেন নয়:
- **ক:** True: দ্রুত প্রসারণ।
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: dQ = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"b","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"c","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"d","text":"PV^γ = ধ্রুবক।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: রুদ্ধতাপীয় সমীকরণ।

অন্যগুলো কেন নয়:
- **ক:** False: দ্রুত ঘটে।
- **খ:** False: এটা সমোষ্ণ।
- **গ:** False: উত্তপ্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"c","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"},{"key":"d","text":"PV^γ = ধ্রুবক।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: এটা সমোষ্ণ।

অন্যগুলো কেন নয়:
- **খ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।
- **গ:** True: dQ = 0।
- **ঘ:** True: রুদ্ধতাপীয় সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"},{"key":"d","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: দ্রুত ঘটে।

অন্যগুলো কেন নয়:
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: dQ = 0।
- **ঘ:** True: দ্রুত প্রসারণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"c","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"d","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কাজ অভ্যন্তরীণ শক্তি থেকে।

অন্যগুলো কেন নয়:
- **ক:** False: এটা সমোষ্ণ।
- **গ:** False: দ্রুত ঘটে।
- **ঘ:** False: বেশি খাড়া (γ গুণ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"b","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"c","text":"PV^γ = ধ্রুবক।"},{"key":"d","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: উত্তপ্ত হয়।

অন্যগুলো কেন নয়:
- **ক:** True: দ্রুত প্রসারণ।
- **খ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।
- **গ:** True: রুদ্ধতাপীয় সমীকরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্রিয়া চলাকালে তাপমাত্রা স্থির থাকে।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"d","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: এটা সমোষ্ণ।

অন্যগুলো কেন নয়:
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।
- **ঘ:** True: dQ = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"},{"key":"b","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"c","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"d","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দ্রুত প্রসারণ।

অন্যগুলো কেন নয়:
- **ক:** False: বেশি খাড়া (γ গুণ)।
- **গ:** False: উত্তপ্ত হয়।
- **ঘ:** False: দ্রুত ঘটে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"},{"key":"b","text":"PV^γ = ধ্রুবক।"},{"key":"c","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"},{"key":"d","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বেশি খাড়া (γ গুণ)।

অন্যগুলো কেন নয়:
- **খ:** True: রুদ্ধতাপীয় সমীকরণ।
- **গ:** True: কাজ অভ্যন্তরীণ শক্তি থেকে।
- **ঘ:** True: dQ = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"রুদ্ধতাপীয় সংকোচনে গ্যাস ঠান্ডা হয়।"},{"key":"b","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"c","text":"রুদ্ধতাপীয় রেখা সমোষ্ণ রেখার চেয়ে কম খাড়া।"},{"key":"d","text":"রুদ্ধতাপীয় প্রসারণে গ্যাস শীতল হয়।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কাজ অভ্যন্তরীণ শক্তি থেকে।

অন্যগুলো কেন নয়:
- **ক:** False: উত্তপ্ত হয়।
- **খ:** False: দ্রুত ঘটে।
- **গ:** False: বেশি খাড়া (γ গুণ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"PV^γ = ধ্রুবক।"},{"key":"b","text":"সাইকেলের টায়ার হঠাৎ ফেটে গেলে বাতাস ঠান্ডা লাগে।"},{"key":"c","text":"প্রক্রিয়াটি খুব ধীরে ঘটে।"},{"key":"d","text":"সিস্টেম ও পরিবেশের মধ্যে তাপের আদান-প্রদান হয় না।"}]$j$::jsonb, 'engine:HP2.1.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 2) and not exists (select 1 from questions x where x.body = $j$রুদ্ধতাপীয় প্রক্রিয়া সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.1.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: দ্রুত ঘটে।

অন্যগুলো কেন নয়:
- **ক:** True: রুদ্ধতাপীয় সমীকরণ।
- **খ:** True: দ্রুত প্রসারণ।
- **ঘ:** True: dQ = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.1.1.q001', pg_temp.tid('phy2', 1, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HP2.1.1.q001","topic":1,"level":1,"stems":["তাপগতিবিদ্যার শূন্যতম সূত্র থেকে কোন ধারণা পাওয়া যায়?"],"options":["তাপমাত্রা","অভ্যন্তরীণ শক্তি","এনট্রপি","তাপ"],"answer":0,"why_wrong":{"1":"প্রথম সূত্র।","2":"দ্বিতীয় সূত্র।","3":"তাপ শক্তির রূপ।"},"explanation":["দুটি বস্তু তৃতীয়টির সাথে তাপীয় সাম্যে থাকলে নিজেরাও সাম্যে — তাপমাত্রার ধারণা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তাপগতিবিদ্যার শূন্যতম সূত্র থেকে কোন ধারণা পাওয়া যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"এনট্রপি"},{"key":"b","text":"তাপ"},{"key":"c","text":"তাপমাত্রা"},{"key":"d","text":"অভ্যন্তরীণ শক্তি"}]$j$::jsonb, 'engine:HP2.1.1.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 1, 1) and not exists (select 1 from questions x where x.body = $j$তাপগতিবিদ্যার শূন্যতম সূত্র থেকে কোন ধারণা পাওয়া যায়?$j$ and x.source_note = 'engine:HP2.1.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দুটি বস্তু তৃতীয়টির সাথে তাপীয় সাম্যে থাকলে নিজেরাও সাম্যে — তাপমাত্রার ধারণা।

অন্যগুলো কেন নয়:
- **ক:** দ্বিতীয় সূত্র।
- **খ:** তাপ শক্তির রূপ।
- **ঘ:** প্রথম সূত্র।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সিলিন্ডারে 2 mol দ্বিপরমাণুক আদর্শ গ্যাস 300 K তাপমাত্রায় আছে (γ = 1.4)। গ্যাসটিকে প্রথমে সমোষ্ণ প্রক্রিয়ায় আয়তন দ্বিগুণ করা হলো। অন্য একটি সমান নমুনাকে রুদ্ধতাপীয় প্রক্রিয়ায় আয়তন দ্বিগুণ করা হলো। (R = 8.31 J/mol·K)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সিলিন্ডারে 2 mol দ্বিপরমাণুক আদর্শ গ্যাস 300 K তাপমাত্রায় আছে (γ = 1.4)। গ্যাসটিকে প্রথমে সমোষ্ণ প্রক্রিয়ায় আয়তন দ্বিগুণ করা হলো। অন্য একটি সমান নমুনাকে রুদ্ধতাপীয় প্রক্রিয়ায় আয়তন দ্বিগুণ করা হলো। (R = 8.31 J/mol·K)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$রুদ্ধতাপীয় প্রক্রিয়া কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে প্রক্রিয়ায় সিস্টেম ও পরিবেশের মধ্যে কোনো তাপ বিনিময় হয় না।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমোষ্ণ প্রক্রিয়ায় গ্যাসে তাপ দিলেও তাপমাত্রা বাড়ে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গৃহীত সব তাপ বাহ্যিক কাজে ব্যয় হয়; ΔU = 0, তাই তাপমাত্রা স্থির।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমোষ্ণ প্রক্রিয়ায় কৃতকাজ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$W = nRT ln2 = 2 × 8.31 × 300 × 0.693 ≈ 3455 J।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন প্রক্রিয়ায় গ্যাস বেশি কাজ করবে — গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রুদ্ধতাপীয়: T₂ = 300×(½)^0.4 ≈ 227.4 K; W = nR(T₁−T₂)/(γ−1) = 2×8.31×72.6/0.4 ≈ 3018 J। সমোষ্ণে 3455 J — সমোষ্ণ প্রক্রিয়ায় বেশি কাজ (তাপ সরবরাহ চলতে থাকে)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পেট্রোল ইঞ্জিন 527 °C তাপমাত্রার দহন কক্ষ থেকে তাপ নিয়ে 127 °C তাপমাত্রায় ধোঁয়া বের করে। প্রতি চক্রে এটি 5000 J তাপ গ্রহণ করে এবং 1500 J কাজ করে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পেট্রোল ইঞ্জিন 527 °C তাপমাত্রার দহন কক্ষ থেকে তাপ নিয়ে 127 °C তাপমাত্রায় ধোঁয়া বের করে। প্রতি চক্রে এটি 5000 J তাপ গ্রহণ করে এবং 1500 J কাজ করে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তাপ ইঞ্জিন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে যন্ত্র তাপশক্তিকে যান্ত্রিক কাজে রূপান্তর করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কোনো তাপ ইঞ্জিনের দক্ষতা 100% হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দ্বিতীয় সূত্র অনুযায়ী কিছু তাপ শীতল আধারে বর্জন করতেই হয়; T₂ = 0 K অর্জন অসম্ভব।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ইঞ্জিনটির প্রকৃত দক্ষতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$η = W/Q₁ = 1500/5000 = 30%।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ইঞ্জিন প্রস্তুতকারক দাবি করেন দক্ষতা 55% করা সম্ভব — উদ্দীপকের আলোকে দাবিটি যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কার্নো সর্বোচ্চ দক্ষতা = 1 − 400/800 = 50%। 55% সর্বোচ্চ সীমার বেশি, তাই দাবিটি অসম্ভব।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি রেফ্রিজারেটরের ভেতরের তাপমাত্রা −13 °C এবং রান্নাঘরের তাপমাত্রা 27 °C। রেফ্রিজারেটরটি আদর্শ কার্নো যন্ত্রের মতো আচরণ করে এবং প্রতি সেকেন্ডে ভেতর থেকে 650 J তাপ সরায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি রেফ্রিজারেটরের ভেতরের তাপমাত্রা −13 °C এবং রান্নাঘরের তাপমাত্রা 27 °C। রেফ্রিজারেটরটি আদর্শ কার্নো যন্ত্রের মতো আচরণ করে এবং প্রতি সেকেন্ডে ভেতর থেকে 650 J তাপ সরায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কার্যসম্পাদন সহগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রেফ্রিজারেটর শীতল আধার থেকে যে তাপ সরায় এবং সেজন্য যে কাজ লাগে তার অনুপাত।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$রেফ্রিজারেটরের দরজা খোলা রাখলে ঘর ঠান্ডা হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পেছন দিয়ে ঘরেই Q₂ + W তাপ বর্জন করে, যা সরানো তাপের চেয়ে বেশি — ঘর বরং গরম হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$রেফ্রিজারেটরের কার্যসম্পাদন সহগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$COP = T₂/(T₁−T₂) = 260/40 = 6.5।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$এটি চালাতে কত ওয়াটের মোটর লাগবে এবং প্রতি সেকেন্ডে রান্নাঘরে কত তাপ যাবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$W = Q₂/COP = 650/6.5 = 100 W; রান্নাঘরে Q₁ = 650 + 100 = 750 J প্রতি সেকেন্ডে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$শীতের সকালে 0.5 kg ওজনের 0 °C তাপমাত্রার বরফ একটি গ্লাসে রেখে দেওয়া হলো। ঘরের তাপমাত্রা 27 °C। বরফ সম্পূর্ণ গলে 0 °C এর পানি হলো। (বরফ গলনের সুপ্ত তাপ 3.36×10⁵ J/kg)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$শীতের সকালে 0.5 kg ওজনের 0 °C তাপমাত্রার বরফ একটি গ্লাসে রেখে দেওয়া হলো। ঘরের তাপমাত্রা 27 °C। বরফ সম্পূর্ণ গলে 0 °C এর পানি হলো। (বরফ গলনের সুপ্ত তাপ 3.36×10⁵ J/kg)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$এনট্রপি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সিস্টেমের বিশৃঙ্খলার পরিমাপ; প্রত্যাবর্তী প্রক্রিয়ায় dS = dQ/T।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বরফ গলার সময় তাপ নিলেও তাপমাত্রা বাড়ে না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গৃহীত তাপ অণুর বন্ধন ভাঙতে (অবস্থার পরিবর্তনে) সুপ্ত তাপ হিসেবে ব্যয় হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বরফের এনট্রপির পরিবর্তন নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ΔS = mL/T = 0.5 × 3.36×10⁵ / 273 ≈ 615.4 J/K।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বরফ ও ঘর মিলিয়ে মোট এনট্রপি বাড়ে না কমে — দ্বিতীয় সূত্রের আলোকে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘরের ΔS = −1.68×10⁵/300 = -560 J/K; মোট = 615.4 − 560 = +55.4 J/K > 0। মোট এনট্রপি বাড়ে, প্রক্রিয়াটি স্বতঃস্ফূর্ত — দ্বিতীয় সূত্রের সাথে সামঞ্জস্যপূর্ণ।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সিলিন্ডারে পিস্টন দিয়ে আবদ্ধ গ্যাসে 800 J তাপ দেওয়া হলো। 2×10⁵ Pa স্থির চাপে গ্যাসের আয়তন 2 L থেকে বেড়ে 4.5 L হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সিলিন্ডারে পিস্টন দিয়ে আবদ্ধ গ্যাসে 800 J তাপ দেওয়া হলো। 2×10⁵ Pa স্থির চাপে গ্যাসের আয়তন 2 L থেকে বেড়ে 4.5 L হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$অভ্যন্তরীণ শক্তি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বস্তুর অণুগুলোর গতিশক্তি ও বিভবশক্তির সমষ্টি।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তাপ ও কাজ পথ-নির্ভর রাশি কিন্তু অভ্যন্তরীণ শক্তি নয় — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অভ্যন্তরীণ শক্তি অবস্থা-অপেক্ষক, শুধু আদি ও শেষ অবস্থার উপর নির্ভর করে; তাপ ও কাজ প্রক্রিয়ার পথের উপর নির্ভর করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গ্যাস কর্তৃক কৃতকাজ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$W = PΔV = 2×10⁵ × 2.5×10⁻³ = 500 J।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$গ্যাসের তাপমাত্রা বাড়বে না কমবে — প্রথম সূত্র দিয়ে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ΔU = Q − W = 800 − 500 = +300 J > 0, অভ্যন্তরীণ শক্তি বাড়ে, তাই তাপমাত্রা বাড়বে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$1 mol হিলিয়াম (একপরমাণুক) এবং 1 mol অক্সিজেন (দ্বিপরমাণুক) গ্যাসকে আলাদাভাবে স্থির চাপে 300 K থেকে 350 K এ উত্তপ্ত করা হলো। (R = 8.31 J/mol·K)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$1 mol হিলিয়াম (একপরমাণুক) এবং 1 mol অক্সিজেন (দ্বিপরমাণুক) গ্যাসকে আলাদাভাবে স্থির চাপে 300 K থেকে 350 K এ উত্তপ্ত করা হলো। (R = 8.31 J/mol·K)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মোলার আপেক্ষিক তাপ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 mol পদার্থের তাপমাত্রা 1 K বাড়াতে প্রয়োজনীয় তাপ।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$Cp সর্বদা Cv এর চেয়ে বড় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্থির চাপে তাপের একাংশ প্রসারণের কাজে ব্যয় হয়; তাই একই তাপমাত্রা বৃদ্ধিতে বেশি তাপ লাগে (Cp − Cv = R)।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$হিলিয়ামকে উত্তপ্ত করতে প্রয়োজনীয় তাপ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Q = nCpΔT = 1 × (5/2)(8.31) × 50 ≈ 1038.8 J।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন গ্যাসে বেশি তাপ লাগবে এবং কেন — স্বাধীনতার মাত্রার আলোকে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অক্সিজেন: Q = (7/2)(8.31)(50) ≈ 1454.2 J, হিলিয়ামের চেয়ে বেশি। দ্বিপরমাণুক অণুর ঘূর্ণনের অতিরিক্ত 2টি স্বাধীনতার মাত্রায় শক্তি ভাগ হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি তাপবিদ্যুৎ কেন্দ্রের বয়লারে বাষ্পের তাপমাত্রা 227 °C এবং পাশের নদীর পানির তাপমাত্রা 27 °C। কেন্দ্রটি ঘণ্টায় 3.6×10¹⁰ J তাপ গ্রহণ করে এবং প্রকৃত দক্ষতা কার্নো দক্ষতার 60%।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি তাপবিদ্যুৎ কেন্দ্রের বয়লারে বাষ্পের তাপমাত্রা 227 °C এবং পাশের নদীর পানির তাপমাত্রা 27 °C। কেন্দ্রটি ঘণ্টায় 3.6×10¹⁰ J তাপ গ্রহণ করে এবং প্রকৃত দক্ষতা কার্নো দক্ষতার 60%।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তাপগতিবিদ্যার দ্বিতীয় সূত্রের কেলভিন-প্ল্যাঙ্ক বিবৃতি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো চক্রীয় যন্ত্র একটি উৎস থেকে তাপ নিয়ে সম্পূর্ণটাই কাজে রূপান্তর করতে পারে না।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শীতল আধারের তাপমাত্রা কমালে ইঞ্জিনের দক্ষতা বাড়ে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$η = 1 − T₂/T₁; T₂ কমলে T₂/T₁ কমে, ফলে η বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কেন্দ্রটির কার্নো দক্ষতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$η = 1 − 300/500 = 40%।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কেন্দ্রটির বিদ্যুৎ ক্ষমতা কত মেগাওয়াট এবং প্রতি ঘণ্টায় নদীতে কত তাপ যায় — পরিবেশের উপর প্রভাবসহ বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রকৃত η = 0.6 × 40% = 24%; ক্ষমতা = 0.24 × 3.6×10¹⁰/3600 = 2.4×10⁶ W = 2.4 MW; নদীতে = 0.76 × 3.6×10¹⁰ = 2.74×10¹⁰ J/ঘণ্টা — তাপ দূষণে জলজ প্রাণীর ক্ষতি হতে পারে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 1, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সাইকেলের পাম্পের নল হাত দিয়ে চেপে ধরে পিস্টন দ্রুত নিচে নামানো হলো। ভেতরের বাতাসের আদি চাপ 1×10⁵ Pa, তাপমাত্রা 27 °C, আয়তন 400 cm³। চাপ দেওয়ার পর আয়তন হলো 200 cm³। (γ = 1.4, 2^1.4 = 2.64, 2^0.4 = 1.32)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সাইকেলের পাম্পের নল হাত দিয়ে চেপে ধরে পিস্টন দ্রুত নিচে নামানো হলো। ভেতরের বাতাসের আদি চাপ 1×10⁵ Pa, তাপমাত্রা 27 °C, আয়তন 400 cm³। চাপ দেওয়ার পর আয়তন হলো 200 cm³। (γ = 1.4, 2^1.4 = 2.64, 2^0.4 = 1.32)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সমোষ্ণ প্রক্রিয়া কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে প্রক্রিয়ায় সিস্টেমের তাপমাত্রা স্থির থাকে।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পাম্প করার পর নলটি গরম অনুভূত হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দ্রুত সংকোচন রুদ্ধতাপীয়; কৃতকাজ অভ্যন্তরীণ শক্তি বাড়ায়, তাই তাপমাত্রা বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সংকোচনের পর বাতাসের চাপ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P₂ = P₁(V₁/V₂)^γ = 1×10⁵ × 2.64 = 2.64×10⁵ Pa।$s$::text), null);
  tid := pg_temp.tid('phy2', 1, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সংকোচন ধীরে (সমোষ্ণে) করলে চূড়ান্ত চাপ ও তাপমাত্রা কীভাবে ভিন্ন হতো — তুলনামূলক বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$রুদ্ধতাপীয়: T₂ = 300 × 1.32 = 396 K (123 °C), P = 2.64×10⁵ Pa। সমোষ্ণ: T = 300 K, P = 2×10⁵ Pa। দ্রুত সংকোচনে চাপ ও তাপমাত্রা উভয়ই বেশি।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.1.t001', pg_temp.tid('phy2', 2, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.1.t001","topic":1,"level":2,"vars":{"q1":{"set":[1,2,3,4]},"q2":{"set":[2,3,5]},"r":{"set":[1,2,3]}},"variants":[{"stems":["বায়ুতে {r} cm দূরত্বে রাখা {q1} μC ও {q2} μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)"],"answer":"9e9*q1*q2*1e-12/(r*r*1e-4)","format":"r1","distractors":[{"expr":"9e9*q1*q2*1e-12/(r*1e-2)","why":"r² নিতে হবে।"},{"expr":"9e9*q1*q2*1e-12/(r*r)","why":"cm → m।"},{"expr":"9e9*q1*q2*1e-6/(r*r*1e-4)","why":"μC = 10⁻⁶ C, গুণফলে 10⁻¹²।"}],"solution":["F = kq₁q₂/r² = 9×10⁹ × {q1}×10⁻⁶ × {q2}×10⁻⁶ / ({r}×10⁻²)²।","≈ {=9e9*q1*q2*1e-12/(r*r*1e-4)|r1} N।"],"unit":"N"}],"concept":["কুলম্বের সূত্র: F ∝ q₁q₂/r²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 1 cm দূরত্বে রাখা 2 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1080 N"},{"key":"b","text":"0.1 N"},{"key":"c","text":"5.4 N"},{"key":"d","text":"540 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 1 cm দূরত্বে রাখা 2 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 2×10⁻⁶ × 3×10⁻⁶ / (1×10⁻²)²।
≈ 540 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm → m।
- **গ:** r² নিতে হবে।

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 2 cm দূরত্বে রাখা 1 μC ও 2 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.9 N"},{"key":"b","text":"22.5 N"},{"key":"c","text":"90 N"},{"key":"d","text":"45 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 2 cm দূরত্বে রাখা 1 μC ও 2 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 2×10⁻⁶ / (2×10⁻²)²।
≈ 45 N।

অন্যগুলো কেন নয়:
- **ক:** r² নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 1 cm দূরত্বে রাখা 4 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 N"},{"key":"b","text":"1080 N"},{"key":"c","text":"2160 N"},{"key":"d","text":"10.8 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 1 cm দূরত্বে রাখা 4 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 4×10⁻⁶ × 3×10⁻⁶ / (1×10⁻²)²।
≈ 1080 N।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** r² নিতে হবে।

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 3 cm দূরত্বে রাখা 1 μC ও 2 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"0.6 N"},{"key":"c","text":"40 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 3 cm দূরত্বে রাখা 1 μC ও 2 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 2×10⁻⁶ / (3×10⁻²)²।
≈ 20 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** r² নিতে হবে।
- **গ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 1 cm দূরত্বে রাখা 2 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 N"},{"key":"b","text":"900 N"},{"key":"c","text":"1800 N"},{"key":"d","text":"0.1 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 1 cm দূরত্বে রাখা 2 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 2×10⁻⁶ × 5×10⁻⁶ / (1×10⁻²)²।
≈ 900 N।

অন্যগুলো কেন নয়:
- **ক:** r² নিতে হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 3 cm দূরত্বে রাখা 4 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.6 N"},{"key":"b","text":"240 N"},{"key":"c","text":"60 N"},{"key":"d","text":"120 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 3 cm দূরত্বে রাখা 4 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 4×10⁻⁶ × 3×10⁻⁶ / (3×10⁻²)²।
≈ 120 N।

অন্যগুলো কেন নয়:
- **ক:** r² নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 2 cm দূরত্বে রাখা 2 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"270 N"},{"key":"b","text":"2.7 N"},{"key":"c","text":"67.5 N"},{"key":"d","text":"135 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 2 cm দূরত্বে রাখা 2 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 2×10⁻⁶ × 3×10⁻⁶ / (2×10⁻²)²।
≈ 135 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** r² নিতে হবে।
- **গ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 2 cm দূরত্বে রাখা 1 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"225 N"},{"key":"b","text":"2.3 N"},{"key":"c","text":"112.5 N"},{"key":"d","text":"56.2 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 2 cm দূরত্বে রাখা 1 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 1×10⁻⁶ × 5×10⁻⁶ / (2×10⁻²)²।
≈ 112.5 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** r² নিতে হবে।
- **ঘ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 1 cm দূরত্বে রাখা 3 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1350 N"},{"key":"b","text":"13.5 N"},{"key":"c","text":"0.1 N"},{"key":"d","text":"2700 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 1 cm দূরত্বে রাখা 3 μC ও 5 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 5×10⁻⁶ / (1×10⁻²)²।
≈ 1350 N।

অন্যগুলো কেন নয়:
- **খ:** r² নিতে হবে।
- **গ:** cm → m।
- **ঘ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে 2 cm দূরত্বে রাখা 3 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.1 N"},{"key":"b","text":"101.3 N"},{"key":"c","text":"202.5 N"},{"key":"d","text":"405 N"}]$j$::jsonb, 'engine:HP2.2.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে 2 cm দূরত্বে রাখা 3 μC ও 3 μC আধানের মধ্যে বল কত N? (k = 9×10⁹ N·m²/C²)$j$ and x.source_note = 'engine:HP2.2.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F = kq₁q₂/r² = 9×10⁹ × 3×10⁻⁶ × 3×10⁻⁶ / (2×10⁻²)²।
≈ 202.5 N।

অন্যগুলো কেন নয়:
- **ক:** r² নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> কুলম্বের সূত্র: F ∝ q₁q₂/r²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.1.t002', pg_temp.tid('phy2', 2, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.1.t002","topic":1,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["দুটি আধানের মধ্যবর্তী দূরত্ব {k} গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?"],"answer":"1/(k*k)","format":"frac","distractors":[{"expr":"1/k","why":"F ∝ 1/r²।"},{"expr":"k*k","why":"দূরত্ব বাড়লে বল কমে।"},{"expr":"k","why":"বিপরীত বর্গ।"}],"solution":["F ∝ 1/r²।","→ 1/{=k*k} গুণ।"]}],"concept":["কুলম্বের বিপরীত বর্গীয় সূত্র।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** F ∝ 1/r²।
- **খ:** দূরত্ব বাড়লে বল কমে।
- **ঘ:** বিপরীত বর্গ।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব বাড়লে বল কমে।
- **গ:** F ∝ 1/r²।
- **ঘ:** বিপরীত বর্গ।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"9"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত বর্গ।
- **খ:** দূরত্ব বাড়লে বল কমে।
- **গ:** F ∝ 1/r²।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** দূরত্ব বাড়লে বল কমে।
- **গ:** F ∝ 1/r²।
- **ঘ:** বিপরীত বর্গ।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত বর্গ।
- **খ:** F ∝ 1/r²।
- **গ:** দূরত্ব বাড়লে বল কমে।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** F ∝ 1/r²।
- **খ:** দূরত্ব বাড়লে বল কমে।
- **গ:** বিপরীত বর্গ।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** F ∝ 1/r²।
- **গ:** দূরত্ব বাড়লে বল কমে।
- **ঘ:** বিপরীত বর্গ।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 2 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F ∝ 1/r²।
→ 1/4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত বর্গ।
- **খ:** দূরত্ব বাড়লে বল কমে।
- **গ:** F ∝ 1/r²।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** দূরত্ব বাড়লে বল কমে।
- **গ:** বিপরীত বর্গ।
- **ঘ:** F ∝ 1/r²।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"3"},{"key":"c","text":"$\\frac{1}{3}$"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.2.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$দুটি আধানের মধ্যবর্তী দূরত্ব 3 গুণ করলে তাদের মধ্যকার বল কত গুণ হবে?$j$ and x.source_note = 'engine:HP2.2.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F ∝ 1/r²।
→ 1/9 গুণ।

অন্যগুলো কেন নয়:
- **খ:** বিপরীত বর্গ।
- **গ:** F ∝ 1/r²।
- **ঘ:** দূরত্ব বাড়লে বল কমে।

> কুলম্বের বিপরীত বর্গীয় সূত্র।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.1.t003', pg_temp.tid('phy2', 2, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.1.t003","topic":1,"level":2,"vars":{"K":{"set":[2,4,5,80]}},"variants":[{"stems":["বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা {K} এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?"],"answer":"1/K","format":"frac","distractors":[{"expr":"K","why":"মাধ্যমে বল কমে।"},{"expr":"1/(K*K)","why":"F' = F/K।"},{"expr":"1","why":"মাধ্যমে বল বদলায়।"}],"solution":["F' = F/K।","= F/{K}।"],"unit":"F"}],"concept":["মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 F"},{"key":"b","text":"2 F"},{"key":"c","text":"$\\frac{1}{4}$ F"},{"key":"d","text":"$\\frac{1}{2}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F' = F/K।
= F/2।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে বল বদলায়।
- **খ:** মাধ্যমে বল কমে।
- **গ:** F' = F/K।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 F"},{"key":"b","text":"$\\frac{1}{5}$ F"},{"key":"c","text":"1 F"},{"key":"d","text":"$\\frac{2}{5}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F' = F/K।
= F/5।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে বল কমে।
- **গ:** মাধ্যমে বল বদলায়।
- **ঘ:** A common slip value — recheck each step.

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 F"},{"key":"b","text":"$\\frac{1}{5}$ F"},{"key":"c","text":"5 F"},{"key":"d","text":"$\\frac{2}{5}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F' = F/K।
= F/5।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে বল বদলায়।
- **গ:** মাধ্যমে বল কমে।
- **ঘ:** A common slip value — recheck each step.

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 4 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 F"},{"key":"b","text":"$\\frac{1}{2}$ F"},{"key":"c","text":"4 F"},{"key":"d","text":"$\\frac{1}{4}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 4 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F' = F/K।
= F/4।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে বল বদলায়।
- **খ:** A common slip value — recheck each step.
- **গ:** মাধ্যমে বল কমে।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 4 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$ F"},{"key":"b","text":"$\\frac{1}{4}$ F"},{"key":"c","text":"1 F"},{"key":"d","text":"4 F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 4 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F' = F/K।
= F/4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** মাধ্যমে বল বদলায়।
- **ঘ:** মাধ্যমে বল কমে।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$ F"},{"key":"b","text":"$\\frac{1}{4}$ F"},{"key":"c","text":"1 F"},{"key":"d","text":"2 F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F' = F/K।
= F/2।

অন্যগুলো কেন নয়:
- **খ:** F' = F/K।
- **গ:** মাধ্যমে বল বদলায়।
- **ঘ:** মাধ্যমে বল কমে।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{5}$ F"},{"key":"b","text":"1 F"},{"key":"c","text":"5 F"},{"key":"d","text":"$\\frac{2}{5}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F' = F/K।
= F/5।

অন্যগুলো কেন নয়:
- **খ:** মাধ্যমে বল বদলায়।
- **গ:** মাধ্যমে বল কমে।
- **ঘ:** A common slip value — recheck each step.

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$ F"},{"key":"b","text":"$\\frac{1}{4}$ F"},{"key":"c","text":"2 F"},{"key":"d","text":"1 F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$F' = F/K।
= F/2।

অন্যগুলো কেন নয়:
- **খ:** F' = F/K।
- **গ:** মাধ্যমে বল কমে।
- **ঘ:** মাধ্যমে বল বদলায়।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 F"},{"key":"b","text":"$\\frac{1}{4}$ F"},{"key":"c","text":"2 F"},{"key":"d","text":"$\\frac{1}{2}$ F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 2 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$F' = F/K।
= F/2।

অন্যগুলো কেন নয়:
- **ক:** মাধ্যমে বল বদলায়।
- **খ:** F' = F/K।
- **গ:** মাধ্যমে বল কমে।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{2}{5}$ F"},{"key":"b","text":"$\\frac{1}{5}$ F"},{"key":"c","text":"5 F"},{"key":"d","text":"1 F"}]$j$::jsonb, 'engine:HP2.2.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 1) and not exists (select 1 from questions x where x.body = $j$বায়ুতে দুটি আধানের মধ্যে বল F। এদের আপেক্ষিক ভেদনযোগ্যতা 5 এর মাধ্যমে একই দূরত্বে রাখলে বল কত হবে?$j$ and x.source_note = 'engine:HP2.2.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$F' = F/K।
= F/5।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** মাধ্যমে বল কমে।
- **ঘ:** মাধ্যমে বল বদলায়।

> মাধ্যমের ভেদনযোগ্যতা বাড়লে কুলম্ব বল কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.2.t001', pg_temp.tid('phy2', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.2.t001","topic":2,"level":2,"vars":{"q":{"set":[2,4,5,8]},"r":{"set":[10,20,30]}},"variants":[{"stems":["{q} μC বিন্দু আধান থেকে {r} cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)"],"answer":"9e9*q*1e-6/(r*r*1e-4)","format":"sig3","distractors":[{"expr":"9e9*q*1e-6/(r*1e-2)","why":"E = kq/r², বিভব নয়।"},{"expr":"9e9*q/(r*r*1e-4)","why":"μC → 10⁻⁶ C।"},{"expr":"9e9*q*1e-6/(r*r)","why":"cm → m।"}],"solution":["E = kq/r² = 9×10⁹ × {q}×10⁻⁶ / ({r}×10⁻²)²।","≈ {=9e9*q*1e-6/(r*r*1e-4)|sig3} N/C।"],"unit":"N/C"}],"concept":["তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 N/C"},{"key":"b","text":"$1.8\\times10^{6}$ N/C"},{"key":"c","text":"$1.8\\times10^{12}$ N/C"},{"key":"d","text":"$3.6\\times10^{5}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 8×10⁻⁶ / (20×10⁻²)²।
≈ $1.8\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** μC → 10⁻⁶ C।
- **ঘ:** E = kq/r², বিভব নয়।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90000 N/C"},{"key":"b","text":"$4.5\\times10^{5}$ N/C"},{"key":"c","text":"$4.5\\times10^{11}$ N/C"},{"key":"d","text":"45 N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 2×10⁻⁶ / (20×10⁻²)²।
≈ $4.5\times10^{5}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** E = kq/r², বিভব নয়।
- **গ:** μC → 10⁻⁶ C।
- **ঘ:** cm → m।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.13\\times10^{6}$ N/C"},{"key":"b","text":"$1.13\\times10^{12}$ N/C"},{"key":"c","text":"$2.25\\times10^{5}$ N/C"},{"key":"d","text":"113 N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 5×10⁻⁶ / (20×10⁻²)²।
≈ $1.13\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **খ:** μC → 10⁻⁶ C।
- **গ:** E = kq/r², বিভব নয়।
- **ঘ:** cm → m।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.8\\times10^{5}$ N/C"},{"key":"b","text":"90 N/C"},{"key":"c","text":"$9\\times10^{5}$ N/C"},{"key":"d","text":"$9\\times10^{11}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$4 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 4×10⁻⁶ / (20×10⁻²)²।
≈ $9\times10^{5}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** E = kq/r², বিভব নয়।
- **খ:** cm → m।
- **ঘ:** μC → 10⁻⁶ C।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.8\\times10^{6}$ N/C"},{"key":"b","text":"$1.8\\times10^{5}$ N/C"},{"key":"c","text":"180 N/C"},{"key":"d","text":"$1.8\\times10^{12}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 2×10⁻⁶ / (10×10⁻²)²।
≈ $1.8\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **খ:** E = kq/r², বিভব নয়।
- **গ:** cm → m।
- **ঘ:** μC → 10⁻⁶ C।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 N/C"},{"key":"b","text":"$1.8\\times10^{5}$ N/C"},{"key":"c","text":"$1.8\\times10^{6}$ N/C"},{"key":"d","text":"$1.8\\times10^{12}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 2×10⁻⁶ / (10×10⁻²)²।
≈ $1.8\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** E = kq/r², বিভব নয়।
- **ঘ:** μC → 10⁻⁶ C।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 N/C"},{"key":"b","text":"$1.8\\times10^{6}$ N/C"},{"key":"c","text":"$1.8\\times10^{5}$ N/C"},{"key":"d","text":"$1.8\\times10^{12}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$2 μC বিন্দু আধান থেকে 10 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 2×10⁻⁶ / (10×10⁻²)²।
≈ $1.8\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** E = kq/r², বিভব নয়।
- **ঘ:** μC → 10⁻⁶ C।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 μC বিন্দু আধান থেকে 30 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 N/C"},{"key":"b","text":"$8\\times10^{5}$ N/C"},{"key":"c","text":"$2.4\\times10^{5}$ N/C"},{"key":"d","text":"$8\\times10^{11}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 μC বিন্দু আধান থেকে 30 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 8×10⁻⁶ / (30×10⁻²)²।
≈ $8\times10^{5}$ N/C।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** E = kq/r², বিভব নয়।
- **ঘ:** μC → 10⁻⁶ C।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC বিন্দু আধান থেকে 30 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\times10^{5}$ N/C"},{"key":"b","text":"$5\\times10^{11}$ N/C"},{"key":"c","text":"50 N/C"},{"key":"d","text":"$1.5\\times10^{5}$ N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 μC বিন্দু আধান থেকে 30 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 5×10⁻⁶ / (30×10⁻²)²।
≈ $5\times10^{5}$ N/C।

অন্যগুলো কেন নয়:
- **খ:** μC → 10⁻⁶ C।
- **গ:** cm → m।
- **ঘ:** E = kq/r², বিভব নয়।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1.8\\times10^{6}$ N/C"},{"key":"b","text":"$1.8\\times10^{12}$ N/C"},{"key":"c","text":"$3.6\\times10^{5}$ N/C"},{"key":"d","text":"180 N/C"}]$j$::jsonb, 'engine:HP2.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 μC বিন্দু আধান থেকে 20 cm দূরে তড়িৎ প্রাবল্য কত N/C? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$E = kq/r² = 9×10⁹ × 8×10⁻⁶ / (20×10⁻²)²।
≈ $1.8\times10^{6}$ N/C।

অন্যগুলো কেন নয়:
- **খ:** μC → 10⁻⁶ C।
- **গ:** E = kq/r², বিভব নয়।
- **ঘ:** cm → m।

> তড়িৎ প্রাবল্য ভেক্টর; বিভব স্কেলার।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.3.t001', pg_temp.tid('phy2', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.3.t001","topic":3,"level":2,"vars":{"q":{"set":[2,3,5]},"r":{"set":[10,15,30]}},"variants":[{"stems":["{q} nC আধান থেকে {r} cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)"],"answer":"9e9*q*1e-9/(r*1e-2)","format":"r0","distractors":[{"expr":"9e9*q*1e-9/(r*r*1e-4)","why":"V = kq/r, r² নয়।"},{"expr":"9e9*q*1e-9/r","why":"cm → m।"},{"expr":"9*q/r","why":"এককে ভুল।"}],"solution":["V = kq/r = 9×10⁹ × {q}×10⁻⁹ / {r}×10⁻²।","= {=9e9*q*1e-9/(r*1e-2)|r0} V।"],"unit":"V"}],"concept":["বিভব ∝ 1/r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"60 V"},{"key":"c","text":"200 V"},{"key":"d","text":"120 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$2 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kq/r = 9×10⁹ × 2×10⁻⁹ / 30×10⁻²।
= 60 V।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** V = kq/r, r² নয়।
- **ঘ:** A common slip value — recheck each step.

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1200 V"},{"key":"b","text":"180 V"},{"key":"c","text":"360 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$3 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kq/r = 9×10⁹ × 3×10⁻⁹ / 15×10⁻²।
= 180 V।

অন্যগুলো কেন নয়:
- **ক:** V = kq/r, r² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 V"},{"key":"b","text":"360 V"},{"key":"c","text":"2 V"},{"key":"d","text":"1200 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$3 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kq/r = 9×10⁹ × 3×10⁻⁹ / 15×10⁻²।
= 180 V।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** cm → m।
- **ঘ:** V = kq/r, r² নয়।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 nC আধান থেকে 10 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 V"},{"key":"b","text":"1800 V"},{"key":"c","text":"360 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$2 nC আধান থেকে 10 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kq/r = 9×10⁹ × 2×10⁻⁹ / 10×10⁻²।
= 180 V।

অন্যগুলো কেন নয়:
- **খ:** V = kq/r, r² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240 V"},{"key":"b","text":"120 V"},{"key":"c","text":"1 V"},{"key":"d","text":"800 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$2 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kq/r = 9×10⁹ × 2×10⁻⁹ / 15×10⁻²।
= 120 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** cm → m।
- **ঘ:** V = kq/r, r² নয়।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120 V"},{"key":"b","text":"800 V"},{"key":"c","text":"240 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$2 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kq/r = 9×10⁹ × 2×10⁻⁹ / 15×10⁻²।
= 120 V।

অন্যগুলো কেন নয়:
- **খ:** V = kq/r, r² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 V"},{"key":"b","text":"300 V"},{"key":"c","text":"180 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$3 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = kq/r = 9×10⁹ × 3×10⁻⁹ / 30×10⁻²।
= 90 V।

অন্যগুলো কেন নয়:
- **খ:** V = kq/r, r² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 V"},{"key":"b","text":"300 V"},{"key":"c","text":"600 V"},{"key":"d","text":"2000 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 nC আধান থেকে 15 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kq/r = 9×10⁹ × 5×10⁻⁹ / 15×10⁻²।
= 300 V।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** V = kq/r, r² নয়।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 V"},{"key":"b","text":"150 V"},{"key":"c","text":"300 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 nC আধান থেকে 30 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = kq/r = 9×10⁹ × 5×10⁻⁹ / 30×10⁻²।
= 150 V।

অন্যগুলো কেন নয়:
- **ক:** V = kq/r, r² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm → m।

> বিভব ∝ 1/r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 nC আধান থেকে 10 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"360 V"},{"key":"b","text":"2 V"},{"key":"c","text":"1800 V"},{"key":"d","text":"180 V"}]$j$::jsonb, 'engine:HP2.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$2 nC আধান থেকে 10 cm দূরের কোনো বিন্দুর তড়িৎ বিভব কত V? (k = 9×10⁹)$j$ and x.source_note = 'engine:HP2.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = kq/r = 9×10⁹ × 2×10⁻⁹ / 10×10⁻²।
= 180 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm → m।
- **গ:** V = kq/r, r² নয়।

> বিভব ∝ 1/r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.3.t002', pg_temp.tid('phy2', 2, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.3.t002","topic":3,"level":2,"vars":{"q":{"set":[2,5,10]},"V":{"set":[50,100,200]}},"variants":[{"stems":["{q} μC আধানকে {V} V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?"],"answer":"q*V*1e-6*1000","format":"r1","distractors":[{"expr":"q*V","why":"μC → 10⁻⁶ C।"},{"expr":"q*V*1e-6","why":"J থেকে mJ এ নাও।"},{"expr":"q*V*1e-3*1000","why":"μ = 10⁻⁶।"}],"solution":["W = qV = {q}×10⁻⁶ × {V} J।","= {=q*V*1e-3|r1} mJ।"],"unit":"mJ"}],"concept":["W = qΔV।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 mJ"},{"key":"b","text":"0.5 mJ"},{"key":"c","text":"500 mJ"},{"key":"d","text":"1 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 100 J।
= 0.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** μC → 10⁻⁶ C।
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 mJ"},{"key":"b","text":"0.5 mJ"},{"key":"c","text":"0.3 mJ"},{"key":"d","text":"0.1 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 50 J।
= 0.3 mJ।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mJ"},{"key":"b","text":"0.3 mJ"},{"key":"c","text":"0.5 mJ"},{"key":"d","text":"500 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$10 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qV = 10×10⁻⁶ × 50 J।
= 0.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** μC → 10⁻⁶ C।

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 mJ"},{"key":"b","text":"1 mJ"},{"key":"c","text":"0.5 mJ"},{"key":"d","text":"2 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 200 J।
= 1 mJ।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 mJ"},{"key":"b","text":"0.5 mJ"},{"key":"c","text":"0.1 mJ"},{"key":"d","text":"0.3 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 50 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 50 J।
= 0.3 mJ।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 mJ"},{"key":"b","text":"1 mJ"},{"key":"c","text":"0.5 mJ"},{"key":"d","text":"0.3 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 100 J।
= 0.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 mJ"},{"key":"b","text":"1000 mJ"},{"key":"c","text":"1 mJ"},{"key":"d","text":"2 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 200 J।
= 1 mJ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** μC → 10⁻⁶ C।
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mJ"},{"key":"b","text":"2 mJ"},{"key":"c","text":"2000 mJ"},{"key":"d","text":"4 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$10 μC আধানকে 200 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = qV = 10×10⁻⁶ × 200 J।
= 2 mJ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** μC → 10⁻⁶ C।
- **ঘ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 mJ"},{"key":"b","text":"0.3 mJ"},{"key":"c","text":"1 mJ"},{"key":"d","text":"0.5 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 100 J।
= 0.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> W = qΔV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 mJ"},{"key":"b","text":"0.3 mJ"},{"key":"c","text":"0.5 mJ"},{"key":"d","text":"500 mJ"}]$j$::jsonb, 'engine:HP2.2.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$5 μC আধানকে 100 V বিভব পার্থক্যের মধ্য দিয়ে সরাতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP2.2.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = qV = 5×10⁻⁶ × 100 J।
= 0.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** μC → 10⁻⁶ C।

> W = qΔV।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.5.t001', pg_temp.tid('phy2', 2, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.5.t001","topic":5,"level":2,"vars":{"A":{"set":[100,200,400]},"d":{"set":[1,2,4]}},"variants":[{"stems":["একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল {A} cm² এবং পাতদ্বয়ের দূরত্ব {d} mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)"],"answer":"8.85*A*1e-4/(d*1e-3)","format":"r1","distractors":[{"expr":"8.85*A/(d)","why":"cm² → 10⁻⁴ m², mm → 10⁻³ m।"},{"expr":"8.85*A*1e-4*d*1e-3","why":"C = ε₀A/d, d দিয়ে ভাগ।"},{"expr":"8.85*A*1e-4/(d*1e-2)","why":"mm = 10⁻³ m।"}],"solution":["C = ε₀A/d = 8.85×10⁻¹² × {A}×10⁻⁴ / {d}×10⁻³ F।","≈ {=8.85*A*1e-4/(d*1e-3)|r1} pF।"],"unit":"pF"}],"concept":["C ∝ A/d; মাধ্যম থাকলে K গুণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"354 pF"},{"key":"b","text":"35.4 pF"},{"key":"c","text":"708 pF"},{"key":"d","text":"3540 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 1×10⁻³ F।
≈ 354 pF।

অন্যগুলো কেন নয়:
- **খ:** mm = 10⁻³ m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"35.4 pF"},{"key":"b","text":"708 pF"},{"key":"c","text":"3540 pF"},{"key":"d","text":"354 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 1×10⁻³ F।
≈ 354 pF।

অন্যগুলো কেন নয়:
- **ক:** mm = 10⁻³ m।
- **খ:** A common slip value — recheck each step.
- **গ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"708 pF"},{"key":"b","text":"35.4 pF"},{"key":"c","text":"354 pF"},{"key":"d","text":"3540 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 1×10⁻³ F।
≈ 354 pF।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** mm = 10⁻³ m।
- **ঘ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"177 pF"},{"key":"b","text":"17.7 pF"},{"key":"c","text":"1770 pF"},{"key":"d","text":"354 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 2×10⁻³ F।
≈ 177 pF।

অন্যগুলো কেন নয়:
- **খ:** mm = 10⁻³ m।
- **গ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।
- **ঘ:** A common slip value — recheck each step.

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"708 pF"},{"key":"b","text":"3540 pF"},{"key":"c","text":"35.4 pF"},{"key":"d","text":"354 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 1×10⁻³ F।
≈ 354 pF।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।
- **গ:** mm = 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"88.5 pF"},{"key":"b","text":"44.3 pF"},{"key":"c","text":"4.4 pF"},{"key":"d","text":"442.5 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 100×10⁻⁴ / 2×10⁻³ F।
≈ 44.3 pF।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** mm = 10⁻³ m।
- **ঘ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.3 pF"},{"key":"b","text":"2.2 pF"},{"key":"c","text":"22.1 pF"},{"key":"d","text":"221.3 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 100×10⁻⁴ / 4×10⁻³ F।
≈ 22.1 pF।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** mm = 10⁻³ m।
- **ঘ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.2 pF"},{"key":"b","text":"221.3 pF"},{"key":"c","text":"44.3 pF"},{"key":"d","text":"22.1 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 100 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 100×10⁻⁴ / 4×10⁻³ F।
≈ 22.1 pF।

অন্যগুলো কেন নয়:
- **ক:** mm = 10⁻³ m।
- **খ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।
- **গ:** A common slip value — recheck each step.

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 200 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"442.5 pF"},{"key":"b","text":"44.3 pF"},{"key":"c","text":"88.5 pF"},{"key":"d","text":"4.4 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 200 cm² এবং পাতদ্বয়ের দূরত্ব 4 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 200×10⁻⁴ / 4×10⁻³ F।
≈ 44.3 pF।

অন্যগুলো কেন নয়:
- **ক:** cm² → 10⁻⁴ m², mm → 10⁻³ m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** mm = 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"35.4 pF"},{"key":"b","text":"354 pF"},{"key":"c","text":"708 pF"},{"key":"d","text":"3540 pF"}]$j$::jsonb, 'engine:HP2.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 5) and not exists (select 1 from questions x where x.body = $j$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 400 cm² এবং পাতদ্বয়ের দূরত্ব 1 mm। বায়ুতে ধারকত্ব কত pF? (ε₀ = 8.85×10⁻¹² F/m)$j$ and x.source_note = 'engine:HP2.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$C = ε₀A/d = 8.85×10⁻¹² × 400×10⁻⁴ / 1×10⁻³ F।
≈ 354 pF।

অন্যগুলো কেন নয়:
- **ক:** mm = 10⁻³ m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** cm² → 10⁻⁴ m², mm → 10⁻³ m।

> C ∝ A/d; মাধ্যম থাকলে K গুণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.6.t001', pg_temp.tid('phy2', 2, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.6.t001","topic":6,"level":2,"vars":{"a":{"set":[2,3,4,6]},"b":{"set":[3,4,6,12]}},"variants":[{"stems":["{a} μF ও {b} μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?"],"answer":"a*b/(a+b)","format":"r2","distractors":[{"expr":"a+b","why":"এটা সমান্তরাল।"},{"expr":"(a+b)/2","why":"গড় নয়।"},{"expr":"a*b","why":"1/C = 1/C₁ + 1/C₂।"}],"solution":["1/C = 1/{a} + 1/{b}।","C = {a}×{b}/{=a+b} ≈ {=a*b/(a+b)|r2} μF।"],"unit":"μF"}],"concept":["শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 μF"},{"key":"b","text":"7.5 μF"},{"key":"c","text":"2.4 μF"},{"key":"d","text":"36 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/C = 1/3 + 1/12।
C = 3×12/15 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **ক:** এটা সমান্তরাল।
- **খ:** গড় নয়।
- **ঘ:** 1/C = 1/C₁ + 1/C₂।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 μF"},{"key":"b","text":"5 μF"},{"key":"c","text":"2.4 μF"},{"key":"d","text":"24 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/C = 1/6 + 1/4।
C = 6×4/10 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **ক:** এটা সমান্তরাল।
- **খ:** গড় নয়।
- **ঘ:** 1/C = 1/C₁ + 1/C₂।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 3 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 μF"},{"key":"b","text":"9 μF"},{"key":"c","text":"2 μF"},{"key":"d","text":"18 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 3 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/C = 1/6 + 1/3।
C = 6×3/9 ≈ 2 μF।

অন্যগুলো কেন নয়:
- **ক:** গড় নয়।
- **খ:** এটা সমান্তরাল।
- **ঘ:** 1/C = 1/C₁ + 1/C₂।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ও 6 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 μF"},{"key":"b","text":"9 μF"},{"key":"c","text":"4.5 μF"},{"key":"d","text":"2 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ও 6 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/C = 1/3 + 1/6।
C = 3×6/9 ≈ 2 μF।

অন্যগুলো কেন নয়:
- **ক:** 1/C = 1/C₁ + 1/C₂।
- **খ:** এটা সমান্তরাল।
- **গ:** গড় নয়।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.4 μF"},{"key":"b","text":"24 μF"},{"key":"c","text":"10 μF"},{"key":"d","text":"5 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/C = 1/6 + 1/4।
C = 6×4/10 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **খ:** 1/C = 1/C₁ + 1/C₂।
- **গ:** এটা সমান্তরাল।
- **ঘ:** গড় নয়।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.71 μF"},{"key":"b","text":"3.5 μF"},{"key":"c","text":"12 μF"},{"key":"d","text":"7 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/C = 1/3 + 1/4।
C = 3×4/7 ≈ 1.71 μF।

অন্যগুলো কেন নয়:
- **খ:** গড় নয়।
- **গ:** 1/C = 1/C₁ + 1/C₂।
- **ঘ:** এটা সমান্তরাল।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36 μF"},{"key":"b","text":"7.5 μF"},{"key":"c","text":"2.4 μF"},{"key":"d","text":"15 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$3 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/C = 1/3 + 1/12।
C = 3×12/15 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **ক:** 1/C = 1/C₁ + 1/C₂।
- **খ:** গড় নয়।
- **ঘ:** এটা সমান্তরাল।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 μF"},{"key":"b","text":"9 μF"},{"key":"c","text":"72 μF"},{"key":"d","text":"18 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 12 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/C = 1/6 + 1/12।
C = 6×12/18 ≈ 4 μF।

অন্যগুলো কেন নয়:
- **খ:** গড় নয়।
- **গ:** 1/C = 1/C₁ + 1/C₂।
- **ঘ:** এটা সমান্তরাল।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 μF"},{"key":"b","text":"2.4 μF"},{"key":"c","text":"5 μF"},{"key":"d","text":"24 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/C = 1/6 + 1/4।
C = 6×4/10 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **ক:** এটা সমান্তরাল।
- **গ:** গড় নয়।
- **ঘ:** 1/C = 1/C₁ + 1/C₂।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 μF"},{"key":"b","text":"5 μF"},{"key":"c","text":"24 μF"},{"key":"d","text":"2.4 μF"}]$j$::jsonb, 'engine:HP2.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$6 μF ও 4 μF এর দুটি ধারক শ্রেণিতে যুক্ত। তুল্য ধারকত্ব কত μF?$j$ and x.source_note = 'engine:HP2.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/C = 1/6 + 1/4।
C = 6×4/10 ≈ 2.4 μF।

অন্যগুলো কেন নয়:
- **ক:** এটা সমান্তরাল।
- **খ:** গড় নয়।
- **গ:** 1/C = 1/C₁ + 1/C₂।

> শ্রেণিতে তুল্য ধারকত্ব ক্ষুদ্রতমটির চেয়েও কম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.6.t002', pg_temp.tid('phy2', 2, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.6.t002","topic":6,"level":2,"vars":{"C":{"set":[2,5,10,20]},"V":{"set":[10,50,100]}},"variants":[{"stems":["{C} μF ধারককে {V} V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?"],"answer":"0.5*C*V*V*1e-3","format":"r2","distractors":[{"expr":"C*V*V*1e-3","why":"U = ½CV²।"},{"expr":"0.5*C*V*1e-3","why":"V² নিতে হবে।"},{"expr":"0.5*C*V*V","why":"μF → 10⁻⁶ F।"}],"solution":["U = ½CV² = ½ × {C}×10⁻⁶ × {V}² J।","= {=0.5*C*V*V*1e-3|r2} mJ।"],"unit":"mJ"}],"concept":["U = ½CV² = Q²/2C = ½QV।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 μF ধারককে 100 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 mJ"},{"key":"b","text":"200 mJ"},{"key":"c","text":"100000 mJ"},{"key":"d","text":"1 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$20 μF ধারককে 100 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½CV² = ½ × 20×10⁻⁶ × 100² J।
= 100 mJ।

অন্যগুলো কেন নয়:
- **খ:** U = ½CV²।
- **গ:** μF → 10⁻⁶ F।
- **ঘ:** V² নিতে হবে।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 mJ"},{"key":"b","text":"12.5 mJ"},{"key":"c","text":"12500 mJ"},{"key":"d","text":"25 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$10 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½CV² = ½ × 10×10⁻⁶ × 50² J।
= 12.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।
- **ঘ:** U = ½CV²।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 mJ"},{"key":"b","text":"0.03 mJ"},{"key":"c","text":"250 mJ"},{"key":"d","text":"0.5 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½CV² = ½ × 5×10⁻⁶ × 10² J।
= 0.25 mJ।

অন্যগুলো কেন নয়:
- **খ:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।
- **ঘ:** U = ½CV²।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF ধারককে 100 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 mJ"},{"key":"b","text":"0.25 mJ"},{"key":"c","text":"25000 mJ"},{"key":"d","text":"25 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF ধারককে 100 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = ½CV² = ½ × 5×10⁻⁶ × 100² J।
= 25 mJ।

অন্যগুলো কেন নয়:
- **ক:** U = ½CV²।
- **খ:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 mJ"},{"key":"b","text":"2.5 mJ"},{"key":"c","text":"2500 mJ"},{"key":"d","text":"5 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½CV² = ½ × 2×10⁻⁶ × 50² J।
= 2.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।
- **ঘ:** U = ½CV²।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 mJ"},{"key":"b","text":"50 mJ"},{"key":"c","text":"25000 mJ"},{"key":"d","text":"25 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$20 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = ½CV² = ½ × 20×10⁻⁶ × 50² J।
= 25 mJ।

অন্যগুলো কেন নয়:
- **ক:** V² নিতে হবে।
- **খ:** U = ½CV²।
- **গ:** μF → 10⁻⁶ F।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 mJ"},{"key":"b","text":"0.1 mJ"},{"key":"c","text":"0.01 mJ"},{"key":"d","text":"0.2 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½CV² = ½ × 2×10⁻⁶ × 10² J।
= 0.1 mJ।

অন্যগুলো কেন নয়:
- **ক:** μF → 10⁻⁶ F।
- **গ:** V² নিতে হবে।
- **ঘ:** U = ½CV²।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 mJ"},{"key":"b","text":"0.03 mJ"},{"key":"c","text":"250 mJ"},{"key":"d","text":"0.25 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$5 μF ধারককে 10 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = ½CV² = ½ × 5×10⁻⁶ × 10² J।
= 0.25 mJ।

অন্যগুলো কেন নয়:
- **ক:** U = ½CV²।
- **খ:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 mJ"},{"key":"b","text":"0.05 mJ"},{"key":"c","text":"2500 mJ"},{"key":"d","text":"5 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½CV² = ½ × 2×10⁻⁶ × 50² J।
= 2.5 mJ।

অন্যগুলো কেন নয়:
- **খ:** V² নিতে হবে।
- **গ:** μF → 10⁻⁶ F।
- **ঘ:** U = ½CV²।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 mJ"},{"key":"b","text":"2.5 mJ"},{"key":"c","text":"0.05 mJ"},{"key":"d","text":"2500 mJ"}]$j$::jsonb, 'engine:HP2.2.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$2 μF ধারককে 50 V এ চার্জ করলে এতে সঞ্চিত শক্তি কত mJ?$j$ and x.source_note = 'engine:HP2.2.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½CV² = ½ × 2×10⁻⁶ × 50² J।
= 2.5 mJ।

অন্যগুলো কেন নয়:
- **ক:** U = ½CV²।
- **গ:** V² নিতে হবে।
- **ঘ:** μF → 10⁻⁶ F।

> U = ½CV² = Q²/2C = ½QV।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.6.t003', pg_temp.tid('phy2', 2, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.6.t003","topic":6,"level":2,"vars":{"n":{"set":[2,3,4,5]}},"variants":[{"stems":["একই ধারকত্বের {n}টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?"],"answer":"n*n","format":"int","distractors":[{"expr":"n","why":"Cp = nC, Cs = C/n।"},{"expr":"1/(n*n)","why":"অনুপাত উল্টো।"},{"expr":"2*n","why":"n × n।"}],"solution":["Cp = nC, Cs = C/n।","Cp/Cs = {=n*n}।"]}],"concept":["সমান্তরালে ধারকত্ব যোগ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"50"},{"key":"c","text":"10"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 25।

অন্যগুলো কেন নয়:
- **ক:** Cp = nC, Cs = C/n।
- **খ:** A common slip value — recheck each step.
- **গ:** n × n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 2টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 2টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** Cp = nC, Cs = C/n।
- **ঘ:** A common slip value — recheck each step.

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 4টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"32"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 4টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 16।

অন্যগুলো কেন নয়:
- **ক:** n × n।
- **খ:** A common slip value — recheck each step.
- **গ:** Cp = nC, Cs = C/n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 4টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"32"},{"key":"c","text":"8"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 4টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 16।

অন্যগুলো কেন নয়:
- **ক:** Cp = nC, Cs = C/n।
- **খ:** A common slip value — recheck each step.
- **গ:** n × n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"3"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 9।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** Cp = nC, Cs = C/n।
- **গ:** n × n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"10"},{"key":"c","text":"50"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 25।

অন্যগুলো কেন নয়:
- **ক:** Cp = nC, Cs = C/n।
- **খ:** n × n।
- **গ:** A common slip value — recheck each step.

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"10"},{"key":"c","text":"5"},{"key":"d","text":"25"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 5টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 25।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** n × n।
- **গ:** Cp = nC, Cs = C/n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"6"},{"key":"c","text":"18"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 9।

অন্যগুলো কেন নয়:
- **খ:** n × n।
- **গ:** A common slip value — recheck each step.
- **ঘ:** Cp = nC, Cs = C/n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 2টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 2টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 4।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** Cp = nC, Cs = C/n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"18"},{"key":"c","text":"9"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP2.2.6.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 6) and not exists (select 1 from questions x where x.body = $j$একই ধারকত্বের 3টি ধারক প্রথমে শ্রেণিতে ও পরে সমান্তরালে যুক্ত করা হলো। সমান্তরাল ও শ্রেণি তুল্য ধারকত্বের অনুপাত কত?$j$ and x.source_note = 'engine:HP2.2.6.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Cp = nC, Cs = C/n।
Cp/Cs = 9।

অন্যগুলো কেন নয়:
- **ক:** Cp = nC, Cs = C/n।
- **খ:** A common slip value — recheck each step.
- **ঘ:** n × n।

> সমান্তরালে ধারকত্ব যোগ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.4.t001', pg_temp.tid('phy2', 2, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.2.4.t001","topic":4,"level":2,"vars":{"q":{"set":[1,2,5]}},"variants":[{"stems":["একটি বদ্ধ তলের ভেতরে {q} μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)"],"answer":"q*1e-6/8.85e-12/1e5","format":"r2","distractors":[{"expr":"q*1e-6*8.85e-12/1e5","why":"Φ = q/ε₀।"},{"expr":"q/8.85e-12/1e5","why":"μC → 10⁻⁶ C।"},{"expr":"2*q*1e-6/8.85e-12/1e5","why":"গাউস: Φ = q/ε₀।"}],"solution":["Φ = q/ε₀ = {q}×10⁻⁶ / 8.85×10⁻¹²।","≈ {=q*1e-6/8.85e-12/1e5|r2} ×10⁵ N·m²/C।"]}],"concept":["গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.26"},{"key":"b","text":"4.52"},{"key":"c","text":"1.13"},{"key":"d","text":"2259887.01"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Φ = q/ε₀ = 2×10⁻⁶ / 8.85×10⁻¹²।
≈ 2.26 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **খ:** গাউস: Φ = q/ε₀।
- **গ:** A common slip value — recheck each step.
- **ঘ:** μC → 10⁻⁶ C।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1129943.5"},{"key":"b","text":"1.13"},{"key":"c","text":"2.26"},{"key":"d","text":"0.56"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Φ = q/ε₀ = 1×10⁻⁶ / 8.85×10⁻¹²।
≈ 1.13 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **গ:** গাউস: Φ = q/ε₀।
- **ঘ:** A common slip value — recheck each step.

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.82"},{"key":"b","text":"5649717.51"},{"key":"c","text":"5.65"},{"key":"d","text":"11.3"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 5×10⁻⁶ / 8.85×10⁻¹²।
≈ 5.65 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** μC → 10⁻⁶ C।
- **ঘ:** গাউস: Φ = q/ε₀।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.56"},{"key":"b","text":"1129943.5"},{"key":"c","text":"1.13"},{"key":"d","text":"2.26"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 1×10⁻⁶ / 8.85×10⁻¹²।
≈ 1.13 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** μC → 10⁻⁶ C।
- **ঘ:** গাউস: Φ = q/ε₀।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5649717.51"},{"key":"b","text":"5.65"},{"key":"c","text":"11.3"},{"key":"d","text":"2.82"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Φ = q/ε₀ = 5×10⁻⁶ / 8.85×10⁻¹²।
≈ 5.65 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **গ:** গাউস: Φ = q/ε₀।
- **ঘ:** A common slip value — recheck each step.

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2259887.01"},{"key":"b","text":"2.26"},{"key":"c","text":"4.52"},{"key":"d","text":"1.13"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Φ = q/ε₀ = 2×10⁻⁶ / 8.85×10⁻¹²।
≈ 2.26 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **গ:** গাউস: Φ = q/ε₀।
- **ঘ:** A common slip value — recheck each step.

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.82"},{"key":"b","text":"11.3"},{"key":"c","text":"5.65"},{"key":"d","text":"5649717.51"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 5 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 5×10⁻⁶ / 8.85×10⁻¹²।
≈ 5.65 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গাউস: Φ = q/ε₀।
- **ঘ:** μC → 10⁻⁶ C।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2259887.01"},{"key":"b","text":"4.52"},{"key":"c","text":"2.26"},{"key":"d","text":"1.13"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 2 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 2×10⁻⁶ / 8.85×10⁻¹²।
≈ 2.26 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** গাউস: Φ = q/ε₀।
- **ঘ:** A common slip value — recheck each step.

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1129943.5"},{"key":"b","text":"0.56"},{"key":"c","text":"1.13"},{"key":"d","text":"2.26"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 1×10⁻⁶ / 8.85×10⁻¹²।
≈ 1.13 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** μC → 10⁻⁶ C।
- **খ:** A common slip value — recheck each step.
- **ঘ:** গাউস: Φ = q/ε₀।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.56"},{"key":"b","text":"2.26"},{"key":"c","text":"1.13"},{"key":"d","text":"1129943.5"}]$j$::jsonb, 'engine:HP2.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 4) and not exists (select 1 from questions x where x.body = $j$একটি বদ্ধ তলের ভেতরে 1 μC আধান আছে। তল থেকে নির্গত মোট তড়িৎ ফ্লাক্স কত ×10⁵ N·m²/C? (ε₀ = 8.85×10⁻¹²)$j$ and x.source_note = 'engine:HP2.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Φ = q/ε₀ = 1×10⁻⁶ / 8.85×10⁻¹²।
≈ 1.13 ×10⁵ N·m²/C।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গাউস: Φ = q/ε₀।
- **ঘ:** μC → 10⁻⁶ C।

> গাউসের সূত্র: ফ্লাক্স তলের আকারের উপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.2.p001', pg_temp.tid('phy2', 2, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.2.2.p001","topic":2,"level":2,"stems":{"pick_true":["তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?"],"pick_false":["তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।","why":"দিক।"},{"text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।","why":"এক বিন্দুতে একটাই দিক।"},{"text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।","why":"ঘনত্ব ∝ E।"},{"text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।","why":"তল সমবিভব।"}],"false":[{"text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।","why":"করে না।"},{"text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।","why":"স্থির তড়িৎ বলরেখা বদ্ধ নয়।"},{"text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।","why":"ধনাত্মক থেকে।"},{"text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।","why":"ভেতরে শূন্য।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"b","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"c","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"},{"key":"d","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: তল সমবিভব।

অন্যগুলো কেন নয়:
- **ক:** False: করে না।
- **খ:** False: ধনাত্মক থেকে।
- **ঘ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"b","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"c","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"},{"key":"d","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ধনাত্মক থেকে।

অন্যগুলো কেন নয়:
- **ক:** True: দিক।
- **গ:** True: তল সমবিভব।
- **ঘ:** True: এক বিন্দুতে একটাই দিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"b","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"c","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"d","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: এক বিন্দুতে একটাই দিক।

অন্যগুলো কেন নয়:
- **ক:** False: ধনাত্মক থেকে।
- **গ:** False: করে না।
- **ঘ:** False: ভেতরে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"b","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"c","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"},{"key":"d","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।

অন্যগুলো কেন নয়:
- **ক:** True: এক বিন্দুতে একটাই দিক।
- **গ:** True: তল সমবিভব।
- **ঘ:** True: দিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"},{"key":"b","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"c","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"d","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **ক:** True: তল সমবিভব।
- **গ:** True: ঘনত্ব ∝ E।
- **ঘ:** True: দিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"b","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"c","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"d","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।

অন্যগুলো কেন নয়:
- **ক:** True: দিক।
- **গ:** True: ঘনত্ব ∝ E।
- **ঘ:** True: এক বিন্দুতে একটাই দিক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"b","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"c","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"d","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ঘনত্ব ∝ E।

অন্যগুলো কেন নয়:
- **ক:** False: ভেতরে শূন্য।
- **খ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **ঘ:** False: ধনাত্মক থেকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"b","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"c","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"d","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দিক।

অন্যগুলো কেন নয়:
- **ক:** False: ধনাত্মক থেকে।
- **গ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **ঘ:** False: ভেতরে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"b","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"c","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"d","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দিক।

অন্যগুলো কেন নয়:
- **খ:** False: ধনাত্মক থেকে।
- **গ:** False: করে না।
- **ঘ:** False: ভেতরে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"b","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"c","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"d","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ধনাত্মক থেকে।

অন্যগুলো কেন নয়:
- **ক:** True: ঘনত্ব ∝ E।
- **গ:** True: এক বিন্দুতে একটাই দিক।
- **ঘ:** True: তল সমবিভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"b","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"c","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"d","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: এক বিন্দুতে একটাই দিক।

অন্যগুলো কেন নয়:
- **ক:** False: ভেতরে শূন্য।
- **খ:** False: করে না।
- **গ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"b","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"c","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"d","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ভেতরে শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: এক বিন্দুতে একটাই দিক।
- **গ:** True: দিক।
- **ঘ:** True: তল সমবিভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"b","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"c","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"d","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: করে না।

অন্যগুলো কেন নয়:
- **ক:** True: এক বিন্দুতে একটাই দিক।
- **গ:** True: দিক।
- **ঘ:** True: তল সমবিভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"b","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"c","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"d","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: এক বিন্দুতে একটাই দিক।

অন্যগুলো কেন নয়:
- **খ:** False: ধনাত্মক থেকে।
- **গ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **ঘ:** False: ভেতরে শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"b","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"c","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"d","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ঘনত্ব ∝ E।

অন্যগুলো কেন নয়:
- **খ:** False: ভেতরে শূন্য।
- **গ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **ঘ:** False: করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"b","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"c","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"d","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: এক বিন্দুতে একটাই দিক।

অন্যগুলো কেন নয়:
- **খ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **গ:** False: করে না।
- **ঘ:** False: ধনাত্মক থেকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর তলে বলরেখা লম্বভাবে মেশে।"},{"key":"b","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"c","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"},{"key":"d","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ধনাত্মক থেকে।

অন্যগুলো কেন নয়:
- **ক:** True: তল সমবিভব।
- **খ:** True: এক বিন্দুতে একটাই দিক।
- **গ:** True: ঘনত্ব ∝ E।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"b","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"},{"key":"c","text":"বলরেখা ধনাত্মক আধান থেকে শুরু হয়ে ঋণাত্মক আধানে শেষ হয়।"},{"key":"d","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ভেতরে শূন্য।

অন্যগুলো কেন নয়:
- **খ:** True: এক বিন্দুতে একটাই দিক।
- **গ:** True: দিক।
- **ঘ:** True: ঘনত্ব ∝ E।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"b","text":"দুটি বলরেখা পরস্পরকে ছেদ করতে পারে।"},{"key":"c","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"d","text":"যেখানে বলরেখা ঘন সেখানে প্রাবল্য বেশি।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ঘনত্ব ∝ E।

অন্যগুলো কেন নয়:
- **ক:** False: ধনাত্মক থেকে।
- **খ:** False: করে না।
- **গ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরিবাহীর ভেতরে প্রাবল্য সর্বোচ্চ।"},{"key":"b","text":"বলরেখা বদ্ধ বক্ররেখা তৈরি করে।"},{"key":"c","text":"বলরেখা ঋণাত্মক আধান থেকে শুরু হয়।"},{"key":"d","text":"দুটি বলরেখা কখনো পরস্পরকে ছেদ করে না।"}]$j$::jsonb, 'engine:HP2.2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 2) and not exists (select 1 from questions x where x.body = $j$তড়িৎ বলরেখা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.2.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: এক বিন্দুতে একটাই দিক।

অন্যগুলো কেন নয়:
- **ক:** False: ভেতরে শূন্য।
- **খ:** False: স্থির তড়িৎ বলরেখা বদ্ধ নয়।
- **গ:** False: ধনাত্মক থেকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.3.q001', pg_temp.tid('phy2', 2, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.2.3.q001","topic":3,"level":2,"stems":["একটি ফাঁপা চার্জিত গোলকের ভেতরে তড়িৎ প্রাবল্য ও বিভব —"],"options":["প্রাবল্য শূন্য, বিভব তলের বিভবের সমান","উভয়ই শূন্য","প্রাবল্য সর্বোচ্চ, বিভব শূন্য","উভয়ই কেন্দ্রের দিকে বাড়ে"],"answer":0,"why_wrong":{"1":"বিভব শূন্য নয়, তলের সমান।","2":"ভেতরে প্রাবল্য শূন্য।","3":"ভেতরে সর্বত্র সমান।"},"explanation":["ভেতরে আবদ্ধ আধান শূন্য → E = 0 → বিভব ধ্রুব = kQ/R।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ফাঁপা চার্জিত গোলকের ভেতরে তড়িৎ প্রাবল্য ও বিভব —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রাবল্য শূন্য, বিভব তলের বিভবের সমান"},{"key":"b","text":"প্রাবল্য সর্বোচ্চ, বিভব শূন্য"},{"key":"c","text":"উভয়ই কেন্দ্রের দিকে বাড়ে"},{"key":"d","text":"উভয়ই শূন্য"}]$j$::jsonb, 'engine:HP2.2.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 3) and not exists (select 1 from questions x where x.body = $j$একটি ফাঁপা চার্জিত গোলকের ভেতরে তড়িৎ প্রাবল্য ও বিভব —$j$ and x.source_note = 'engine:HP2.2.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ভেতরে আবদ্ধ আধান শূন্য → E = 0 → বিভব ধ্রুব = kQ/R।

অন্যগুলো কেন নয়:
- **খ:** ভেতরে প্রাবল্য শূন্য।
- **গ:** ভেতরে সর্বত্র সমান।
- **ঘ:** বিভব শূন্য নয়, তলের সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.2.7.q001', pg_temp.tid('phy2', 2, 7), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.2.7.q001","topic":7,"level":2,"stems":["তড়িৎ দ্বিমেরুর অক্ষের উপর দূরবর্তী বিন্দুতে প্রাবল্য দূরত্বের সাথে কীভাবে পরিবর্তিত হয়?"],"options":["1/r³","1/r²","1/r","r"],"answer":0,"why_wrong":{"1":"বিন্দু আধানের ক্ষেত্রে।","2":"এটা বিন্দু আধানের বিভব।","3":"দূরত্বে কমে।"},"explanation":["দ্বিমেরু: E = 2kp/r³ (অক্ষে), kp/r³ (লম্ব-দ্বিখণ্ডকে)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎ দ্বিমেরুর অক্ষের উপর দূরবর্তী বিন্দুতে প্রাবল্য দূরত্বের সাথে কীভাবে পরিবর্তিত হয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"r"},{"key":"b","text":"1/r³"},{"key":"c","text":"1/r"},{"key":"d","text":"1/r²"}]$j$::jsonb, 'engine:HP2.2.7.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 2, 7) and not exists (select 1 from questions x where x.body = $j$তড়িৎ দ্বিমেরুর অক্ষের উপর দূরবর্তী বিন্দুতে প্রাবল্য দূরত্বের সাথে কীভাবে পরিবর্তিত হয়?$j$ and x.source_note = 'engine:HP2.2.7.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্বিমেরু: E = 2kp/r³ (অক্ষে), kp/r³ (লম্ব-দ্বিখণ্ডকে)।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বে কমে।
- **গ:** এটা বিন্দু আধানের বিভব।
- **ঘ:** বিন্দু আধানের ক্ষেত্রে।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$A ও B দুটি বিন্দু আধান যথাক্রমে +4 μC ও +9 μC, বায়ুতে পরস্পর থেকে 10 cm দূরে রাখা আছে। AB রেখার উপর একটি তৃতীয় আধান q রাখলে তা সাম্যাবস্থায় থাকে। (k = 9×10⁹ N·m²/C²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$A ও B দুটি বিন্দু আধান যথাক্রমে +4 μC ও +9 μC, বায়ুতে পরস্পর থেকে 10 cm দূরে রাখা আছে। AB রেখার উপর একটি তৃতীয় আধান q রাখলে তা সাম্যাবস্থায় থাকে। (k = 9×10⁹ N·m²/C²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কুলম্বের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি বিন্দু আধানের মধ্যকার বল আধানদ্বয়ের গুণফলের সমানুপাতিক ও দূরত্বের বর্গের ব্যস্তানুপাতিক এবং সংযোগ রেখা বরাবর ক্রিয়া করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$মহাকর্ষ বল ও কুলম্ব বলের মধ্যে একটি মিল ও একটি অমিল লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মিল: উভয়ই বিপরীত বর্গীয়। অমিল: মহাকর্ষ সর্বদা আকর্ষণ, কুলম্ব বল আকর্ষণ বা বিকর্ষণ এবং মাধ্যমের উপর নির্ভরশীল।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$A ও B এর মধ্যকার বল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$F = 9×10⁹ × 4×10⁻⁶ × 9×10⁻⁶ / (0.1)² = 32.4 N (বিকর্ষণ)।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$q কে A থেকে কত দূরে রাখলে সাম্যে থাকবে এবং q এর চিহ্ন বা মান কি এই অবস্থানে প্রভাব ফেলে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$4/x² = 9/(10−x)² → 2/x = 3/(10−x) → x = 4 cm (A থেকে)। অবস্থান q এর মান বা চিহ্নের উপর নির্ভর করে না, কারণ উভয় বলেই q গুণ হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বর্গক্ষেত্র ABCD এর প্রতি বাহু 0.3 m। A, B ও C কৌণিক বিন্দুতে যথাক্রমে +2 μC, −2 μC ও +2 μC আধান রাখা আছে। (k = 9×10⁹ N·m²/C²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বর্গক্ষেত্র ABCD এর প্রতি বাহু 0.3 m। A, B ও C কৌণিক বিন্দুতে যথাক্রমে +2 μC, −2 μC ও +2 μC আধান রাখা আছে। (k = 9×10⁹ N·m²/C²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তড়িৎ প্রাবল্য কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তড়িৎ ক্ষেত্রের কোনো বিন্দুতে একক ধনাত্মক আধান যে বল অনুভব করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$তড়িৎ প্রাবল্য ভেক্টর কিন্তু বিভব স্কেলার — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রাবল্য বল থেকে আসে, তাই এর মান ও দিক আছে; বিভব কাজ থেকে আসে, এর শুধু মান আছে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বর্গের কেন্দ্রে তড়িৎ বিভব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্র থেকে দূরত্ব = 0.3/√2 = 0.212 m; V = k(2 − 2 + 2)×10⁻⁶/0.212 = 84853 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$D বিন্দুতে লব্ধি প্রাবল্যের মান নির্ণয় করে এর দিক বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A ও C থেকে প্রতিটি E = k·2×10⁻⁶/0.09 = 2×10⁵ N/C, পরস্পর লম্ব → লব্ধি 2√2×10⁵ = 2.83×10⁵ N/C, BD বরাবর বাইরে। B থেকে E = k·2×10⁻⁶/0.18 = 1×10⁵ N/C, B এর দিকে। মোট = (2.83 − 1)×10⁵ = 1.83×10⁵ N/C, DB রেখা বরাবর B থেকে দূরে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 200 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। ধারকটিকে 100 V ব্যাটারির সাথে যুক্ত করে চার্জ করা হলো। পরে ব্যাটারি বিচ্ছিন্ন করে পাতদ্বয়ের মাঝে K = 5 এর একটি ডাইইলেকট্রিক ঢোকানো হলো। (ε₀ = 8.85×10⁻¹² F/m)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সমান্তরাল পাত ধারকের প্রতিটি পাতের ক্ষেত্রফল 200 cm² এবং পাতদ্বয়ের দূরত্ব 2 mm। ধারকটিকে 100 V ব্যাটারির সাথে যুক্ত করে চার্জ করা হলো। পরে ব্যাটারি বিচ্ছিন্ন করে পাতদ্বয়ের মাঝে K = 5 এর একটি ডাইইলেকট্রিক ঢোকানো হলো। (ε₀ = 8.85×10⁻¹² F/m)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ধারকত্ব কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ধারকের যেকোনো পাতে আধান ও পাতদ্বয়ের বিভব পার্থক্যের অনুপাত।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ডাইইলেকট্রিক ঢোকালে ধারকত্ব বাড়ে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ডাইইলেকট্রিক মেরুকৃত হয়ে বিপরীত ক্ষেত্র তৈরি করে; একই আধানে বিভব পার্থক্য কমে, তাই C = Q/V বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ডাইইলেকট্রিক ঢোকানোর আগে ধারকে সঞ্চিত আধান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$C = ε₀A/d = 8.85×10⁻¹² × 0.02/0.002 = 88.5 pF; Q = CV = 8.85 nC।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ডাইইলেকট্রিক ঢোকানোর পর বিভব পার্থক্য ও সঞ্চিত শক্তির কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ব্যাটারি বিচ্ছিন্ন বলে Q ধ্রুব। C' = 5C → V' = V/5 = 20 V। U = Q²/2C → U' = U/5: 0.4425 μJ থেকে 0.0885 μJ। শক্তি কমে (ডাইইলেকট্রিক ভেতরে টানা হয়)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বর্তনীতে C₁ = 2 μF ও C₂ = 3 μF শ্রেণিতে যুক্ত, এবং এই সমবায়ের সাথে C₃ = 4 μF সমান্তরালে যুক্ত। পুরো সমবায়টি 12 V ব্যাটারির সাথে যুক্ত।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বর্তনীতে C₁ = 2 μF ও C₂ = 3 μF শ্রেণিতে যুক্ত, এবং এই সমবায়ের সাথে C₃ = 4 μF সমান্তরালে যুক্ত। পুরো সমবায়টি 12 V ব্যাটারির সাথে যুক্ত।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তুল্য ধারকত্ব কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে একক ধারক একাধিক ধারকের সমবায়ের স্থলে বসালে একই বিভব পার্থক্যে একই আধান সঞ্চয় করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$শ্রেণিতে যুক্ত ধারকগুলোতে আধান সমান থাকে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি পাতে যে আধান জমা হয়, আবেশে পরের পাতে সমান বিপরীত আধান সৃষ্টি হয়; বিচ্ছিন্ন অংশে মোট আধান সংরক্ষিত।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমবায়ের তুল্য ধারকত্ব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Cs = 2×3/5 = 1.2 μF; C = 1.2 + 4 = 5.2 μF।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোন ধারকে সবচেয়ে বেশি শক্তি সঞ্চিত হবে — গাণিতিক বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শ্রেণি শাখায় Q = 1.2×12 = 14.4 μC: U₁ = Q²/2C₁ = 51.84 μJ, U₂ = 34.56 μJ। C₃ তে 12 V: U₃ = ½×4×144 = 288 μJ। C₃ তে সর্বোচ্চ।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ইলেকট্রন বিভব পার্থক্য 500 V এর দুটি সমান্তরাল পাতের মধ্য দিয়ে ঋণাত্মক পাত থেকে ধনাত্মক পাতে স্থির অবস্থা থেকে ত্বরিত হলো। পাতদ্বয়ের দূরত্ব 2 cm। (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ইলেকট্রন বিভব পার্থক্য 500 V এর দুটি সমান্তরাল পাতের মধ্য দিয়ে ঋণাত্মক পাত থেকে ধনাত্মক পাতে স্থির অবস্থা থেকে ত্বরিত হলো। পাতদ্বয়ের দূরত্ব 2 cm। (e = 1.6×10⁻¹⁹ C, m = 9.1×10⁻³¹ kg)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সমবিভব তল কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে তলের প্রতিটি বিন্দুতে বিভব সমান।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমবিভব তলে একটি আধান সরাতে কোনো কাজ হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$W = qΔV এবং সমবিভব তলে ΔV = 0।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাতদ্বয়ের মাঝে তড়িৎ প্রাবল্য ও ইলেকট্রনের উপর বল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$E = V/d = 500/0.02 = 2.5×10⁴ V/m; F = eE = 4×10⁻¹⁵ N।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ধনাত্মক পাতে পৌঁছানোর মুহূর্তে ইলেকট্রনের বেগ নির্ণয় করো এবং বিভব দ্বিগুণ করলে বেগ কত গুণ হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$½mv² = eV → v = √(2×1.6×10⁻¹⁹×500/9.1×10⁻³¹) ≈ 1.33×10⁷ m/s। v ∝ √V, তাই √2 ≈ 1.41 গুণ হবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ঘনকের কেন্দ্রে 8.85 μC আধান রাখা আছে। ঘনকের প্রতিটি বাহু 10 cm। (ε₀ = 8.85×10⁻¹² C²/N·m²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ঘনকের কেন্দ্রে 8.85 μC আধান রাখা আছে। ঘনকের প্রতিটি বাহু 10 cm। (ε₀ = 8.85×10⁻¹² C²/N·m²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তড়িৎ ফ্লাক্স কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো তলের মধ্য দিয়ে লম্বভাবে অতিক্রান্ত তড়িৎ বলরেখার মোট সংখ্যা; Φ = E·A।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$গাউসীয় তলের আকার বদলালেও মোট ফ্লাক্স বদলায় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Φ = q/ε₀ শুধু আবদ্ধ আধানের উপর নির্ভর করে; তল বড় হলে E কমে কিন্তু ক্ষেত্রফল বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ঘনক থেকে নির্গত মোট ফ্লাক্স নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Φ = q/ε₀ = 8.85×10⁻⁶/8.85×10⁻¹² = 10⁶ N·m²/C।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আধানটিকে কেন্দ্র থেকে সরিয়ে ঘনকের একটি কোণে রাখলে প্রতিটি তলের ফ্লাক্স কীভাবে বদলাবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কেন্দ্রে প্রতি তলে 10⁶/6 ≈ 1.67×10⁵। কোণে রাখলে আধানের ১/৮ অংশ ঘনকের ভেতরে: মোট 1.25×10⁵; কোণসংলগ্ন ৩ তলের ফ্লাক্স শূন্য, বাকি ৩ তলে প্রতিটি ≈ 4.17×10⁴ N·m²/C।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি ক্যামেরার ফ্ল্যাশে 200 μF এর একটি ধারক 300 V এ চার্জ করা থাকে। ছবি তোলার সময় ধারকটি 1 ms এ পুরো শক্তি বাল্বে দিয়ে দেয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি ক্যামেরার ফ্ল্যাশে 200 μF এর একটি ধারক 300 V এ চার্জ করা থাকে। ছবি তোলার সময় ধারকটি 1 ms এ পুরো শক্তি বাল্বে দিয়ে দেয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ধারক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ব্যবস্থায় দুটি পরিবাহী পাত অন্তরক দ্বারা পৃথক থেকে আধান ও তড়িৎ শক্তি সঞ্চয় করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চার্জিত ধারক স্পর্শ করা বিপজ্জনক কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ব্যাটারি খুলে ফেলার পরও ধারকে উচ্চ বিভবে আধান থাকে; স্পর্শে তা দেহের মধ্য দিয়ে প্রবাহিত হতে পারে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ধারকে সঞ্চিত শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$U = ½CV² = ½ × 200×10⁻⁶ × 300² = 9 J।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ফ্ল্যাশের গড় ক্ষমতা নির্ণয় করো এবং একই শক্তি 1.5 V ব্যাটারি দিয়ে সরাসরি দেওয়া বাস্তবসম্মত কি না — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = 9/10⁻³ = 9000 W। ছোট ব্যাটারি এত দ্রুত এত ক্ষমতা দিতে পারে না; ধারক ধীরে শক্তি জমিয়ে মুহূর্তে ছাড়ে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 2, 7); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি জলের অণুকে তড়িৎ দ্বিমেরু হিসেবে কল্পনা করা যায়, যার দ্বিমেরু ভ্রামক 6.2×10⁻³⁰ C·m। অণুটি 2×10⁵ N/C এর সুষম তড়িৎ ক্ষেত্রে রাখা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি জলের অণুকে তড়িৎ দ্বিমেরু হিসেবে কল্পনা করা যায়, যার দ্বিমেরু ভ্রামক 6.2×10⁻³⁰ C·m। অণুটি 2×10⁵ N/C এর সুষম তড়িৎ ক্ষেত্রে রাখা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তড়িৎ দ্বিমেরু কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সামান্য দূরত্বে অবস্থিত সমান মানের বিপরীত দুটি আধানের ব্যবস্থা।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সুষম ক্ষেত্রে দ্বিমেরু চলন গতি পায় না কিন্তু ঘোরে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুই আধানে সমান ও বিপরীত বল → লব্ধি বল শূন্য, কিন্তু বলদ্বয় ভিন্ন রেখায় ক্রিয়া করে টর্ক সৃষ্টি করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ক্ষেত্রের সাথে 30° কোণে থাকলে অণুর উপর টর্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$τ = pE sinθ = 6.2×10⁻³⁰ × 2×10⁵ × 0.5 = 6.2×10⁻²⁵ N·m।$s$::text), null);
  tid := pg_temp.tid('phy2', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$অণুটিকে সুস্থির থেকে অস্থির অবস্থানে নিতে কত কাজ লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$U = −pE cosθ; θ = 0 → −pE, θ = 180° → +pE; W = 2pE = 2 × 6.2×10⁻³⁰ × 2×10⁵ = 2.48×10⁻²⁴ J।$s$::text), null);
end $do$;
