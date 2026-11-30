-- HSC Physics 1st paper ch.3 Kinematics: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.1.t001', pg_temp.tid('phy1', 3, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.3.1.t001","topic":1,"level":1,"vars":{"a":{"set":[3,6,9,12]},"b":{"set":[4,8,12,16]}},"derived":{"d":"sqrt(a*a+b*b)"},"constraints":["isInt(d)","a*4 == b*3"],"variants":[{"stems":["একজন লোক {a} m পূর্বে, তারপর {b} m উত্তরে হাঁটল। তার সরণের মান কত?"],"answer":"d","unit":"m","format":"int","distractors":[{"expr":"a+b","why":"এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।"},{"expr":"b-a","why":"দিক দুটো লম্ব — পিথাগোরাস লাগবে।"},{"expr":"a*b","why":"√(a² + b²)।"}],"solution":["সরণ = √({a}² + {b}²)।","= {d} m।"]}],"concept":["দূরত্ব স্কেলার, সরণ ভেক্টর।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"192 m"},{"key":"c","text":"4 m"},{"key":"d","text":"28 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সরণ = √(12² + 16²)।
= 20 m।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²)।
- **গ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"192 m"},{"key":"b","text":"4 m"},{"key":"c","text":"20 m"},{"key":"d","text":"28 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সরণ = √(12² + 16²)।
= 20 m।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **খ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"48 m"},{"key":"b","text":"10 m"},{"key":"c","text":"2 m"},{"key":"d","text":"14 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সরণ = √(6² + 8²)।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** √(a² + b²)।
- **গ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 9 m পূর্বে, তারপর 12 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"21 m"},{"key":"c","text":"108 m"},{"key":"d","text":"15 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 9 m পূর্বে, তারপর 12 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সরণ = √(9² + 12²)।
= 15 m।

অন্যগুলো কেন নয়:
- **ক:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **খ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।
- **গ:** √(a² + b²)।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"14 m"},{"key":"c","text":"48 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সরণ = √(6² + 8²)।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **খ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।
- **গ:** √(a² + b²)।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"14 m"},{"key":"b","text":"48 m"},{"key":"c","text":"10 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সরণ = √(6² + 8²)।
= 10 m।

অন্যগুলো কেন নয়:
- **ক:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।
- **খ:** √(a² + b²)।
- **ঘ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 3 m পূর্বে, তারপর 4 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"5 m"},{"key":"c","text":"12 m"},{"key":"d","text":"7 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 3 m পূর্বে, তারপর 4 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সরণ = √(3² + 4²)।
= 5 m।

অন্যগুলো কেন নয়:
- **ক:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **গ:** √(a² + b²)।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"2 m"},{"key":"c","text":"14 m"},{"key":"d","text":"48 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 6 m পূর্বে, তারপর 8 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সরণ = √(6² + 8²)।
= 10 m।

অন্যগুলো কেন নয়:
- **খ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **গ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।
- **ঘ:** √(a² + b²)।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 m"},{"key":"b","text":"192 m"},{"key":"c","text":"20 m"},{"key":"d","text":"28 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সরণ = √(12² + 16²)।
= 20 m।

অন্যগুলো কেন নয়:
- **ক:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।
- **খ:** √(a² + b²)।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"192 m"},{"key":"c","text":"28 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:HP1.3.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একজন লোক 12 m পূর্বে, তারপর 16 m উত্তরে হাঁটল। তার সরণের মান কত?$j$ and x.source_note = 'engine:HP1.3.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সরণ = √(12² + 16²)।
= 20 m।

অন্যগুলো কেন নয়:
- **খ:** √(a² + b²)।
- **গ:** এটা অতিক্রান্ত দূরত্ব; সরণ = সোজা দূরত্ব।
- **ঘ:** দিক দুটো লম্ব — পিথাগোরাস লাগবে।

> দূরত্ব স্কেলার, সরণ ভেক্টর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.1.t002', pg_temp.tid('phy1', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.1.t002","topic":1,"level":2,"vars":{"v1":{"set":[20,30,40,60]},"v2":{"set":[30,40,60,80]}},"derived":{"va":"2*v1*v2/(v1+v2)"},"constraints":["v1 < v2","nice(va, 'dec1')"],"variants":[{"stems":["একটি গাড়ি A থেকে B তে {v1} km/h এবং ফেরার পথে {v2} km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?"],"answer":"va","unit":"km/h","format":"auto","distractors":[{"expr":"(v1+v2)/2","why":"সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।"},{"expr":"0","why":"গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।"},{"expr":"v2-v1","why":"মোট দূরত্ব ÷ মোট সময়।"}],"solution":["সমান দূরত্ব d: মোট সময় = d/{v1} + d/{v2}।","গড় দ্রুতি = 2d ÷ মোট সময় = 2×{v1}×{v2}/({v1}+{v2}) = {va} km/h।"]},{"stems":["একটি গাড়ি A থেকে B তে {v1} km/h এবং ফেরার পথে {v2} km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?"],"answer":"0","unit":"km/h","format":"int","distractors":[{"expr":"va","why":"এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।"},{"expr":"(v1+v2)/2","why":"গড় বেগ = মোট সরণ ÷ সময় = 0।"},{"expr":"v2-v1","why":"সরণ শূন্য।"}],"solution":["শুরু আর শেষ একই বিন্দু → সরণ শূন্য।","গড় বেগ = 0।"]}],"concept":["সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 30 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 km/h"},{"key":"b","text":"0 km/h"},{"key":"c","text":"30 km/h"},{"key":"d","text":"40 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 30 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/30 + d/60।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×30×60/(30+60) = 40 km/h।

অন্যগুলো কেন নয়:
- **ক:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **খ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।
- **গ:** মোট দূরত্ব ÷ মোট সময়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 km/h"},{"key":"b","text":"0 km/h"},{"key":"c","text":"32 km/h"},{"key":"d","text":"60 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **গ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **ঘ:** সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 km/h"},{"key":"b","text":"0 km/h"},{"key":"c","text":"50 km/h"},{"key":"d","text":"32 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** সরণ শূন্য।
- **গ:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **ঘ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 km/h"},{"key":"b","text":"40 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"60 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/60।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×60/(20+60) = 30 km/h।

অন্যগুলো কেন নয়:
- **খ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।
- **ঘ:** A common slip value — recheck each step.

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 km/h"},{"key":"b","text":"60 km/h"},{"key":"c","text":"32 km/h"},{"key":"d","text":"50 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **খ:** সরণ শূন্য।
- **গ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **ঘ:** গড় বেগ = মোট সরণ ÷ সময় = 0।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 km/h"},{"key":"b","text":"20 km/h"},{"key":"c","text":"48 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/40 + d/60।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×40×60/(40+60) = 48 km/h।

অন্যগুলো কেন নয়:
- **ক:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **খ:** মোট দূরত্ব ÷ মোট সময়।
- **ঘ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 km/h"},{"key":"b","text":"50 km/h"},{"key":"c","text":"20 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **খ:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **গ:** সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 km/h"},{"key":"b","text":"32 km/h"},{"key":"c","text":"60 km/h"},{"key":"d","text":"50 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/80।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×80/(20+80) = 32 km/h।

অন্যগুলো কেন নয়:
- **ক:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।
- **গ:** মোট দূরত্ব ÷ মোট সময়।
- **ঘ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 km/h"},{"key":"b","text":"24 km/h"},{"key":"c","text":"25 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/30।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×30/(20+30) = 24 km/h।

অন্যগুলো কেন নয়:
- **ক:** মোট দূরত্ব ÷ মোট সময়।
- **গ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **ঘ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32 km/h"},{"key":"b","text":"60 km/h"},{"key":"c","text":"50 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **খ:** সরণ শূন্য।
- **গ:** গড় বেগ = মোট সরণ ÷ সময় = 0।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 km/h"},{"key":"b","text":"50 km/h"},{"key":"c","text":"60 km/h"},{"key":"d","text":"32 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/80।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×80/(20+80) = 32 km/h।

অন্যগুলো কেন নয়:
- **ক:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।
- **খ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** মোট দূরত্ব ÷ মোট সময়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 km/h"},{"key":"b","text":"25 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"24 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** সরণ শূন্য।
- **খ:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **ঘ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 km/h"},{"key":"b","text":"40 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"1 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **খ:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **ঘ:** A common slip value — recheck each step.

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 30 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 km/h"},{"key":"b","text":"0 km/h"},{"key":"c","text":"40 km/h"},{"key":"d","text":"30 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 30 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **গ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **ঘ:** সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 km/h"},{"key":"b","text":"50 km/h"},{"key":"c","text":"20 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/40 + d/60।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×40×60/(40+60) = 48 km/h।

অন্যগুলো কেন নয়:
- **খ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** মোট দূরত্ব ÷ মোট সময়।
- **ঘ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48 km/h"},{"key":"b","text":"0 km/h"},{"key":"c","text":"20 km/h"},{"key":"d","text":"50 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 40 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **ক:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।
- **গ:** সরণ শূন্য।
- **ঘ:** গড় বেগ = মোট সরণ ÷ সময় = 0।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24 km/h"},{"key":"b","text":"25 km/h"},{"key":"c","text":"10 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 30 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/30।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×30/(20+30) = 24 km/h।

অন্যগুলো কেন নয়:
- **খ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** মোট দূরত্ব ÷ মোট সময়।
- **ঘ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 km/h"},{"key":"b","text":"1 km/h"},{"key":"c","text":"40 km/h"},{"key":"d","text":"30 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 60 km/h বেগে চলে। সমগ্র যাত্রায় গড় বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শুরু আর শেষ একই বিন্দু → সরণ শূন্য।
গড় বেগ = 0।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** গড় বেগ = মোট সরণ ÷ সময় = 0।
- **ঘ:** এটা গড় দ্রুতি। ফিরে এলে সরণ শূন্য।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 km/h"},{"key":"b","text":"32 km/h"},{"key":"c","text":"60 km/h"},{"key":"d","text":"0 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/80।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×80/(20+80) = 32 km/h।

অন্যগুলো কেন নয়:
- **ক:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** মোট দূরত্ব ÷ মোট সময়।
- **ঘ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32 km/h"},{"key":"b","text":"50 km/h"},{"key":"c","text":"0 km/h"},{"key":"d","text":"60 km/h"}]$j$::jsonb, 'engine:HP1.3.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি A থেকে B তে 20 km/h এবং ফেরার পথে 80 km/h বেগে চলে। সমগ্র যাত্রায় গড় দ্রুতি কত?$j$ and x.source_note = 'engine:HP1.3.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান দূরত্ব d: মোট সময় = d/20 + d/80।
গড় দ্রুতি = 2d ÷ মোট সময় = 2×20×80/(20+80) = 32 km/h।

অন্যগুলো কেন নয়:
- **খ:** সময় সমান নয়, দূরত্ব সমান — গড় = 2v₁v₂/(v₁+v₂)।
- **গ:** গড় বেগ শূন্য (সরণ শূন্য), কিন্তু গড় দ্রুতি নয়।
- **ঘ:** মোট দূরত্ব ÷ মোট সময়।

> সমান দূরত্ব দুই দ্রুতিতে: গড় দ্রুতি = 2v₁v₂/(v₁+v₂)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.1.t003', pg_temp.tid('phy1', 3, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.1.t003","topic":1,"level":2,"vars":{"a":{"int":[1,4]},"b":{"int":[2,6]},"c":{"int":[1,5]},"t":{"int":[1,4]}},"variants":[{"stems":["কোনো কণার অবস্থান $x = {a}t^2 + {b}t + {c}$ (m)। t = {t} s সময়ে বেগ কত?"],"answer":"2*a*t+b","unit":"m/s","format":"int","distractors":[{"expr":"a*t*t+b*t+c","why":"এটা অবস্থান; বেগ = dx/dt।"},{"expr":"2*a*t","why":"bt এর অন্তরজ b যোগ করো।"},{"expr":"2*a","why":"এটা ত্বরণ।"}],"solution":["v = dx/dt = {=2*a}t + {b}।","t = {t}: v = {=2*a*t+b} m/s।"]},{"stems":["কোনো কণার অবস্থান $x = {a}t^2 + {b}t + {c}$ (m)। এর ত্বরণ কত?"],"answer":"2*a","unit":"m/s²","format":"int","distractors":[{"expr":"a","why":"d²x/dt² = 2a।"},{"expr":"2*a*t+b","why":"এটা বেগ।"},{"expr":"b","why":"দুবার অন্তরীকরণ করো।"}],"solution":["v = {=2*a}t + {b}, a = dv/dt = {=2*a} m/s² (ধ্রুব)।"]}],"concept":["v = dx/dt, a = dv/dt।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 5$ (m)। t = 4 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"69 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"24 m/s"},{"key":"d","text":"28 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 5$ (m)। t = 4 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = dx/dt = 6t + 4।
t = 4: v = 28 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অবস্থান; বেগ = dx/dt।
- **খ:** এটা ত্বরণ।
- **গ:** bt এর অন্তরজ b যোগ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 4t^2 + 6t + 2$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"38 m/s²"},{"key":"b","text":"8 m/s²"},{"key":"c","text":"6 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 4t^2 + 6t + 2$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 8t + 6, a = dv/dt = 8 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগ।
- **গ:** দুবার অন্তরীকরণ করো।
- **ঘ:** d²x/dt² = 2a।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 4t^2 + 5t + 5$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 m/s²"},{"key":"b","text":"5 m/s²"},{"key":"c","text":"4 m/s²"},{"key":"d","text":"13 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 4t^2 + 5t + 5$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 8t + 5, a = dv/dt = 8 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **খ:** দুবার অন্তরীকরণ করো।
- **গ:** d²x/dt² = 2a।
- **ঘ:** এটা বেগ।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 5t + 4$ (m)। t = 1 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"7 m/s"},{"key":"c","text":"14 m/s"},{"key":"d","text":"10 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 5t + 4$ (m)। t = 1 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = dx/dt = 2t + 5।
t = 1: v = 7 m/s।

অন্যগুলো কেন নয়:
- **ক:** bt এর অন্তরজ b যোগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা অবস্থান; বেগ = dx/dt।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 6t + 3$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m/s²"},{"key":"b","text":"8 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"6 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 6t + 3$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2t + 6, a = dv/dt = 2 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** d²x/dt² = 2a।
- **খ:** এটা বেগ।
- **ঘ:** দুবার অন্তরীকরণ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 5$ (m)। t = 3 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 m/s"},{"key":"b","text":"44 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"18 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 5$ (m)। t = 3 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = dx/dt = 6t + 4।
t = 3: v = 22 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা অবস্থান; বেগ = dx/dt।
- **গ:** এটা ত্বরণ।
- **ঘ:** bt এর অন্তরজ b যোগ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 2t + 1$ (m)। t = 4 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18 m/s"},{"key":"b","text":"16 m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"41 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 2t + 1$ (m)। t = 4 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = dx/dt = 4t + 2।
t = 4: v = 18 m/s।

অন্যগুলো কেন নয়:
- **খ:** bt এর অন্তরজ b যোগ করো।
- **গ:** এটা ত্বরণ।
- **ঘ:** এটা অবস্থান; বেগ = dx/dt।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 4t + 3$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"8 m/s²"},{"key":"c","text":"4 m/s²"},{"key":"d","text":"20 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 4t + 3$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 4t + 4, a = dv/dt = 4 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** d²x/dt² = 2a।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা বেগ।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 6t + 2$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"14 m/s²"},{"key":"c","text":"6 m/s²"},{"key":"d","text":"2 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 6t + 2$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 4t + 6, a = dv/dt = 4 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **খ:** এটা বেগ।
- **গ:** দুবার অন্তরীকরণ করো।
- **ঘ:** d²x/dt² = 2a।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 3t + 2$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"4 m/s²"},{"key":"c","text":"7 m/s²"},{"key":"d","text":"3 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 3t + 2$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 4t + 3, a = dv/dt = 4 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** d²x/dt² = 2a।
- **গ:** এটা বেগ।
- **ঘ:** দুবার অন্তরীকরণ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 5t + 1$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 m/s²"},{"key":"b","text":"21 m/s²"},{"key":"c","text":"4 m/s²"},{"key":"d","text":"2 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 5t + 1$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 4t + 5, a = dv/dt = 4 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** দুবার অন্তরীকরণ করো।
- **খ:** এটা বেগ।
- **ঘ:** d²x/dt² = 2a।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 3t^2 + 2t + 5$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"26 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"3 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 3t^2 + 2t + 5$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 6t + 2, a = dv/dt = 6 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগ।
- **গ:** দুবার অন্তরীকরণ করো।
- **ঘ:** d²x/dt² = 2a।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 2$ (m)। t = 1 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"10 m/s"},{"key":"d","text":"20 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 3t^2 + 4t + 2$ (m)। t = 1 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = dx/dt = 6t + 4।
t = 1: v = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অবস্থান; বেগ = dx/dt।
- **খ:** bt এর অন্তরজ b যোগ করো।
- **ঘ:** A common slip value — recheck each step.

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 5t + 1$ (m)। t = 2 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"15 m/s"},{"key":"c","text":"4 m/s"},{"key":"d","text":"9 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 5t + 1$ (m)। t = 2 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = dx/dt = 2t + 5।
t = 2: v = 9 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ত্বরণ।
- **খ:** এটা অবস্থান; বেগ = dx/dt।
- **গ:** bt এর অন্তরজ b যোগ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 4t + 2$ (m)। t = 3 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"23 m/s"},{"key":"b","text":"2 m/s"},{"key":"c","text":"10 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 4t + 2$ (m)। t = 3 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = dx/dt = 2t + 4।
t = 3: v = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অবস্থান; বেগ = dx/dt।
- **খ:** এটা ত্বরণ।
- **ঘ:** bt এর অন্তরজ b যোগ করো।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 4t^2 + 2t + 5$ (m)। t = 1 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 m/s"},{"key":"b","text":"20 m/s"},{"key":"c","text":"11 m/s"},{"key":"d","text":"10 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 4t^2 + 2t + 5$ (m)। t = 1 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = dx/dt = 8t + 2।
t = 1: v = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** bt এর অন্তরজ b যোগ করো।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা অবস্থান; বেগ = dx/dt।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 4t^2 + 3t + 5$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 m/s²"},{"key":"b","text":"3 m/s²"},{"key":"c","text":"8 m/s²"},{"key":"d","text":"19 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 4t^2 + 3t + 5$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 8t + 3, a = dv/dt = 8 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** d²x/dt² = 2a।
- **খ:** দুবার অন্তরীকরণ করো।
- **ঘ:** এটা বেগ।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 2t^2 + 3t + 2$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m/s²"},{"key":"b","text":"19 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 2t^2 + 3t + 2$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 4t + 3, a = dv/dt = 4 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **ক:** দুবার অন্তরীকরণ করো।
- **খ:** এটা বেগ।
- **গ:** d²x/dt² = 2a।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 6t + 3$ (m)। এর ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"6 m/s²"},{"key":"c","text":"1 m/s²"},{"key":"d","text":"8 m/s²"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 6t + 3$ (m)। এর ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2t + 6, a = dv/dt = 2 m/s² (ধ্রুব)।

অন্যগুলো কেন নয়:
- **খ:** দুবার অন্তরীকরণ করো।
- **গ:** d²x/dt² = 2a।
- **ঘ:** এটা বেগ।

> v = dx/dt, a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো কণার অবস্থান $x = 1t^2 + 2t + 1$ (m)। t = 4 s সময়ে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m/s"},{"key":"b","text":"25 m/s"},{"key":"c","text":"8 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.3.1.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$কোনো কণার অবস্থান $x = 1t^2 + 2t + 1$ (m)। t = 4 s সময়ে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.1.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = dx/dt = 2t + 2।
t = 4: v = 10 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা অবস্থান; বেগ = dx/dt।
- **গ:** bt এর অন্তরজ b যোগ করো।
- **ঘ:** এটা ত্বরণ।

> v = dx/dt, a = dv/dt।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.1.p001', pg_temp.tid('phy1', 3, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.3.1.p001","topic":1,"level":2,"stems":{"pick_true":["নিচের কোন উক্তিটি সঠিক?"],"pick_false":["নিচের কোন উক্তিটি সঠিক নয়?"]},"true":[{"text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।","why":"দিক বদলায় → বেগ বদলায়।"},{"text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।","why":"সোজা পথই সবচেয়ে ছোট।"},{"text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।","why":"সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।"},{"text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।","why":"a = dv/dt।"}],"false":[{"text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।","why":"বৃত্তপথে দিক বদলায়।"},{"text":"সরণ কখনো শূন্য হতে পারে না।","why":"ফিরে এলে সরণ শূন্য।"},{"text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।","why":"সোজা পথে একমুখী চললেই শুধু।"},{"text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।","why":"বেগও ঋণাত্মক হলে দ্রুত হয়।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"b","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"c","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"d","text":"সরণ কখনো শূন্য হতে পারে না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ফিরে এলে সরণ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: a = dv/dt।
- **খ:** True: দিক বদলায় → বেগ বদলায়।
- **গ:** True: সোজা পথই সবচেয়ে ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"b","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"c","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"d","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: a = dv/dt।

অন্যগুলো কেন নয়:
- **ক:** False: ফিরে এলে সরণ শূন্য।
- **গ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **ঘ:** False: সোজা পথে একমুখী চললেই শুধু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"b","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"c","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"d","text":"সরণ কখনো শূন্য হতে পারে না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সোজা পথই সবচেয়ে ছোট।

অন্যগুলো কেন নয়:
- **ক:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **গ:** False: সোজা পথে একমুখী চললেই শুধু।
- **ঘ:** False: ফিরে এলে সরণ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"b","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"c","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"},{"key":"d","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ফিরে এলে সরণ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: দিক বদলায় → বেগ বদলায়।
- **গ:** True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।
- **ঘ:** True: সোজা পথই সবচেয়ে ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"b","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"c","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"d","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: a = dv/dt।

অন্যগুলো কেন নয়:
- **ক:** False: সোজা পথে একমুখী চললেই শুধু।
- **খ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **ঘ:** False: বৃত্তপথে দিক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"b","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"c","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"d","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দিক বদলায় → বেগ বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: বৃত্তপথে দিক বদলায়।
- **খ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **ঘ:** False: সোজা পথে একমুখী চললেই শুধু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"b","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"c","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"d","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: a = dv/dt।

অন্যগুলো কেন নয়:
- **ক:** False: ফিরে এলে সরণ শূন্য।
- **খ:** False: বৃত্তপথে দিক বদলায়।
- **ঘ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"b","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"c","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"d","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: a = dv/dt।

অন্যগুলো কেন নয়:
- **খ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **গ:** False: ফিরে এলে সরণ শূন্য।
- **ঘ:** False: বৃত্তপথে দিক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"b","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"},{"key":"c","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"d","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বৃত্তপথে দিক বদলায়।

অন্যগুলো কেন নয়:
- **ক:** True: দিক বদলায় → বেগ বদলায়।
- **খ:** True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।
- **গ:** True: সোজা পথই সবচেয়ে ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"},{"key":"b","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"c","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"d","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ফিরে এলে সরণ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।
- **গ:** True: দিক বদলায় → বেগ বদলায়।
- **ঘ:** True: সোজা পথই সবচেয়ে ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"b","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"c","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"d","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।

অন্যগুলো কেন নয়:
- **ক:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **খ:** False: সোজা পথে একমুখী চললেই শুধু।
- **গ:** False: বৃত্তপথে দিক বদলায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"b","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"c","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"d","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: বেগও ঋণাত্মক হলে দ্রুত হয়।

অন্যগুলো কেন নয়:
- **ক:** True: সোজা পথই সবচেয়ে ছোট।
- **খ:** True: দিক বদলায় → বেগ বদলায়।
- **গ:** True: a = dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"b","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"c","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"d","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সোজা পথই সবচেয়ে ছোট।

অন্যগুলো কেন নয়:
- **ক:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **খ:** False: বৃত্তপথে দিক বদলায়।
- **ঘ:** False: সোজা পথে একমুখী চললেই শুধু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"b","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"c","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"},{"key":"d","text":"সরণ কখনো শূন্য হতে পারে না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।

অন্যগুলো কেন নয়:
- **ক:** False: বৃত্তপথে দিক বদলায়।
- **খ:** False: সোজা পথে একমুখী চললেই শুধু।
- **ঘ:** False: ফিরে এলে সরণ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"b","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"c","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"d","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দিক বদলায় → বেগ বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: বৃত্তপথে দিক বদলায়।
- **খ:** False: ফিরে এলে সরণ শূন্য।
- **গ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"b","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"c","text":"দ্রুতি ধ্রুব হলে ত্বরণ সর্বদা শূন্য।"},{"key":"d","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সোজা পথই সবচেয়ে ছোট।

অন্যগুলো কেন নয়:
- **ক:** False: ফিরে এলে সরণ শূন্য।
- **গ:** False: বৃত্তপথে দিক বদলায়।
- **ঘ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"b","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"},{"key":"c","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"d","text":"সরণ কখনো শূন্য হতে পারে না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।

অন্যগুলো কেন নয়:
- **ক:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **গ:** False: সোজা পথে একমুখী চললেই শুধু।
- **ঘ:** False: ফিরে এলে সরণ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"b","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"c","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"d","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ফিরে এলে সরণ শূন্য।

অন্যগুলো কেন নয়:
- **খ:** True: দিক বদলায় → বেগ বদলায়।
- **গ:** True: a = dv/dt।
- **ঘ:** True: সোজা পথই সবচেয়ে ছোট।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণের মান কখনো দূরত্বের চেয়ে বেশি হয় না।"},{"key":"b","text":"বেগ ধ্রুব হলে ত্বরণ শূন্য।"},{"key":"c","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"},{"key":"d","text":"বস্তু থেমে থাকলেও ত্বরণ শূন্য নাও হতে পারে।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সোজা পথে একমুখী চললেই শুধু।

অন্যগুলো কেন নয়:
- **ক:** True: সোজা পথই সবচেয়ে ছোট।
- **খ:** True: a = dv/dt।
- **ঘ:** True: সর্বোচ্চ বিন্দুতে উপরে ছোড়া বস্তু।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সরণ কখনো শূন্য হতে পারে না।"},{"key":"b","text":"সুষম দ্রুতিতে বৃত্তপথে চললেও ত্বরণ থাকে।"},{"key":"c","text":"ঋণাত্মক ত্বরণ মানেই বস্তু ধীর হচ্ছে।"},{"key":"d","text":"গড় দ্রুতি ও গড় বেগের মান সর্বদা সমান।"}]$j$::jsonb, 'engine:HP1.3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দিক বদলায় → বেগ বদলায়।

অন্যগুলো কেন নয়:
- **ক:** False: ফিরে এলে সরণ শূন্য।
- **গ:** False: বেগও ঋণাত্মক হলে দ্রুত হয়।
- **ঘ:** False: সোজা পথে একমুখী চললেই শুধু।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.2.t001', pg_temp.tid('phy1', 3, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.3.2.t001","topic":2,"level":1,"vars":{"u":{"set":[0,2,4,5,10]},"a":{"set":[1,2,3,4,5]},"t":{"int":[2,10]}},"variants":[{"stems":["আদিবেগ {u} m/s ও সমত্বরণ {a} m/s² নিয়ে চলা একটি বস্তুর {t} s পরে বেগ কত?"],"answer":"u+a*t","unit":"m/s","format":"int","distractors":[{"expr":"a*t","why":"আদিবেগ যোগ করো: v = u + at।"},{"expr":"u+a*t*t","why":"v = u + at, t² নয়।"},{"expr":"u*t+a*t*t/2","why":"এটা অতিক্রান্ত দূরত্ব।"}],"solution":["v = u + at = {u} + {a}×{t} = {=u+a*t} m/s।"]},{"stems":["আদিবেগ {u} m/s ও সমত্বরণ {a} m/s² নিয়ে চলা একটি বস্তু {t} s এ কত দূরত্ব অতিক্রম করে?"],"answer":"u*t+a*t*t/2","unit":"m","format":"auto","distractors":[{"expr":"u*t+a*t*t","why":"½at² — অর্ধেক।"},{"expr":"(u+a*t)*t","why":"শেষ বেগ × সময় নয়; গড় বেগ × সময়।"},{"expr":"a*t*t/2","why":"আদিবেগের অংশ ut যোগ করো।"}],"solution":["s = ut + ½at² = {u}×{t} + ½×{a}×{=t*t}।","= {=u*t+a*t*t/2} m।"]}],"concept":["v = u + at; s = ut + ½at²; v² = u² + 2as।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 2 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 7 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"175 m"},{"key":"b","text":"73.5 m"},{"key":"c","text":"161 m"},{"key":"d","text":"87.5 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 2 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 7 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$s = ut + ½at² = 2×7 + ½×3×49।
= 87.5 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** আদিবেগের অংশ ut যোগ করো।
- **গ:** ½at² — অর্ধেক।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তু 9 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"162 m"},{"key":"b","text":"82 m"},{"key":"c","text":"40.5 m"},{"key":"d","text":"81 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তু 9 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$s = ut + ½at² = 0×9 + ½×2×81।
= 81 m।

অন্যগুলো কেন নয়:
- **ক:** ½at² — অর্ধেক।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 10 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"150 m/s"},{"key":"b","text":"10 m/s"},{"key":"c","text":"110 m/s"},{"key":"d","text":"20 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 10 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = u + at = 10 + 1×10 = 20 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অতিক্রান্ত দূরত্ব।
- **খ:** আদিবেগ যোগ করো: v = u + at।
- **গ:** v = u + at, t² নয়।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 10 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"18 m"},{"key":"b","text":"96 m"},{"key":"c","text":"66 m"},{"key":"d","text":"48 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 10 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$s = ut + ½at² = 10×3 + ½×4×9।
= 48 m।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগের অংশ ut যোগ করো।
- **খ:** A common slip value — recheck each step.
- **গ:** ½at² — অর্ধেক।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 4 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"20 m"},{"key":"c","text":"41 m"},{"key":"d","text":"80 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 4 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 0×4 + ½×5×16।
= 40 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ½at² — অর্ধেক।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 4 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তু 5 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"90 m"},{"key":"b","text":"70 m"},{"key":"c","text":"45 m"},{"key":"d","text":"25 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 4 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তু 5 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 4×5 + ½×2×25।
= 45 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ½at² — অর্ধেক।
- **ঘ:** আদিবেগের অংশ ut যোগ করো।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 5 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"22.5 m"},{"key":"b","text":"75 m"},{"key":"c","text":"37.5 m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 5 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 5×3 + ½×5×9।
= 37.5 m।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগের অংশ ut যোগ করো।
- **খ:** A common slip value — recheck each step.
- **ঘ:** ½at² — অর্ধেক।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 5 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 m/s"},{"key":"b","text":"405 m/s"},{"key":"c","text":"250 m/s"},{"key":"d","text":"45 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 5 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = u + at = 5 + 4×10 = 45 m/s।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ যোগ করো: v = u + at।
- **খ:** v = u + at, t² নয়।
- **গ:** এটা অতিক্রান্ত দূরত্ব।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 10 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তুর 5 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"85 m/s"},{"key":"b","text":"25 m/s"},{"key":"c","text":"50 m/s"},{"key":"d","text":"15 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 10 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তুর 5 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = u + at = 10 + 3×5 = 25 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = u + at, t² নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আদিবেগ যোগ করো: v = u + at।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 8 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16 m/s"},{"key":"b","text":"32 m/s"},{"key":"c","text":"64 m/s"},{"key":"d","text":"8 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 8 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = u + at = 0 + 1×8 = 8 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা অতিক্রান্ত দূরত্ব।
- **গ:** v = u + at, t² নয়।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 2 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"42 m"},{"key":"b","text":"48 m"},{"key":"c","text":"24 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 2 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 3 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 2×3 + ½×4×9।
= 24 m।

অন্যগুলো কেন নয়:
- **ক:** ½at² — অর্ধেক।
- **খ:** A common slip value — recheck each step.
- **ঘ:** আদিবেগের অংশ ut যোগ করো।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 10 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 10 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"250 m"},{"key":"b","text":"400 m"},{"key":"c","text":"500 m"},{"key":"d","text":"150 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 10 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 10 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 10×10 + ½×3×100।
= 250 m।

অন্যগুলো কেন নয়:
- **খ:** ½at² — অর্ধেক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আদিবেগের অংশ ut যোগ করো।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 5 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 3 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3 m/s"},{"key":"b","text":"16 m/s"},{"key":"c","text":"14 m/s"},{"key":"d","text":"8 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 5 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 3 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = u + at = 5 + 1×3 = 8 m/s।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ যোগ করো: v = u + at।
- **খ:** A common slip value — recheck each step.
- **গ:** v = u + at, t² নয়।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 4 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তুর 7 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"28 m/s"},{"key":"b","text":"32 m/s"},{"key":"c","text":"126 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 4 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তুর 7 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = u + at = 4 + 4×7 = 32 m/s।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ যোগ করো: v = u + at।
- **গ:** এটা অতিক্রান্ত দূরত্ব।
- **ঘ:** v = u + at, t² নয়।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 5 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তুর 4 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12 m/s"},{"key":"b","text":"53 m/s"},{"key":"c","text":"44 m/s"},{"key":"d","text":"17 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 5 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তুর 4 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = u + at = 5 + 3×4 = 17 m/s।

অন্যগুলো কেন নয়:
- **ক:** আদিবেগ যোগ করো: v = u + at।
- **খ:** v = u + at, t² নয়।
- **গ:** এটা অতিক্রান্ত দূরত্ব।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 4 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24 m/s"},{"key":"b","text":"20 m/s"},{"key":"c","text":"140 m/s"},{"key":"d","text":"204 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 4 m/s ও সমত্বরণ 2 m/s² নিয়ে চলা একটি বস্তুর 10 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = u + at = 4 + 2×10 = 24 m/s।

অন্যগুলো কেন নয়:
- **খ:** আদিবেগ যোগ করো: v = u + at।
- **গ:** এটা অতিক্রান্ত দূরত্ব।
- **ঘ:** v = u + at, t² নয়।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 8 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"160 m"},{"key":"b","text":"161 m"},{"key":"c","text":"80 m"},{"key":"d","text":"320 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 5 m/s² নিয়ে চলা একটি বস্তু 8 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$s = ut + ½at² = 0×8 + ½×5×64।
= 160 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** ½at² — অর্ধেক।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 2 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16 m"},{"key":"b","text":"8 m"},{"key":"c","text":"9 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 4 m/s² নিয়ে চলা একটি বস্তু 2 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$s = ut + ½at² = 0×2 + ½×4×4।
= 8 m।

অন্যগুলো কেন নয়:
- **ক:** ½at² — অর্ধেক।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 2 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 2 s পরে বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 2 m/s ও সমত্বরণ 1 m/s² নিয়ে চলা একটি বস্তুর 2 s পরে বেগ কত?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = u + at = 2 + 1×2 = 4 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** v = u + at, t² নয়।
- **ঘ:** আদিবেগ যোগ করো: v = u + at।

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$আদিবেগ 0 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 8 s এ কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"48 m"},{"key":"b","text":"192 m"},{"key":"c","text":"96 m"},{"key":"d","text":"97 m"}]$j$::jsonb, 'engine:HP1.3.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$আদিবেগ 0 m/s ও সমত্বরণ 3 m/s² নিয়ে চলা একটি বস্তু 8 s এ কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$s = ut + ½at² = 0×8 + ½×3×64।
= 96 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ½at² — অর্ধেক।
- **ঘ:** A common slip value — recheck each step.

> v = u + at; s = ut + ½at²; v² = u² + 2as।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.2.t002', pg_temp.tid('phy1', 3, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.2.t002","topic":2,"level":2,"vars":{"u":{"set":[10,15,20,25,30]},"a":{"set":[2,4,5]}},"derived":{"s":"u*u/(2*a)","t":"u/a"},"constraints":["nice(s, 'dec1')","nice(t, 'dec1')"],"variants":[{"stems":["{u} m/s বেগে চলা একটি গাড়ি ব্রেক করায় {a} m/s² মন্দন হয়। থামার আগে কত দূর যাবে?"],"answer":"s","unit":"m","format":"auto","distractors":[{"expr":"u*u/a","why":"v² = u² − 2as → s = u²/(2a)।"},{"expr":"u/a","why":"এটা থামতে লাগা সময়।"},{"expr":"u*u/(4*a)","why":"s = u²/(2a)।"}],"solution":["0 = {u}² − 2×{a}×s।","s = {=u*u}/{=2*a} = {s} m।"]},{"stems":["{u} m/s বেগে চলা একটি গাড়ি ব্রেক করায় {a} m/s² মন্দন হয়। থামতে কত সময় লাগবে?"],"answer":"t","unit":"s","format":"auto","distractors":[{"expr":"s","why":"এটা দূরত্ব, সময় নয়।"},{"expr":"u*a","why":"t = u/a।"},{"expr":"2*t","why":"0 = u − at → t = u/a।"}],"solution":["0 = {u} − {a}t।","t = {t} s।"]}],"concept":["থামার দূরত্ব ∝ u²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 s"},{"key":"b","text":"8 s"},{"key":"c","text":"40 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = 20 − 5t।
t = 4 s।

অন্যগুলো কেন নয়:
- **ক:** t = u/a।
- **খ:** 0 = u − at → t = u/a।
- **গ:** এটা দূরত্ব, সময় নয়।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 s"},{"key":"b","text":"50 s"},{"key":"c","text":"5 s"},{"key":"d","text":"80 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$0 = 20 − 4t।
t = 5 s।

অন্যগুলো কেন নয়:
- **ক:** 0 = u − at → t = u/a।
- **খ:** এটা দূরত্ব, সময় নয়।
- **ঘ:** t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"20 m"},{"key":"c","text":"2 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 10² − 2×5×s।
s = 100/10 = 10 m।

অন্যগুলো কেন নয়:
- **খ:** v² = u² − 2as → s = u²/(2a)।
- **গ:** এটা থামতে লাগা সময়।
- **ঘ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m"},{"key":"b","text":"200 m"},{"key":"c","text":"10 m"},{"key":"d","text":"50 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 20² − 2×2×s।
s = 400/4 = 100 m।

অন্যগুলো কেন নয়:
- **খ:** v² = u² − 2as → s = u²/(2a)।
- **গ:** এটা থামতে লাগা সময়।
- **ঘ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"62.5 m"},{"key":"c","text":"31.25 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = 25² − 2×5×s।
s = 625/10 = 62.5 m।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → s = u²/(2a)।
- **গ:** s = u²/(2a)।
- **ঘ:** এটা থামতে লাগা সময়।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 m"},{"key":"b","text":"180 m"},{"key":"c","text":"6 m"},{"key":"d","text":"45 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 30² − 2×5×s।
s = 900/10 = 90 m।

অন্যগুলো কেন নয়:
- **খ:** v² = u² − 2as → s = u²/(2a)।
- **গ:** এটা থামতে লাগা সময়।
- **ঘ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"8 s"},{"key":"c","text":"40 s"},{"key":"d","text":"100 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 20 − 5t।
t = 4 s।

অন্যগুলো কেন নয়:
- **খ:** 0 = u − at → t = u/a।
- **গ:** এটা দূরত্ব, সময় নয়।
- **ঘ:** t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 s"},{"key":"b","text":"225 s"},{"key":"c","text":"30 s"},{"key":"d","text":"60 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 30 − 2t।
t = 15 s।

অন্যগুলো কেন নয়:
- **খ:** এটা দূরত্ব, সময় নয়।
- **গ:** 0 = u − at → t = u/a।
- **ঘ:** t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 s"},{"key":"b","text":"4 s"},{"key":"c","text":"8 s"},{"key":"d","text":"100 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = 20 − 5t।
t = 4 s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব, সময় নয়।
- **গ:** 0 = u − at → t = u/a।
- **ঘ:** t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"4 m"},{"key":"c","text":"80 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$20 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 20² − 2×5×s।
s = 400/10 = 40 m।

অন্যগুলো কেন নয়:
- **খ:** এটা থামতে লাগা সময়।
- **গ:** v² = u² − 2as → s = u²/(2a)।
- **ঘ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"450 m"},{"key":"b","text":"15 m"},{"key":"c","text":"112.5 m"},{"key":"d","text":"225 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = 30² − 2×2×s।
s = 900/4 = 225 m।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → s = u²/(2a)।
- **খ:** এটা থামতে লাগা সময়।
- **গ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"125 m"},{"key":"b","text":"5 m"},{"key":"c","text":"31.25 m"},{"key":"d","text":"62.5 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = 25² − 2×5×s।
s = 625/10 = 62.5 m।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → s = u²/(2a)।
- **খ:** এটা থামতে লাগা সময়।
- **গ:** s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"90 m"},{"key":"b","text":"45 m"},{"key":"c","text":"6 m"},{"key":"d","text":"180 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 30² − 2×5×s।
s = 900/10 = 90 m।

অন্যগুলো কেন নয়:
- **খ:** s = u²/(2a)।
- **গ:** এটা থামতে লাগা সময়।
- **ঘ:** v² = u² − 2as → s = u²/(2a)।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"10 s"},{"key":"c","text":"20 s"},{"key":"d","text":"25 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 10 − 2t।
t = 5 s।

অন্যগুলো কেন নয়:
- **খ:** 0 = u − at → t = u/a।
- **গ:** t = u/a।
- **ঘ:** এটা দূরত্ব, সময় নয়।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 s"},{"key":"b","text":"120 s"},{"key":"c","text":"15 s"},{"key":"d","text":"112.5 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 30 − 4t।
t = 7.5 s।

অন্যগুলো কেন নয়:
- **খ:** t = u/a।
- **গ:** 0 = u − at → t = u/a।
- **ঘ:** এটা দূরত্ব, সময় নয়।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 m"},{"key":"b","text":"25 m"},{"key":"c","text":"12.5 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 2 m/s² মন্দন হয়। থামার আগে কত দূর যাবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = 10² − 2×2×s।
s = 100/4 = 25 m।

অন্যগুলো কেন নয়:
- **ক:** v² = u² − 2as → s = u²/(2a)।
- **গ:** s = u²/(2a)।
- **ঘ:** এটা থামতে লাগা সময়।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"62.5 s"},{"key":"b","text":"125 s"},{"key":"c","text":"5 s"},{"key":"d","text":"10 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$25 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$0 = 25 − 5t।
t = 5 s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব, সময় নয়।
- **খ:** t = u/a।
- **ঘ:** 0 = u − at → t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"112.5 s"},{"key":"b","text":"120 s"},{"key":"c","text":"15 s"},{"key":"d","text":"7.5 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$30 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$0 = 30 − 4t।
t = 7.5 s।

অন্যগুলো কেন নয়:
- **ক:** এটা দূরত্ব, সময় নয়।
- **খ:** t = u/a।
- **গ:** 0 = u − at → t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 s"},{"key":"b","text":"75 s"},{"key":"c","text":"22.5 s"},{"key":"d","text":"6 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$15 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 5 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$0 = 15 − 5t।
t = 3 s।

অন্যগুলো কেন নয়:
- **খ:** t = u/a।
- **গ:** এটা দূরত্ব, সময় নয়।
- **ঘ:** 0 = u − at → t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"2.5 s"},{"key":"c","text":"12.5 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:HP1.3.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$10 m/s বেগে চলা একটি গাড়ি ব্রেক করায় 4 m/s² মন্দন হয়। থামতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.3.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$0 = 10 − 4t।
t = 2.5 s।

অন্যগুলো কেন নয়:
- **ক:** 0 = u − at → t = u/a।
- **গ:** এটা দূরত্ব, সময় নয়।
- **ঘ:** t = u/a।

> থামার দূরত্ব ∝ u²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.2.t003', pg_temp.tid('phy1', 3, 2), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.3.2.t003","topic":2,"level":3,"vars":{"a":{"set":[2,4,6]},"n":{"int":[2,8]}},"variants":[{"stems":["স্থির অবস্থা থেকে {a} m/s² সমত্বরণে চলা একটি বস্তু {n}-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?"],"answer":"a*(2*n-1)/2","unit":"m","format":"auto","distractors":[{"expr":"a*n*n/2","why":"এটা প্রথম {n} সেকেন্ডের মোট দূরত্ব।"},{"expr":"a*(2*n+1)/2","why":"sₙ = u + ½a(2n − 1)।"},{"expr":"a*n","why":"এটা n সেকেন্ড শেষে বেগ।"}],"solution":["sₙ = u + ½a(2n − 1), u = 0।","= ½×{a}×{=2*n-1} = {=a*(2*n-1)/2} m।"]},{"stems":["স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —"],"answer_text":"1 : 3 : 5","distractors":[{"text":"1 : 2 : 3","why":"এটা বেগের অনুপাত।"},{"text":"1 : 4 : 9","why":"এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।"},{"text":"1 : 1 : 1","why":"বেগ বাড়ছে, তাই দূরত্বও বাড়ে।"}],"solution":["sₙ ∝ (2n − 1): 1, 3, 5।"]}],"concept":["n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 4 : 9"},{"key":"b","text":"1 : 3 : 5"},{"key":"c","text":"1 : 2 : 3"},{"key":"d","text":"1 : 1 : 1"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।
- **গ:** এটা বেগের অনুপাত।
- **ঘ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 8-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"48 m"},{"key":"b","text":"51 m"},{"key":"c","text":"45 m"},{"key":"d","text":"192 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 8-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×6×15 = 45 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ড শেষে বেগ।
- **খ:** sₙ = u + ½a(2n − 1)।
- **ঘ:** এটা প্রথম 8 সেকেন্ডের মোট দূরত্ব।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 4-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"16 m"},{"key":"b","text":"8 m"},{"key":"c","text":"7 m"},{"key":"d","text":"9 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 4-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×2×7 = 7 m।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম 4 সেকেন্ডের মোট দূরত্ব।
- **খ:** এটা n সেকেন্ড শেষে বেগ।
- **ঘ:** sₙ = u + ½a(2n − 1)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 m"},{"key":"b","text":"12 m"},{"key":"c","text":"18 m"},{"key":"d","text":"9 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×6×3 = 9 m।

অন্যগুলো কেন নয়:
- **ক:** sₙ = u + ½a(2n − 1)।
- **খ:** এটা প্রথম 2 সেকেন্ডের মোট দূরত্ব।
- **গ:** A common slip value — recheck each step.

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 2 : 3"},{"key":"b","text":"1 : 3 : 5"},{"key":"c","text":"1 : 1 : 1"},{"key":"d","text":"1 : 4 : 9"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগের অনুপাত।
- **গ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **ঘ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 8-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 m"},{"key":"b","text":"16 m"},{"key":"c","text":"64 m"},{"key":"d","text":"17 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 8-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×2×15 = 15 m।

অন্যগুলো কেন নয়:
- **খ:** এটা n সেকেন্ড শেষে বেগ।
- **গ:** এটা প্রথম 8 সেকেন্ডের মোট দূরত্ব।
- **ঘ:** sₙ = u + ½a(2n − 1)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 2 : 3"},{"key":"b","text":"1 : 1 : 1"},{"key":"c","text":"1 : 4 : 9"},{"key":"d","text":"1 : 3 : 5"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগের অনুপাত।
- **খ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **গ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 4 : 9"},{"key":"b","text":"1 : 3 : 5"},{"key":"c","text":"1 : 1 : 1"},{"key":"d","text":"1 : 2 : 3"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।
- **গ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **ঘ:** এটা বেগের অনুপাত।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 3 : 5"},{"key":"b","text":"1 : 1 : 1"},{"key":"c","text":"1 : 2 : 3"},{"key":"d","text":"1 : 4 : 9"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **খ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **গ:** এটা বেগের অনুপাত।
- **ঘ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"6 m"},{"key":"c","text":"4 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×2×3 = 3 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা প্রথম 2 সেকেন্ডের মোট দূরত্ব।
- **ঘ:** sₙ = u + ½a(2n − 1)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"4 m"},{"key":"c","text":"5 m"},{"key":"d","text":"3 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 2-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×2×3 = 3 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা প্রথম 2 সেকেন্ডের মোট দূরত্ব।
- **গ:** sₙ = u + ½a(2n − 1)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 2 : 3"},{"key":"b","text":"1 : 3 : 5"},{"key":"c","text":"1 : 4 : 9"},{"key":"d","text":"1 : 1 : 1"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগের অনুপাত।
- **গ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।
- **ঘ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 6-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"39 m"},{"key":"b","text":"36 m"},{"key":"c","text":"33 m"},{"key":"d","text":"108 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 6-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×6×11 = 33 m।

অন্যগুলো কেন নয়:
- **ক:** sₙ = u + ½a(2n − 1)।
- **খ:** এটা n সেকেন্ড শেষে বেগ।
- **ঘ:** এটা প্রথম 6 সেকেন্ডের মোট দূরত্ব।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 3-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"9 m"},{"key":"b","text":"7 m"},{"key":"c","text":"6 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 2 m/s² সমত্বরণে চলা একটি বস্তু 3-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×2×5 = 5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম 3 সেকেন্ডের মোট দূরত্ব।
- **খ:** sₙ = u + ½a(2n − 1)।
- **গ:** এটা n সেকেন্ড শেষে বেগ।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 4 : 9"},{"key":"b","text":"1 : 1 : 1"},{"key":"c","text":"1 : 3 : 5"},{"key":"d","text":"1 : 2 : 3"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।
- **খ:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **ঘ:** এটা বেগের অনুপাত।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 1 : 1"},{"key":"b","text":"1 : 2 : 3"},{"key":"c","text":"1 : 4 : 9"},{"key":"d","text":"1 : 3 : 5"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **খ:** এটা বেগের অনুপাত।
- **গ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 1 : 1"},{"key":"b","text":"1 : 2 : 3"},{"key":"c","text":"1 : 3 : 5"},{"key":"d","text":"1 : 4 : 9"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **খ:** এটা বেগের অনুপাত।
- **ঘ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"1 : 1 : 1"},{"key":"b","text":"1 : 4 : 9"},{"key":"c","text":"1 : 3 : 5"},{"key":"d","text":"1 : 2 : 3"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে সমত্বরণে চলা বস্তু 1ম, 2য়, 3য় সেকেন্ডে যে দূরত্ব যায় তাদের অনুপাত —$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sₙ ∝ (2n − 1): 1, 3, 5।

অন্যগুলো কেন নয়:
- **ক:** বেগ বাড়ছে, তাই দূরত্বও বাড়ে।
- **খ:** এটা মোট দূরত্বের অনুপাত (প্রথম 1, 2, 3 s)।
- **ঘ:** এটা বেগের অনুপাত।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 3-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"21 m"},{"key":"b","text":"15 m"},{"key":"c","text":"27 m"},{"key":"d","text":"18 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 6 m/s² সমত্বরণে চলা একটি বস্তু 3-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×6×5 = 15 m।

অন্যগুলো কেন নয়:
- **ক:** sₙ = u + ½a(2n − 1)।
- **গ:** এটা প্রথম 3 সেকেন্ডের মোট দূরত্ব।
- **ঘ:** এটা n সেকেন্ড শেষে বেগ।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$স্থির অবস্থা থেকে 4 m/s² সমত্বরণে চলা একটি বস্তু 7-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"28 m"},{"key":"b","text":"98 m"},{"key":"c","text":"30 m"},{"key":"d","text":"26 m"}]$j$::jsonb, 'engine:HP1.3.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 2) and not exists (select 1 from questions x where x.body = $j$স্থির অবস্থা থেকে 4 m/s² সমত্বরণে চলা একটি বস্তু 7-তম সেকেন্ডে কত দূরত্ব অতিক্রম করে?$j$ and x.source_note = 'engine:HP1.3.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sₙ = u + ½a(2n − 1), u = 0।
= ½×4×13 = 26 m।

অন্যগুলো কেন নয়:
- **ক:** এটা n সেকেন্ড শেষে বেগ।
- **খ:** এটা প্রথম 7 সেকেন্ডের মোট দূরত্ব।
- **গ:** sₙ = u + ½a(2n − 1)।

> n-তম সেকেন্ডে দূরত্ব: sₙ = u + ½a(2n − 1)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.3.t001', pg_temp.tid('phy1', 3, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.3.3.t001","topic":3,"level":1,"vars":{"t":{"int":[1,6]}},"variants":[{"stems":["একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। {t} s পর তার বেগ কত? (g = 9.8 m/s²)"],"answer":"9.8*t","unit":"m/s","format":"auto","distractors":[{"expr":"4.9*t*t","why":"এটা অতিক্রান্ত দূরত্ব।"},{"expr":"9.8*t*t","why":"v = gt।"},{"expr":"4.9*t","why":"v = gt, ½ নেই।"}],"solution":["v = gt = 9.8 × {t} = {=9.8*t} m/s।"]},{"stems":["একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম {t} s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)"],"answer":"4.9*t*t","unit":"m","format":"auto","distractors":[{"expr":"9.8*t","why":"এটা বেগ।"},{"expr":"9.8*t*t","why":"h = ½gt²।"},{"expr":"4.9*t","why":"t² লাগবে।"}],"solution":["h = ½gt² = 4.9 × {=t*t} = {=4.9*t*t} m।"]}],"concept":["মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"78.4 m"},{"key":"c","text":"156.8 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = 4.9 × 16 = 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগ।
- **গ:** h = ½gt²।
- **ঘ:** t² লাগবে।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"122.5 m/s"},{"key":"b","text":"49 m/s"},{"key":"c","text":"24.5 m/s"},{"key":"d","text":"245 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 5 = 49 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অতিক্রান্ত দূরত্ব।
- **গ:** v = gt, ½ নেই।
- **ঘ:** v = gt।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"78.4 m/s"},{"key":"c","text":"39.2 m/s"},{"key":"d","text":"156.8 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 4 = 39.2 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt, ½ নেই।
- **খ:** এটা অতিক্রান্ত দূরত্ব।
- **ঘ:** v = gt।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 2 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20.6 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 2 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = ½gt² = 4.9 × 4 = 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** t² লাগবে।
- **ঘ:** h = ½gt²।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20.6 m/s"},{"key":"b","text":"39.2 m/s"},{"key":"c","text":"9.8 m/s"},{"key":"d","text":"19.6 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = gt = 9.8 × 2 = 19.6 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = gt।
- **গ:** v = gt, ½ নেই।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5.9 m"},{"key":"b","text":"4.9 m"},{"key":"c","text":"2.45 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = 4.9 × 1 = 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা বেগ।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 5 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 m"},{"key":"b","text":"245 m"},{"key":"c","text":"24.5 m"},{"key":"d","text":"122.5 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 5 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = 4.9 × 25 = 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগ।
- **খ:** h = ½gt²।
- **গ:** t² লাগবে।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 1 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"4.9 m/s"},{"key":"c","text":"10.8 m/s"},{"key":"d","text":"9.8 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 1 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = gt = 9.8 × 1 = 9.8 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা অতিক্রান্ত দূরত্ব।
- **গ:** A common slip value — recheck each step.

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5.9 m"},{"key":"b","text":"2.45 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = 4.9 × 1 = 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** এটা বেগ।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"39.2 m"},{"key":"c","text":"156.8 m"},{"key":"d","text":"78.4 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = 4.9 × 16 = 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** t² লাগবে।
- **খ:** এটা বেগ।
- **গ:** h = ½gt²।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 3 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"44.1 m"},{"key":"b","text":"14.7 m"},{"key":"c","text":"88.2 m"},{"key":"d","text":"29.4 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 3 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = ½gt² = 4.9 × 9 = 44.1 m।

অন্যগুলো কেন নয়:
- **খ:** t² লাগবে।
- **গ:** h = ½gt²।
- **ঘ:** এটা বেগ।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"39.2 m/s"},{"key":"b","text":"19.6 m/s"},{"key":"c","text":"9.8 m/s"},{"key":"d","text":"20.6 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 2 = 19.6 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **গ:** v = gt, ½ নেই।
- **ঘ:** A common slip value — recheck each step.

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 1 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"10.8 m/s"},{"key":"c","text":"9.8 m/s"},{"key":"d","text":"4.9 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 1 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = gt = 9.8 × 1 = 9.8 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা অতিক্রান্ত দূরত্ব।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2.45 m"},{"key":"b","text":"4.9 m"},{"key":"c","text":"5.9 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 1 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = ½gt² = 4.9 × 1 = 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা বেগ।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"19.6 m/s"},{"key":"b","text":"39.2 m/s"},{"key":"c","text":"9.8 m/s"},{"key":"d","text":"20.6 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 2 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = gt = 9.8 × 2 = 19.6 m/s।

অন্যগুলো কেন নয়:
- **খ:** v = gt।
- **গ:** v = gt, ½ নেই।
- **ঘ:** A common slip value — recheck each step.

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 m/s"},{"key":"b","text":"24.5 m/s"},{"key":"c","text":"245 m/s"},{"key":"d","text":"122.5 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = gt = 9.8 × 5 = 49 m/s।

অন্যগুলো কেন নয়:
- **খ:** v = gt, ½ নেই।
- **গ:** v = gt।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"156.8 m/s"},{"key":"b","text":"39.2 m/s"},{"key":"c","text":"19.6 m/s"},{"key":"d","text":"78.4 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = gt = 9.8 × 4 = 39.2 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = gt।
- **গ:** v = gt, ½ নেই।
- **ঘ:** এটা অতিক্রান্ত দূরত্ব।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"78.4 m/s"},{"key":"b","text":"19.6 m/s"},{"key":"c","text":"156.8 m/s"},{"key":"d","text":"39.2 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 4 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = gt = 9.8 × 4 = 39.2 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা অতিক্রান্ত দূরত্ব।
- **খ:** v = gt, ½ নেই।
- **গ:** v = gt।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 m/s"},{"key":"b","text":"122.5 m/s"},{"key":"c","text":"24.5 m/s"},{"key":"d","text":"245 m/s"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। 5 s পর তার বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = gt = 9.8 × 5 = 49 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা অতিক্রান্ত দূরত্ব।
- **গ:** v = gt, ½ নেই।
- **ঘ:** v = gt।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"39.2 m"},{"key":"b","text":"19.6 m"},{"key":"c","text":"156.8 m"},{"key":"d","text":"78.4 m"}]$j$::jsonb, 'engine:HP1.3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি পাথর স্থির অবস্থা থেকে মুক্তভাবে পড়ছে। প্রথম 4 s এ কত দূরত্ব অতিক্রম করে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = ½gt² = 4.9 × 16 = 78.4 m।

অন্যগুলো কেন নয়:
- **ক:** এটা বেগ।
- **খ:** t² লাগবে।
- **গ:** h = ½gt²।

> মুক্ত পতন: v = gt, h = ½gt², v² = 2gh।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.3.t002', pg_temp.tid('phy1', 3, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.3.t002","topic":3,"level":2,"vars":{"u":{"set":[9.8,19.6,29.4,39.2,49]}},"derived":{"t":"u/9.8","H":"u*u/19.6"},"variants":[{"stems":["একটি বল {u} m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)"],"answer":"H","unit":"m","format":"auto","distractors":[{"expr":"u*u/9.8","why":"H = u²/(2g)।"},{"expr":"t","why":"এটা উঠতে লাগা সময়।"},{"expr":"H/2","why":"H = u²/2g = {H} m।"}],"solution":["সর্বোচ্চে v = 0: 0 = u² − 2gH।","H = {u}²/19.6 = {H} m।"]},{"stems":["একটি বল {u} m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)"],"answer":"2*t","unit":"s","format":"auto","distractors":[{"expr":"t","why":"এটা শুধু ওঠার সময়।"},{"expr":"4*t","why":"ওঠা + নামা = 2u/g।"},{"expr":"H","why":"এটা উচ্চতা।"}],"solution":["ওঠার সময় u/g = {t} s।","মোট উড্ডয়নকাল = {=2*t} s।"]}],"concept":["খাড়া উপরে: H = u²/2g, T = 2u/g।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"78.4 s"},{"key":"c","text":"16 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ওঠার সময় u/g = 4 s।
মোট উড্ডয়নকাল = 8 s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ওঠার সময়।
- **খ:** এটা উচ্চতা।
- **গ:** ওঠা + নামা = 2u/g।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"2.45 m"},{"key":"d","text":"1 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 9.8²/19.6 = 4.9 m।

অন্যগুলো কেন নয়:
- **খ:** H = u²/(2g)।
- **গ:** H = u²/2g = 4.9 m।
- **ঘ:** এটা উঠতে লাগা সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 m"},{"key":"b","text":"4.9 m"},{"key":"c","text":"2.45 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 9.8²/19.6 = 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** এটা উঠতে লাগা সময়।
- **গ:** H = u²/2g = 4.9 m।
- **ঘ:** H = u²/(2g)।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"2 s"},{"key":"c","text":"19.6 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ওঠার সময় u/g = 2 s।
মোট উড্ডয়নকাল = 4 s।

অন্যগুলো কেন নয়:
- **খ:** এটা শুধু ওঠার সময়।
- **গ:** এটা উচ্চতা।
- **ঘ:** ওঠা + নামা = 2u/g।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 s"},{"key":"b","text":"78.4 s"},{"key":"c","text":"4 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ওঠার সময় u/g = 4 s।
মোট উড্ডয়নকাল = 8 s।

অন্যগুলো কেন নয়:
- **ক:** ওঠা + নামা = 2u/g।
- **খ:** এটা উচ্চতা।
- **গ:** এটা শুধু ওঠার সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"4 s"},{"key":"c","text":"19.6 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ওঠার সময় u/g = 2 s।
মোট উড্ডয়নকাল = 4 s।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ওঠার সময়।
- **গ:** এটা উচ্চতা।
- **ঘ:** ওঠা + নামা = 2u/g।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"122.5 s"},{"key":"b","text":"20 s"},{"key":"c","text":"10 s"},{"key":"d","text":"5 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ওঠার সময় u/g = 5 s।
মোট উড্ডয়নকাল = 10 s।

অন্যগুলো কেন নয়:
- **ক:** এটা উচ্চতা।
- **খ:** ওঠা + নামা = 2u/g।
- **ঘ:** এটা শুধু ওঠার সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"245 m"},{"key":"b","text":"61.25 m"},{"key":"c","text":"5 m"},{"key":"d","text":"122.5 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 49²/19.6 = 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²/(2g)।
- **খ:** H = u²/2g = 122.5 m।
- **গ:** এটা উঠতে লাগা সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"39.2 m"},{"key":"d","text":"2 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 19.6²/19.6 = 19.6 m।

অন্যগুলো কেন নয়:
- **খ:** H = u²/2g = 19.6 m।
- **গ:** H = u²/(2g)।
- **ঘ:** এটা উঠতে লাগা সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 s"},{"key":"b","text":"122.5 s"},{"key":"c","text":"20 s"},{"key":"d","text":"5 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ওঠার সময় u/g = 5 s।
মোট উড্ডয়নকাল = 10 s।

অন্যগুলো কেন নয়:
- **খ:** এটা উচ্চতা।
- **গ:** ওঠা + নামা = 2u/g।
- **ঘ:** এটা শুধু ওঠার সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"22.05 m"},{"key":"d","text":"88.2 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 29.4²/19.6 = 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** এটা উঠতে লাগা সময়।
- **গ:** H = u²/2g = 44.1 m।
- **ঘ:** H = u²/(2g)।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 m"},{"key":"b","text":"1 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"2.45 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 9.8²/19.6 = 4.9 m।

অন্যগুলো কেন নয়:
- **খ:** এটা উঠতে লাগা সময়।
- **গ:** H = u²/(2g)।
- **ঘ:** H = u²/2g = 4.9 m।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"44.1 s"},{"key":"c","text":"12 s"},{"key":"d","text":"3 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ওঠার সময় u/g = 3 s।
মোট উড্ডয়নকাল = 6 s।

অন্যগুলো কেন নয়:
- **খ:** এটা উচ্চতা।
- **গ:** ওঠা + নামা = 2u/g।
- **ঘ:** এটা শুধু ওঠার সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"44.1 s"},{"key":"b","text":"6 s"},{"key":"c","text":"12 s"},{"key":"d","text":"3 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ওঠার সময় u/g = 3 s।
মোট উড্ডয়নকাল = 6 s।

অন্যগুলো কেন নয়:
- **ক:** এটা উচ্চতা।
- **গ:** ওঠা + নামা = 2u/g।
- **ঘ:** এটা শুধু ওঠার সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 s"},{"key":"b","text":"4 s"},{"key":"c","text":"8 s"},{"key":"d","text":"78.4 s"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 39.2 m/s বেগে খাড়া উপরে ছোড়া হলো। কত সময় পর হাতে ফিরে আসবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ওঠার সময় u/g = 4 s।
মোট উড্ডয়নকাল = 8 s।

অন্যগুলো কেন নয়:
- **ক:** ওঠা + নামা = 2u/g।
- **খ:** এটা শুধু ওঠার সময়।
- **ঘ:** এটা উচ্চতা।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m"},{"key":"b","text":"9.8 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 19.6²/19.6 = 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** এটা উঠতে লাগা সময়।
- **খ:** H = u²/2g = 19.6 m।
- **ঘ:** H = u²/(2g)।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"245 m"},{"key":"b","text":"122.5 m"},{"key":"c","text":"5 m"},{"key":"d","text":"61.25 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 49²/19.6 = 122.5 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²/(2g)।
- **গ:** এটা উঠতে লাগা সময়।
- **ঘ:** H = u²/2g = 122.5 m।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"2.45 m"},{"key":"c","text":"1 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 9.8 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 9.8²/19.6 = 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²/(2g)।
- **খ:** H = u²/2g = 4.9 m।
- **গ:** এটা উঠতে লাগা সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"39.2 m"},{"key":"c","text":"2 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 19.6 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 19.6²/19.6 = 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²/2g = 19.6 m।
- **খ:** H = u²/(2g)।
- **গ:** এটা উঠতে লাগা সময়।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"88.2 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"3 m"},{"key":"d","text":"22.05 m"}]$j$::jsonb, 'engine:HP1.3.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$একটি বল 29.4 m/s বেগে খাড়া উপরে ছোড়া হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সর্বোচ্চে v = 0: 0 = u² − 2gH।
H = 29.4²/19.6 = 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²/(2g)।
- **গ:** এটা উঠতে লাগা সময়।
- **ঘ:** H = u²/2g = 44.1 m।

> খাড়া উপরে: H = u²/2g, T = 2u/g।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.3.q001', pg_temp.tid('phy1', 3, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP1.3.3.q001","topic":3,"level":2,"stems":["বায়ুশূন্য স্থানে একটি পালক ও একটি লোহার বল একই উচ্চতা থেকে ছাড়া হলো। কোনটি সঠিক?"],"options":["দুটোই একসাথে মাটিতে পড়বে","লোহার বল আগে পড়বে","পালক আগে পড়বে","পালক ভাসতে থাকবে"],"answer":0,"why_wrong":{"1":"বায়ুর বাধা না থাকলে ত্বরণ g, ভরের ওপর নির্ভর করে না।","2":"পালক হালকা হলেও g একই।","3":"বায়ুশূন্যে প্লবতা নেই।"},"explanation":["গ্যালিলিও: বায়ুশূন্যে সব বস্তু একই g তে পড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বায়ুশূন্য স্থানে একটি পালক ও একটি লোহার বল একই উচ্চতা থেকে ছাড়া হলো। কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"পালক আগে পড়বে"},{"key":"b","text":"লোহার বল আগে পড়বে"},{"key":"c","text":"পালক ভাসতে থাকবে"},{"key":"d","text":"দুটোই একসাথে মাটিতে পড়বে"}]$j$::jsonb, 'engine:HP1.3.3.q001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 3) and not exists (select 1 from questions x where x.body = $j$বায়ুশূন্য স্থানে একটি পালক ও একটি লোহার বল একই উচ্চতা থেকে ছাড়া হলো। কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$গ্যালিলিও: বায়ুশূন্যে সব বস্তু একই g তে পড়ে।

অন্যগুলো কেন নয়:
- **ক:** পালক হালকা হলেও g একই।
- **খ:** বায়ুর বাধা না থাকলে ত্বরণ g, ভরের ওপর নির্ভর করে না।
- **গ:** বায়ুশূন্যে প্লবতা নেই।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.4.p001', pg_temp.tid('phy1', 3, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.3.4.p001","topic":4,"level":2,"stems":{"pick_true":["গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?"],"pick_false":["গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"x–t লেখের ঢাল বেগ নির্দেশ করে।","why":"dx/dt।"},{"text":"v–t লেখের ঢাল ত্বরণ নির্দেশ করে।","why":"dv/dt।"},{"text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।","why":"∫v dt।"},{"text":"সমবেগে x–t লেখ একটি সরলরেখা।","why":"ঢাল ধ্রুব।"},{"text":"সমত্বরণে v–t লেখ সরলরেখা।","why":"v = u + at।"}],"false":[{"text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।","why":"x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।"},{"text":"v–t লেখের ঢাল সরণ দেয়।","why":"ঢাল ত্বরণ।"},{"text":"সমত্বরণে x–t লেখ সরলরেখা।","why":"প্যারাবোলা।"},{"text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।","why":"স্থির আছে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"b","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"c","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"d","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ∫v dt।

অন্যগুলো কেন নয়:
- **ক:** False: স্থির আছে।
- **খ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **গ:** False: ঢাল ত্বরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"b","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"c","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"d","text":"সমত্বরণে v–t লেখ সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: v = u + at।

অন্যগুলো কেন নয়:
- **ক:** False: স্থির আছে।
- **খ:** False: ঢাল ত্বরণ।
- **গ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"b","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"c","text":"v–t লেখের ঢাল ত্বরণ নির্দেশ করে।"},{"key":"d","text":"সমত্বরণে x–t লেখ সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্যারাবোলা।

অন্যগুলো কেন নয়:
- **ক:** True: v = u + at।
- **খ:** True: ∫v dt।
- **গ:** True: dv/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"b","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"c","text":"সমবেগে x–t লেখ একটি সরলরেখা।"},{"key":"d","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।

অন্যগুলো কেন নয়:
- **ক:** True: dx/dt।
- **খ:** True: ∫v dt।
- **গ:** True: ঢাল ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"b","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"c","text":"সমবেগে x–t লেখ একটি সরলরেখা।"},{"key":"d","text":"v–t লেখের ঢাল সরণ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ঢাল ধ্রুব।

অন্যগুলো কেন নয়:
- **ক:** False: প্যারাবোলা।
- **খ:** False: স্থির আছে।
- **ঘ:** False: ঢাল ত্বরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"b","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"c","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"d","text":"সমত্বরণে x–t লেখ সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: v = u + at।

অন্যগুলো কেন নয়:
- **খ:** False: স্থির আছে।
- **গ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"b","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"c","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"d","text":"v–t লেখের ঢাল সরণ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ∫v dt।

অন্যগুলো কেন নয়:
- **ক:** False: প্যারাবোলা।
- **খ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **ঘ:** False: ঢাল ত্বরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"v–t লেখের ঢাল ত্বরণ নির্দেশ করে।"},{"key":"b","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"c","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"d","text":"সমবেগে x–t লেখ একটি সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।

অন্যগুলো কেন নয়:
- **ক:** True: dv/dt।
- **গ:** True: dx/dt।
- **ঘ:** True: ঢাল ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"b","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"c","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"d","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: dx/dt।

অন্যগুলো কেন নয়:
- **ক:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **গ:** False: ঢাল ত্বরণ।
- **ঘ:** False: স্থির আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"b","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"c","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"d","text":"সমত্বরণে x–t লেখ সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: dx/dt।

অন্যগুলো কেন নয়:
- **খ:** False: ঢাল ত্বরণ।
- **গ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"b","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"c","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"d","text":"সমবেগে x–t লেখ একটি সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: স্থির আছে।

অন্যগুলো কেন নয়:
- **ক:** True: ∫v dt।
- **খ:** True: v = u + at।
- **ঘ:** True: ঢাল ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"b","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"c","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"d","text":"সমবেগে x–t লেখ একটি সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: স্থির আছে।

অন্যগুলো কেন নয়:
- **ক:** True: ∫v dt।
- **খ:** True: dx/dt।
- **ঘ:** True: ঢাল ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমবেগে x–t লেখ একটি সরলরেখা।"},{"key":"b","text":"v–t লেখের নিচের ক্ষেত্রফল সরণ দেয়।"},{"key":"c","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"d","text":"সমত্বরণে x–t লেখ সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্যারাবোলা।

অন্যগুলো কেন নয়:
- **ক:** True: ঢাল ধ্রুব।
- **খ:** True: ∫v dt।
- **গ:** True: dx/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"b","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"c","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"d","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: v = u + at।

অন্যগুলো কেন নয়:
- **ক:** False: প্যারাবোলা।
- **খ:** False: ঢাল ত্বরণ।
- **ঘ:** False: স্থির আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"b","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"c","text":"x–t লেখ সময় অক্ষের সমান্তরাল হলে বস্তু সমবেগে চলছে।"},{"key":"d","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: v = u + at।

অন্যগুলো কেন নয়:
- **ক:** False: প্যারাবোলা।
- **গ:** False: স্থির আছে।
- **ঘ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমবেগে x–t লেখ একটি সরলরেখা।"},{"key":"b","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"c","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"d","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ঢাল ত্বরণ।

অন্যগুলো কেন নয়:
- **ক:** True: ঢাল ধ্রুব।
- **গ:** True: v = u + at।
- **ঘ:** True: dx/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"v–t লেখের ঢাল ত্বরণ নির্দেশ করে।"},{"key":"b","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"c","text":"সমবেগে x–t লেখ একটি সরলরেখা।"},{"key":"d","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ঢাল ত্বরণ।

অন্যগুলো কেন নয়:
- **ক:** True: dv/dt।
- **গ:** True: ঢাল ধ্রুব।
- **ঘ:** True: dx/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"v–t লেখের ঢাল সরণ দেয়।"},{"key":"b","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"c","text":"সমত্বরণে v–t লেখ সরলরেখা।"},{"key":"d","text":"সমবেগে x–t লেখ একটি সরলরেখা।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: ঢাল ত্বরণ।

অন্যগুলো কেন নয়:
- **খ:** True: dx/dt।
- **গ:** True: v = u + at।
- **ঘ:** True: ঢাল ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"b","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"c","text":"v–t লেখের ঢাল ত্বরণ নির্দেশ করে।"},{"key":"d","text":"v–t লেখের ঢাল সরণ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: dv/dt।

অন্যগুলো কেন নয়:
- **ক:** False: প্যারাবোলা।
- **খ:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **ঘ:** False: ঢাল ত্বরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"x–t লেখের নিচের ক্ষেত্রফল বেগ দেয়।"},{"key":"b","text":"সমত্বরণে x–t লেখ সরলরেখা।"},{"key":"c","text":"x–t লেখের ঢাল বেগ নির্দেশ করে।"},{"key":"d","text":"v–t লেখের ঢাল সরণ দেয়।"}]$j$::jsonb, 'engine:HP1.3.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$গতির লেখচিত্র সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.3.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: dx/dt।

অন্যগুলো কেন নয়:
- **ক:** False: x–t এর ক্ষেত্রফলের অর্থ নেই; ঢাল বেগ।
- **খ:** False: প্যারাবোলা।
- **ঘ:** False: ঢাল ত্বরণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.4.t001', pg_temp.tid('phy1', 3, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.4.t001","topic":4,"level":2,"vars":{"v":{"set":[10,20,30]},"t1":{"set":[2,4,5]},"t2":{"set":[6,8,10]}},"derived":{"s":"v*t1/2+v*(t2-t1)"},"variants":[{"stems":["একটি গাড়ি স্থির অবস্থা থেকে {t1} s এ সমত্বরণে {v} m/s বেগ পায়, তারপর {t2} s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?"],"answer":"s","unit":"m","format":"auto","distractors":[{"expr":"v*t2","why":"প্রথম অংশ ত্রিভুজ — অর্ধেক।"},{"expr":"v*t2/2","why":"শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।"},{"expr":"v*(t2-t1)","why":"ত্রিভুজ অংশও যোগ করো।"}],"solution":["ক্ষেত্রফল = ত্রিভুজ + আয়ত।","= ½×{t1}×{v} + {v}×{=t2-t1} = {s} m।"]}],"concept":["v–t লেখের ক্ষেত্রফল = সরণ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 m"},{"key":"b","text":"40 m"},{"key":"c","text":"120 m"},{"key":"d","text":"80 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×4×20 + 20×2 = 80 m।

অন্যগুলো কেন নয়:
- **ক:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **খ:** ত্রিভুজ অংশও যোগ করো।
- **গ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"210 m"},{"key":"b","text":"120 m"},{"key":"c","text":"180 m"},{"key":"d","text":"240 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×2×30 + 30×6 = 210 m।

অন্যগুলো কেন নয়:
- **খ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **গ:** ত্রিভুজ অংশও যোগ করো।
- **ঘ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240 m"},{"key":"b","text":"210 m"},{"key":"c","text":"120 m"},{"key":"d","text":"180 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×2×30 + 30×6 = 210 m।

অন্যগুলো কেন নয়:
- **ক:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **গ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **ঘ:** ত্রিভুজ অংশও যোগ করো।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 10 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 m"},{"key":"b","text":"30 m"},{"key":"c","text":"55 m"},{"key":"d","text":"40 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 10 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×5×10 + 10×3 = 55 m।

অন্যগুলো কেন নয়:
- **ক:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **খ:** ত্রিভুজ অংশও যোগ করো।
- **ঘ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 m"},{"key":"b","text":"160 m"},{"key":"c","text":"110 m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×5×20 + 20×3 = 110 m।

অন্যগুলো কেন নয়:
- **ক:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **খ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **ঘ:** ত্রিভুজ অংশও যোগ করো।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240 m"},{"key":"b","text":"160 m"},{"key":"c","text":"120 m"},{"key":"d","text":"80 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×4×20 + 20×4 = 120 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **ঘ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 m"},{"key":"b","text":"120 m"},{"key":"c","text":"80 m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 4 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×4×20 + 20×2 = 80 m।

অন্যগুলো কেন নয়:
- **ক:** ত্রিভুজ অংশও যোগ করো।
- **খ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **ঘ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 10 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 m"},{"key":"b","text":"30 m"},{"key":"c","text":"40 m"},{"key":"d","text":"50 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 10 m/s বেগ পায়, তারপর 6 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×2×10 + 10×4 = 50 m।

অন্যগুলো কেন নয়:
- **ক:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **খ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **গ:** ত্রিভুজ অংশও যোগ করো।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 m"},{"key":"b","text":"80 m"},{"key":"c","text":"160 m"},{"key":"d","text":"110 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 5 s এ সমত্বরণে 20 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×5×20 + 20×3 = 110 m।

অন্যগুলো কেন নয়:
- **ক:** ত্রিভুজ অংশও যোগ করো।
- **খ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।
- **গ:** প্রথম অংশ ত্রিভুজ — অর্ধেক।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240 m"},{"key":"b","text":"180 m"},{"key":"c","text":"120 m"},{"key":"d","text":"210 m"}]$j$::jsonb, 'engine:HP1.3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 4) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ি স্থির অবস্থা থেকে 2 s এ সমত্বরণে 30 m/s বেগ পায়, তারপর 8 s পর্যন্ত সমবেগে চলে। v–t লেখ থেকে মোট সরণ কত?$j$ and x.source_note = 'engine:HP1.3.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ক্ষেত্রফল = ত্রিভুজ + আয়ত।
= ½×2×30 + 30×6 = 210 m।

অন্যগুলো কেন নয়:
- **ক:** প্রথম অংশ ত্রিভুজ — অর্ধেক।
- **খ:** ত্রিভুজ অংশও যোগ করো।
- **গ:** শুধু প্রথম অংশ ত্রিভুজ, বাকিটা আয়ত।

> v–t লেখের ক্ষেত্রফল = সরণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.5.t001', pg_temp.tid('phy1', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.5.t001","topic":5,"level":2,"contexts":[{"u":19.6,"th":30,"s":"\\dfrac{1}{2}","c":"\\dfrac{\\sqrt{3}}{2}","T":2,"H":4.9,"R":"19.6\\sqrt{3}"},{"u":39.2,"th":30,"s":"\\dfrac{1}{2}","c":"\\dfrac{\\sqrt{3}}{2}","T":4,"H":19.6,"R":"78.4\\sqrt{3}"},{"u":58.8,"th":30,"s":"\\dfrac{1}{2}","c":"\\dfrac{\\sqrt{3}}{2}","T":6,"H":44.1,"R":"176.4\\sqrt{3}"}],"variants":[{"stems":["একটি বস্তুকে ভূমির সাথে {th}° কোণে {u} m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)"],"answer":"T","unit":"s","format":"auto","distractors":[{"expr":"T/2","why":"এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।"},{"expr":"2*T","why":"T = 2u sinθ/g।"},{"expr":"T+3","why":"T = 2u sinθ/g আবার হিসাব করো।"}],"solution":["T = 2u sinθ/g = 2×{u}×${s}$/9.8।","= {T} s।"]},{"stems":["একটি বস্তুকে ভূমির সাথে {th}° কোণে {u} m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)"],"answer":"H","unit":"m","format":"auto","distractors":[{"expr":"2*H","why":"H = u²sin²θ/2g।"},{"expr":"H/2","why":"H = u²sin²θ/2g — আবার হিসাব করো।"},{"expr":"u*u/19.6","why":"এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।"}],"solution":["H = u²sin²θ/(2g)।","= {H} m।"]}],"concept":["T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"2.45 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **খ:** H = u²sin²θ/2g — আবার হিসাব করো।
- **গ:** H = u²sin²θ/2g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"78.4 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 19.6 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²sin²θ/2g — আবার হিসাব করো।
- **খ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **ঘ:** H = u²sin²θ/2g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 s"},{"key":"b","text":"7 s"},{"key":"c","text":"2 s"},{"key":"d","text":"4 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sinθ/g = 2×39.2×$\dfrac{1}{2}$/9.8।
= 4 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g।
- **খ:** T = 2u sinθ/g আবার হিসাব করো।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 s"},{"key":"b","text":"6 s"},{"key":"c","text":"3 s"},{"key":"d","text":"12 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g আবার হিসাব করো।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** T = 2u sinθ/g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"4.9 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"2.45 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²sin²θ/2g।
- **গ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **ঘ:** H = u²sin²θ/2g — আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.9 m"},{"key":"b","text":"2.45 m"},{"key":"c","text":"19.6 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 4.9 m।

অন্যগুলো কেন নয়:
- **খ:** H = u²sin²θ/2g — আবার হিসাব করো।
- **গ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **ঘ:** H = u²sin²θ/2g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8 m"},{"key":"b","text":"4.9 m"},{"key":"c","text":"2.45 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²sin²θ/2g।
- **গ:** H = u²sin²θ/2g — আবার হিসাব করো।
- **ঘ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"4 s"},{"key":"c","text":"1 s"},{"key":"d","text":"5 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2u sinθ/g = 2×19.6×$\dfrac{1}{2}$/9.8।
= 2 s।

অন্যগুলো কেন নয়:
- **খ:** T = 2u sinθ/g।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** T = 2u sinθ/g আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 s"},{"key":"b","text":"4 s"},{"key":"c","text":"2 s"},{"key":"d","text":"7 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×39.2×$\dfrac{1}{2}$/9.8।
= 4 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** T = 2u sinθ/g আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"2.45 m"},{"key":"c","text":"4.9 m"},{"key":"d","text":"9.8 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 4.9 m।

অন্যগুলো কেন নয়:
- **ক:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **খ:** H = u²sin²θ/2g — আবার হিসাব করো।
- **ঘ:** H = u²sin²θ/2g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"4 s"},{"key":"c","text":"7 s"},{"key":"d","text":"8 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×39.2×$\dfrac{1}{2}$/9.8।
= 4 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **গ:** T = 2u sinθ/g আবার হিসাব করো।
- **ঘ:** T = 2u sinθ/g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"9 s"},{"key":"c","text":"3 s"},{"key":"d","text":"12 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **খ:** T = 2u sinθ/g আবার হিসাব করো।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** T = 2u sinθ/g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9 s"},{"key":"b","text":"12 s"},{"key":"c","text":"3 s"},{"key":"d","text":"6 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g আবার হিসাব করো।
- **খ:** T = 2u sinθ/g।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 s"},{"key":"b","text":"6 s"},{"key":"c","text":"3 s"},{"key":"d","text":"9 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g।
- **গ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **ঘ:** T = 2u sinθ/g আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3 s"},{"key":"b","text":"12 s"},{"key":"c","text":"6 s"},{"key":"d","text":"9 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **খ:** T = 2u sinθ/g।
- **ঘ:** T = 2u sinθ/g আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 s"},{"key":"b","text":"3 s"},{"key":"c","text":"9 s"},{"key":"d","text":"12 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2u sinθ/g = 2×58.8×$\dfrac{1}{2}$/9.8।
= 6 s।

অন্যগুলো কেন নয়:
- **খ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।
- **গ:** T = 2u sinθ/g আবার হিসাব করো।
- **ঘ:** T = 2u sinθ/g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 s"},{"key":"b","text":"2 s"},{"key":"c","text":"4 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 19.6 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×19.6×$\dfrac{1}{2}$/9.8।
= 2 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g আবার হিসাব করো।
- **গ:** T = 2u sinθ/g।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"88.2 m"},{"key":"b","text":"176.4 m"},{"key":"c","text":"22.05 m"},{"key":"d","text":"44.1 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 58.8 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 44.1 m।

অন্যগুলো কেন নয়:
- **ক:** H = u²sin²θ/2g।
- **খ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **গ:** H = u²sin²θ/2g — আবার হিসাব করো।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 s"},{"key":"b","text":"4 s"},{"key":"c","text":"7 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। উড্ডয়নকাল কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2u sinθ/g = 2×39.2×$\dfrac{1}{2}$/9.8।
= 4 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2u sinθ/g।
- **গ:** T = 2u sinθ/g আবার হিসাব করো।
- **ঘ:** এটা সর্বোচ্চ উচ্চতায় পৌঁছানোর সময়।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"78.4 m"},{"key":"c","text":"9.8 m"},{"key":"d","text":"39.2 m"}]$j$::jsonb, 'engine:HP1.3.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুকে ভূমির সাথে 30° কোণে 39.2 m/s বেগে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$H = u²sin²θ/(2g)।
= 19.6 m।

অন্যগুলো কেন নয়:
- **খ:** এটা খাড়া নিক্ষেপের উচ্চতা; sin²θ লাগবে।
- **গ:** H = u²sin²θ/2g — আবার হিসাব করো।
- **ঘ:** H = u²sin²θ/2g।

> T = 2u sinθ/g, H = u²sin²θ/2g, R = u²sin2θ/g।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.5.p001', pg_temp.tid('phy1', 3, 5), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.3.5.p001","topic":5,"level":2,"stems":{"pick_true":["প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)"],"pick_false":["প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।","why":"অনুভূমিকে কোনো বল নেই।"},{"text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।","why":"উল্লম্ব উপাংশ শূন্য।"},{"text":"45° এ নিক্ষেপ করলে পাল্লা সর্বাধিক।","why":"sin 2θ = 1।"},{"text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।","why":"পূরক কোণ।"},{"text":"সর্বত্র ত্বরণ g, খাড়া নিচে।","why":"শুধু অভিকর্ষ।"}],"false":[{"text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।","why":"অনুভূমিক বেগ থাকে।"},{"text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।","why":"ত্বরণ সর্বদা g।"},{"text":"প্রাসের গতিপথ বৃত্তাকার।","why":"প্যারাবোলা।"},{"text":"60° এ পাল্লা 30° এর চেয়ে বেশি।","why":"সমান।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"b","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"c","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্যারাবোলা।

অন্যগুলো কেন নয়:
- **ক:** True: অনুভূমিকে কোনো বল নেই।
- **খ:** True: পূরক কোণ।
- **গ:** True: শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"b","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"c","text":"প্রাসের গতিপথ বৃত্তাকার।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পূরক কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক বেগ থাকে।
- **গ:** False: প্যারাবোলা।
- **ঘ:** False: ত্বরণ সর্বদা g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"b","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"c","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"d","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: উল্লম্ব উপাংশ শূন্য।
- **খ:** True: পূরক কোণ।
- **গ:** True: শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"b","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"c","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্যারাবোলা।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক কোণ।
- **খ:** True: অনুভূমিকে কোনো বল নেই।
- **গ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"c","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: পূরক কোণ।

অন্যগুলো কেন নয়:
- **খ:** False: ত্বরণ সর্বদা g।
- **গ:** False: অনুভূমিক বেগ থাকে।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"c","text":"প্রাসের গতিপথ বৃত্তাকার।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: ত্বরণ সর্বদা g।
- **খ:** False: অনুভূমিক বেগ থাকে।
- **গ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"c","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শুধু অভিকর্ষ।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক বেগ থাকে।
- **খ:** False: ত্বরণ সর্বদা g।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"b","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"c","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শুধু অভিকর্ষ।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক বেগ থাকে।
- **গ:** False: সমান।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"},{"key":"b","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"c","text":"প্রাসের গতিপথ বৃত্তাকার।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: অনুভূমিকে কোনো বল নেই।

অন্যগুলো কেন নয়:
- **ক:** False: সমান।
- **গ:** False: প্যারাবোলা।
- **ঘ:** False: ত্বরণ সর্বদা g।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"b","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"c","text":"প্রাসের গতিপথ বৃত্তাকার।"},{"key":"d","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: পূরক কোণ।

অন্যগুলো কেন নয়:
- **ক:** False: ত্বরণ সর্বদা g।
- **গ:** False: প্যারাবোলা।
- **ঘ:** False: সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"b","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"},{"key":"c","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: অনুভূমিকে কোনো বল নেই।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক বেগ থাকে।
- **খ:** False: সমান।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"b","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"c","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: প্যারাবোলা।

অন্যগুলো কেন নয়:
- **ক:** True: শুধু অভিকর্ষ।
- **খ:** True: পূরক কোণ।
- **গ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"c","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"d","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: শুধু অভিকর্ষ।
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: অনুভূমিকে কোনো বল নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"c","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"d","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক কোণ।
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: অনুভূমিকে কোনো বল নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"},{"key":"b","text":"45° এ নিক্ষেপ করলে পাল্লা সর্বাধিক।"},{"key":"c","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **খ:** True: sin 2θ = 1।
- **গ:** True: অনুভূমিকে কোনো বল নেই।
- **ঘ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45° এ নিক্ষেপ করলে পাল্লা সর্বাধিক।"},{"key":"b","text":"অনুভূমিক বেগ সর্বদা ধ্রুব থাকে।"},{"key":"c","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"d","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সমান।

অন্যগুলো কেন নয়:
- **ক:** True: sin 2θ = 1।
- **খ:** True: অনুভূমিকে কোনো বল নেই।
- **গ:** True: উল্লম্ব উপাংশ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60° এ পাল্লা 30° এর চেয়ে বেশি।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"c","text":"প্রাসের গতিপথ বৃত্তাকার।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: সমান।
- **খ:** False: ত্বরণ সর্বদা g।
- **গ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"b","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"c","text":"45° এ নিক্ষেপ করলে পাল্লা সর্বাধিক।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ত্বরণ সর্বদা g।

অন্যগুলো কেন নয়:
- **ক:** True: উল্লম্ব উপাংশ শূন্য।
- **খ:** True: শুধু অভিকর্ষ।
- **গ:** True: sin 2θ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে ত্বরণ শূন্য।"},{"key":"c","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"d","text":"প্রাসের গতিপথ বৃত্তাকার।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক? (বায়ুর বাধা উপেক্ষণীয়)$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: উল্লম্ব উপাংশ শূন্য।

অন্যগুলো কেন নয়:
- **ক:** False: অনুভূমিক বেগ থাকে।
- **খ:** False: ত্বরণ সর্বদা g।
- **ঘ:** False: প্যারাবোলা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30° ও 60° এ একই বেগে নিক্ষেপ করলে পাল্লা সমান।"},{"key":"b","text":"সর্বোচ্চ বিন্দুতে বেগ অনুভূমিক।"},{"key":"c","text":"সর্বত্র ত্বরণ g, খাড়া নিচে।"},{"key":"d","text":"সর্বোচ্চ বিন্দুতে বেগ শূন্য।"}]$j$::jsonb, 'engine:HP1.3.5.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$প্রাসের গতি সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.3.5.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: অনুভূমিক বেগ থাকে।

অন্যগুলো কেন নয়:
- **ক:** True: পূরক কোণ।
- **খ:** True: উল্লম্ব উপাংশ শূন্য।
- **গ:** True: শুধু অভিকর্ষ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.5.t002', pg_temp.tid('phy1', 3, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.5.t002","topic":5,"level":2,"vars":{"h":{"set":[4.9,19.6,44.1,78.4]},"v":{"set":[5,10,15,20]}},"derived":{"t":"sqrt(h/4.9)"},"variants":[{"stems":["{h} m উঁচু ছাদ থেকে একটি বল {v} m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)"],"answer":"v*t","unit":"m","format":"auto","distractors":[{"expr":"v*t*2","why":"পড়ার সময় t = √(2h/g) = {t} s।"},{"expr":"h","why":"x = v × t।"},{"expr":"v*h/9.8","why":"আগে সময় বের করো: h = ½gt²।"}],"solution":["t = √(2h/g) = √({h}/4.9) = {t} s।","x = {v} × {t} = {=v*t} m।"]}],"concept":["অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.9 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"40 m"},{"key":"c","text":"10 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$4.9 m উঁচু ছাদ থেকে একটি বল 20 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = √(2h/g) = √(4.9/4.9) = 1 s।
x = 20 × 1 = 20 m।

অন্যগুলো কেন নয়:
- **খ:** পড়ার সময় t = √(2h/g) = 1 s।
- **গ:** আগে সময় বের করো: h = ½gt²।
- **ঘ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.9 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"10 m"},{"key":"c","text":"4.9 m"},{"key":"d","text":"5 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$4.9 m উঁচু ছাদ থেকে একটি বল 10 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = √(2h/g) = √(4.9/4.9) = 1 s।
x = 10 × 1 = 10 m।

অন্যগুলো কেন নয়:
- **ক:** পড়ার সময় t = √(2h/g) = 1 s।
- **গ:** x = v × t।
- **ঘ:** আগে সময় বের করো: h = ½gt²।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.9 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 m"},{"key":"b","text":"7.5 m"},{"key":"c","text":"15 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$4.9 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = √(2h/g) = √(4.9/4.9) = 1 s।
x = 15 × 1 = 15 m।

অন্যগুলো কেন নয়:
- **ক:** পড়ার সময় t = √(2h/g) = 1 s।
- **খ:** আগে সময় বের করো: h = ½gt²।
- **ঘ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.9 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.5 m"},{"key":"b","text":"5 m"},{"key":"c","text":"10 m"},{"key":"d","text":"4.9 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$4.9 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = √(2h/g) = √(4.9/4.9) = 1 s।
x = 5 × 1 = 5 m।

অন্যগুলো কেন নয়:
- **ক:** আগে সময় বের করো: h = ½gt²।
- **গ:** পড়ার সময় t = √(2h/g) = 1 s।
- **ঘ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$44.1 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"67.5 m"},{"key":"b","text":"45 m"},{"key":"c","text":"90 m"},{"key":"d","text":"44.1 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$44.1 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = √(2h/g) = √(44.1/4.9) = 3 s।
x = 15 × 3 = 45 m।

অন্যগুলো কেন নয়:
- **ক:** আগে সময় বের করো: h = ½gt²।
- **গ:** পড়ার সময় t = √(2h/g) = 3 s।
- **ঘ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$19.6 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"19.6 m"},{"key":"b","text":"5 m"},{"key":"c","text":"20 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$19.6 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$t = √(2h/g) = √(19.6/4.9) = 2 s।
x = 5 × 2 = 10 m।

অন্যগুলো কেন নয়:
- **ক:** x = v × t।
- **খ:** A common slip value — recheck each step.
- **গ:** পড়ার সময় t = √(2h/g) = 2 s।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$19.6 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"10 m"},{"key":"c","text":"5 m"},{"key":"d","text":"19.6 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$19.6 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = √(2h/g) = √(19.6/4.9) = 2 s।
x = 5 × 2 = 10 m।

অন্যগুলো কেন নয়:
- **ক:** পড়ার সময় t = √(2h/g) = 2 s।
- **গ:** A common slip value — recheck each step.
- **ঘ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$44.1 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 m"},{"key":"b","text":"44.1 m"},{"key":"c","text":"90 m"},{"key":"d","text":"67.5 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$44.1 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = √(2h/g) = √(44.1/4.9) = 3 s।
x = 15 × 3 = 45 m।

অন্যগুলো কেন নয়:
- **খ:** x = v × t।
- **গ:** পড়ার সময় t = √(2h/g) = 3 s।
- **ঘ:** আগে সময় বের করো: h = ½gt²।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$78.4 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 m"},{"key":"b","text":"60 m"},{"key":"c","text":"78.4 m"},{"key":"d","text":"120 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$78.4 m উঁচু ছাদ থেকে একটি বল 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = √(2h/g) = √(78.4/4.9) = 4 s।
x = 15 × 4 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** x = v × t।
- **ঘ:** পড়ার সময় t = √(2h/g) = 4 s।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$78.4 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"40 m"},{"key":"c","text":"78.4 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:HP1.3.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 5) and not exists (select 1 from questions x where x.body = $j$78.4 m উঁচু ছাদ থেকে একটি বল 5 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। ছাদের পাদদেশ থেকে কত দূরে পড়বে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.3.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$t = √(2h/g) = √(78.4/4.9) = 4 s।
x = 5 × 4 = 20 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পড়ার সময় t = √(2h/g) = 4 s।
- **গ:** x = v × t।

> অনুভূমিক নিক্ষেপ: পড়ার সময় অনুভূমিক বেগের ওপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.6.t001', pg_temp.tid('phy1', 3, 6), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.3.6.t001","topic":6,"level":1,"vars":{"v":{"set":[2,4,5,6,10]},"r":{"set":[1,2,4,5,10]}},"variants":[{"stems":["একটি কণা {r} m ব্যাসার্ধের বৃত্তপথে {v} m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?"],"answer":"v*v/r","unit":"m/s²","format":"auto","distractors":[{"expr":"v/r","why":"এটা কৌণিক বেগ ω।"},{"expr":"v*v*r","why":"a = v²/r।"},{"expr":"0","why":"দিক বদলায় → ত্বরণ আছে।"}],"solution":["a = v²/r = {=v*v}/{r} = {=v*v/r} m/s²।"]},{"stems":["একটি কণা {r} m ব্যাসার্ধের বৃত্তপথে {v} m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?"],"answer":"v/r","unit":"rad/s","format":"auto","distractors":[{"expr":"v*r","why":"v = ωr → ω = v/r।"},{"expr":"v*v/r","why":"এটা কেন্দ্রমুখী ত্বরণ।"},{"expr":"r/v","why":"ω = v/r।"}],"solution":["ω = v/r = {v}/{r} = {=v/r} rad/s।"]}],"concept":["v = ωr, a = v²/r = ω²r।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"8 rad/s"},{"key":"d","text":"0.5 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = v/r = 2/4 = 0.5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** এটা কেন্দ্রমুখী ত্বরণ।
- **খ:** ω = v/r।
- **গ:** v = ωr → ω = v/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 5 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 rad/s"},{"key":"b","text":"0.8 rad/s"},{"key":"c","text":"6.25 rad/s"},{"key":"d","text":"1.25 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 5 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = v/r = 5/4 = 1.25 rad/s।

অন্যগুলো কেন নয়:
- **ক:** v = ωr → ω = v/r।
- **খ:** ω = v/r।
- **গ:** এটা কেন্দ্রমুখী ত্বরণ।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"40 rad/s"},{"key":"b","text":"0.4 rad/s"},{"key":"c","text":"2.5 rad/s"},{"key":"d","text":"25 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 4 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = v/r = 10/4 = 2.5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** v = ωr → ω = v/r।
- **খ:** ω = v/r।
- **ঘ:** এটা কেন্দ্রমুখী ত্বরণ।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 m/s²"},{"key":"b","text":"50 m/s²"},{"key":"c","text":"0 m/s²"},{"key":"d","text":"200 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = v²/r = 100/2 = 50 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক বেগ ω।
- **গ:** দিক বদলায় → ত্বরণ আছে।
- **ঘ:** a = v²/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20 m/s²"},{"key":"b","text":"0 m/s²"},{"key":"c","text":"2 m/s²"},{"key":"d","text":"500 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = v²/r = 100/5 = 20 m/s²।

অন্যগুলো কেন নয়:
- **খ:** দিক বদলায় → ত্বরণ আছে।
- **গ:** এটা কৌণিক বেগ ω।
- **ঘ:** a = v²/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 rad/s"},{"key":"b","text":"10 rad/s"},{"key":"c","text":"1 rad/s"},{"key":"d","text":"2 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = v/r = 10/10 = 1 rad/s।

অন্যগুলো কেন নয়:
- **ক:** v = ωr → ω = v/r।
- **খ:** এটা কেন্দ্রমুখী ত্বরণ।
- **ঘ:** A common slip value — recheck each step.

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0 m/s²"},{"key":"b","text":"0.4 m/s²"},{"key":"c","text":"160 m/s²"},{"key":"d","text":"1.6 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = v²/r = 16/10 = 1.6 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দিক বদলায় → ত্বরণ আছে।
- **খ:** এটা কৌণিক বেগ ω।
- **গ:** a = v²/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 m/s²"},{"key":"b","text":"8 m/s²"},{"key":"c","text":"0 m/s²"},{"key":"d","text":"4 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$a = v²/r = 4/1 = 4 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা কৌণিক বেগ ω।
- **খ:** A common slip value — recheck each step.
- **গ:** দিক বদলায় → ত্বরণ আছে।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 5 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.2 rad/s"},{"key":"b","text":"10 rad/s"},{"key":"c","text":"25 rad/s"},{"key":"d","text":"5 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 5 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = v/r = 5/1 = 5 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = v/r।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা কেন্দ্রমুখী ত্বরণ।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 5 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0 m/s²"},{"key":"b","text":"0.8 m/s²"},{"key":"c","text":"20 m/s²"},{"key":"d","text":"0.4 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 5 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = v²/r = 4/5 = 0.8 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দিক বদলায় → ত্বরণ আছে।
- **গ:** a = v²/r।
- **ঘ:** এটা কৌণিক বেগ ω।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10 m/s²"},{"key":"b","text":"0 m/s²"},{"key":"c","text":"1 m/s²"},{"key":"d","text":"1000 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = v²/r = 100/10 = 10 m/s²।

অন্যগুলো কেন নয়:
- **খ:** দিক বদলায় → ত্বরণ আছে।
- **গ:** এটা কৌণিক বেগ ω।
- **ঘ:** a = v²/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8 rad/s"},{"key":"b","text":"0.25 rad/s"},{"key":"c","text":"4 rad/s"},{"key":"d","text":"16 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = v/r = 4/1 = 4 rad/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ω = v/r।
- **ঘ:** এটা কেন্দ্রমুখী ত্বরণ।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8 rad/s"},{"key":"b","text":"4 rad/s"},{"key":"c","text":"0.5 rad/s"},{"key":"d","text":"2 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = v/r = 4/2 = 2 rad/s।

অন্যগুলো কেন নয়:
- **ক:** v = ωr → ω = v/r।
- **খ:** A common slip value — recheck each step.
- **গ:** ω = v/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0 m/s²"},{"key":"b","text":"1000 m/s²"},{"key":"c","text":"10 m/s²"},{"key":"d","text":"1 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = v²/r = 100/10 = 10 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দিক বদলায় → ত্বরণ আছে।
- **খ:** a = v²/r।
- **ঘ:** এটা কৌণিক বেগ ω।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"36 m/s²"},{"key":"b","text":"72 m/s²"},{"key":"c","text":"0 m/s²"},{"key":"d","text":"6 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$a = v²/r = 36/1 = 36 m/s²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** দিক বদলায় → ত্বরণ আছে।
- **ঘ:** এটা কৌণিক বেগ ω।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"32 m/s²"},{"key":"b","text":"8 m/s²"},{"key":"c","text":"0 m/s²"},{"key":"d","text":"2 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 4 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$a = v²/r = 16/2 = 8 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = v²/r।
- **গ:** দিক বদলায় → ত্বরণ আছে।
- **ঘ:** এটা কৌণিক বেগ ω।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.2 rad/s"},{"key":"b","text":"0.4 rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"20 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 2 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = v/r = 2/10 = 0.2 rad/s।

অন্যগুলো কেন নয়:
- **খ:** এটা কেন্দ্রমুখী ত্বরণ।
- **গ:** ω = v/r।
- **ঘ:** v = ωr → ω = v/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"18 rad/s"},{"key":"b","text":"3 rad/s"},{"key":"c","text":"$\\frac{1}{3}$ rad/s"},{"key":"d","text":"12 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 2 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = v/r = 6/2 = 3 rad/s।

অন্যগুলো কেন নয়:
- **ক:** এটা কেন্দ্রমুখী ত্বরণ।
- **গ:** ω = v/r।
- **ঘ:** v = ωr → ω = v/r।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"0.1 rad/s"},{"key":"b","text":"20 rad/s"},{"key":"c","text":"10 rad/s"},{"key":"d","text":"100 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 1 m ব্যাসার্ধের বৃত্তপথে 10 m/s সুষম দ্রুতিতে ঘুরছে। কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = v/r = 10/1 = 10 rad/s।

অন্যগুলো কেন নয়:
- **ক:** ω = v/r।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা কেন্দ্রমুখী ত্বরণ।

> v = ωr, a = v²/r = ω²r।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"360 m/s²"},{"key":"b","text":"0 m/s²"},{"key":"c","text":"3.6 m/s²"},{"key":"d","text":"0.6 m/s²"}]$j$::jsonb, 'engine:HP1.3.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি কণা 10 m ব্যাসার্ধের বৃত্তপথে 6 m/s সুষম দ্রুতিতে ঘুরছে। কেন্দ্রমুখী ত্বরণ কত?$j$ and x.source_note = 'engine:HP1.3.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$a = v²/r = 36/10 = 3.6 m/s²।

অন্যগুলো কেন নয়:
- **ক:** a = v²/r।
- **খ:** দিক বদলায় → ত্বরণ আছে।
- **ঘ:** এটা কৌণিক বেগ ω।

> v = ωr, a = v²/r = ω²r।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.3.6.t002', pg_temp.tid('phy1', 3, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.3.6.t002","topic":6,"level":2,"vars":{"n":{"set":[30,60,120,300,600]}},"variants":[{"stems":["একটি চাকা মিনিটে {n} বার ঘোরে। এর কৌণিক বেগ কত?"],"answer_text":"${=n/30|frac}\\pi$ rad/s","distractors":[{"text":"${=n/60|frac}\\pi$ rad/s","why":"প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।"},{"text":"${=2*n}\\pi$ rad/s","why":"মিনিটকে সেকেন্ডে নাও।"},{"text":"{=n/60|frac} rad/s","why":"এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।"}],"solution":["ω = 2πN/t = 2π × {n}/60।","= {=n/30|frac}π rad/s।"]}],"concept":["ω = 2πf; rpm → rad/s: × 2π/60।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 300 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$10\\pi$ rad/s"},{"key":"b","text":"5 rad/s"},{"key":"c","text":"$600\\pi$ rad/s"},{"key":"d","text":"$5\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 300 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2πN/t = 2π × 300/60।
= 10π rad/s।

অন্যগুলো কেন নয়:
- **খ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **গ:** মিনিটকে সেকেন্ডে নাও।
- **ঘ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 600 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$10\\pi$ rad/s"},{"key":"b","text":"$20\\pi$ rad/s"},{"key":"c","text":"$1200\\pi$ rad/s"},{"key":"d","text":"10 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 600 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2πN/t = 2π × 600/60।
= 20π rad/s।

অন্যগুলো কেন নয়:
- **ক:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **গ:** মিনিটকে সেকেন্ডে নাও।
- **ঘ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4\\pi$ rad/s"},{"key":"b","text":"$2\\pi$ rad/s"},{"key":"c","text":"2 rad/s"},{"key":"d","text":"$240\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 2πN/t = 2π × 120/60।
= 4π rad/s।

অন্যগুলো কেন নয়:
- **খ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **গ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **ঘ:** মিনিটকে সেকেন্ডে নাও।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 300 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$5\\pi$ rad/s"},{"key":"b","text":"$600\\pi$ rad/s"},{"key":"c","text":"5 rad/s"},{"key":"d","text":"$10\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 300 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πN/t = 2π × 300/60।
= 10π rad/s।

অন্যগুলো কেন নয়:
- **ক:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **খ:** মিনিটকে সেকেন্ডে নাও।
- **গ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$240\\pi$ rad/s"},{"key":"b","text":"2 rad/s"},{"key":"c","text":"$4\\pi$ rad/s"},{"key":"d","text":"$2\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πN/t = 2π × 120/60।
= 4π rad/s।

অন্যগুলো কেন নয়:
- **ক:** মিনিটকে সেকেন্ডে নাও।
- **খ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **ঘ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 600 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 rad/s"},{"key":"b","text":"$1200\\pi$ rad/s"},{"key":"c","text":"$10\\pi$ rad/s"},{"key":"d","text":"$20\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 600 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 2πN/t = 2π × 600/60।
= 20π rad/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **খ:** মিনিটকে সেকেন্ডে নাও।
- **গ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 30 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{2}\\pi$ rad/s"},{"key":"b","text":"$\\frac{1}{2}$ rad/s"},{"key":"c","text":"$1\\pi$ rad/s"},{"key":"d","text":"$60\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 30 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πN/t = 2π × 30/60।
= 1π rad/s।

অন্যগুলো কেন নয়:
- **ক:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **খ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **ঘ:** মিনিটকে সেকেন্ডে নাও।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 60 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$120\\pi$ rad/s"},{"key":"b","text":"$2\\pi$ rad/s"},{"key":"c","text":"$1\\pi$ rad/s"},{"key":"d","text":"1 rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 60 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2πN/t = 2π × 60/60।
= 2π rad/s।

অন্যগুলো কেন নয়:
- **ক:** মিনিটকে সেকেন্ডে নাও।
- **গ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **ঘ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 60 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$1\\pi$ rad/s"},{"key":"b","text":"1 rad/s"},{"key":"c","text":"$2\\pi$ rad/s"},{"key":"d","text":"$120\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 60 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 2πN/t = 2π × 60/60।
= 2π rad/s।

অন্যগুলো কেন নয়:
- **ক:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।
- **খ:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **ঘ:** মিনিটকে সেকেন্ডে নাও।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 rad/s"},{"key":"b","text":"$4\\pi$ rad/s"},{"key":"c","text":"$240\\pi$ rad/s"},{"key":"d","text":"$2\\pi$ rad/s"}]$j$::jsonb, 'engine:HP1.3.6.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 3, 6) and not exists (select 1 from questions x where x.body = $j$একটি চাকা মিনিটে 120 বার ঘোরে। এর কৌণিক বেগ কত?$j$ and x.source_note = 'engine:HP1.3.6.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 2πN/t = 2π × 120/60।
= 4π rad/s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রতি সেকেন্ডে ঘূর্ণন সংখ্যা; × 2π।
- **গ:** মিনিটকে সেকেন্ডে নাও।
- **ঘ:** প্রতি ঘূর্ণনে 2π rad: ω = 2πn/60।

> ω = 2πf; rpm → rad/s: × 2π/60।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে যাত্রা শুরু করল। ঠিক একই সময়ে একই স্থান থেকে একটি ট্রাক 20 m/s সমবেগে একই দিকে চলা শুরু করল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি গাড়ি স্থির অবস্থা থেকে 2 m/s² সমত্বরণে যাত্রা শুরু করল। ঠিক একই সময়ে একই স্থান থেকে একটি ট্রাক 20 m/s সমবেগে একই দিকে চলা শুরু করল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সমত্বরণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সমান সময়ে বেগের সমান পরিবর্তন হলে সেই ত্বরণকে সমত্বরণ বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমবেগে চলমান বস্তুর ত্বরণ শূন্য কেন? ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বেগের মান ও দিক কোনোটিই বদলায় না, তাই dv/dt = 0।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কত সময় পর গাড়িটি ট্রাককে ধরে ফেলবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$½×2×t² = 20t → t = 20 s।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ধরার মুহূর্তে কোনটির বেগ বেশি হবে? গাণিতিকভাবে বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গাড়ির বেগ = 2×20 = 40 m/s, ট্রাকের 20 m/s → গাড়ির বেগ দ্বিগুণ; তখন অতিক্রান্ত দূরত্ব 400 m।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$98 m উঁচু একটি টাওয়ারের চূড়া থেকে একটি পাথর ছেড়ে দেওয়া হলো। একই মুহূর্তে টাওয়ারের পাদদেশ থেকে একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$98 m উঁচু একটি টাওয়ারের চূড়া থেকে একটি পাথর ছেড়ে দেওয়া হলো। একই মুহূর্তে টাওয়ারের পাদদেশ থেকে একটি বল 49 m/s বেগে খাড়া উপরে ছোড়া হলো। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মুক্তভাবে পড়ন্ত বস্তুর প্রথম সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্থির অবস্থা থেকে একই উচ্চতা থেকে মুক্তভাবে পড়ন্ত সব বস্তু সমান সময়ে সমান দূরত্ব অতিক্রম করে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$খাড়া উপরে ছোড়া বস্তুর সর্বোচ্চ বিন্দুতে বেগ শূন্য কিন্তু ত্বরণ শূন্য নয় — ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অভিকর্ষ বল সব সময় কাজ করে, তাই ত্বরণ g নিচের দিকে; সর্বোচ্চ বিন্দুতে শুধু বেগ শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কত সময় পর পাথর ও বল মিলিত হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আপেক্ষিক বেগ 49 m/s, আপেক্ষিক ত্বরণ 0 → t = 98/49 = 2 s।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মিলিত হওয়ার বিন্দু টাওয়ারের মাঝ বরাবর কিনা — গাণিতিক যুক্তি দাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পাথর নামে ½×9.8×2² = 19.6 m; ভূমি থেকে উচ্চতা 78.4 m ≠ 49 m → মাঝ বরাবর নয় (মাঝের ওপরে)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন ফুটবলার ভূমির সাথে 30° কোণে 40 m/s বেগে একটি বলে কিক করল। বলটি থেকে 127.3 m দূরে 2.5 m উঁচু একটি গোলপোস্টের ক্রসবার। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন ফুটবলার ভূমির সাথে 30° কোণে 40 m/s বেগে একটি বলে কিক করল। বলটি থেকে 127.3 m দূরে 2.5 m উঁচু একটি গোলপোস্টের ক্রসবার। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$প্রাস কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অনুভূমিকের সাথে তির্যকভাবে নিক্ষিপ্ত বস্তু শুধু অভিকর্ষের প্রভাবে যে পথে চলে তাকে প্রাস বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রাসের গতিপথ প্যারাবোলা কেন? ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = (u cosθ)t, y = (u sinθ)t − ½gt²; t অপসারণে y = ax − bx² আকার → প্যারাবোলা।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বলটির উড্ডয়নকাল ও সর্বোচ্চ উচ্চতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$T = 2u sinθ/g = 4.08 s; H = u²sin²θ/2g = 20.41 m।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বলটি ক্রসবারের ওপর দিয়ে যাবে কি না — যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$x = 127.3 m পৌঁছাতে t = x/(u cosθ) = 3.67 s; তখন y = u sinθ·t − ½gt² = 7.33 m > 2.5 m → বলটি ক্রসবারের ওপর দিয়ে যাবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পাহাড়ের 78.4 m উঁচু খাড়া কিনারা থেকে একটি পাথর 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পাহাড়ের 78.4 m উঁচু খাড়া কিনারা থেকে একটি পাথর 15 m/s বেগে অনুভূমিকভাবে ছোড়া হলো। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উড্ডয়নকাল কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$নিক্ষেপের মুহূর্ত থেকে আবার নিক্ষেপ-তলে পৌঁছাতে যে সময় লাগে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$অনুভূমিকভাবে ছোড়া ও একই উচ্চতা থেকে ছেড়ে দেওয়া দুটি বস্তু একসাথে মাটিতে পড়ে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উভয়েরই উল্লম্ব আদিবেগ শূন্য এবং উল্লম্ব ত্বরণ g; অনুভূমিক বেগ উল্লম্ব গতিকে প্রভাবিত করে না।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাথরটি পাহাড়ের পাদদেশ থেকে কত দূরে পড়বে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$t = √(2h/g) = 4 s; x = 15×4 = 60 m।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ভূমিতে আঘাতের মুহূর্তে বেগের মান ও দিক নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$vₓ = 15, v_y = gt = 39.2 m/s; v = √(15² + 39.2²) = 41.97 m/s; tanα = 39.2/15 = 2.61 (অনুভূমিকের নিচে)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পাথরকে 0.5 m লম্বা সুতায় বেঁধে অনুভূমিক বৃত্তপথে মিনিটে 120 বার ঘোরানো হচ্ছে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পাথরকে 0.5 m লম্বা সুতায় বেঁধে অনুভূমিক বৃত্তপথে মিনিটে 120 বার ঘোরানো হচ্ছে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কৌণিক বেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একক সময়ে কৌণিক সরণকে কৌণিক বেগ বলে (ω = dθ/dt)।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সুষম বৃত্তাকার গতিতে দ্রুতি ধ্রুব হলেও ত্বরণ থাকে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বেগের দিক প্রতি মুহূর্তে বদলায়, তাই কেন্দ্রমুখী ত্বরণ v²/r থাকে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাথরটির রৈখিক বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ω = 2π×120/60 = 4π rad/s; v = ωr = 4π×0.5 = 2π ≈ 6.28 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ঘূর্ণন সংখ্যা দ্বিগুণ করলে কেন্দ্রমুখী ত্বরণ কত গুণ হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$a = ω²r; ω দ্বিগুণ → a চার গুণ: 78.96 m/s² থেকে 315.83 m/s²।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি গাড়ির v–t লেখচিত্রে দেখা যায়: 0 থেকে 4 s এ বেগ 0 থেকে 20 m/s সমহারে বাড়ে, 4 থেকে 10 s এ 20 m/s ধ্রুব থাকে, এবং 10 থেকে 14 s এ সমহারে কমে শূন্য হয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি গাড়ির v–t লেখচিত্রে দেখা যায়: 0 থেকে 4 s এ বেগ 0 থেকে 20 m/s সমহারে বাড়ে, 4 থেকে 10 s এ 20 m/s ধ্রুব থাকে, এবং 10 থেকে 14 s এ সমহারে কমে শূন্য হয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$v–t লেখচিত্রের ঢাল কী নির্দেশ করে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ত্বরণ।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$লেখচিত্রের নিচের ক্ষেত্রফল সরণ নির্দেশ করে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ক্ষুদ্র সময় dt তে সরণ v·dt — এগুলো যোগ করলে ∫v dt = ক্ষেত্রফল।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রথম 4 s ও শেষ 4 s এর ত্বরণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রথমে 20/4 = 5 m/s², শেষে −20/4 = −5 m/s²।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সম্পূর্ণ যাত্রায় গড় বেগ 20 m/s এর অর্ধেকের বেশি কিনা যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সরণ = ½×4×20 + 6×20 + ½×4×20 = 200 m; গড় = 200/14 ≈ 14.29 m/s > 10 m/s → বেশি।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 10 s পর ইঞ্জিন বন্ধ করলে এটি সমমন্দনে আরও 50 m গিয়ে থেমে যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বস্তু 5 m/s আদিবেগ ও 2 m/s² সমত্বরণে চলছে। 10 s পর ইঞ্জিন বন্ধ করলে এটি সমমন্দনে আরও 50 m গিয়ে থেমে যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$মন্দন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সময়ের সাথে বেগ কমতে থাকলে বেগ হ্রাসের হারকে মন্দন বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সমত্বরণে চলা বস্তুর v–t লেখ সরলরেখা কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = u + at সমীকরণটি t এর একঘাত — তাই সরলরেখা, ঢাল a।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দশম সেকেন্ডে বস্তুটি কত দূরত্ব অতিক্রম করে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$s₁₀ = u + ½a(2×10 − 1) = 5 + 19 = 24 m।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মন্দনের মান ত্বরণের মানের চেয়ে বেশি কি না বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$10 s এ v = 5 + 2×10 = 25 m/s; 0 = 25² − 2d×50 → d = 6.25 m/s² > 2 → বেশি।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 3, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি ট্রেন সমান্তরাল লাইনে চলছে। প্রথমটির দৈর্ঘ্য 150 m ও বেগ 72 km/h, দ্বিতীয়টির দৈর্ঘ্য 100 m ও বেগ 54 km/h।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি ট্রেন সমান্তরাল লাইনে চলছে। প্রথমটির দৈর্ঘ্য 150 m ও বেগ 72 km/h, দ্বিতীয়টির দৈর্ঘ্য 100 m ও বেগ 54 km/h।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আপেক্ষিক বেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি বস্তুর সাপেক্ষে অন্য বস্তুর বেগকে আপেক্ষিক বেগ বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চলন্ত ট্রেনের যাত্রীর কাছে পাশের লাইনের ট্রেনটি স্থির মনে হয় কখন? ব্যাখ্যা করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটির বেগ সমান ও একমুখী হলে আপেক্ষিক বেগ শূন্য।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ট্রেন দুটি বিপরীত দিকে চললে একে অপরকে অতিক্রম করতে কত সময় লাগবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আপেক্ষিক বেগ = 72+54 = 126 km/h = 35 m/s; t = (150+100)/35 = 7.14 s।$s$::text), null);
  tid := pg_temp.tid('phy1', 3, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই দিকে চললে অতিক্রমের সময় বিপরীত দিকের সময়ের কত গুণ — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch3') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আপেক্ষিক বেগ = 18 km/h = 5 m/s; t = 50 s → 7 গুণ।$s$::text), null);
end $do$;
