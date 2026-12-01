-- HSC Higher Math 2nd paper ch8 (statics), ch9 (motion in a plane), ch10 (dispersion, probability): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.1.t001', pg_temp.tid('hmath2', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.1.t001","topic":1,"level":2,"vars":{"P":{"set":[3,5,6,8]},"Q":{"set":[4,5,8]},"a":{"set":[60,90,120]}},"variants":[{"stems":["P = {P} N ও Q = {Q} N দুটি বল পরস্পর {a}° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?"],"answer":"P*P + Q*Q + 2*P*Q*cos(a)","format":"int","positive":true,"distractors":[{"expr":"P*P + Q*Q - 2*P*Q*cos(a)","why":"R² = P² + Q² + 2PQ cosα।"},{"expr":"P*P + Q*Q","why":"cos পদ যোগ করো।"},{"expr":"(P+Q)^2","why":"শুধু α = 0 এ।"}],"solution":["R² = P² + Q² + 2PQ cos α।","= {=P*P} + {=Q*Q} + 2({P})({Q})cos{a}° = {=P*P + Q*Q + 2*P*Q*cos(a)}।"],"unit":"N²"}],"concept":["সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 3 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"73 N²"},{"key":"b","text":"74 N²"},{"key":"c","text":"121 N²"},{"key":"d","text":"146 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 3 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 9 + 64 + 2(3)(8)cos90° = 73।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** শুধু α = 0 এ।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 5 N ও Q = 5 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 N²"},{"key":"b","text":"25 N²"},{"key":"c","text":"75 N²"},{"key":"d","text":"100 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 5 N ও Q = 5 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 25 + 25 + 2(5)(5)cos60° = 75।

অন্যগুলো কেন নয়:
- **ক:** cos পদ যোগ করো।
- **খ:** R² = P² + Q² + 2PQ cosα।
- **ঘ:** শুধু α = 0 এ।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 5 N ও Q = 4 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"41 N²"},{"key":"b","text":"82 N²"},{"key":"c","text":"42 N²"},{"key":"d","text":"81 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 5 N ও Q = 4 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 25 + 16 + 2(5)(4)cos90° = 41।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** শুধু α = 0 এ।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 8 N ও Q = 4 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 N²"},{"key":"b","text":"80 N²"},{"key":"c","text":"112 N²"},{"key":"d","text":"144 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 8 N ও Q = 4 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 64 + 16 + 2(8)(4)cos60° = 112।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQ cosα।
- **খ:** cos পদ যোগ করো।
- **ঘ:** শুধু α = 0 এ।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 8 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"128 N²"},{"key":"b","text":"129 N²"},{"key":"c","text":"64 N²"},{"key":"d","text":"256 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 8 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 64 + 64 + 2(8)(8)cos90° = 128।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** শুধু α = 0 এ।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 N²"},{"key":"b","text":"148 N²"},{"key":"c","text":"100 N²"},{"key":"d","text":"52 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 36 + 64 + 2(6)(8)cos60° = 148।

অন্যগুলো কেন নয়:
- **ক:** শুধু α = 0 এ।
- **গ:** cos পদ যোগ করো।
- **ঘ:** R² = P² + Q² + 2PQ cosα।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 5 N ও Q = 8 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"129 N²"},{"key":"b","text":"49 N²"},{"key":"c","text":"89 N²"},{"key":"d","text":"169 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 5 N ও Q = 8 N দুটি বল পরস্পর 60° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 25 + 64 + 2(5)(8)cos60° = 129।

অন্যগুলো কেন নয়:
- **খ:** R² = P² + Q² + 2PQ cosα।
- **গ:** cos পদ যোগ করো।
- **ঘ:** শুধু α = 0 এ।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 8 N ও Q = 8 N দুটি বল পরস্পর 120° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"192 N²"},{"key":"b","text":"256 N²"},{"key":"c","text":"64 N²"},{"key":"d","text":"128 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 8 N ও Q = 8 N দুটি বল পরস্পর 120° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 64 + 64 + 2(8)(8)cos120° = 64।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQ cosα।
- **খ:** শুধু α = 0 এ।
- **ঘ:** cos পদ যোগ করো।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 N²"},{"key":"b","text":"100 N²"},{"key":"c","text":"50 N²"},{"key":"d","text":"200 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 90° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 36 + 64 + 2(6)(8)cos90° = 100।

অন্যগুলো কেন নয়:
- **ক:** শুধু α = 0 এ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 120° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"148 N²"},{"key":"b","text":"196 N²"},{"key":"c","text":"52 N²"},{"key":"d","text":"100 N²"}]$j$::jsonb, 'engine:HM2.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$P = 6 N ও Q = 8 N দুটি বল পরস্পর 120° কোণে একটি বিন্দুতে ক্রিয়া করে। লব্ধির বর্গ (R²) কত?$j$ and x.source_note = 'engine:HM2.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R² = P² + Q² + 2PQ cos α।
= 36 + 64 + 2(6)(8)cos120° = 52।

অন্যগুলো কেন নয়:
- **ক:** R² = P² + Q² + 2PQ cosα।
- **খ:** শুধু α = 0 এ।
- **ঘ:** cos পদ যোগ করো।

> সর্বোচ্চ লব্ধি P + Q (α = 0), সর্বনিম্ন |P − Q| (α = 180°)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.1.t002', pg_temp.tid('hmath2', 8, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.1.t002","topic":1,"level":2,"vars":{"F":{"set":[10,20,40,50]},"a":{"set":[30,60]}},"variants":[{"stems":["{F} N একটি বলকে অনুভূমিকের সাথে {a}° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?"],"answer":"F*cos(a)","format":"surd","positive":true,"distractors":[{"expr":"F*sin(a)","why":"অনুভূমিক = F cos θ।"},{"expr":"F","why":"উপাংশ মূল বলের চেয়ে ছোট।"},{"expr":"F/cos(a)","why":"গুণ হবে।"}],"solution":["অনুভূমিক উপাংশ = F cos θ = {F} cos {a}°।","= {=F*cos(a)|surd} N।"],"unit":"N"}],"concept":["উল্লম্ব উপাংশ = F sin θ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 N"},{"key":"b","text":"100 N"},{"key":"c","text":"$\\frac{25}{2}$ N"},{"key":"d","text":"25 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 50 cos 60°।
= 25 N।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **খ:** গুণ হবে।
- **গ:** A common slip value — recheck each step.

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 N"},{"key":"b","text":"50 N"},{"key":"c","text":"25 N"},{"key":"d","text":"$\\frac{25}{2}$ N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 50 cos 60°।
= 25 N।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **ঘ:** A common slip value — recheck each step.

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N একটি বলকে অনুভূমিকের সাথে 30° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"10 N"},{"key":"c","text":"$\\frac{20\\sqrt{3}}{3}$ N"},{"key":"d","text":"$5\\sqrt{3}$ N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$10 N একটি বলকে অনুভূমিকের সাথে 30° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 10 cos 30°।
= $5\sqrt{3}$ N।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক = F cos θ।
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** গুণ হবে।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 N"},{"key":"b","text":"20 N"},{"key":"c","text":"$20\\sqrt{3}$ N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 40 cos 60°।
= 20 N।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **গ:** অনুভূমিক = F cos θ।
- **ঘ:** উপাংশ মূল বলের চেয়ে ছোট।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"40 N"},{"key":"c","text":"$20\\sqrt{3}$ N"},{"key":"d","text":"80 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 40 cos 60°।
= 20 N।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** অনুভূমিক = F cos θ।
- **ঘ:** গুণ হবে।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 N"},{"key":"b","text":"25 N"},{"key":"c","text":"$\\frac{25}{2}$ N"},{"key":"d","text":"100 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 50 cos 60°।
= 25 N।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** A common slip value — recheck each step.
- **ঘ:** গুণ হবে।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"20 N"},{"key":"c","text":"$10\\sqrt{3}$ N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$20 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 20 cos 60°।
= 10 N।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** অনুভূমিক = F cos θ।
- **ঘ:** গুণ হবে।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"20 N"},{"key":"c","text":"$10\\sqrt{3}$ N"},{"key":"d","text":"10 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$20 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 20 cos 60°।
= 10 N।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** অনুভূমিক = F cos θ।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 N"},{"key":"b","text":"100 N"},{"key":"c","text":"50 N"},{"key":"d","text":"$\\frac{25}{2}$ N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$50 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 50 cos 60°।
= 25 N।

অন্যগুলো কেন নয়:
- **খ:** গুণ হবে।
- **গ:** উপাংশ মূল বলের চেয়ে ছোট।
- **ঘ:** A common slip value — recheck each step.

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$20\\sqrt{3}$ N"},{"key":"b","text":"20 N"},{"key":"c","text":"80 N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:HM2.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 1) and not exists (select 1 from questions x where x.body = $j$40 N একটি বলকে অনুভূমিকের সাথে 60° কোণে প্রয়োগ করা হলো। এর অনুভূমিক উপাংশ কত N?$j$ and x.source_note = 'engine:HM2.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুভূমিক উপাংশ = F cos θ = 40 cos 60°।
= 20 N।

অন্যগুলো কেন নয়:
- **ক:** অনুভূমিক = F cos θ।
- **গ:** গুণ হবে।
- **ঘ:** উপাংশ মূল বলের চেয়ে ছোট।

> উল্লম্ব উপাংশ = F sin θ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.2.t001', pg_temp.tid('hmath2', 8, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.2.t001","topic":2,"level":2,"vars":{"W":{"set":[10,20,30,40]}},"variants":[{"stems":["{W} N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?"],"answer":"W","format":"int","positive":true,"distractors":[{"expr":"W/2","why":"2T cos60° = W → T = W।"},{"expr":"2*W","why":"cos60° = ½।"},{"expr":"W/1.7321","why":"cos নিতে হবে, sin নয়।"}],"solution":["উল্লম্ব সাম্য: 2T cos 60° = W।","T = W = {W} N।"],"unit":"N"}],"concept":["লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 N"},{"key":"b","text":"11 N"},{"key":"c","text":"10 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 10 N।

অন্যগুলো কেন নয়:
- **ক:** cos60° = ½।
- **খ:** A common slip value — recheck each step.
- **ঘ:** 2T cos60° = W → T = W।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"20 N"},{"key":"c","text":"11 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 10 N।

অন্যগুলো কেন নয়:
- **খ:** cos60° = ½।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2T cos60° = W → T = W।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"41 N"},{"key":"b","text":"40 N"},{"key":"c","text":"20 N"},{"key":"d","text":"80 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$40 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 40 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** 2T cos60° = W → T = W।
- **ঘ:** cos60° = ½।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"21 N"},{"key":"c","text":"10 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$20 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 20 N।

অন্যগুলো কেন নয়:
- **ক:** cos60° = ½।
- **খ:** A common slip value — recheck each step.
- **গ:** 2T cos60° = W → T = W।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"21 N"},{"key":"b","text":"10 N"},{"key":"c","text":"20 N"},{"key":"d","text":"40 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$20 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 20 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 2T cos60° = W → T = W।
- **ঘ:** cos60° = ½।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 N"},{"key":"b","text":"30 N"},{"key":"c","text":"60 N"},{"key":"d","text":"31 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 30 N।

অন্যগুলো কেন নয়:
- **ক:** 2T cos60° = W → T = W।
- **গ:** cos60° = ½।
- **ঘ:** A common slip value — recheck each step.

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"31 N"},{"key":"b","text":"30 N"},{"key":"c","text":"60 N"},{"key":"d","text":"15 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 30 N।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** cos60° = ½।
- **ঘ:** 2T cos60° = W → T = W।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N"},{"key":"b","text":"5 N"},{"key":"c","text":"20 N"},{"key":"d","text":"11 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$10 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 10 N।

অন্যগুলো কেন নয়:
- **খ:** 2T cos60° = W → T = W।
- **গ:** cos60° = ½।
- **ঘ:** A common slip value — recheck each step.

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 N"},{"key":"b","text":"15 N"},{"key":"c","text":"30 N"},{"key":"d","text":"31 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$30 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 30 N।

অন্যগুলো কেন নয়:
- **ক:** cos60° = ½।
- **খ:** 2T cos60° = W → T = W।
- **ঘ:** A common slip value — recheck each step.

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 N"},{"key":"b","text":"41 N"},{"key":"c","text":"80 N"},{"key":"d","text":"20 N"}]$j$::jsonb, 'engine:HM2.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$40 N ওজনের একটি বস্তু দুটি সমান দৈর্ঘ্যের সুতা দিয়ে ঝুলছে; প্রতিটি সুতা উল্লম্বের সাথে 60° কোণে আছে। প্রতিটি সুতার টান কত N?$j$ and x.source_note = 'engine:HM2.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উল্লম্ব সাম্য: 2T cos 60° = W।
T = W = 40 N।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** cos60° = ½।
- **ঘ:** 2T cos60° = W → T = W।

> লামির উপপাদ্য: P/sinα = Q/sinβ = R/sinγ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.3.t001', pg_temp.tid('hmath2', 8, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.3.t001","topic":3,"level":2,"vars":{"P":{"set":[10,20,30]},"Q":{"set":[20,30,40]},"d":{"set":[10,15,20]}},"variants":[{"stems":["{P} N ও {Q} N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে {d} cm দূরে ক্রিয়া করছে। লব্ধি {P} N বল থেকে কত cm দূরে ক্রিয়া করবে?"],"answer":"Q*d/(P+Q)","format":"frac","positive":true,"distractors":[{"expr":"P*d/(P+Q)","why":"লব্ধি বড় বলের কাছে থাকে।"},{"expr":"d/2","why":"মাঝখানে নয়, বলের ব্যস্তানুপাতে।"},{"expr":"Q*d/(Q-P)","why":"সমমুখী বলে যোগফল।"}],"solution":["P × x = Q × (d − x) → x = Qd/(P + Q)।","= {Q} × {d}/{=P+Q} = {=Q*d/(P+Q)|frac} cm।"],"unit":"cm"}],"concept":["সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।"],"constraints":["P != Q"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"$\\frac{30}{7}$ cm"},{"key":"d","text":"$\\frac{40}{7}$ cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 10/70 = $\frac{40}{7}$ cm।

অন্যগুলো কেন নয়:
- **ক:** সমমুখী বলে যোগফল।
- **খ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।
- **গ:** লব্ধি বড় বলের কাছে থাকে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 20 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{20}{3}$ cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"$\\frac{10}{3}$ cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$20 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 20 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 10/60 = $\frac{20}{3}$ cm।

অন্যগুলো কেন নয়:
- **খ:** সমমুখী বলে যোগফল।
- **গ:** লব্ধি বড় বলের কাছে থাকে।
- **ঘ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 20 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 15 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"9 cm"},{"key":"c","text":"6 cm"},{"key":"d","text":"$\\frac{15}{2}$ cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 20 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 15 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 20 × 15/50 = 6 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লব্ধি বড় বলের কাছে থাকে।
- **ঘ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{30}{7}$ cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"$\\frac{40}{7}$ cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 10/70 = $\frac{40}{7}$ cm।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের কাছে থাকে।
- **খ:** সমমুখী বলে যোগফল।
- **গ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 20 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{40}{3}$ cm"},{"key":"b","text":"$\\frac{20}{3}$ cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"40 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 20 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 20 × 20/30 = $\frac{40}{3}$ cm।

অন্যগুলো কেন নয়:
- **খ:** লব্ধি বড় বলের কাছে থাকে।
- **গ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।
- **ঘ:** সমমুখী বলে যোগফল।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{80}{7}$ cm"},{"key":"b","text":"80 cm"},{"key":"c","text":"$\\frac{60}{7}$ cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 20/70 = $\frac{80}{7}$ cm।

অন্যগুলো কেন নয়:
- **খ:** সমমুখী বলে যোগফল।
- **গ:** লব্ধি বড় বলের কাছে থাকে।
- **ঘ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"$\\frac{40}{7}$ cm"},{"key":"d","text":"$\\frac{30}{7}$ cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 10/70 = $\frac{40}{7}$ cm।

অন্যগুলো কেন নয়:
- **ক:** সমমুখী বলে যোগফল।
- **খ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।
- **ঘ:** লব্ধি বড় বলের কাছে থাকে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{40}{7}$ cm"},{"key":"b","text":"$\\frac{30}{7}$ cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"5 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$30 N ও 40 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 30 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 40 × 10/70 = $\frac{40}{7}$ cm।

অন্যগুলো কেন নয়:
- **খ:** লব্ধি বড় বলের কাছে থাকে।
- **গ:** সমমুখী বলে যোগফল।
- **ঘ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 30 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{2}$ cm"},{"key":"b","text":"$\\frac{15}{2}$ cm"},{"key":"c","text":"5 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 30 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 10 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 30 × 10/40 = $\frac{15}{2}$ cm।

অন্যগুলো কেন নয়:
- **ক:** লব্ধি বড় বলের কাছে থাকে।
- **গ:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।
- **ঘ:** সমমুখী বলে যোগফল।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N ও 30 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:HM2.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$10 N ও 30 N দুটি সমমুখী সমান্তরাল বল পরস্পর থেকে 20 cm দূরে ক্রিয়া করছে। লব্ধি 10 N বল থেকে কত cm দূরে ক্রিয়া করবে?$j$ and x.source_note = 'engine:HM2.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P × x = Q × (d − x) → x = Qd/(P + Q)।
= 30 × 20/40 = 15 cm।

অন্যগুলো কেন নয়:
- **ক:** মাঝখানে নয়, বলের ব্যস্তানুপাতে।
- **খ:** লব্ধি বড় বলের কাছে থাকে।
- **গ:** সমমুখী বলে যোগফল।

> সমমুখী সমান্তরাল বলের লব্ধি P + Q, বিপরীতমুখী হলে |P − Q|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.3.t002', pg_temp.tid('hmath2', 8, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.8.3.t002","topic":3,"level":1,"vars":{"F":{"set":[5,10,20]},"d":{"set":[2,3,4,0.5]}},"variants":[{"stems":["একটি কব্জা থেকে {d} m দূরে দরজায় লম্বভাবে {F} N বল প্রয়োগ করলে মোমেন্ট কত N·m?"],"answer":"F*d","format":"dec1","positive":true,"distractors":[{"expr":"F/d","why":"মোমেন্ট = বল × লম্ব দূরত্ব।"},{"expr":"F+d","why":"গুণ হবে।"},{"expr":"F*d/2","why":"পূর্ণ দূরত্ব।"}],"solution":["M = F × d = {F} × {d}।","= {=F*d|dec1} N·m।"],"unit":"N·m"}],"concept":["দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14 N·m"},{"key":"b","text":"2.5 N·m"},{"key":"c","text":"20 N·m"},{"key":"d","text":"40 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = F × d = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** মোমেন্ট = বল × লম্ব দূরত্ব।
- **গ:** পূর্ণ দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 3 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"60 N·m"},{"key":"b","text":"120 N·m"},{"key":"c","text":"23 N·m"},{"key":"d","text":"30 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 3 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$M = F × d = 20 × 3।
= 60 N·m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** গুণ হবে।
- **ঘ:** পূর্ণ দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"2.5 N·m"},{"key":"d","text":"40 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = F × d = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** পূর্ণ দূরত্ব।
- **গ:** মোমেন্ট = বল × লম্ব দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 N·m"},{"key":"b","text":"10 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"9 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$M = F × d = 5 × 4।
= 20 N·m।

অন্যগুলো কেন নয়:
- **খ:** পূর্ণ দূরত্ব।
- **গ:** A common slip value — recheck each step.
- **ঘ:** গুণ হবে।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 N·m"},{"key":"b","text":"5.5 N·m"},{"key":"c","text":"2.5 N·m"},{"key":"d","text":"10 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = F × d = 5 × 0.5।
= 2.5 N·m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গুণ হবে।
- **ঘ:** মোমেন্ট = বল × লম্ব দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"2.5 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 10 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = F × d = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** পূর্ণ দূরত্ব।
- **ঘ:** মোমেন্ট = বল × লম্ব দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20.5 N·m"},{"key":"b","text":"40 N·m"},{"key":"c","text":"10 N·m"},{"key":"d","text":"5 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = F × d = 20 × 0.5।
= 10 N·m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** মোমেন্ট = বল × লম্ব দূরত্ব।
- **ঘ:** পূর্ণ দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 3 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"120 N·m"},{"key":"b","text":"30 N·m"},{"key":"c","text":"23 N·m"},{"key":"d","text":"60 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 3 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$M = F × d = 20 × 3।
= 60 N·m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পূর্ণ দূরত্ব।
- **গ:** গুণ হবে।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 N·m"},{"key":"b","text":"5 N·m"},{"key":"c","text":"10 N·m"},{"key":"d","text":"20.5 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 0.5 m দূরে দরজায় লম্বভাবে 20 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = F × d = 20 × 0.5।
= 10 N·m।

অন্যগুলো কেন নয়:
- **ক:** মোমেন্ট = বল × লম্ব দূরত্ব।
- **খ:** পূর্ণ দূরত্ব।
- **ঘ:** গুণ হবে।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"9 N·m"},{"key":"b","text":"40 N·m"},{"key":"c","text":"20 N·m"},{"key":"d","text":"10 N·m"}]$j$::jsonb, 'engine:HM2.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি কব্জা থেকে 4 m দূরে দরজায় লম্বভাবে 5 N বল প্রয়োগ করলে মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$M = F × d = 5 × 4।
= 20 N·m।

অন্যগুলো কেন নয়:
- **ক:** গুণ হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** পূর্ণ দূরত্ব।

> দরজার হাতল কব্জা থেকে দূরে থাকে — কম বলে বেশি মোমেন্ট।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.4.t001', pg_temp.tid('hmath2', 8, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.8.4.t001","topic":4,"level":2,"vars":{"F":{"set":[5,10,15]},"d":{"set":[2,4,6]}},"variants":[{"stems":["{F} N মানের দুটি বিপরীতমুখী সমান্তরাল বল {d} m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?"],"answer":"F*d","format":"int","positive":true,"distractors":[{"expr":"2*F*d","why":"মোমেন্ট = একটি বল × বাহু।"},{"expr":"F*d/2","why":"বাহু পূর্ণ দূরত্ব।"},{"expr":"0","why":"দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।"}],"solution":["দ্বন্দ্বের মোমেন্ট = বল × বাহু = {F} × {d}।","= {=F*d} N·m।"],"unit":"N·m"}],"concept":["দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"80 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **খ:** বাহু পূর্ণ দূরত্ব।
- **ঘ:** মোমেন্ট = একটি বল × বাহু।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N·m"},{"key":"b","text":"20 N·m"},{"key":"c","text":"80 N·m"},{"key":"d","text":"40 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** মোমেন্ট = একটি বল × বাহু।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"180 N·m"},{"key":"b","text":"45 N·m"},{"key":"c","text":"0 N·m"},{"key":"d","text":"90 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 15 × 6।
= 90 N·m।

অন্যগুলো কেন নয়:
- **ক:** মোমেন্ট = একটি বল × বাহু।
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 N·m"},{"key":"b","text":"5 N·m"},{"key":"c","text":"0 N·m"},{"key":"d","text":"20 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 5 × 2।
= 10 N·m।

অন্যগুলো কেন নয়:
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **ঘ:** মোমেন্ট = একটি বল × বাহু।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N·m"},{"key":"b","text":"10 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"20 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 5 × 4।
= 20 N·m।

অন্যগুলো কেন নয়:
- **ক:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** মোমেন্ট = একটি বল × বাহু।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 N·m"},{"key":"b","text":"30 N·m"},{"key":"c","text":"0 N·m"},{"key":"d","text":"15 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 5 × 6।
= 30 N·m।

অন্যগুলো কেন নয়:
- **ক:** মোমেন্ট = একটি বল × বাহু।
- **গ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **ঘ:** বাহু পূর্ণ দূরত্ব।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 N·m"},{"key":"b","text":"15 N·m"},{"key":"c","text":"0 N·m"},{"key":"d","text":"30 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 15 × 2।
= 30 N·m।

অন্যগুলো কেন নয়:
- **ক:** মোমেন্ট = একটি বল × বাহু।
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 N·m"},{"key":"b","text":"30 N·m"},{"key":"c","text":"0 N·m"},{"key":"d","text":"60 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$5 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 6 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 5 × 6।
= 30 N·m।

অন্যগুলো কেন নয়:
- **ক:** বাহু পূর্ণ দূরত্ব।
- **গ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **ঘ:** মোমেন্ট = একটি বল × বাহু।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 N·m"},{"key":"b","text":"15 N·m"},{"key":"c","text":"60 N·m"},{"key":"d","text":"0 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$15 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 2 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 15 × 2।
= 30 N·m।

অন্যগুলো কেন নয়:
- **খ:** বাহু পূর্ণ দূরত্ব।
- **গ:** মোমেন্ট = একটি বল × বাহু।
- **ঘ:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 N·m"},{"key":"b","text":"80 N·m"},{"key":"c","text":"40 N·m"},{"key":"d","text":"20 N·m"}]$j$::jsonb, 'engine:HM2.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 4) and not exists (select 1 from questions x where x.body = $j$10 N মানের দুটি বিপরীতমুখী সমান্তরাল বল 4 m দূরত্বে ক্রিয়া করে একটি দ্বন্দ্ব গঠন করে। দ্বন্দ্বের মোমেন্ট কত N·m?$j$ and x.source_note = 'engine:HM2.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$দ্বন্দ্বের মোমেন্ট = বল × বাহু = 10 × 4।
= 40 N·m।

অন্যগুলো কেন নয়:
- **ক:** দ্বন্দ্বের লব্ধি শূন্য কিন্তু মোমেন্ট নয়।
- **খ:** মোমেন্ট = একটি বল × বাহু।
- **ঘ:** বাহু পূর্ণ দূরত্ব।

> দ্বন্দ্ব শুধু ঘূর্ণন ঘটায়, চলন নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.8.2.p001', pg_temp.tid('hmath2', 8, 2), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.8.2.p001","topic":2,"level":2,"stems":{"pick_true":["বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?"],"pick_false":["বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।","why":"শর্ত।"},{"text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।","why":"বলের ত্রিভুজ সূত্র।"},{"text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।","why":"লামি।"},{"text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।","why":"দ্বন্দ্ব দিয়ে।"}],"false":[{"text":"দুটি অসমান বল সাম্যে থাকতে পারে।","why":"সমান ও বিপরীত হতে হবে।"},{"text":"সাম্যে লব্ধি বল সর্বোচ্চ।","why":"শূন্য।"},{"text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।","why":"শূন্য।"},{"text":"মোমেন্টের একক N/m।","why":"N·m।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"d","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: লামি।
- **গ:** True: দ্বন্দ্ব দিয়ে।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"b","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমান ও বিপরীত হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বন্দ্ব দিয়ে।
- **খ:** True: শর্ত।
- **ঘ:** True: লামি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"b","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"c","text":"মোমেন্টের একক N/m।"},{"key":"d","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: সমান ও বিপরীত হতে হবে।
- **গ:** False: N·m।
- **ঘ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মোমেন্টের একক N/m।"},{"key":"b","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: লামি।

অন্যগুলো কেন নয়:
- **ক:** False: N·m।
- **খ:** False: শূন্য।
- **গ:** False: সমান ও বিপরীত হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"b","text":"মোমেন্টের একক N/m।"},{"key":"c","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"d","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: N·m।
- **গ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"মোমেন্টের একক N/m।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **খ:** False: শূন্য।
- **গ:** False: সমান ও বিপরীত হতে হবে।
- **ঘ:** False: N·m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"},{"key":"b","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমান ও বিপরীত হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: লামি।
- **খ:** True: বলের ত্রিভুজ সূত্র।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"মোমেন্টের একক N/m।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: বলের ত্রিভুজ সূত্র।

অন্যগুলো কেন নয়:
- **খ:** False: শূন্য।
- **গ:** False: সমান ও বিপরীত হতে হবে।
- **ঘ:** False: N·m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"b","text":"মোমেন্টের একক N/m।"},{"key":"c","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"d","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বলের ত্রিভুজ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: N·m।
- **গ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"b","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"},{"key":"c","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"d","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত হতে হবে।

অন্যগুলো কেন নয়:
- **খ:** True: লামি।
- **গ:** True: বলের ত্রিভুজ সূত্র।
- **ঘ:** True: দ্বন্দ্ব দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"},{"key":"b","text":"মোমেন্টের একক N/m।"},{"key":"c","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"d","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: N·m।

অন্যগুলো কেন নয়:
- **ক:** True: লামি।
- **গ:** True: বলের ত্রিভুজ সূত্র।
- **ঘ:** True: শর্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"d","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: বলের ত্রিভুজ সূত্র।
- **গ:** True: শর্ত।
- **ঘ:** True: দ্বন্দ্ব দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"b","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"c","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"d","text":"মোমেন্টের একক N/m।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত।

অন্যগুলো কেন নয়:
- **খ:** False: সমান ও বিপরীত হতে হবে।
- **গ:** False: শূন্য।
- **ঘ:** False: N·m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"b","text":"মোমেন্টের একক N/m।"},{"key":"c","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"d","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দ্বন্দ্ব দিয়ে।

অন্যগুলো কেন নয়:
- **খ:** False: N·m।
- **গ:** False: সমান ও বিপরীত হতে হবে।
- **ঘ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"d","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: দ্বন্দ্ব দিয়ে।
- **গ:** True: বলের ত্রিভুজ সূত্র।
- **ঘ:** True: লামি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"মোমেন্টের একক N/m।"},{"key":"d","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: বলের ত্রিভুজ সূত্র।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: শূন্য।
- **গ:** False: N·m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"},{"key":"b","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"c","text":"মোমেন্টের একক N/m।"},{"key":"d","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: লামি।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: শূন্য।
- **গ:** False: N·m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"b","text":"সাম্যে বলত্রয়কে ক্রমানুসারে একটি ত্রিভুজের বাহু দিয়ে প্রকাশ করা যায়।"},{"key":"c","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"d","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত হতে হবে।

অন্যগুলো কেন নয়:
- **খ:** True: বলের ত্রিভুজ সূত্র।
- **গ:** True: শর্ত।
- **ঘ:** True: লামি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তিনটি বল সাম্যে থাকলে এরা সমতলীয় ও একবিন্দুগামী (বা সমান্তরাল)।"},{"key":"b","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"c","text":"লামির উপপাদ্যে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।"},{"key":"d","text":"মোমেন্টের একক N/m।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: N·m।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত।
- **খ:** True: দ্বন্দ্ব দিয়ে।
- **গ:** True: লামি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্বন্দ্বের লব্ধি বল দুটি বলের যোগফল।"},{"key":"b","text":"দুটি অসমান বল সাম্যে থাকতে পারে।"},{"key":"c","text":"দ্বন্দ্বকে একটি একক বল দিয়ে সাম্যে আনা যায় না।"},{"key":"d","text":"সাম্যে লব্ধি বল সর্বোচ্চ।"}]$j$::jsonb, 'engine:HM2.8.2.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 8, 2) and not exists (select 1 from questions x where x.body = $j$বলের সাম্যাবস্থা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.8.2.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দ্বন্দ্ব দিয়ে।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: সমান ও বিপরীত হতে হবে।
- **ঘ:** False: শূন্য।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 8, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বিন্দুতে P = 6 N ও Q = 8 N দুটি বল ক্রিয়া করে। বলদ্বয়ের মধ্যবর্তী কোণ α।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বিন্দুতে P = 6 N ও Q = 8 N দুটি বল ক্রিয়া করে। বলদ্বয়ের মধ্যবর্তী কোণ α।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$বলের সামান্তরিক সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি বল একটি সামান্তরিকের সন্নিহিত বাহু দ্বারা মানে ও দিকে নির্দেশিত হলে তাদের সাধারণ বিন্দুগামী কর্ণ লব্ধি নির্দেশ করে।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সর্বোচ্চ 14 N (α = 0), সর্বনিম্ন 2 N (α = 180°)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$α = 90° হলে লব্ধির মান ও P এর সাথে এর দিক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = √(36 + 64) = 10 N; tan θ = 8/6 → θ ≈ 53.1°।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$α এর কোন মানের জন্য লব্ধি 2√37 N হবে নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$148 = 36 + 64 + 96 cos α → cos α = 48/96 = ½ → α = 60°।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 8, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 20 kg ভরের ছবির ফ্রেম দুটি সুতা দিয়ে দেয়ালে ঝুলানো আছে। সুতা দুটি উল্লম্বের সাথে যথাক্রমে 30° ও 60° কোণ তৈরি করে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 20 kg ভরের ছবির ফ্রেম দুটি সুতা দিয়ে দেয়ালে ঝুলানো আছে। সুতা দুটি উল্লম্বের সাথে যথাক্রমে 30° ও 60° কোণ তৈরি করে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লামির উপপাদ্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি বিন্দুতে ক্রিয়াশীল তিনটি বল সাম্যে থাকলে প্রতিটি বল অপর দুটির অন্তর্ভুক্ত কোণের sine এর সমানুপাতিক।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ফ্রেমের ওজন নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$W = 20 × 9.8 = 196 N।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সুতা দুটির মধ্যবর্তী কোণ ও প্রতিটির সাথে ওজনের কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সুতাদ্বয়ের মাঝে 90°; T₁ ও W এর মাঝে 180° − 30° = 150°; T₂ ও W এর মাঝে 180° − 60° = 120°।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$লামির উপপাদ্য প্রয়োগ করে সুতা দুটির টান নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T₁/sin120° = T₂/sin150° = W/sin90° → T₁ = 196 × √3/2 ≈ 169.7 N (30° সুতা), T₂ = 196 × ½ = 98 N (60° সুতা)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 8, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 6 m লম্বা হালকা দণ্ড AB এর দুই প্রান্তে 40 N ও 80 N ওজন ঝুলানো আছে। দণ্ডটিকে একটি বিন্দুতে আলম্বের উপর অনুভূমিকভাবে সাম্যে রাখতে হবে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 6 m লম্বা হালকা দণ্ড AB এর দুই প্রান্তে 40 N ও 80 N ওজন ঝুলানো আছে। দণ্ডটিকে একটি বিন্দুতে আলম্বের উপর অনুভূমিকভাবে সাম্যে রাখতে হবে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মোমেন্ট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো বিন্দুর সাপেক্ষে বল ও বিন্দু থেকে বলের ক্রিয়ারেখার লম্ব দূরত্বের গুণফল।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$আলম্বে প্রতিক্রিয়া বল নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = 40 + 80 = 120 N।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$আলম্বটি A প্রান্ত (40 N) থেকে কত দূরে রাখতে হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$40x = 80(6 − x) → 120x = 480 → x = 4 m।$s$::text), null);
  tid := pg_temp.tid('hmath2', 8, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$80 N এর পরিবর্তে কত ওজন ঝুলালে আলম্বটি দণ্ডের মধ্যবিন্দুতে রাখা যাবে, এবং তখন প্রতিক্রিয়া বল কত — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch8') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মধ্যবিন্দুতে সাম্যে দুই প্রান্তের ওজন সমান হতে হবে: 40 N; প্রতিক্রিয়া 80 N।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.1.t001', pg_temp.tid('hmath2', 9, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.1.t001","topic":1,"level":2,"vars":{"u":{"set":[5,10,15,20]},"a":{"set":[2,3,4]},"t":{"set":[2,3,5]}},"variants":[{"stems":["একটি কণা {u} m/s আদিবেগে ও {a} m/s² সুষম ত্বরণে চলছে। {t} s এ এটি কত দূরত্ব অতিক্রম করবে?"],"answer":"u*t + a*t*t/2","format":"dec1","positive":true,"distractors":[{"expr":"u*t + a*t*t","why":"s = ut + ½at²।"},{"expr":"u*t","why":"ত্বরণের পদ যোগ।"},{"expr":"(u + a*t)*t","why":"এটা শেষ বেগ × সময়।"}],"solution":["s = ut + ½at² = {u}×{t} + ½×{a}×{=t*t}।","= {=u*t + a*t*t/2|dec1} m।"],"unit":"m"}],"concept":["v = u + at, v² = u² + 2as।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 2 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"46 m"},{"key":"b","text":"30 m"},{"key":"c","text":"38 m"},{"key":"d","text":"76 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 2 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 15×2 + ½×4×4।
= 38 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** ত্বরণের পদ যোগ।
- **ঘ:** A common slip value — recheck each step.

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 m"},{"key":"b","text":"87.5 m"},{"key":"c","text":"175 m"},{"key":"d","text":"125 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$s = ut + ½at² = 10×5 + ½×3×25।
= 87.5 m।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের পদ যোগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** s = ut + ½at²।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 20 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"147 m"},{"key":"b","text":"73.5 m"},{"key":"c","text":"87 m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 20 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$s = ut + ½at² = 20×3 + ½×3×9।
= 73.5 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** s = ut + ½at²।
- **ঘ:** ত্বরণের পদ যোগ।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m/s আদিবেগে ও 2 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 m"},{"key":"b","text":"75 m"},{"key":"c","text":"25 m"},{"key":"d","text":"100 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m/s আদিবেগে ও 2 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×2×25।
= 50 m।

অন্যগুলো কেন নয়:
- **খ:** s = ut + ½at²।
- **গ:** ত্বরণের পদ যোগ।
- **ঘ:** A common slip value — recheck each step.

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 m"},{"key":"b","text":"126 m"},{"key":"c","text":"63 m"},{"key":"d","text":"81 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 15×3 + ½×4×9।
= 63 m।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের পদ যোগ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** s = ut + ½at²।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 m"},{"key":"b","text":"150 m"},{"key":"c","text":"100 m"},{"key":"d","text":"50 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 10×5 + ½×4×25।
= 100 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** s = ut + ½at²।
- **ঘ:** ত্বরণের পদ যোগ।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 20 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"300 m"},{"key":"b","text":"100 m"},{"key":"c","text":"200 m"},{"key":"d","text":"150 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 20 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$s = ut + ½at² = 20×5 + ½×4×25।
= 150 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ত্বরণের পদ যোগ।
- **গ:** s = ut + ½at²।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m"},{"key":"b","text":"125 m"},{"key":"c","text":"62.5 m"},{"key":"d","text":"25 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 5×5 + ½×3×25।
= 62.5 m।

অন্যগুলো কেন নয়:
- **ক:** s = ut + ½at²।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ত্বরণের পদ যোগ।

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 15 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"112.5 m"},{"key":"b","text":"150 m"},{"key":"c","text":"75 m"},{"key":"d","text":"225 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 15 m/s আদিবেগে ও 3 m/s² সুষম ত্বরণে চলছে। 5 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 15×5 + ½×3×25।
= 112.5 m।

অন্যগুলো কেন নয়:
- **খ:** s = ut + ½at²।
- **গ:** ত্বরণের পদ যোগ।
- **ঘ:** A common slip value — recheck each step.

> v = u + at, v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 m"},{"key":"b","text":"33 m"},{"key":"c","text":"51 m"},{"key":"d","text":"66 m"}]$j$::jsonb, 'engine:HM2.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m/s আদিবেগে ও 4 m/s² সুষম ত্বরণে চলছে। 3 s এ এটি কত দূরত্ব অতিক্রম করবে?$j$ and x.source_note = 'engine:HM2.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$s = ut + ½at² = 5×3 + ½×4×9।
= 33 m।

অন্যগুলো কেন নয়:
- **ক:** ত্বরণের পদ যোগ।
- **গ:** s = ut + ½at²।
- **ঘ:** A common slip value — recheck each step.

> v = u + at, v² = u² + 2as।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.1.t002', pg_temp.tid('hmath2', 9, 1), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM2.9.1.t002","topic":1,"level":3,"vars":{"u":{"set":[4,6,10]},"a":{"set":[2,4]},"n":{"set":[3,4,5]}},"variants":[{"stems":["একটি কণা {u} m/s আদিবেগে ও {a} m/s² ত্বরণে চলছে। {n}তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?"],"answer":"u + a*(2*n-1)/2","format":"dec1","positive":true,"distractors":[{"expr":"u*n + a*n*n/2","why":"এটা n সেকেন্ডে মোট দূরত্ব।"},{"expr":"u + a*n/2","why":"s_n = u + ½a(2n − 1)।"},{"expr":"u + a*(2*n+1)/2","why":"(2n − 1)।"}],"solution":["sₙ = u + ½a(2n − 1) = {u} + ½ × {a} × {=2*n-1}।","= {=u + a*(2*n-1)/2|dec1} m।"],"unit":"m"}],"concept":["n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"7 m"},{"key":"b","text":"21 m"},{"key":"c","text":"9 m"},{"key":"d","text":"11 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 4 + ½ × 2 × 5।
= 9 m।

অন্যগুলো কেন নয়:
- **ক:** s_n = u + ½a(2n − 1)।
- **খ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** (2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"48 m"},{"key":"b","text":"18 m"},{"key":"c","text":"12 m"},{"key":"d","text":"22 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 4 + ½ × 4 × 7।
= 18 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ডে মোট দূরত্ব।
- **গ:** s_n = u + ½a(2n − 1)।
- **ঘ:** (2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 6 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"13 m"},{"key":"c","text":"15 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 6 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 6 + ½ × 2 × 7।
= 13 m।

অন্যগুলো কেন নয়:
- **ক:** s_n = u + ½a(2n − 1)।
- **গ:** (2n − 1)।
- **ঘ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"18 m"},{"key":"b","text":"24 m"},{"key":"c","text":"72 m"},{"key":"d","text":"28 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 10 + ½ × 4 × 7।
= 24 m।

অন্যগুলো কেন নয়:
- **ক:** s_n = u + ½a(2n − 1)।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** (2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 6 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 5তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"24 m"},{"key":"b","text":"28 m"},{"key":"c","text":"16 m"},{"key":"d","text":"80 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 6 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 5তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 6 + ½ × 4 × 9।
= 24 m।

অন্যগুলো কেন নয়:
- **খ:** (2n − 1)।
- **গ:** s_n = u + ½a(2n − 1)।
- **ঘ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 6 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"24 m"},{"key":"b","text":"20 m"},{"key":"c","text":"14 m"},{"key":"d","text":"56 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 6 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 6 + ½ × 4 × 7।
= 20 m।

অন্যগুলো কেন নয়:
- **ক:** (2n − 1)।
- **গ:** s_n = u + ½a(2n − 1)।
- **ঘ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"39 m"},{"key":"b","text":"15 m"},{"key":"c","text":"13 m"},{"key":"d","text":"17 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 10 + ½ × 2 × 5।
= 15 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ডে মোট দূরত্ব।
- **গ:** s_n = u + ½a(2n − 1)।
- **ঘ:** (2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 m"},{"key":"b","text":"13 m"},{"key":"c","text":"39 m"},{"key":"d","text":"17 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 10 + ½ × 2 × 5।
= 15 m।

অন্যগুলো কেন নয়:
- **খ:** s_n = u + ½a(2n − 1)।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **ঘ:** (2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"22 m"},{"key":"b","text":"48 m"},{"key":"c","text":"12 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m/s আদিবেগে ও 4 m/s² ত্বরণে চলছে। 4তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 4 + ½ × 4 × 7।
= 18 m।

অন্যগুলো কেন নয়:
- **ক:** (2n − 1)।
- **খ:** এটা n সেকেন্ডে মোট দূরত্ব।
- **গ:** s_n = u + ½a(2n − 1)।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 6 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"13 m"},{"key":"b","text":"9 m"},{"key":"c","text":"27 m"},{"key":"d","text":"11 m"}]$j$::jsonb, 'engine:HM2.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি কণা 6 m/s আদিবেগে ও 2 m/s² ত্বরণে চলছে। 3তম সেকেন্ডে এটি কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HM2.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1) = 6 + ½ × 2 × 5।
= 11 m।

অন্যগুলো কেন নয়:
- **ক:** (2n − 1)।
- **খ:** s_n = u + ½a(2n − 1)।
- **গ:** এটা n সেকেন্ডে মোট দূরত্ব।

> n-তম সেকেন্ডের দূরত্ব = s(n) − s(n − 1)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.2.t001', pg_temp.tid('hmath2', 9, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.2.t001","topic":2,"level":2,"vars":{"u":{"set":[14,19.6,24.5,29.4]}},"variants":[{"stems":["একটি বস্তুকে {u} m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)"],"answer":"u*u/(2*9.8)","format":"dec1","positive":true,"distractors":[{"expr":"u*u/9.8","why":"h = u²/2g।"},{"expr":"u/9.8","why":"এটা সময়।"},{"expr":"u*u/(4*9.8)","why":"2g।"}],"solution":["h = u²/(2g) = {u}²/19.6।","= {=u*u/(2*9.8)|dec1} m।"],"unit":"m"}],"concept":["সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"88.2 m"},{"key":"b","text":"3 m"},{"key":"c","text":"44.1 m"},{"key":"d","text":"44.2 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = u²/(2g) = 29.4²/19.6।
= 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** h = u²/2g।
- **খ:** এটা সময়।
- **ঘ:** A common slip value — recheck each step.

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"44.2 m"},{"key":"d","text":"88.2 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = u²/(2g) = 29.4²/19.6।
= 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** h = u²/2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10.1 m"},{"key":"b","text":"20 m"},{"key":"c","text":"10 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = u²/(2g) = 14²/19.6।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** h = u²/2g।
- **ঘ:** 2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"10 m"},{"key":"c","text":"10.1 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = u²/(2g) = 14²/19.6।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** h = u²/2g।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"19.6 m"},{"key":"c","text":"39.2 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = u²/(2g) = 19.6²/19.6।
= 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** 2g।
- **গ:** h = u²/2g।
- **ঘ:** এটা সময়।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"88.2 m"},{"key":"c","text":"44.2 m"},{"key":"d","text":"44.1 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = u²/(2g) = 29.4²/19.6।
= 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **খ:** h = u²/2g।
- **গ:** A common slip value — recheck each step.

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.2 m"},{"key":"b","text":"88.2 m"},{"key":"c","text":"44.1 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 29.4 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = u²/(2g) = 29.4²/19.6।
= 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** h = u²/2g।
- **ঘ:** এটা সময়।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 m"},{"key":"b","text":"10.1 m"},{"key":"c","text":"10 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = u²/(2g) = 14²/19.6।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** 2g।
- **খ:** A common slip value — recheck each step.
- **ঘ:** h = u²/2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = u²/(2g) = 19.6²/19.6।
= 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** এটা সময়।
- **খ:** 2g।
- **ঘ:** h = u²/2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 m"},{"key":"b","text":"10.1 m"},{"key":"c","text":"20 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:HM2.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে 14 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = u²/(2g) = 14²/19.6।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** 2g।
- **খ:** A common slip value — recheck each step.
- **গ:** h = u²/2g।

> সর্বোচ্চ উচ্চতায় ওঠার সময় u/g, মোট উড্ডয়নকাল 2u/g।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.3.t001', pg_temp.tid('hmath2', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.3.t001","topic":3,"level":2,"vars":{"u":{"set":[19.6,29.4,39.2]},"a":{"set":[30,45,60]}},"variants":[{"stems":["একটি প্রক্ষেপককে {u} m/s বেগে অনুভূমিকের সাথে {a}° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)"],"answer":"2*u*sin(a)/9.8","format":"r2","positive":true,"distractors":[{"expr":"u*sin(a)/9.8","why":"এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।"},{"expr":"2*u*cos(a)/9.8","why":"উল্লম্ব উপাংশ u sinα।"},{"expr":"2*u/9.8","why":"sinα গুণ।"}],"solution":["T = 2u sin α/g = 2 × {u} × sin{a}°/9.8।","≈ {=2*u*sin(a)/9.8|r2} s।"],"unit":"s"}],"concept":["আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 s"},{"key":"b","text":"4 s"},{"key":"c","text":"2 s"},{"key":"d","text":"3.46 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2u sin α/g = 2 × 19.6 × sin30°/9.8।
≈ 2 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।
- **খ:** sinα গুণ।
- **ঘ:** উল্লম্ব উপাংশ u sinα।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.46 s"},{"key":"b","text":"4 s"},{"key":"c","text":"8 s"},{"key":"d","text":"6.93 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 39.2 × sin60°/9.8।
≈ 6.93 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।
- **খ:** উল্লম্ব উপাংশ u sinα।
- **গ:** sinα গুণ।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.66 s"},{"key":"b","text":"11.31 s"},{"key":"c","text":"8 s"},{"key":"d","text":"2.83 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2u sin α/g = 2 × 39.2 × sin45°/9.8।
≈ 5.66 s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** sinα গুণ।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.46 s"},{"key":"b","text":"8 s"},{"key":"c","text":"4 s"},{"key":"d","text":"6.93 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 39.2 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 39.2 × sin60°/9.8।
≈ 6.93 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।
- **খ:** sinα গুণ।
- **গ:** উল্লম্ব উপাংশ u sinα।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"1.5 s"},{"key":"c","text":"5.2 s"},{"key":"d","text":"3 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 29.4 × sin30°/9.8।
≈ 3 s।

অন্যগুলো কেন নয়:
- **ক:** sinα গুণ।
- **খ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।
- **গ:** উল্লম্ব উপাংশ u sinα।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"8.49 s"},{"key":"c","text":"2.12 s"},{"key":"d","text":"4.24 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 45° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 29.4 × sin45°/9.8।
≈ 4.24 s।

অন্যগুলো কেন নয়:
- **ক:** sinα গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"3.46 s"},{"key":"c","text":"1 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 19.6 × sin30°/9.8।
≈ 2 s।

অন্যগুলো কেন নয়:
- **ক:** sinα গুণ।
- **খ:** উল্লম্ব উপাংশ u sinα।
- **গ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"3.46 s"},{"key":"c","text":"2 s"},{"key":"d","text":"1.73 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sin α/g = 2 × 19.6 × sin60°/9.8।
≈ 3.46 s।

অন্যগুলো কেন নয়:
- **ক:** sinα গুণ।
- **গ:** উল্লম্ব উপাংশ u sinα।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.46 s"},{"key":"b","text":"4 s"},{"key":"c","text":"1 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 19.6 m/s বেগে অনুভূমিকের সাথে 30° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 19.6 × sin30°/9.8।
≈ 2 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ u sinα।
- **খ:** sinα গুণ।
- **গ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 s"},{"key":"b","text":"6 s"},{"key":"c","text":"2.6 s"},{"key":"d","text":"5.2 s"}]$j$::jsonb, 'engine:HM2.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$একটি প্রক্ষেপককে 29.4 m/s বেগে অনুভূমিকের সাথে 60° কোণে নিক্ষেপ করা হলো। উড্ডয়নকাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sin α/g = 2 × 29.4 × sin60°/9.8।
≈ 5.2 s।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্ব উপাংশ u sinα।
- **খ:** sinα গুণ।
- **গ:** এটা সর্বোচ্চ উচ্চতায় যাওয়ার সময়।

> আনুভূমিক পাল্লা R = u² sin2α/g; α = 45° এ সর্বোচ্চ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.3.t002', pg_temp.tid('hmath2', 9, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.3.t002","topic":3,"level":2,"vars":{"u":{"set":[14,21,28]},"a":{"set":[15,30,45]}},"variants":[{"stems":["{u} m/s বেগে {a}° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)"],"answer":"u*u*sin(2*a)/9.8","format":"r1","positive":true,"distractors":[{"expr":"u*u*sin(a)/9.8","why":"sin 2α নিতে হবে।"},{"expr":"u*u/9.8","why":"α = 45° হলে শুধু।"},{"expr":"u*u*sin(2*a)/(2*9.8)","why":"এটা অন্য সূত্র।"}],"solution":["R = u² sin 2α/g = {=u*u} × sin{=2*a}°/9.8।","≈ {=u*u*sin(2*a)/9.8|r1} m।"],"unit":"m"}],"concept":["α ও 90° − α কোণে পাল্লা সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.5 m"},{"key":"b","text":"39 m"},{"key":"c","text":"45 m"},{"key":"d","text":"22.5 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$21 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin 2α/g = 441 × sin60°/9.8।
≈ 39 m।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্য সূত্র।
- **গ:** α = 45° হলে শুধু।
- **ঘ:** sin 2α নিতে হবে।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.5 m"},{"key":"b","text":"45 m"},{"key":"c","text":"39 m"},{"key":"d","text":"22.5 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$21 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = u² sin 2α/g = 441 × sin60°/9.8।
≈ 39 m।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্য সূত্র।
- **খ:** α = 45° হলে শুধু।
- **ঘ:** sin 2α নিতে হবে।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"20 m"},{"key":"c","text":"17.3 m"},{"key":"d","text":"8.7 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$14 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = u² sin 2α/g = 196 × sin60°/9.8।
≈ 17.3 m।

অন্যগুলো কেন নয়:
- **ক:** sin 2α নিতে হবে।
- **খ:** α = 45° হলে শুধু।
- **ঘ:** এটা অন্য সূত্র।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 m/s বেগে 15° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.3 m"},{"key":"b","text":"22.5 m"},{"key":"c","text":"11.6 m"},{"key":"d","text":"45 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$21 m/s বেগে 15° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin 2α/g = 441 × sin30°/9.8।
≈ 22.5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা অন্য সূত্র।
- **গ:** sin 2α নিতে হবে।
- **ঘ:** α = 45° হলে শুধু।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.1 m"},{"key":"b","text":"40 m"},{"key":"c","text":"20 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$14 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = u² sin 2α/g = 196 × sin90°/9.8।
≈ 20 m।

অন্যগুলো কেন নয়:
- **ক:** sin 2α নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা অন্য সূত্র।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"17.3 m"},{"key":"c","text":"20 m"},{"key":"d","text":"8.7 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$14 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin 2α/g = 196 × sin60°/9.8।
≈ 17.3 m।

অন্যগুলো কেন নয়:
- **ক:** sin 2α নিতে হবে।
- **গ:** α = 45° হলে শুধু।
- **ঘ:** এটা অন্য সূত্র।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.1 m"},{"key":"b","text":"10 m"},{"key":"c","text":"40 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$14 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = u² sin 2α/g = 196 × sin90°/9.8।
≈ 20 m।

অন্যগুলো কেন নয়:
- **ক:** sin 2α নিতে হবে।
- **খ:** এটা অন্য সূত্র।
- **গ:** A common slip value — recheck each step.

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$14 m/s বেগে 15° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"5 m"},{"key":"c","text":"5.2 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$14 m/s বেগে 15° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = u² sin 2α/g = 196 × sin30°/9.8।
≈ 10 m।

অন্যগুলো কেন নয়:
- **খ:** এটা অন্য সূত্র।
- **গ:** sin 2α নিতে হবে।
- **ঘ:** α = 45° হলে শুধু।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$28 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"69.3 m"},{"key":"b","text":"80 m"},{"key":"c","text":"34.6 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$28 m/s বেগে 30° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = u² sin 2α/g = 784 × sin60°/9.8।
≈ 69.3 m।

অন্যগুলো কেন নয়:
- **খ:** α = 45° হলে শুধু।
- **গ:** এটা অন্য সূত্র।
- **ঘ:** sin 2α নিতে হবে।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$21 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 m"},{"key":"b","text":"45 m"},{"key":"c","text":"31.8 m"},{"key":"d","text":"22.5 m"}]$j$::jsonb, 'engine:HM2.9.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$21 m/s বেগে 45° কোণে নিক্ষিপ্ত প্রক্ষেপকের আনুভূমিক পাল্লা কত m? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HM2.9.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = u² sin 2α/g = 441 × sin90°/9.8।
≈ 45 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** sin 2α নিতে হবে।
- **ঘ:** এটা অন্য সূত্র।

> α ও 90° − α কোণে পাল্লা সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.4.t001', pg_temp.tid('hmath2', 9, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.9.4.t001","topic":4,"level":2,"vars":{"v1":{"set":[40,50,60]},"v2":{"set":[30,40,50]}},"variants":[{"stems":["দুটি গাড়ি একই রাস্তায় বিপরীত দিকে {v1} km/h ও {v2} km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?"],"answer":"v1+v2","format":"int","positive":true,"distractors":[{"expr":"v1-v2","why":"বিপরীতমুখী — যোগ।"},{"expr":"(v1+v2)/2","why":"আপেক্ষিক বেগ যোগফল।"},{"expr":"v1*v2","why":"যোগ হবে।"}],"solution":["বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।","= {=v1+v2} km/h।"],"unit":"km/h"}],"concept":["একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 km/h"},{"key":"b","text":"20 km/h"},{"key":"c","text":"40 km/h"},{"key":"d","text":"1500 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 80 km/h।

অন্যগুলো কেন নয়:
- **খ:** বিপরীতমুখী — যোগ।
- **গ:** আপেক্ষিক বেগ যোগফল।
- **ঘ:** যোগ হবে।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 60 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 km/h"},{"key":"b","text":"1800 km/h"},{"key":"c","text":"45 km/h"},{"key":"d","text":"30 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 60 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 90 km/h।

অন্যগুলো কেন নয়:
- **খ:** যোগ হবে।
- **গ:** আপেক্ষিক বেগ যোগফল।
- **ঘ:** বিপরীতমুখী — যোগ।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000 km/h"},{"key":"b","text":"10 km/h"},{"key":"c","text":"90 km/h"},{"key":"d","text":"45 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 90 km/h।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **খ:** বিপরীতমুখী — যোগ।
- **ঘ:** আপেক্ষিক বেগ যোগফল।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 km/h"},{"key":"b","text":"50 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"100 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 100 km/h।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **খ:** আপেক্ষিক বেগ যোগফল।
- **গ:** বিপরীতমুখী — যোগ।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 km/h"},{"key":"b","text":"40 km/h"},{"key":"c","text":"80 km/h"},{"key":"d","text":"1500 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 80 km/h।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — যোগ।
- **খ:** আপেক্ষিক বেগ যোগফল।
- **ঘ:** যোগ হবে।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2500 km/h"},{"key":"b","text":"100 km/h"},{"key":"c","text":"50 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 100 km/h।

অন্যগুলো কেন নয়:
- **ক:** যোগ হবে।
- **গ:** আপেক্ষিক বেগ যোগফল।
- **ঘ:** বিপরীতমুখী — যোগ।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 km/h"},{"key":"b","text":"45 km/h"},{"key":"c","text":"10 km/h"},{"key":"d","text":"2000 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 90 km/h।

অন্যগুলো কেন নয়:
- **খ:** আপেক্ষিক বেগ যোগফল।
- **গ:** বিপরীতমুখী — যোগ।
- **ঘ:** যোগ হবে।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 40 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"35 km/h"},{"key":"b","text":"1200 km/h"},{"key":"c","text":"70 km/h"},{"key":"d","text":"10 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 40 km/h ও 30 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 70 km/h।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ যোগফল।
- **খ:** যোগ হবে।
- **ঘ:** বিপরীতমুখী — যোগ।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 40 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 km/h"},{"key":"b","text":"80 km/h"},{"key":"c","text":"40 km/h"},{"key":"d","text":"1600 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 40 km/h ও 40 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 80 km/h।

অন্যগুলো কেন নয়:
- **ক:** বিপরীতমুখী — যোগ।
- **গ:** আপেক্ষিক বেগ যোগফল।
- **ঘ:** যোগ হবে।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 km/h"},{"key":"b","text":"100 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"2500 km/h"}]$j$::jsonb, 'engine:HM2.9.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 4) and not exists (select 1 from questions x where x.body = $j$দুটি গাড়ি একই রাস্তায় বিপরীত দিকে 50 km/h ও 50 km/h বেগে চলছে। একটির সাপেক্ষে অপরটির আপেক্ষিক বেগ কত km/h?$j$ and x.source_note = 'engine:HM2.9.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বিপরীতমুখী: আপেক্ষিক বেগ = v₁ + v₂।
= 100 km/h।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগ যোগফল।
- **গ:** বিপরীতমুখী — যোগ।
- **ঘ:** যোগ হবে।

> একমুখী হলে আপেক্ষিক বেগ |v₁ − v₂|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.9.3.p001', pg_temp.tid('hmath2', 9, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.9.3.p001","topic":3,"level":2,"stems":{"pick_true":["প্রক্ষেপক সম্পর্কে কোনটি সঠিক?"],"pick_false":["প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।","why":"y = x tanα − gx²/(2u²cos²α)।"},{"text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।","why":"উল্লম্ব উপাংশ শূন্য।"},{"text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।","why":"অনুভূমিক ত্বরণ নেই।"},{"text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।","why":"sin 90° = 1।"}],"false":[{"text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।","why":"অনুভূমিক উপাংশ থাকে।"},{"text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।","why":"g ধ্রুব।"},{"text":"30° ও 60° কোণে পাল্লা ভিন্ন।","why":"সমান।"},{"text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।","why":"উল্লম্ব উপাংশের উপর।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"c","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"d","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: sin 90° = 1।
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: অনুভূমিক ত্বরণ নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"b","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"c","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"d","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অনুভূমিক ত্বরণ নেই।

অন্যগুলো কেন নয়:
- **ক:** False: g ধ্রুব।
- **খ:** False: উল্লম্ব উপাংশের উপর।
- **গ:** False: সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"b","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"},{"key":"c","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"d","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: y = x tanα − gx²/(2u²cos²α)।

অন্যগুলো কেন নয়:
- **ক:** False: সমান।
- **গ:** False: g ধ্রুব।
- **ঘ:** False: উল্লম্ব উপাংশের উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"b","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"c","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"d","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **খ:** False: g ধ্রুব।
- **গ:** False: অনুভূমিক উপাংশ থাকে।
- **ঘ:** False: উল্লম্ব উপাংশের উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"c","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"d","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: g ধ্রুব।
- **খ:** False: অনুভূমিক উপাংশ থাকে।
- **গ:** False: উল্লম্ব উপাংশের উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"b","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"c","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"},{"key":"d","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: উল্লম্ব উপাংশের উপর।

অন্যগুলো কেন নয়:
- **ক:** True: sin 90° = 1।
- **গ:** True: y = x tanα − gx²/(2u²cos²α)।
- **ঘ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"c","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"d","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: সমান।
- **খ:** False: অনুভূমিক উপাংশ থাকে।
- **গ:** False: g ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"c","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"d","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: g ধ্রুব।
- **গ:** False: অনুভূমিক উপাংশ থাকে।
- **ঘ:** False: সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"c","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"d","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অনুভূমিক ত্বরণ নেই।

অন্যগুলো কেন নয়:
- **ক:** False: সমান।
- **খ:** False: অনুভূমিক উপাংশ থাকে।
- **গ:** False: উল্লম্ব উপাংশের উপর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"b","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"c","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"d","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অনুভূমিক ত্বরণ নেই।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক উপাংশ থাকে।
- **খ:** False: উল্লম্ব উপাংশের উপর।
- **গ:** False: g ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"b","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"c","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"d","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: উল্লম্ব উপাংশের উপর।

অন্যগুলো কেন নয়:
- **খ:** True: sin 90° = 1।
- **গ:** True: অনুভূমিক ত্বরণ নেই।
- **ঘ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"b","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"c","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"},{"key":"d","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: উল্লম্ব উপাংশ শূন্য।
- **খ:** True: sin 90° = 1।
- **গ:** True: y = x tanα − gx²/(2u²cos²α)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"b","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"c","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"d","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: অনুভূমিক ত্বরণ নেই।

অন্যগুলো কেন নয়:
- **খ:** False: g ধ্রুব।
- **গ:** False: উল্লম্ব উপাংশের উপর।
- **ঘ:** False: অনুভূমিক উপাংশ থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"c","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"},{"key":"d","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: অনুভূমিক উপাংশ থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: sin 90° = 1।
- **গ:** True: y = x tanα − gx²/(2u²cos²α)।
- **ঘ:** True: অনুভূমিক ত্বরণ নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"c","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"d","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: অনুভূমিক ত্বরণ নেই।
- **ঘ:** True: y = x tanα − gx²/(2u²cos²α)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"b","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"c","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"d","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: g ধ্রুব।

অন্যগুলো কেন নয়:
- **খ:** True: অনুভূমিক ত্বরণ নেই।
- **গ:** True: উল্লম্ব উপাংশ শূন্য।
- **ঘ:** True: sin 90° = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"b","text":"30° ও 60° কোণে পাল্লা ভিন্ন।"},{"key":"c","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"},{"key":"d","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: y = x tanα − gx²/(2u²cos²α)।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক উপাংশ থাকে।
- **খ:** False: সমান।
- **ঘ:** False: g ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"b","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"},{"key":"c","text":"সর্বোচ্চ উচ্চতায় বেগ শূন্য।"},{"key":"d","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: অনুভূমিক ত্বরণ নেই।

অন্যগুলো কেন নয়:
- **ক:** False: g ধ্রুব।
- **খ:** False: উল্লম্ব উপাংশের উপর।
- **গ:** False: অনুভূমিক উপাংশ থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"b","text":"সর্বোচ্চ উচ্চতায় বেগ শুধু অনুভূমিক।"},{"key":"c","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"d","text":"উড্ডয়নকাল অনুভূমিক বেগের উপর নির্ভর করে।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: উল্লম্ব উপাংশের উপর।

অন্যগুলো কেন নয়:
- **ক:** True: sin 90° = 1।
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: অনুভূমিক ত্বরণ নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনুভূমিক বেগ সারাপথে অপরিবর্তিত (বায়ুর বাধা নগণ্য)।"},{"key":"b","text":"প্রক্ষেপকের ত্বরণ সারাপথে বদলায়।"},{"key":"c","text":"45° কোণে নিক্ষেপে আনুভূমিক পাল্লা সর্বোচ্চ।"},{"key":"d","text":"প্রক্ষেপকের গতিপথ পরাবৃত্তাকার।"}]$j$::jsonb, 'engine:HM2.9.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 9, 3) and not exists (select 1 from questions x where x.body = $j$প্রক্ষেপক সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.9.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: g ধ্রুব।

অন্যগুলো কেন নয়:
- **ক:** True: অনুভূমিক ত্বরণ নেই।
- **গ:** True: sin 90° = 1।
- **ঘ:** True: y = x tanα − gx²/(2u²cos²α)।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 9, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন ক্রিকেটার বলকে 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে আঘাত করল। মাঠের সীমানা ব্যাটসম্যান থেকে 70 m দূরে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন ক্রিকেটার বলকে 30 m/s বেগে অনুভূমিকের সাথে 30° কোণে আঘাত করল। মাঠের সীমানা ব্যাটসম্যান থেকে 70 m দূরে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$প্রক্ষেপক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অনুভূমিকের সাথে কোণ করে নিক্ষিপ্ত বস্তু যা শুধু অভিকর্ষের প্রভাবে বক্রপথে চলে।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$বলটির সর্বোচ্চ উচ্চতা নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$H = u² sin²α/2g = 900 × 0.25/19.6 ≈ 11.48 m।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বলটির উড্ডয়নকাল নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = 2u sinα/g = 30/9.8 ≈ 3.06 s।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বলটি ছক্কা হবে কি না বিশ্লেষণ করো এবং ছক্কার জন্য একই বেগে ন্যূনতম কোণ কত হতে হবে।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = u² sin60°/g = 900 × 0.866/9.8 ≈ 79.5 m > 70 m — বলটি সীমানার বাইরে মাটিতে পড়বে, ছক্কা (ফিল্ডার না ধরলে)। একই বেগে সীমানা পার করতে sin2α ≥ 70 × 9.8/900 ≈ 0.762 → α ≥ 24.8° (এবং ≤ 65.2°)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 9, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বলকে 49 m উঁচু দালানের ছাদ থেকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বলকে 49 m উঁচু দালানের ছাদ থেকে 19.6 m/s বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মুক্তভাবে পড়ন্ত বস্তুর ত্বরণ কত?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$g = 9.8 m/s², নিচের দিকে।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ছাদ থেকে বলটি সর্বোচ্চ কত উপরে উঠবে?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$h = u²/2g = 19.6²/19.6 = 19.6 m।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ভূমিতে পৌঁছাতে মোট কত সময় লাগবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$−49 = 19.6t − 4.9t² → t² − 4t − 10 = 0 → t = 2 + √14 ≈ 5.74 s।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ভূমিতে আঘাতের মুহূর্তে বেগ নির্ণয় করো এবং দেখাও যে এটি বলটিকে সরাসরি নিচে 19.6 m/s বেগে ছুড়লে যা হতো তার সমান।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v² = u² + 2gh = 384.16 + 2 × 9.8 × 49 = 1344.56 → v ≈ 36.67 m/s। নিচে ছুড়লেও v² = u² + 2gh একই — কারণ উপরে উঠে ফেরার সময় একই বিন্দুতে বেগ 19.6 m/s নিচের দিকে হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 9, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি নদীর প্রস্থ 400 m এবং স্রোতের বেগ 3 m/s। একজন সাঁতারু স্থির পানিতে 5 m/s বেগে সাঁতার কাটতে পারে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি নদীর প্রস্থ 400 m এবং স্রোতের বেগ 3 m/s। একজন সাঁতারু স্থির পানিতে 5 m/s বেগে সাঁতার কাটতে পারে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আপেক্ষিক বেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি বস্তুর সাপেক্ষে অপর বস্তুর বেগ: v_AB = v_A − v_B।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সাঁতারু স্রোতের লম্বভাবে সাঁতার কাটলে লব্ধি বেগ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$√(25 + 9) = √34 ≈ 5.83 m/s।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$এ ক্ষেত্রে নদী পার হতে কত সময় লাগবে এবং ভাটির দিকে কত দূরে পৌঁছাবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$t = 400/5 = 80 s; ভাটিতে সরণ = 3 × 80 = 240 m।$s$::text), null);
  tid := pg_temp.tid('hmath2', 9, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সাঁতারু সোজা বিপরীত পাড়ে পৌঁছাতে চাইলে কোন দিকে সাঁতার কাটবে এবং কত সময় লাগবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch9') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উজানের দিকে θ কোণে যাতে 5 sinθ = 3 → θ ≈ 36.9° (লম্বের সাথে)। কার্যকর বেগ 5 cosθ = 4 m/s; সময় = 400/4 = 100 s — দ্রুততম পারাপারের (80 s) চেয়ে বেশি।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.1.t001', pg_temp.tid('hmath2', 10, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.10.1.t001","topic":1,"level":1,"vars":{"z":{"set":[1]}},"contexts":[{"d":"2, 4, 6, 8, 10","m":"6","v":"8","s":"2\\sqrt{2}"},{"d":"1, 3, 5, 7, 9","m":"5","v":"8","s":"2\\sqrt{2}"},{"d":"3, 5, 7, 9, 11","m":"7","v":"8","s":"2\\sqrt{2}"},{"d":"2, 3, 5, 6, 9","m":"5","v":"6","s":"\\sqrt{6}"},{"d":"4, 6, 8, 10, 22","m":"10","v":"40","s":"2\\sqrt{10}"},{"d":"1, 2, 3, 4, 5","m":"3","v":"2","s":"\\sqrt{2}"}],"variants":[{"stems":["{d} উপাত্তগুলোর গাণিতিক গড় কত?"],"answer_text":"{m}","distractors":[{"text":"{v}","why":"এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।"},{"text":"${s}$","why":"এটা পরিমিত ব্যবধান।"},{"text":"{d}","why":"একটি মান লেখো।"}],"solution":["গড় = যোগফল/5।","= {m}।"]}],"concept":["ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3, 5, 7, 9, 11 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2\\sqrt{2}$"},{"key":"b","text":"7"},{"key":"c","text":"3, 5, 7, 9, 11"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$3, 5, 7, 9, 11 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় = যোগফল/5।
= 7।

অন্যগুলো কেন নয়:
- **ক:** এটা পরিমিত ব্যবধান।
- **গ:** একটি মান লেখো।
- **ঘ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{6}$"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"2, 3, 5, 6, 9"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গড় = যোগফল/5।
= 5।

অন্যগুলো কেন নয়:
- **ক:** এটা পরিমিত ব্যবধান।
- **খ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **ঘ:** একটি মান লেখো।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 2, 3, 4, 5 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"1, 2, 3, 4, 5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$1, 2, 3, 4, 5 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় = যোগফল/5।
= 3।

অন্যগুলো কেন নয়:
- **ক:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **খ:** এটা পরিমিত ব্যবধান।
- **গ:** একটি মান লেখো।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2, 3, 5, 6, 9"},{"key":"b","text":"6"},{"key":"c","text":"5"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গড় = যোগফল/5।
= 5।

অন্যগুলো কেন নয়:
- **ক:** একটি মান লেখো।
- **খ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **ঘ:** এটা পরিমিত ব্যবধান।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, 8, 10 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"$2\\sqrt{2}$"},{"key":"d","text":"2, 4, 6, 8, 10"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, 8, 10 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় = যোগফল/5।
= 6।

অন্যগুলো কেন নয়:
- **ক:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **গ:** এটা পরিমিত ব্যবধান।
- **ঘ:** একটি মান লেখো।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, 8, 10 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"2, 4, 6, 8, 10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, 8, 10 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় = যোগফল/5।
= 6।

অন্যগুলো কেন নয়:
- **খ:** এটা পরিমিত ব্যবধান।
- **গ:** একটি মান লেখো।
- **ঘ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 2, 3, 4, 5 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\sqrt{2}$"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"1, 2, 3, 4, 5"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$1, 2, 3, 4, 5 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় = যোগফল/5।
= 3।

অন্যগুলো কেন নয়:
- **ক:** এটা পরিমিত ব্যবধান।
- **গ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **ঘ:** একটি মান লেখো।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3, 5, 7, 9, 11 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"7"},{"key":"c","text":"3, 5, 7, 9, 11"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$3, 5, 7, 9, 11 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় = যোগফল/5।
= 7।

অন্যগুলো কেন নয়:
- **ক:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **গ:** একটি মান লেখো।
- **ঘ:** এটা পরিমিত ব্যবধান।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 3, 5, 7, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1, 3, 5, 7, 9"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$1, 3, 5, 7, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গড় = যোগফল/5।
= 5।

অন্যগুলো কেন নয়:
- **ক:** একটি মান লেখো।
- **খ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **ঘ:** এটা পরিমিত ব্যবধান।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"2, 3, 5, 6, 9"},{"key":"c","text":"6"},{"key":"d","text":"$\\sqrt{6}$"}]$j$::jsonb, 'engine:HM2.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 1) and not exists (select 1 from questions x where x.body = $j$2, 3, 5, 6, 9 উপাত্তগুলোর গাণিতিক গড় কত?$j$ and x.source_note = 'engine:HM2.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় = যোগফল/5।
= 5।

অন্যগুলো কেন নয়:
- **খ:** একটি মান লেখো।
- **গ:** এটা ভেদাঙ্ক; গড় = মোট/সংখ্যা।
- **ঘ:** এটা পরিমিত ব্যবধান।

> ভেদাঙ্ক = Σ(x − x̄)²/n; পরিমিত ব্যবধান = √ভেদাঙ্ক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.2.t001', pg_temp.tid('hmath2', 10, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.2.t001","topic":2,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"d":"2, 4, 6, 8, 10","m":"6","v":"8","s":"2\\sqrt{2}"},{"d":"1, 3, 5, 7, 9","m":"5","v":"8","s":"2\\sqrt{2}"},{"d":"2, 3, 5, 6, 9","m":"5","v":"6","s":"\\sqrt{6}"},{"d":"1, 2, 3, 4, 5","m":"3","v":"2","s":"\\sqrt{2}"},{"d":"5, 5, 5, 5, 5","m":"5","v":"0","s":"0"}],"variants":[{"stems":["{d} উপাত্তগুলোর ভেদাঙ্ক কত?"],"answer_text":"{v}","distractors":[{"text":"${s}$","why":"এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।"},{"text":"{m}","why":"এটা গড়।"},{"text":"10","why":"Σ(x − x̄)² কে n দিয়ে ভাগ করো।"}],"solution":["গড় {m}; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।","ভেদাঙ্ক = {v}।"]}],"concept":["সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$2\\sqrt{2}$"},{"key":"b","text":"8"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় 5; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **গ:** এটা গড়।
- **ঘ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"8"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$গড় 5; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা গড়।
- **খ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **ঘ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5, 5, 5, 5, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"5"},{"key":"c","text":"10"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$5, 5, 5, 5, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় 5; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **খ:** এটা গড়।
- **গ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় 6; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **খ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **গ:** এটা গড়।
- **ঘ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"8"},{"key":"c","text":"$2\\sqrt{2}$"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$1, 3, 5, 7, 9 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় 5; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা গড়।
- **গ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **ঘ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 2, 3, 4, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\sqrt{2}$"},{"key":"c","text":"10"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$1, 2, 3, 4, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় 3; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 2।

অন্যগুলো কেন নয়:
- **ক:** এটা গড়।
- **খ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **গ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"10"},{"key":"c","text":"6"},{"key":"d","text":"$2\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গড় 6; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **খ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।
- **গ:** এটা গড়।
- **ঘ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1, 2, 3, 4, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"2"},{"key":"c","text":"3"},{"key":"d","text":"$\\sqrt{2}$"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$1, 2, 3, 4, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$গড় 3; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 2।

অন্যগুলো কেন নয়:
- **ক:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।
- **গ:** এটা গড়।
- **ঘ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"$2\\sqrt{2}$"},{"key":"c","text":"10"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$2, 4, 6, 8, 10 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় 6; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 8।

অন্যগুলো কেন নয়:
- **ক:** এটা গড়।
- **খ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।
- **গ:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5, 5, 5, 5, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"5"},{"key":"c","text":"$0$"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM2.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 2) and not exists (select 1 from questions x where x.body = $j$5, 5, 5, 5, 5 উপাত্তগুলোর ভেদাঙ্ক কত?$j$ and x.source_note = 'engine:HM2.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গড় 5; Σ(x − x̄)² নির্ণয় করে 5 দিয়ে ভাগ।
ভেদাঙ্ক = 0।

অন্যগুলো কেন নয়:
- **ক:** Σ(x − x̄)² কে n দিয়ে ভাগ করো।
- **খ:** এটা গড়।
- **গ:** এটা পরিমিত ব্যবধান (ভেদাঙ্কের বর্গমূল)।

> সব মানের সাথে একটি ধ্রুবক যোগ করলে ভেদাঙ্ক বদলায় না; k দিয়ে গুণ করলে k² গুণ হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.3.t001', pg_temp.tid('hmath2', 10, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM2.10.3.t001","topic":3,"level":1,"vars":{"r":{"set":[3,4,5,6]},"b":{"set":[2,4,5,7]}},"variants":[{"stems":["একটি থলিতে {r}টি লাল ও {b}টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?"],"answer":"r/(r+b)","format":"exact","positive":true,"distractors":[{"expr":"b/(r+b)","why":"এটা কালো হওয়ার সম্ভাবনা।"},{"expr":"r/b","why":"মোট বল দিয়ে ভাগ।"},{"expr":"1/(r+b)","why":"অনুকূল ঘটনা {r}টি।"}],"solution":["P(লাল) = অনুকূল/মোট = {r}/{=r+b}।","= {=r/(r+b)|exact}।"]}],"concept":["P(A) + P(A′) = 1।"],"constraints":["r != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 5টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{7}{12}$"},{"key":"b","text":"$\\frac{5}{7}$"},{"key":"c","text":"$\\frac{5}{12}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 5টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 5/12।
= $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কালো হওয়ার সম্ভাবনা।
- **খ:** মোট বল দিয়ে ভাগ।
- **ঘ:** অনুকূল ঘটনা 5টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 4টি লাল ও 2টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$\\frac{1}{3}$"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 4টি লাল ও 2টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 4/6।
= $\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** অনুকূল ঘটনা 4টি।
- **খ:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** মোট বল দিয়ে ভাগ।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 5টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{7}{12}$"},{"key":"c","text":"$\\frac{1}{12}$"},{"key":"d","text":"$\\frac{5}{7}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 5টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 5/12।
= $\frac{5}{12}$।

অন্যগুলো কেন নয়:
- **খ:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** অনুকূল ঘটনা 5টি।
- **ঘ:** মোট বল দিয়ে ভাগ।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 5টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{4}$"},{"key":"b","text":"$\\frac{4}{9}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{5}{9}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 5টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 5/9।
= $\frac{5}{9}$।

অন্যগুলো কেন নয়:
- **ক:** মোট বল দিয়ে ভাগ।
- **খ:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** অনুকূল ঘটনা 5টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 6টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{6}{13}$"},{"key":"b","text":"$\\frac{7}{13}$"},{"key":"c","text":"$\\frac{6}{7}$"},{"key":"d","text":"$\\frac{1}{13}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 6টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 6/13।
= $\frac{6}{13}$।

অন্যগুলো কেন নয়:
- **খ:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** মোট বল দিয়ে ভাগ।
- **ঘ:** অনুকূল ঘটনা 6টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 6টি লাল ও 5টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{11}$"},{"key":"b","text":"$\\frac{6}{11}$"},{"key":"c","text":"$\\frac{1}{11}$"},{"key":"d","text":"$\\frac{6}{5}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 6টি লাল ও 5টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 6/11।
= $\frac{6}{11}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** অনুকূল ঘটনা 6টি।
- **ঘ:** মোট বল দিয়ে ভাগ।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 6টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{3}{5}$"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{1}{10}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 6টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 6/10।
= $\frac{3}{5}$।

অন্যগুলো কেন নয়:
- **খ:** মোট বল দিয়ে ভাগ।
- **গ:** এটা কালো হওয়ার সম্ভাবনা।
- **ঘ:** অনুকূল ঘটনা 6টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 5টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{4}{9}$"},{"key":"b","text":"$\\frac{5}{9}$"},{"key":"c","text":"$\\frac{5}{4}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 5টি লাল ও 4টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 5/9।
= $\frac{5}{9}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** মোট বল দিয়ে ভাগ।
- **ঘ:** অনুকূল ঘটনা 5টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 4টি লাল ও 5টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{5}{9}$"},{"key":"b","text":"$\\frac{4}{5}$"},{"key":"c","text":"$\\frac{4}{9}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 4টি লাল ও 5টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 4/9।
= $\frac{4}{9}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কালো হওয়ার সম্ভাবনা।
- **খ:** মোট বল দিয়ে ভাগ।
- **ঘ:** অনুকূল ঘটনা 4টি।

> P(A) + P(A′) = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি থলিতে 3টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{7}{10}$"},{"key":"b","text":"$\\frac{3}{10}$"},{"key":"c","text":"$\\frac{3}{7}$"},{"key":"d","text":"$\\frac{1}{10}$"}]$j$::jsonb, 'engine:HM2.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$একটি থলিতে 3টি লাল ও 7টি কালো বল আছে। দৈবভাবে একটি বল তুললে তা লাল হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(লাল) = অনুকূল/মোট = 3/10।
= $\frac{3}{10}$।

অন্যগুলো কেন নয়:
- **ক:** এটা কালো হওয়ার সম্ভাবনা।
- **গ:** মোট বল দিয়ে ভাগ।
- **ঘ:** অনুকূল ঘটনা 3টি।

> P(A) + P(A′) = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.3.t002', pg_temp.tid('hmath2', 10, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.3.t002","topic":3,"level":2,"vars":{"s":{"set":[5,6,7,8,9,10]}},"variants":[{"stems":["দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল {s} হওয়ার সম্ভাবনা কত?"],"answer":"(6 - abs(s-7))/36","format":"exact","positive":true,"distractors":[{"expr":"(6 - abs(s-7))/12","why":"মোট নমুনা বিন্দু 36।"},{"expr":"1/36","why":"অনুকূল বিন্দু একাধিক।"},{"expr":"(7 - abs(s-7))/36","why":"অনুকূল বিন্দু গুনো।"}],"solution":["অনুকূল বিন্দু = {=6-abs(s-7)}টি, মোট 36।","P = {=(6-abs(s-7))/36|exact}।"]}],"concept":["যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{5}{36}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{36}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল বিন্দু = 4টি, মোট 36।
P = $\frac{1}{9}$।

অন্যগুলো কেন নয়:
- **ক:** মোট নমুনা বিন্দু 36।
- **খ:** অনুকূল বিন্দু গুনো।
- **ঘ:** অনুকূল বিন্দু একাধিক।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{36}$"},{"key":"b","text":"$\\frac{5}{36}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল বিন্দু = 4টি, মোট 36।
P = $\frac{1}{9}$।

অন্যগুলো কেন নয়:
- **ক:** অনুকূল বিন্দু একাধিক।
- **খ:** অনুকূল বিন্দু গুনো।
- **ঘ:** মোট নমুনা বিন্দু 36।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 8 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{36}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{1}{36}$"},{"key":"d","text":"$\\frac{5}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 8 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল বিন্দু = 5টি, মোট 36।
P = $\frac{5}{36}$।

অন্যগুলো কেন নয়:
- **খ:** অনুকূল বিন্দু গুনো।
- **গ:** অনুকূল বিন্দু একাধিক।
- **ঘ:** মোট নমুনা বিন্দু 36।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 6 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{36}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{6}$"},{"key":"d","text":"$\\frac{5}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 6 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল বিন্দু = 5টি, মোট 36।
P = $\frac{5}{36}$।

অন্যগুলো কেন নয়:
- **খ:** অনুকূল বিন্দু একাধিক।
- **গ:** অনুকূল বিন্দু গুনো।
- **ঘ:** মোট নমুনা বিন্দু 36।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$\\frac{1}{9}$"},{"key":"c","text":"$\\frac{1}{36}$"},{"key":"d","text":"$\\frac{5}{36}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 9 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুকূল বিন্দু = 4টি, মোট 36।
P = $\frac{1}{9}$।

অন্যগুলো কেন নয়:
- **ক:** মোট নমুনা বিন্দু 36।
- **গ:** অনুকূল বিন্দু একাধিক।
- **ঘ:** অনুকূল বিন্দু গুনো।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল বিন্দু = 3টি, মোট 36।
P = $\frac{1}{12}$।

অন্যগুলো কেন নয়:
- **ক:** অনুকূল বিন্দু গুনো।
- **খ:** অনুকূল বিন্দু একাধিক।
- **গ:** মোট নমুনা বিন্দু 36।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 5 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{9}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{5}{36}$"},{"key":"d","text":"$\\frac{1}{3}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 5 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল বিন্দু = 4টি, মোট 36।
P = $\frac{1}{9}$।

অন্যগুলো কেন নয়:
- **খ:** অনুকূল বিন্দু একাধিক।
- **গ:** অনুকূল বিন্দু গুনো।
- **ঘ:** মোট নমুনা বিন্দু 36।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{9}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুকূল বিন্দু = 3টি, মোট 36।
P = $\frac{1}{12}$।

অন্যগুলো কেন নয়:
- **খ:** অনুকূল বিন্দু একাধিক।
- **গ:** মোট নমুনা বিন্দু 36।
- **ঘ:** অনুকূল বিন্দু গুনো।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 6 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{1}{6}$"},{"key":"c","text":"$\\frac{5}{36}$"},{"key":"d","text":"$\\frac{1}{36}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 6 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুকূল বিন্দু = 5টি, মোট 36।
P = $\frac{5}{36}$।

অন্যগুলো কেন নয়:
- **ক:** মোট নমুনা বিন্দু 36।
- **খ:** অনুকূল বিন্দু গুনো।
- **ঘ:** অনুকূল বিন্দু একাধিক।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{36}$"},{"key":"c","text":"$\\frac{1}{9}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করলে উঠা সংখ্যা দুটির যোগফল 10 হওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুকূল বিন্দু = 3টি, মোট 36।
P = $\frac{1}{12}$।

অন্যগুলো কেন নয়:
- **ক:** মোট নমুনা বিন্দু 36।
- **খ:** অনুকূল বিন্দু একাধিক।
- **গ:** অনুকূল বিন্দু গুনো।

> যোগফল 7 এর সম্ভাবনা সর্বোচ্চ (1/6)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.4.t001', pg_temp.tid('hmath2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.4.t001","topic":4,"level":2,"vars":{"a":{"set":[2,3,4]},"b":{"set":[3,5,6]},"c":{"set":[4,5]}},"variants":[{"stems":["দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/{a} ও P(B) = 1/{b}। P(A ∪ B) কত?"],"answer":"1/a + 1/b - 1/(a*b)","format":"exact","positive":true,"distractors":[{"expr":"1/a + 1/b","why":"P(A ∩ B) বিয়োগ করো।"},{"expr":"1/(a*b)","why":"এটা P(A ∩ B)।"},{"expr":"1 - 1/(a*b)","why":"সূত্র P(A) + P(B) − P(A)P(B)।"}],"solution":["স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/{=a*b}।","P(A ∪ B) = 1/{a} + 1/{b} − 1/{=a*b} = {=1/a + 1/b - 1/(a*b)|exact}।"]}],"concept":["পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।"],"constraints":["a != b"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{5}{12}$"},{"key":"b","text":"$\\frac{23}{24}$"},{"key":"c","text":"$\\frac{1}{24}$"},{"key":"d","text":"$\\frac{3}{8}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/24।
P(A ∪ B) = 1/4 + 1/6 − 1/24 = $\frac{3}{8}$।

অন্যগুলো কেন নয়:
- **ক:** P(A ∩ B) বিয়োগ করো।
- **খ:** সূত্র P(A) + P(B) − P(A)P(B)।
- **গ:** এটা P(A ∩ B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{7}{12}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{11}{12}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/12।
P(A ∪ B) = 1/2 + 1/6 − 1/12 = $\frac{7}{12}$।

অন্যগুলো কেন নয়:
- **ক:** এটা P(A ∩ B)।
- **গ:** P(A ∩ B) বিয়োগ করো।
- **ঘ:** সূত্র P(A) + P(B) − P(A)P(B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{12}$"},{"key":"b","text":"$\\frac{7}{12}$"},{"key":"c","text":"$\\frac{11}{12}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/12।
P(A ∪ B) = 1/2 + 1/6 − 1/12 = $\frac{7}{12}$।

অন্যগুলো কেন নয়:
- **ক:** এটা P(A ∩ B)।
- **গ:** সূত্র P(A) + P(B) − P(A)P(B)।
- **ঘ:** P(A ∩ B) বিয়োগ করো।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{17}{18}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{4}{9}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/18।
P(A ∪ B) = 1/3 + 1/6 − 1/18 = $\frac{4}{9}$।

অন্যগুলো কেন নয়:
- **ক:** P(A ∩ B) বিয়োগ করো।
- **খ:** সূত্র P(A) + P(B) − P(A)P(B)।
- **গ:** এটা P(A ∩ B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{19}{20}$"},{"key":"b","text":"$\\frac{1}{20}$"},{"key":"c","text":"$\\frac{2}{5}$"},{"key":"d","text":"$\\frac{9}{20}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/4 ও P(B) = 1/5। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/20।
P(A ∪ B) = 1/4 + 1/5 − 1/20 = $\frac{2}{5}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র P(A) + P(B) − P(A)P(B)।
- **খ:** এটা P(A ∩ B)।
- **ঘ:** P(A ∩ B) বিয়োগ করো।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{18}$"},{"key":"b","text":"$\\frac{4}{9}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{17}{18}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/18।
P(A ∪ B) = 1/3 + 1/6 − 1/18 = $\frac{4}{9}$।

অন্যগুলো কেন নয়:
- **ক:** এটা P(A ∩ B)।
- **গ:** P(A ∩ B) বিয়োগ করো।
- **ঘ:** সূত্র P(A) + P(B) − P(A)P(B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{17}{18}$"},{"key":"b","text":"$\\frac{1}{18}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{4}{9}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/18।
P(A ∪ B) = 1/3 + 1/6 − 1/18 = $\frac{4}{9}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র P(A) + P(B) − P(A)P(B)।
- **খ:** এটা P(A ∩ B)।
- **গ:** P(A ∩ B) বিয়োগ করো।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{17}{18}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{1}{18}$"},{"key":"d","text":"$\\frac{4}{9}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/18।
P(A ∪ B) = 1/3 + 1/6 − 1/18 = $\frac{4}{9}$।

অন্যগুলো কেন নয়:
- **ক:** সূত্র P(A) + P(B) − P(A)P(B)।
- **খ:** P(A ∩ B) বিয়োগ করো।
- **গ:** এটা P(A ∩ B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{7}{12}$"},{"key":"b","text":"$\\frac{11}{12}$"},{"key":"c","text":"$\\frac{2}{3}$"},{"key":"d","text":"$\\frac{1}{12}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/2 ও P(B) = 1/6। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/12।
P(A ∪ B) = 1/2 + 1/6 − 1/12 = $\frac{7}{12}$।

অন্যগুলো কেন নয়:
- **খ:** সূত্র P(A) + P(B) − P(A)P(B)।
- **গ:** P(A ∩ B) বিয়োগ করো।
- **ঘ:** এটা P(A ∩ B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/5। P(A ∪ B) কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{8}{15}$"},{"key":"b","text":"$\\frac{1}{15}$"},{"key":"c","text":"$\\frac{14}{15}$"},{"key":"d","text":"$\\frac{7}{15}$"}]$j$::jsonb, 'engine:HM2.10.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$দুটি স্বাধীন ঘটনা A ও B এর জন্য P(A) = 1/3 ও P(B) = 1/5। P(A ∪ B) কত?$j$ and x.source_note = 'engine:HM2.10.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$স্বাধীন হলে P(A ∩ B) = P(A)P(B) = 1/15।
P(A ∪ B) = 1/3 + 1/5 − 1/15 = $\frac{7}{15}$।

অন্যগুলো কেন নয়:
- **ক:** P(A ∩ B) বিয়োগ করো।
- **খ:** এটা P(A ∩ B)।
- **গ:** সূত্র P(A) + P(B) − P(A)P(B)।

> পরস্পর বর্জনশীল হলে P(A ∩ B) = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.4.t002', pg_temp.tid('hmath2', 10, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM2.10.4.t002","topic":4,"level":2,"vars":{"n":{"set":[2,3,4]}},"variants":[{"stems":["একটি মুদ্রা {n} বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?"],"answer":"1 - 1/2^n","format":"exact","positive":true,"distractors":[{"expr":"1/2^n","why":"এটা একবারও হেড না পাওয়ার সম্ভাবনা।"},{"expr":"n/2^n","why":"পরিপূরক ঘটনা ব্যবহার করো।"},{"expr":"1/2","why":"প্রতিবারের সম্ভাবনা।"}],"solution":["P(একবারও হেড নয়) = (½) এর ঘাত {n} = 1/{=2^n}।","P(অন্তত একবার) = 1 − 1/{=2^n} = {=1-1/2^n|exact}।"]}],"concept":["'অন্তত একবার' = 1 − 'একবারও না'।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{2}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 2 = 1/4।
P(অন্তত একবার) = 1 − 1/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** পরিপূরক ঘটনা ব্যবহার করো।
- **ঘ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{16}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{15}{16}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 4 = 1/16।
P(অন্তত একবার) = 1 − 1/16 = $\frac{15}{16}$।

অন্যগুলো কেন নয়:
- **ক:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **খ:** পরিপূরক ঘটনা ব্যবহার করো।
- **ঘ:** প্রতিবারের সম্ভাবনা।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{3}{4}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 2 = 1/4।
P(অন্তত একবার) = 1 − 1/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **খ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **গ:** পরিপূরক ঘটনা ব্যবহার করো।
- **ঘ:** A common slip value — recheck each step.

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{3}{4}$"},{"key":"c","text":"$\\frac{3}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 2 = 1/4।
P(অন্তত একবার) = 1 − 1/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **গ:** A common slip value — recheck each step.
- **ঘ:** পরিপূরক ঘটনা ব্যবহার করো।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{16}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{15}{16}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 4 = 1/16।
P(অন্তত একবার) = 1 − 1/16 = $\frac{15}{16}$।

অন্যগুলো কেন নয়:
- **ক:** প্রতিবারের সম্ভাবনা।
- **খ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **গ:** পরিপূরক ঘটনা ব্যবহার করো।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"$\\frac{1}{16}$"},{"key":"d","text":"$\\frac{15}{16}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 4 = 1/16।
P(অন্তত একবার) = 1 − 1/16 = $\frac{15}{16}$।

অন্যগুলো কেন নয়:
- **ক:** প্রতিবারের সম্ভাবনা।
- **খ:** পরিপূরক ঘটনা ব্যবহার করো।
- **গ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 3 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{8}$"},{"key":"b","text":"$\\frac{7}{8}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{3}{8}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 3 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 3 = 1/8।
P(অন্তত একবার) = 1 − 1/8 = $\frac{7}{8}$।

অন্যগুলো কেন নয়:
- **ক:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **গ:** প্রতিবারের সম্ভাবনা।
- **ঘ:** পরিপূরক ঘটনা ব্যবহার করো।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}$"},{"key":"b","text":"$\\frac{15}{16}$"},{"key":"c","text":"$\\frac{1}{4}$"},{"key":"d","text":"$\\frac{1}{16}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 4 = 1/16।
P(অন্তত একবার) = 1 − 1/16 = $\frac{15}{16}$।

অন্যগুলো কেন নয়:
- **ক:** প্রতিবারের সম্ভাবনা।
- **গ:** পরিপূরক ঘটনা ব্যবহার করো।
- **ঘ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{16}$"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"$\\frac{15}{16}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 4 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 4 = 1/16।
P(অন্তত একবার) = 1 − 1/16 = $\frac{15}{16}$।

অন্যগুলো কেন নয়:
- **ক:** পরিপূরক ঘটনা ব্যবহার করো।
- **খ:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **গ:** প্রতিবারের সম্ভাবনা।

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{4}$"},{"key":"b","text":"$\\frac{1}{2}$"},{"key":"c","text":"$\\frac{3}{4}$"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HM2.10.4.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 4) and not exists (select 1 from questions x where x.body = $j$একটি মুদ্রা 2 বার নিক্ষেপ করলে অন্তত একবার হেড পাওয়ার সম্ভাবনা কত?$j$ and x.source_note = 'engine:HM2.10.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P(একবারও হেড নয়) = (½) এর ঘাত 2 = 1/4।
P(অন্তত একবার) = 1 − 1/4 = $\frac{3}{4}$।

অন্যগুলো কেন নয়:
- **ক:** এটা একবারও হেড না পাওয়ার সম্ভাবনা।
- **খ:** পরিপূরক ঘটনা ব্যবহার করো।
- **ঘ:** A common slip value — recheck each step.

> 'অন্তত একবার' = 1 − 'একবারও না'।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM2.10.3.p001', pg_temp.tid('hmath2', 10, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HM2.10.3.p001","topic":3,"level":2,"stems":{"pick_true":["সম্ভাবনা সম্পর্কে কোনটি সঠিক?"],"pick_false":["সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।","why":"0 ≤ P ≤ 1।"},{"text":"নিশ্চিত ঘটনার সম্ভাবনা 1।","why":"সংজ্ঞা।"},{"text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।","why":"A ∩ B = ∅।"},{"text":"P(A′) = 1 − P(A)।","why":"পরিপূরক।"}],"false":[{"text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।","why":"≤ 1।"},{"text":"অসম্ভব ঘটনার সম্ভাবনা 1।","why":"0।"},{"text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।","why":"স্বাধীন ≠ বর্জনশীল।"},{"text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।","why":"শুধু বর্জনশীল হলে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"b","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"d","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু বর্জনশীল হলে।
- **গ:** False: ≤ 1।
- **ঘ:** False: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"c","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"d","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 0 ≤ P ≤ 1।

অন্যগুলো কেন নয়:
- **ক:** False: স্বাধীন ≠ বর্জনশীল।
- **খ:** False: ≤ 1।
- **ঘ:** False: শুধু বর্জনশীল হলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"b","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"c","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"d","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: ≤ 1।
- **খ:** False: স্বাধীন ≠ বর্জনশীল।
- **গ:** False: শুধু বর্জনশীল হলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"c","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"d","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 0 ≤ P ≤ 1।

অন্যগুলো কেন নয়:
- **খ:** False: ≤ 1।
- **গ:** False: 0।
- **ঘ:** False: শুধু বর্জনশীল হলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"b","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"P(A′) = 1 − P(A)।"},{"key":"d","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ≤ 1।

অন্যগুলো কেন নয়:
- **ক:** True: 0 ≤ P ≤ 1।
- **খ:** True: সংজ্ঞা।
- **গ:** True: পরিপূরক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"b","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"},{"key":"c","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"d","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: A ∩ B = ∅।

অন্যগুলো কেন নয়:
- **ক:** False: স্বাধীন ≠ বর্জনশীল।
- **গ:** False: শুধু বর্জনশীল হলে।
- **ঘ:** False: ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"},{"key":"b","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"P(A′) = 1 − P(A)।"},{"key":"d","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 0।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: পরিপূরক।
- **ঘ:** True: 0 ≤ P ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"b","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"d","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: স্বাধীন ≠ বর্জনশীল।

অন্যগুলো কেন নয়:
- **ক:** True: 0 ≤ P ≤ 1।
- **খ:** True: সংজ্ঞা।
- **ঘ:** True: A ∩ B = ∅।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"b","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"d","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: 0।
- **গ:** False: শুধু বর্জনশীল হলে।
- **ঘ:** False: ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"b","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"c","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"d","text":"P(A′) = 1 − P(A)।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পরিপূরক।

অন্যগুলো কেন নয়:
- **ক:** False: 0।
- **খ:** False: শুধু বর্জনশীল হলে।
- **গ:** False: ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"P(A′) = 1 − P(A)।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"c","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"d","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পরিপূরক।

অন্যগুলো কেন নয়:
- **খ:** False: ≤ 1।
- **গ:** False: 0।
- **ঘ:** False: স্বাধীন ≠ বর্জনশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"b","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"d","text":"P(A′) = 1 − P(A)।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: পরিপূরক।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু বর্জনশীল হলে।
- **খ:** False: 0।
- **গ:** False: ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"c","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"},{"key":"d","text":"P(A′) = 1 − P(A)।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: স্বাধীন ≠ বর্জনশীল।

অন্যগুলো কেন নয়:
- **খ:** True: 0 ≤ P ≤ 1।
- **গ:** True: A ∩ B = ∅।
- **ঘ:** True: পরিপূরক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"P(A′) = 1 − P(A)।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"c","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"d","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ≤ 1।

অন্যগুলো কেন নয়:
- **ক:** True: পরিপূরক।
- **গ:** True: 0 ≤ P ≤ 1।
- **ঘ:** True: A ∩ B = ∅।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"b","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"c","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"},{"key":"d","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: A ∩ B = ∅।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু বর্জনশীল হলে।
- **খ:** False: স্বাধীন ≠ বর্জনশীল।
- **ঘ:** False: 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 0 থেকে 1 এর মধ্যে।"},{"key":"b","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"d","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 0 ≤ P ≤ 1।

অন্যগুলো কেন নয়:
- **খ:** False: 0।
- **গ:** False: স্বাধীন ≠ বর্জনশীল।
- **ঘ:** False: ≤ 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"b","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"c","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"d","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: A ∩ B = ∅।

অন্যগুলো কেন নয়:
- **ক:** False: ≤ 1।
- **খ:** False: 0।
- **গ:** False: স্বাধীন ≠ বর্জনশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"b","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"c","text":"P(A′) = 1 − P(A)।"},{"key":"d","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: পরিপূরক।

অন্যগুলো কেন নয়:
- **ক:** False: ≤ 1।
- **খ:** False: স্বাধীন ≠ বর্জনশীল।
- **ঘ:** False: শুধু বর্জনশীল হলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পরস্পর বর্জনশীল ঘটনা একসাথে ঘটতে পারে না।"},{"key":"b","text":"কোনো ঘটনার সম্ভাবনা 1.2 হতে পারে।"},{"key":"c","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"d","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: A ∩ B = ∅।

অন্যগুলো কেন নয়:
- **খ:** False: ≤ 1।
- **গ:** False: শুধু বর্জনশীল হলে।
- **ঘ:** False: স্বাধীন ≠ বর্জনশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্বাধীন ঘটনা সর্বদা পরস্পর বর্জনশীল।"},{"key":"b","text":"P(A ∪ B) = P(A) + P(B) সব ক্ষেত্রে।"},{"key":"c","text":"অসম্ভব ঘটনার সম্ভাবনা 1।"},{"key":"d","text":"নিশ্চিত ঘটনার সম্ভাবনা 1।"}]$j$::jsonb, 'engine:HM2.10.3.p001', 'approved' from topics t where t.id = pg_temp.tid('hmath2', 10, 3) and not exists (select 1 from questions x where x.body = $j$সম্ভাবনা সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HM2.10.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: স্বাধীন ≠ বর্জনশীল।
- **খ:** False: শুধু বর্জনশীল হলে।
- **গ:** False: 0।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 10, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি শ্রেণির 10 জন শিক্ষার্থীর গণিতে প্রাপ্ত নম্বর: 45, 50, 55, 60, 65, 70, 75, 80, 85, 90।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি শ্রেণির 10 জন শিক্ষার্থীর গণিতে প্রাপ্ত নম্বর: 45, 50, 55, 60, 65, 70, 75, 80, 85, 90।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরিমিত ব্যবধান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উপাত্তের মানগুলোর গড় থেকে বিচ্যুতির বর্গের গড়ের ধনাত্মক বর্গমূল।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$নম্বরগুলোর গড় নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যোগফল 675 → গড় 67.5।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$উপাত্তের ভেদাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বিচ্যুতি ±22.5, ±17.5, ±12.5, ±7.5, ±2.5; বর্গের যোগফল = 2(506.25 + 306.25 + 156.25 + 56.25 + 6.25) = 2062.5; ভেদাঙ্ক = 206.25।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পরিমিত ব্যবধান নির্ণয় করো এবং সবাইকে 5 নম্বর গ্রেস দিলে গড় ও পরিমিত ব্যবধানে কী পরিবর্তন হবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$σ = √206.25 ≈ 14.36। গ্রেস দিলে গড় 72.5 হবে কিন্তু σ একই থাকবে — বিস্তার মূলবিন্দুর উপর নির্ভর করে না।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 10, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি থলিতে 5টি লাল, 4টি সাদা ও 3টি নীল বল আছে। দৈবভাবে একটির পর একটি (প্রতিস্থাপন ছাড়া) দুটি বল তোলা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি থলিতে 5টি লাল, 4টি সাদা ও 3টি নীল বল আছে। দৈবভাবে একটির পর একটি (প্রতিস্থাপন ছাড়া) দুটি বল তোলা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শর্তাধীন সম্ভাবনা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$B ঘটেছে জানা থাকলে A ঘটার সম্ভাবনা: P(A|B) = P(A ∩ B)/P(B)।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রথম বলটি লাল হওয়ার সম্ভাবনা নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$5/12।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দুটি বলই লাল হওয়ার সম্ভাবনা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(5/12) × (4/11) = 20/132 = 5/33।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দুটি বল ভিন্ন রঙের হওয়ার সম্ভাবনা নির্ণয় করো এবং প্রতিস্থাপনসহ তুললে কী পরিবর্তন হতো বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একই রঙ: (5·4 + 4·3 + 3·2)/(12·11) = 38/132 = 19/66 → ভিন্ন রঙ = 47/66। প্রতিস্থাপনসহ একই রঙ = (25 + 16 + 9)/144 = 50/144 = 25/72 → ভিন্ন = 47/72।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath2', 10, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি নিরপেক্ষ ছক্কা একসাথে নিক্ষেপ করা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('hmath2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$নমুনাক্ষেত্র কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি দৈব পরীক্ষার সম্ভাব্য সব ফলাফলের সেট।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$নমুনাক্ষেত্রে মোট কতটি নমুনা বিন্দু আছে?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$6 × 6 = 36।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$উঠা সংখ্যা দুটির যোগফল 8 হওয়ার সম্ভাবনা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$(2,6), (3,5), (4,4), (5,3), (6,2) → 5/36।$s$::text), null);
  tid := pg_temp.tid('hmath2', 10, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$যোগফল 8 অথবা সংখ্যা দুটি সমান হওয়ার সম্ভাবনা নির্ণয় করো এবং ঘটনাদ্বয় পরস্পর বর্জনশীল কি না বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm2-ch10') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P(সমান) = 6/36, উভয় ঘটে (4,4) → 1/36। P = 5/36 + 6/36 − 1/36 = 10/36 = 5/18। (4,4) সাধারণ বলে ঘটনাদ্বয় বর্জনশীল নয়।$s$::text), null);
end $do$;
