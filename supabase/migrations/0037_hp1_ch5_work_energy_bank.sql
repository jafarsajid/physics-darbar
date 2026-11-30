-- HSC Physics 1st paper ch.5: board-standard engine MCQs (bn) + bank snapshots + board-pattern CQs with answers. Numbers checked by code.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.1.t001', pg_temp.tid('phy1', 5, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.5.1.t001","topic":1,"level":1,"contexts":[{"th":37,"c":0.8,"sn":0.6},{"th":53,"c":0.6,"sn":0.8}],"vars":{"F":{"set":[10,20,40,50]},"s":{"set":[2,4,5,10]}},"variants":[{"stems":["একটি বস্তুর ওপর {F} N বল সরণের সাথে {th}° কোণে ক্রিয়া করে বস্তুটিকে {s} m সরায়। কৃতকাজ কত?"],"answer":"F*s*c","unit":"J","format":"auto","distractors":[{"expr":"F*s","why":"শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।"},{"expr":"F*s*sn","why":"sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।"},{"expr":"F*s*c/2","why":"W = Fs cosθ, ½ নেই।"}],"solution":["W = Fs cosθ = {F}×{s}×{c} (cos {th}° ≈ {c})।","= {=F*s*c} J।"]}],"concept":["W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 20 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64 J"},{"key":"b","text":"48 J"},{"key":"c","text":"24 J"},{"key":"d","text":"80 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 20 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs cosθ = 20×4×0.6 (cos 53° ≈ 0.6)।
= 48 J।

অন্যগুলো কেন নয়:
- **ক:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **গ:** W = Fs cosθ, ½ নেই।
- **ঘ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64 J"},{"key":"b","text":"128 J"},{"key":"c","text":"96 J"},{"key":"d","text":"160 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs cosθ = 40×4×0.8 (cos 37° ≈ 0.8)।
= 128 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs cosθ, ½ নেই।
- **গ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **ঘ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"160 J"},{"key":"b","text":"96 J"},{"key":"c","text":"48 J"},{"key":"d","text":"128 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs cosθ = 40×4×0.6 (cos 53° ≈ 0.6)।
= 96 J।

অন্যগুলো কেন নয়:
- **ক:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **গ:** W = Fs cosθ, ½ নেই।
- **ঘ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"80 J"},{"key":"b","text":"100 J"},{"key":"c","text":"30 J"},{"key":"d","text":"60 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = Fs cosθ = 10×10×0.6 (cos 53° ≈ 0.6)।
= 60 J।

অন্যগুলো কেন নয়:
- **ক:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **খ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **গ:** W = Fs cosθ, ½ নেই।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 50 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"400 J"},{"key":"c","text":"500 J"},{"key":"d","text":"300 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 50 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = Fs cosθ = 50×10×0.8 (cos 37° ≈ 0.8)।
= 400 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs cosθ, ½ নেই।
- **গ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **ঘ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 20 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24 J"},{"key":"b","text":"64 J"},{"key":"c","text":"48 J"},{"key":"d","text":"80 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 20 N বল সরণের সাথে 53° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs cosθ = 20×4×0.6 (cos 53° ≈ 0.6)।
= 48 J।

অন্যগুলো কেন নয়:
- **ক:** W = Fs cosθ, ½ নেই।
- **খ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **ঘ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 5 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"120 J"},{"key":"c","text":"160 J"},{"key":"d","text":"80 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 5 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs cosθ = 40×5×0.8 (cos 37° ≈ 0.8)।
= 160 J।

অন্যগুলো কেন নয়:
- **ক:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **খ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **ঘ:** W = Fs cosθ, ½ নেই।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"400 J"},{"key":"b","text":"160 J"},{"key":"c","text":"320 J"},{"key":"d","text":"240 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 40 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 10 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs cosθ = 40×10×0.8 (cos 37° ≈ 0.8)।
= 320 J।

অন্যগুলো কেন নয়:
- **ক:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **খ:** W = Fs cosθ, ½ নেই।
- **ঘ:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"24 J"},{"key":"b","text":"40 J"},{"key":"c","text":"16 J"},{"key":"d","text":"32 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 4 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = Fs cosθ = 10×4×0.8 (cos 37° ≈ 0.8)।
= 32 J।

অন্যগুলো কেন নয়:
- **ক:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **খ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।
- **গ:** W = Fs cosθ, ½ নেই।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 5 m সরায়। কৃতকাজ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"30 J"},{"key":"b","text":"20 J"},{"key":"c","text":"40 J"},{"key":"d","text":"50 J"}]$j$::jsonb, 'engine:HP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ওপর 10 N বল সরণের সাথে 37° কোণে ক্রিয়া করে বস্তুটিকে 5 m সরায়। কৃতকাজ কত?$j$ and x.source_note = 'engine:HP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = Fs cosθ = 10×5×0.8 (cos 37° ≈ 0.8)।
= 40 J।

অন্যগুলো কেন নয়:
- **ক:** sin নয়, cos θ (θ = বল ও সরণের মধ্যবর্তী কোণ)।
- **খ:** W = Fs cosθ, ½ নেই।
- **ঘ:** শুধু সরণের দিকের উপাংশ কাজ করে: × cosθ।

> W = F·s = Fs cosθ; θ = 90° হলে কাজ শূন্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.1.t002', pg_temp.tid('phy1', 5, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.1.t002","topic":1,"level":2,"vars":{"k":{"set":[100,200,400,500]},"x":{"set":[0.1,0.2,0.05]}},"variants":[{"stems":["{k} N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে {x} m প্রসারিত করতে কত কাজ করতে হবে?"],"answer":"k*x*x/2","unit":"J","format":"auto","distractors":[{"expr":"k*x","why":"বল পরিবর্তনশীল: W = ½kx²।"},{"expr":"k*x*x","why":"গড় বল ½kx, তাই ½।"},{"expr":"k*x/2","why":"x বর্গ হবে।"}],"solution":["W = ∫kx dx = ½kx²।","= ½×{k}×{=x*x} = {=k*x*x/2} J।"]}],"concept":["পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"5 J"},{"key":"d","text":"1 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×100×0.01 = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** বল পরিবর্তনশীল: W = ½kx²।
- **গ:** x বর্গ হবে।
- **ঘ:** গড় বল ½kx, তাই ½।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"10 J"},{"key":"d","text":"5 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×200×$2.5\times10^{-3}$ = 0.25 J।

অন্যগুলো কেন নয়:
- **খ:** গড় বল ½kx, তাই ½।
- **গ:** বল পরিবর্তনশীল: W = ½kx²।
- **ঘ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"2 J"},{"key":"c","text":"4 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×100×0.04 = 2 J।

অন্যগুলো কেন নয়:
- **ক:** x বর্গ হবে।
- **গ:** গড় বল ½kx, তাই ½।
- **ঘ:** বল পরিবর্তনশীল: W = ½kx²।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"4 J"},{"key":"c","text":"10 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×100×0.04 = 2 J।

অন্যগুলো কেন নয়:
- **ক:** বল পরিবর্তনশীল: W = ½kx²।
- **খ:** গড় বল ½kx, তাই ½।
- **গ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"10 J"},{"key":"c","text":"100 J"},{"key":"d","text":"50 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×500×0.04 = 10 J।

অন্যগুলো কেন নয়:
- **ক:** গড় বল ½kx, তাই ½।
- **গ:** বল পরিবর্তনশীল: W = ½kx²।
- **ঘ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 J"},{"key":"b","text":"20 J"},{"key":"c","text":"1 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×400×$2.5\times10^{-3}$ = 0.5 J।

অন্যগুলো কেন নয়:
- **খ:** বল পরিবর্তনশীল: W = ½kx²।
- **গ:** গড় বল ½kx, তাই ½।
- **ঘ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 J"},{"key":"b","text":"4 J"},{"key":"c","text":"40 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.2 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×200×0.04 = 4 J।

অন্যগুলো কেন নয়:
- **ক:** গড় বল ½kx, তাই ½।
- **গ:** বল পরিবর্তনশীল: W = ½kx²।
- **ঘ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"2 J"},{"key":"c","text":"4 J"},{"key":"d","text":"40 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×400×0.01 = 2 J।

অন্যগুলো কেন নয়:
- **ক:** x বর্গ হবে।
- **গ:** গড় বল ½kx, তাই ½।
- **ঘ:** বল পরিবর্তনশীল: W = ½kx²।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"5 J"},{"key":"c","text":"2.5 J"},{"key":"d","text":"25 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×500×0.01 = 2.5 J।

অন্যগুলো কেন নয়:
- **ক:** বল পরিবর্তনশীল: W = ½kx²।
- **খ:** গড় বল ½kx, তাই ½।
- **ঘ:** x বর্গ হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"10 J"},{"key":"d","text":"1 J"}]$j$::jsonb, 'engine:HP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$400 N/m স্প্রিং ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ∫kx dx = ½kx²।
= ½×400×$2.5\times10^{-3}$ = 0.5 J।

অন্যগুলো কেন নয়:
- **ক:** বল পরিবর্তনশীল: W = ½kx²।
- **গ:** x বর্গ হবে।
- **ঘ:** গড় বল ½kx, তাই ½।

> পরিবর্তনশীল বলের কাজ = F–x লেখের ক্ষেত্রফল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.2.t001', pg_temp.tid('phy1', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.2.t001","topic":2,"level":2,"vars":{"m":{"set":[2,4,5,10]},"u":{"set":[2,4,6]},"v":{"set":[8,10,12]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তুর বেগ {u} m/s থেকে {v} m/s করতে কত কাজ করতে হবে?"],"answer":"m*(v*v-u*u)/2","unit":"J","format":"auto","distractors":[{"expr":"m*(v-u)*(v-u)/2","why":"ΔKE = ½m(v² − u²), (v − u)² নয়।"},{"expr":"m*v*v/2","why":"আদি গতিশক্তি বাদ দাও।"},{"expr":"m*(v*v-u*u)","why":"½ লাগবে।"}],"solution":["কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।","= ½×{m}×({=v*v} − {=u*u}) = {=m*(v*v-u*u)/2} J।"]}],"concept":["W_net = ΔKE।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুর বেগ 4 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36 J"},{"key":"b","text":"84 J"},{"key":"c","text":"168 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুর বেগ 4 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×2×(100 − 16) = 84 J।

অন্যগুলো কেন নয়:
- **ক:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **গ:** ½ লাগবে।
- **ঘ:** আদি গতিশক্তি বাদ দাও।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 J"},{"key":"b","text":"56 J"},{"key":"c","text":"128 J"},{"key":"d","text":"112 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×4×(64 − 36) = 56 J।

অন্যগুলো কেন নয়:
- **ক:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **গ:** আদি গতিশক্তি বাদ দাও।
- **ঘ:** ½ লাগবে।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"270 J"},{"key":"b","text":"90 J"},{"key":"c","text":"540 J"},{"key":"d","text":"360 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×5×(144 − 36) = 270 J।

অন্যগুলো কেন নয়:
- **খ:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **গ:** ½ লাগবে।
- **ঘ:** আদি গতিশক্তি বাদ দাও।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"72 J"},{"key":"b","text":"240 J"},{"key":"c","text":"120 J"},{"key":"d","text":"128 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×4×(64 − 4) = 120 J।

অন্যগুলো কেন নয়:
- **ক:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **খ:** ½ লাগবে।
- **ঘ:** আদি গতিশক্তি বাদ দাও।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুর বেগ 4 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"288 J"},{"key":"b","text":"512 J"},{"key":"c","text":"128 J"},{"key":"d","text":"256 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুর বেগ 4 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×4×(144 − 16) = 256 J।

অন্যগুলো কেন নয়:
- **ক:** আদি গতিশক্তি বাদ দাও।
- **খ:** ½ লাগবে।
- **গ:** ΔKE = ½m(v² − u²), (v − u)² নয়।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 J"},{"key":"b","text":"32 J"},{"key":"c","text":"128 J"},{"key":"d","text":"256 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুর বেগ 6 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×4×(100 − 36) = 128 J।

অন্যগুলো কেন নয়:
- **ক:** আদি গতিশক্তি বাদ দাও।
- **খ:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **ঘ:** ½ লাগবে।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"128 J"},{"key":"b","text":"72 J"},{"key":"c","text":"240 J"},{"key":"d","text":"120 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 8 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×4×(64 − 4) = 120 J।

অন্যগুলো কেন নয়:
- **ক:** আদি গতিশক্তি বাদ দাও।
- **খ:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **গ:** ½ লাগবে।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"480 J"},{"key":"b","text":"320 J"},{"key":"c","text":"500 J"},{"key":"d","text":"960 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 10 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×10×(100 − 4) = 480 J।

অন্যগুলো কেন নয়:
- **খ:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **গ:** আদি গতিশক্তি বাদ দাও।
- **ঘ:** ½ লাগবে।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"700 J"},{"key":"b","text":"1400 J"},{"key":"c","text":"500 J"},{"key":"d","text":"720 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×10×(144 − 4) = 700 J।

অন্যগুলো কেন নয়:
- **খ:** ½ লাগবে।
- **গ:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **ঘ:** আদি গতিশক্তি বাদ দাও।

> W_net = ΔKE।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 J"},{"key":"b","text":"700 J"},{"key":"c","text":"360 J"},{"key":"d","text":"350 J"}]$j$::jsonb, 'engine:HP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুর বেগ 2 m/s থেকে 12 m/s করতে কত কাজ করতে হবে?$j$ and x.source_note = 'engine:HP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$কাজ-শক্তি উপপাদ্য: W = ½m(v² − u²)।
= ½×5×(144 − 4) = 350 J।

অন্যগুলো কেন নয়:
- **ক:** ΔKE = ½m(v² − u²), (v − u)² নয়।
- **খ:** ½ লাগবে।
- **গ:** আদি গতিশক্তি বাদ দাও।

> W_net = ΔKE।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.2.t002', pg_temp.tid('phy1', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.2.t002","topic":2,"level":2,"vars":{"k":{"set":[2,3,4]}},"variants":[{"stems":["একটি বস্তুর বেগ {k} গুণ করলে গতিশক্তি কত গুণ হবে?"],"answer":"k*k","format":"int","distractors":[{"expr":"k","why":"KE ∝ v²।"},{"expr":"2*k","why":"বর্গ: {k}² = {=k*k}।"},{"expr":"k*k*k","why":"KE ∝ v², ঘন নয়।"}],"solution":["KE = ½mv² ∝ v²।","{k}² = {=k*k} গুণ।"]},{"stems":["একটি বস্তুর ভরবেগ {k} গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?"],"answer":"k*k","format":"int","distractors":[{"expr":"k","why":"KE = p²/2m ∝ p²।"},{"expr":"2*k","why":"p² অনুপাতে।"},{"expr":"k*k*k","why":"KE ∝ p²।"}],"solution":["KE = p²/2m ∝ p²।","→ {=k*k} গুণ।"]}],"concept":["KE = ½mv² = p²/2m।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"64"},{"key":"c","text":"4"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = ½mv² ∝ v²।
4² = 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** KE ∝ v², ঘন নয়।
- **গ:** KE ∝ v²।
- **ঘ:** বর্গ: 4² = 16।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"64"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$KE = ½mv² ∝ v²।
4² = 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গ: 4² = 16।
- **খ:** KE ∝ v²।
- **গ:** KE ∝ v², ঘন নয়।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** KE ∝ p²।
- **ঘ:** KE = p²/2m ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$KE = ½mv² ∝ v²।
2² = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v², ঘন নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** KE = p²/2m ∝ p²।
- **গ:** A common slip value — recheck each step.
- **ঘ:** KE ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"27"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = ½mv² ∝ v²।
3² = 9 গুণ।

অন্যগুলো কেন নয়:
- **খ:** KE ∝ v², ঘন নয়।
- **গ:** বর্গ: 3² = 9।
- **ঘ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"64"},{"key":"c","text":"16"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$KE = ½mv² ∝ v²।
4² = 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v²।
- **খ:** KE ∝ v², ঘন নয়।
- **ঘ:** বর্গ: 4² = 16।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"64"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** p² অনুপাতে।
- **খ:** KE ∝ p²।
- **গ:** KE = p²/2m ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"4"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** p² অনুপাতে।
- **গ:** KE = p²/2m ∝ p²।
- **ঘ:** KE ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"4"},{"key":"c","text":"8"},{"key":"d","text":"64"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** KE = p²/2m ∝ p²।
- **গ:** p² অনুপাতে।
- **ঘ:** KE ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"27"},{"key":"c","text":"9"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$KE = ½mv² ∝ v²।
3² = 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v²।
- **খ:** KE ∝ v², ঘন নয়।
- **ঘ:** বর্গ: 3² = 9।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"16"},{"key":"c","text":"64"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$KE = ½mv² ∝ v²।
4² = 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** বর্গ: 4² = 16।
- **গ:** KE ∝ v², ঘন নয়।
- **ঘ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = ½mv² ∝ v²।
2² = 4 গুণ।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** KE ∝ v², ঘন নয়।
- **ঘ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"64"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$KE = ½mv² ∝ v²।
4² = 16 গুণ।

অন্যগুলো কেন নয়:
- **খ:** KE ∝ v², ঘন নয়।
- **গ:** বর্গ: 4² = 16।
- **ঘ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"5"},{"key":"c","text":"8"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE = p²/2m ∝ p²।
- **খ:** A common slip value — recheck each step.
- **গ:** KE ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"5"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$KE = ½mv² ∝ v²।
2² = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v², ঘন নয়।
- **খ:** KE ∝ v²।
- **গ:** A common slip value — recheck each step.

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"9"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 3 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$KE = ½mv² ∝ v²।
3² = 9 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v²।
- **খ:** বর্গ: 3² = 9।
- **ঘ:** KE ∝ v², ঘন নয়।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"64"},{"key":"c","text":"16"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** p² অনুপাতে।
- **খ:** KE ∝ p²।
- **ঘ:** KE = p²/2m ∝ p²।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"16"},{"key":"c","text":"64"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 4 গুণ করলে গতিশক্তি কত গুণ হবে (ভর ধ্রুব)?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$KE = p²/2m ∝ p²।
→ 16 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE = p²/2m ∝ p²।
- **গ:** KE ∝ p²।
- **ঘ:** p² অনুপাতে।

> KE = ½mv² = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"5"},{"key":"c","text":"2"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HP1.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর বেগ 2 গুণ করলে গতিশক্তি কত গুণ হবে?$j$ and x.source_note = 'engine:HP1.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$KE = ½mv² ∝ v²।
2² = 4 গুণ।

অন্যগুলো কেন নয়:
- **ক:** KE ∝ v², ঘন নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** KE ∝ v²।

> KE = ½mv² = p²/2m।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.3.t001', pg_temp.tid('phy1', 5, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.5.3.t001","topic":3,"level":1,"vars":{"m":{"set":[2,5,10,20]},"h":{"set":[5,10,20,50]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তুকে {h} m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)"],"answer":"m*9.8*h","unit":"J","format":"auto","distractors":[{"expr":"m*h","why":"g গুণ করো: mgh।"},{"expr":"m*9.8*h/2","why":"বিভব শক্তিতে ½ নেই।"},{"expr":"m*9.8","why":"উচ্চতা গুণ করো।"}],"solution":["ΔU = mgh = {m}×9.8×{h} = {=m*9.8*h} J।"]}],"concept":["অভিকর্ষজ বিভব শক্তি mgh।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"98 J"},{"key":"b","text":"490 J"},{"key":"c","text":"980 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = mgh = 10×9.8×10 = 980 J।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতা গুণ করো।
- **খ:** বিভব শক্তিতে ½ নেই।
- **ঘ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2450 J"},{"key":"b","text":"4900 J"},{"key":"c","text":"500 J"},{"key":"d","text":"98 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔU = mgh = 10×9.8×50 = 4900 J।

অন্যগুলো কেন নয়:
- **ক:** বিভব শক্তিতে ½ নেই।
- **গ:** g গুণ করো: mgh।
- **ঘ:** উচ্চতা গুণ করো।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"49 J"},{"key":"c","text":"490 J"},{"key":"d","text":"980 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুকে 20 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = mgh = 5×9.8×20 = 980 J।

অন্যগুলো কেন নয়:
- **ক:** g গুণ করো: mgh।
- **খ:** উচ্চতা গুণ করো।
- **গ:** বিভব শক্তিতে ½ নেই।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 J"},{"key":"b","text":"1225 J"},{"key":"c","text":"2450 J"},{"key":"d","text":"250 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = mgh = 5×9.8×50 = 2450 J।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতা গুণ করো।
- **খ:** বিভব শক্তিতে ½ নেই।
- **ঘ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"490 J"},{"key":"b","text":"19.6 J"},{"key":"c","text":"980 J"},{"key":"d","text":"100 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুকে 50 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = mgh = 2×9.8×50 = 980 J।

অন্যগুলো কেন নয়:
- **ক:** বিভব শক্তিতে ½ নেই।
- **খ:** উচ্চতা গুণ করো।
- **ঘ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 J"},{"key":"b","text":"19.6 J"},{"key":"c","text":"10 J"},{"key":"d","text":"98 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = mgh = 2×9.8×5 = 98 J।

অন্যগুলো কেন নয়:
- **ক:** বিভব শক্তিতে ½ নেই।
- **খ:** উচ্চতা গুণ করো।
- **গ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"50 J"},{"key":"b","text":"245 J"},{"key":"c","text":"49 J"},{"key":"d","text":"490 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$5 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = mgh = 5×9.8×10 = 490 J।

অন্যগুলো কেন নয়:
- **ক:** g গুণ করো: mgh।
- **খ:** বিভব শক্তিতে ½ নেই।
- **গ:** উচ্চতা গুণ করো।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"490 J"},{"key":"b","text":"98 J"},{"key":"c","text":"100 J"},{"key":"d","text":"980 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$10 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = mgh = 10×9.8×10 = 980 J।

অন্যগুলো কেন নয়:
- **ক:** বিভব শক্তিতে ½ নেই।
- **খ:** উচ্চতা গুণ করো।
- **গ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"980 J"},{"key":"b","text":"196 J"},{"key":"c","text":"200 J"},{"key":"d","text":"1960 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বস্তুকে 10 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔU = mgh = 20×9.8×10 = 1960 J।

অন্যগুলো কেন নয়:
- **ক:** বিভব শক্তিতে ½ নেই।
- **খ:** উচ্চতা গুণ করো।
- **গ:** g গুণ করো: mgh।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"100 J"},{"key":"b","text":"490 J"},{"key":"c","text":"980 J"},{"key":"d","text":"196 J"}]$j$::jsonb, 'engine:HP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$20 kg ভরের একটি বস্তুকে 5 m উঁচুতে তুললে বিভব শক্তি কত বাড়ে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔU = mgh = 20×9.8×5 = 980 J।

অন্যগুলো কেন নয়:
- **ক:** g গুণ করো: mgh।
- **খ:** বিভব শক্তিতে ½ নেই।
- **ঘ:** উচ্চতা গুণ করো।

> অভিকর্ষজ বিভব শক্তি mgh।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.4.t001', pg_temp.tid('phy1', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.4.t001","topic":4,"level":2,"vars":{"h":{"set":[2.5,10,22.5,40,90]}},"variants":[{"stems":["{h} m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)"],"answer":"sqrt(2*9.8*h)","unit":"m/s","format":"dec2","distractors":[{"expr":"sqrt(9.8*h)","why":"mgh = ½mv² → v = √(2gh)।"},{"expr":"2*9.8*h","why":"বর্গমূল নাও।"},{"expr":"9.8*h","why":"v = √(2gh)।"}],"solution":["শক্তির সংরক্ষণ: mgh = ½mv²।","v = √(2×9.8×{h}) = {=sqrt(2*9.8*h)|dec2} m/s (পথের আকারের ওপর নির্ভর করে না)।"]}],"concept":["সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"24.5 m/s"},{"key":"b","text":"49 m/s"},{"key":"c","text":"14 m/s"},{"key":"d","text":"7 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$2.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×2.5) = 7 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** v = √(2gh)।
- **খ:** বর্গমূল নাও।
- **গ:** A common slip value — recheck each step.

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 m/s"},{"key":"b","text":"28 m/s"},{"key":"c","text":"14 m/s"},{"key":"d","text":"98 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$10 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×10) = 14 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** A common slip value — recheck each step.
- **ঘ:** v = √(2gh)।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$22.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"21 m/s"},{"key":"b","text":"441 m/s"},{"key":"c","text":"42 m/s"},{"key":"d","text":"220.5 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$22.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×22.5) = 21 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নাও।
- **গ:** A common slip value — recheck each step.
- **ঘ:** v = √(2gh)।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42 m/s"},{"key":"b","text":"882 m/s"},{"key":"c","text":"1764 m/s"},{"key":"d","text":"84 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×90) = 42 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **খ:** v = √(2gh)।
- **গ:** বর্গমূল নাও।
- **ঘ:** A common slip value — recheck each step.

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56 m/s"},{"key":"b","text":"784 m/s"},{"key":"c","text":"392 m/s"},{"key":"d","text":"28 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×40) = 28 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বর্গমূল নাও।
- **গ:** v = √(2gh)।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14 m/s"},{"key":"b","text":"7 m/s"},{"key":"c","text":"24.5 m/s"},{"key":"d","text":"49 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$2.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×2.5) = 7 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** v = √(2gh)।
- **ঘ:** বর্গমূল নাও।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"882 m/s"},{"key":"b","text":"84 m/s"},{"key":"c","text":"1764 m/s"},{"key":"d","text":"42 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×90) = 42 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** v = √(2gh)।
- **খ:** A common slip value — recheck each step.
- **গ:** বর্গমূল নাও।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1764 m/s"},{"key":"b","text":"42 m/s"},{"key":"c","text":"882 m/s"},{"key":"d","text":"84 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$90 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×90) = 42 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** v = √(2gh)।
- **ঘ:** A common slip value — recheck each step.

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"56 m/s"},{"key":"b","text":"28 m/s"},{"key":"c","text":"392 m/s"},{"key":"d","text":"784 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$40 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×40) = 28 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** v = √(2gh)।
- **ঘ:** বর্গমূল নাও।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$22.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42 m/s"},{"key":"b","text":"21 m/s"},{"key":"c","text":"441 m/s"},{"key":"d","text":"220.5 m/s"}]$j$::jsonb, 'engine:HP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$22.5 m উঁচু ঘর্ষণহীন বাঁকা পথের শীর্ষ থেকে একটি বস্তু স্থির অবস্থা থেকে নামল। তলায় পৌঁছানোর বেগ কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শক্তির সংরক্ষণ: mgh = ½mv²।
v = √(2×9.8×22.5) = 21 m/s (পথের আকারের ওপর নির্ভর করে না)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** বর্গমূল নাও।
- **ঘ:** v = √(2gh)।

> সংরক্ষণশীল বলে যান্ত্রিক শক্তি সংরক্ষিত; পথের ওপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.4.p001', pg_temp.tid('phy1', 5, 4), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.5.4.p001","topic":4,"level":2,"stems":{"pick_true":["সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?"],"pick_false":["কোনটি সঠিক নয়?"]},"true":[{"text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।","why":"কাজ পথের ওপর নির্ভর করে না।"},{"text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।","why":"শুরু ও শেষ একই।"},{"text":"স্প্রিং বল সংরক্ষণশীল।","why":"শক্তি পুরো ফেরত পাওয়া যায়।"},{"text":"ঘর্ষণ বল অসংরক্ষণশীল।","why":"শক্তি তাপে যায়।"}],"false":[{"text":"ঘর্ষণ বল সংরক্ষণশীল।","why":"বদ্ধ পথেও কাজ শূন্য হয় না।"},{"text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।","why":"নির্ভর করে না।"},{"text":"সান্দ্র বল সংরক্ষণশীল।","why":"অসংরক্ষণশীল।"},{"text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।","why":"শূন্য।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"b","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"c","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"d","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** False: নির্ভর করে না।
- **খ:** False: শূন্য।
- **গ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"b","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"সান্দ্র বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শক্তি পুরো ফেরত পাওয়া যায়।

অন্যগুলো কেন নয়:
- **খ:** False: শূন্য।
- **গ:** False: নির্ভর করে না।
- **ঘ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"b","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"ঘর্ষণ বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শুরু ও শেষ একই।

অন্যগুলো কেন নয়:
- **খ:** False: অসংরক্ষণশীল।
- **গ:** False: নির্ভর করে না।
- **ঘ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"b","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"c","text":"ঘর্ষণ বল সংরক্ষণশীল।"},{"key":"d","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** False: অসংরক্ষণশীল।
- **খ:** False: শূন্য।
- **গ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঘর্ষণ বল অসংরক্ষণশীল।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"ঘর্ষণ বল সংরক্ষণশীল।"},{"key":"d","text":"সান্দ্র বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শক্তি তাপে যায়।

অন্যগুলো কেন নয়:
- **খ:** False: নির্ভর করে না।
- **গ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।
- **ঘ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"b","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শুরু ও শেষ একই।

অন্যগুলো কেন নয়:
- **ক:** False: অসংরক্ষণশীল।
- **খ:** False: শূন্য।
- **গ:** False: নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"b","text":"ঘর্ষণ বল অসংরক্ষণশীল।"},{"key":"c","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"d","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** True: কাজ পথের ওপর নির্ভর করে না।
- **খ:** True: শক্তি তাপে যায়।
- **গ:** True: শক্তি পুরো ফেরত পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"d","text":"ঘর্ষণ বল অসংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: শক্তি তাপে যায়।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: নির্ভর করে না।
- **গ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"d","text":"ঘর্ষণ বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: নির্ভর করে না।
- **ঘ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"b","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"ঘর্ষণ বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শক্তি পুরো ফেরত পাওয়া যায়।

অন্যগুলো কেন নয়:
- **খ:** False: শূন্য।
- **গ:** False: নির্ভর করে না।
- **ঘ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"b","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"c","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"d","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: কাজ পথের ওপর নির্ভর করে না।
- **খ:** True: শক্তি পুরো ফেরত পাওয়া যায়।
- **গ:** True: শুরু ও শেষ একই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"ঘর্ষণ বল অসংরক্ষণশীল।"},{"key":"d","text":"ঘর্ষণ বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শক্তি তাপে যায়।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **খ:** False: নির্ভর করে না।
- **ঘ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"ঘর্ষণ বল সংরক্ষণশীল।"},{"key":"d","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **খ:** False: নির্ভর করে না।
- **গ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।
- **ঘ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"b","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"c","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"d","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: শক্তি পুরো ফেরত পাওয়া যায়।
- **খ:** True: শুরু ও শেষ একই।
- **ঘ:** True: কাজ পথের ওপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"b","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"সান্দ্র বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য।
- **গ:** False: নির্ভর করে না।
- **ঘ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ঘর্ষণ বল সংরক্ষণশীল।"},{"key":"b","text":"অভিকর্ষ বল একটি সংরক্ষণশীল বল।"},{"key":"c","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"d","text":"সান্দ্র বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: কাজ পথের ওপর নির্ভর করে না।

অন্যগুলো কেন নয়:
- **ক:** False: বদ্ধ পথেও কাজ শূন্য হয় না।
- **গ:** False: নির্ভর করে না।
- **ঘ:** False: অসংরক্ষণশীল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"b","text":"সংরক্ষণশীল বলের কাজ পথের ওপর নির্ভর করে।"},{"key":"c","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"d","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শুরু ও শেষ একই।

অন্যগুলো কেন নয়:
- **খ:** False: নির্ভর করে না।
- **গ:** False: অসংরক্ষণশীল।
- **ঘ:** False: শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"b","text":"ঘর্ষণ বল অসংরক্ষণশীল।"},{"key":"c","text":"ঘর্ষণ বল সংরক্ষণশীল।"},{"key":"d","text":"স্প্রিং বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: বদ্ধ পথেও কাজ শূন্য হয় না।

অন্যগুলো কেন নয়:
- **ক:** True: শুরু ও শেষ একই।
- **খ:** True: শক্তি তাপে যায়।
- **ঘ:** True: শক্তি পুরো ফেরত পাওয়া যায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সান্দ্র বল সংরক্ষণশীল।"},{"key":"b","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"c","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"},{"key":"d","text":"ঘর্ষণ বল সংরক্ষণশীল।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$সংরক্ষণশীল বল সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: শক্তি পুরো ফেরত পাওয়া যায়।

অন্যগুলো কেন নয়:
- **ক:** False: অসংরক্ষণশীল।
- **গ:** False: শূন্য।
- **ঘ:** False: বদ্ধ পথেও কাজ শূন্য হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্প্রিং বল সংরক্ষণশীল।"},{"key":"b","text":"ঘর্ষণ বল অসংরক্ষণশীল।"},{"key":"c","text":"বদ্ধ পথে সংরক্ষণশীল বলের কৃতকাজ শূন্য।"},{"key":"d","text":"বদ্ধ পথে অভিকর্ষের কাজ অশূন্য।"}]$j$::jsonb, 'engine:HP1.5.4.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.5.4.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: শক্তি পুরো ফেরত পাওয়া যায়।
- **খ:** True: শক্তি তাপে যায়।
- **গ:** True: শুরু ও শেষ একই।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.5.t001', pg_temp.tid('phy1', 5, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.5.t001","topic":5,"level":2,"vars":{"m":{"set":[100,200,500,1000]},"h":{"set":[5,10,20]},"t":{"set":[10,20,50]}},"derived":{"P":"m*9.8*h/t"},"constraints":["nice(P, 'dec1')"],"variants":[{"stems":["একটি পাম্প {t} s এ {m} kg পানি {h} m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)"],"answer":"P","unit":"W","format":"auto","distractors":[{"expr":"m*9.8*h","why":"এটা কাজ; ÷ সময়।"},{"expr":"m*h/t","why":"g গুণ করো।"},{"expr":"P*t/10","why":"P = mgh/t।"}],"solution":["P = mgh/t = {m}×9.8×{h}/{t}।","= {P} W।"]},{"stems":["একটি পাম্প {t} s এ {m} kg পানি {h} m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)"],"answer":"P/0.7","unit":"W","format":"dec1","distractors":[{"expr":"P*0.7","why":"প্রদত্ত > লভ্য: P_in = P_out/η।"},{"expr":"P","why":"এটা লভ্য ক্ষমতা।"},{"expr":"P*1.3","why":"÷ 0.7।"}],"solution":["লভ্য P = {P} W।","প্রদত্ত = {P}/0.7 = {=P/0.7|dec1} W।"]}],"concept":["P = W/t; η = লভ্য/প্রদত্ত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 500 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$9.8\\times10^{4}$ W"},{"key":"b","text":"4900 W"},{"key":"c","text":"1000 W"},{"key":"d","text":"9800 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 500 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = mgh/t = 500×9.8×20/10।
= 9800 W।

অন্যগুলো কেন নয়:
- **ক:** এটা কাজ; ÷ সময়।
- **খ:** A common slip value — recheck each step.
- **গ:** g গুণ করো।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 50 s এ 200 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"196 W"},{"key":"b","text":"280 W"},{"key":"c","text":"137.2 W"},{"key":"d","text":"254.8 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 50 s এ 200 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লভ্য P = 196 W।
প্রদত্ত = 196/0.7 = 280 W।

অন্যগুলো কেন নয়:
- **ক:** এটা লভ্য ক্ষমতা।
- **গ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **ঘ:** ÷ 0.7।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 200 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"637 W"},{"key":"b","text":"343 W"},{"key":"c","text":"700 W"},{"key":"d","text":"490 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 200 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লভ্য P = 490 W।
প্রদত্ত = 490/0.7 = 700 W।

অন্যগুলো কেন নয়:
- **ক:** ÷ 0.7।
- **খ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **ঘ:** এটা লভ্য ক্ষমতা।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 100 kg পানি 20 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1372 W"},{"key":"b","text":"2800 W"},{"key":"c","text":"2548 W"},{"key":"d","text":"1960 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 100 kg পানি 20 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লভ্য P = 1960 W।
প্রদত্ত = 1960/0.7 = 2800 W।

অন্যগুলো কেন নয়:
- **ক:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **গ:** ÷ 0.7।
- **ঘ:** এটা লভ্য ক্ষমতা।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2450 W"},{"key":"b","text":"3185 W"},{"key":"c","text":"3500 W"},{"key":"d","text":"1715 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লভ্য P = 2450 W।
প্রদত্ত = 2450/0.7 = 3500 W।

অন্যগুলো কেন নয়:
- **ক:** এটা লভ্য ক্ষমতা।
- **খ:** ÷ 0.7।
- **ঘ:** প্রদত্ত > লভ্য: P_in = P_out/η।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 200 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 W"},{"key":"b","text":"3920 W"},{"key":"c","text":"1960 W"},{"key":"d","text":"200 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 200 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = mgh/t = 200×9.8×10/10।
= 1960 W।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** g গুণ করো।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 200 kg পানি 10 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1274 W"},{"key":"b","text":"1400 W"},{"key":"c","text":"686 W"},{"key":"d","text":"980 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 200 kg পানি 10 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লভ্য P = 980 W।
প্রদত্ত = 980/0.7 = 1400 W।

অন্যগুলো কেন নয়:
- **ক:** ÷ 0.7।
- **গ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **ঘ:** এটা লভ্য ক্ষমতা।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 500 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$4.9\\times10^{4}$ W"},{"key":"b","text":"4900 W"},{"key":"c","text":"2450 W"},{"key":"d","text":"250 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 500 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = mgh/t = 500×9.8×10/20।
= 2450 W।

অন্যগুলো কেন নয়:
- **ক:** এটা কাজ; ÷ সময়।
- **খ:** P = mgh/t।
- **ঘ:** g গুণ করো।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 50 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"343 W"},{"key":"b","text":"700 W"},{"key":"c","text":"490 W"},{"key":"d","text":"637 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 50 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লভ্য P = 490 W।
প্রদত্ত = 490/0.7 = 700 W।

অন্যগুলো কেন নয়:
- **ক:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **গ:** এটা লভ্য ক্ষমতা।
- **ঘ:** ÷ 0.7।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 500 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 W"},{"key":"b","text":"9800 W"},{"key":"c","text":"$4.9\\times10^{4}$ W"},{"key":"d","text":"4900 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 500 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = mgh/t = 500×9.8×10/10।
= 4900 W।

অন্যগুলো কেন নয়:
- **ক:** g গুণ করো।
- **খ:** A common slip value — recheck each step.
- **গ:** এটা কাজ; ÷ সময়।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1592.5 W"},{"key":"b","text":"857.5 W"},{"key":"c","text":"1225 W"},{"key":"d","text":"1750 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 500 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লভ্য P = 1225 W।
প্রদত্ত = 1225/0.7 = 1750 W।

অন্যগুলো কেন নয়:
- **ক:** ÷ 0.7।
- **খ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **গ:** এটা লভ্য ক্ষমতা।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 100 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"318.5 W"},{"key":"b","text":"245 W"},{"key":"c","text":"171.5 W"},{"key":"d","text":"350 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 100 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লভ্য P = 245 W।
প্রদত্ত = 245/0.7 = 350 W।

অন্যগুলো কেন নয়:
- **ক:** ÷ 0.7।
- **খ:** এটা লভ্য ক্ষমতা।
- **গ:** প্রদত্ত > লভ্য: P_in = P_out/η।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 50 s এ 200 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1960 W"},{"key":"b","text":"784 W"},{"key":"c","text":"40 W"},{"key":"d","text":"392 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 50 s এ 200 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = mgh/t = 200×9.8×10/50।
= 392 W।

অন্যগুলো কেন নয়:
- **ক:** P = mgh/t।
- **খ:** A common slip value — recheck each step.
- **গ:** g গুণ করো।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 100 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 W"},{"key":"b","text":"1960 W"},{"key":"c","text":"100 W"},{"key":"d","text":"490 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 100 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = mgh/t = 100×9.8×20/20।
= 980 W।

অন্যগুলো কেন নয়:
- **খ:** P = mgh/t।
- **গ:** g গুণ করো।
- **ঘ:** A common slip value — recheck each step.

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 100 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3920 W"},{"key":"b","text":"200 W"},{"key":"c","text":"980 W"},{"key":"d","text":"1960 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 100 kg পানি 20 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = mgh/t = 100×9.8×20/10।
= 1960 W।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** g গুণ করো।
- **গ:** A common slip value — recheck each step.

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 100 kg পানি 10 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"700 W"},{"key":"b","text":"637 W"},{"key":"c","text":"343 W"},{"key":"d","text":"490 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 100 kg পানি 10 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লভ্য P = 490 W।
প্রদত্ত = 490/0.7 = 700 W।

অন্যগুলো কেন নয়:
- **খ:** ÷ 0.7।
- **গ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **ঘ:** এটা লভ্য ক্ষমতা।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 20 s এ 100 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 W"},{"key":"b","text":"490 W"},{"key":"c","text":"50 W"},{"key":"d","text":"9800 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 20 s এ 100 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = mgh/t = 100×9.8×10/20।
= 490 W।

অন্যগুলো কেন নয়:
- **ক:** P = mgh/t।
- **গ:** g গুণ করো।
- **ঘ:** এটা কাজ; ÷ সময়।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 100 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"980 W"},{"key":"b","text":"1960 W"},{"key":"c","text":"100 W"},{"key":"d","text":"9800 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 100 kg পানি 10 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = mgh/t = 100×9.8×10/10।
= 980 W।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** g গুণ করো।
- **ঘ:** এটা কাজ; ÷ সময়।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 500 kg পানি 5 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 W"},{"key":"b","text":"2450 W"},{"key":"c","text":"4900 W"},{"key":"d","text":"1225 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 500 kg পানি 5 m উঁচুতে তোলে। পাম্পের ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = mgh/t = 500×9.8×5/10।
= 2450 W।

অন্যগুলো কেন নয়:
- **ক:** g গুণ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 s এ 100 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"490 W"},{"key":"b","text":"343 W"},{"key":"c","text":"700 W"},{"key":"d","text":"637 W"}]$j$::jsonb, 'engine:HP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 s এ 100 kg পানি 5 m উঁচুতে তোলে। কর্মদক্ষতা 70% হলে প্রদত্ত ক্ষমতা কত? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:HP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$লভ্য P = 490 W।
প্রদত্ত = 490/0.7 = 700 W।

অন্যগুলো কেন নয়:
- **ক:** এটা লভ্য ক্ষমতা।
- **খ:** প্রদত্ত > লভ্য: P_in = P_out/η।
- **ঘ:** ÷ 0.7।

> P = W/t; η = লভ্য/প্রদত্ত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.5.5.t002', pg_temp.tid('phy1', 5, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.5.5.t002","topic":5,"level":2,"vars":{"F":{"set":[500,1000,2000,4000]},"v":{"set":[10,20,25,30]}},"variants":[{"stems":["একটি গাড়ির ইঞ্জিন {F} N টানা বল দিয়ে {v} m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?"],"answer":"F*v/1000","unit":"kW","format":"auto","distractors":[{"expr":"F*v","why":"এটা W এ; kW এ ÷ 1000।"},{"expr":"F/v/1000","why":"P = Fv।"},{"expr":"F*v/746","why":"এটা অশ্বক্ষমতা।"}],"solution":["P = Fv = {F}×{v} = {=F*v} W।","= {=F*v/1000} kW।"]}],"concept":["P = Fv।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$3\\times10^{4}$ kW"},{"key":"b","text":"60 kW"},{"key":"c","text":"30 kW"},{"key":"d","text":"15 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = Fv = 1000×30 = $3\times10^{4}$ W।
= 30 kW।

অন্যগুলো কেন নয়:
- **ক:** এটা W এ; kW এ ÷ 1000।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 kW"},{"key":"b","text":"15 kW"},{"key":"c","text":"$3\\times10^{4}$ kW"},{"key":"d","text":"60 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = Fv = 1000×30 = $3\times10^{4}$ W।
= 30 kW।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা W এ; kW এ ÷ 1000।
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.08 kW"},{"key":"b","text":"50 kW"},{"key":"c","text":"$5\\times10^{4}$ kW"},{"key":"d","text":"100 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = Fv = 2000×25 = $5\times10^{4}$ W।
= 50 kW।

অন্যগুলো কেন নয়:
- **ক:** P = Fv।
- **গ:** এটা W এ; kW এ ÷ 1000।
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.08 kW"},{"key":"b","text":"$5\\times10^{4}$ kW"},{"key":"c","text":"50 kW"},{"key":"d","text":"100 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = Fv = 2000×25 = $5\times10^{4}$ W।
= 50 kW।

অন্যগুলো কেন নয়:
- **ক:** P = Fv।
- **খ:** এটা W এ; kW এ ÷ 1000।
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 4000 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 kW"},{"key":"b","text":"$8\\times10^{4}$ kW"},{"key":"c","text":"160 kW"},{"key":"d","text":"0.2 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 4000 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = Fv = 4000×20 = $8\times10^{4}$ W।
= 80 kW।

অন্যগুলো কেন নয়:
- **খ:** এটা W এ; kW এ ÷ 1000।
- **গ:** A common slip value — recheck each step.
- **ঘ:** P = Fv।

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 10 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 kW"},{"key":"b","text":"$2\\times10^{4}$ kW"},{"key":"c","text":"0.2 kW"},{"key":"d","text":"20 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 10 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = Fv = 2000×10 = $2\times10^{4}$ W।
= 20 kW।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা W এ; kW এ ÷ 1000।
- **গ:** P = Fv।

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 500 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 kW"},{"key":"b","text":"$2.5\\times10^{-2}$ kW"},{"key":"c","text":"10000 kW"},{"key":"d","text":"20 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 500 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = Fv = 500×20 = 10000 W।
= 10 kW।

অন্যগুলো কেন নয়:
- **খ:** P = Fv।
- **গ:** এটা W এ; kW এ ÷ 1000।
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$6\\times10^{4}$ kW"},{"key":"b","text":"120 kW"},{"key":"c","text":"30 kW"},{"key":"d","text":"60 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 2000 N টানা বল দিয়ে 30 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = Fv = 2000×30 = $6\times10^{4}$ W।
= 60 kW।

অন্যগুলো কেন নয়:
- **ক:** এটা W এ; kW এ ÷ 1000।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 4000 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$8\\times10^{4}$ kW"},{"key":"b","text":"80 kW"},{"key":"c","text":"0.2 kW"},{"key":"d","text":"160 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 4000 N টানা বল দিয়ে 20 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = Fv = 4000×20 = $8\times10^{4}$ W।
= 80 kW।

অন্যগুলো কেন নয়:
- **ক:** এটা W এ; kW এ ÷ 1000।
- **গ:** P = Fv।
- **ঘ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 kW"},{"key":"b","text":"$2.5\\times10^{4}$ kW"},{"key":"c","text":"50 kW"},{"key":"d","text":"25 kW"}]$j$::jsonb, 'engine:HP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি গাড়ির ইঞ্জিন 1000 N টানা বল দিয়ে 25 m/s সমবেগে গাড়িটি চালায়। ইঞ্জিনের ক্ষমতা কত kW?$j$ and x.source_note = 'engine:HP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = Fv = 1000×25 = $2.5\times10^{4}$ W।
= 25 kW।

অন্যগুলো কেন নয়:
- **ক:** P = Fv।
- **খ:** এটা W এ; kW এ ÷ 1000।
- **গ:** A common slip value — recheck each step.

> P = Fv।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 5, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$2 kg ভরের একটি বল 20 m উঁচু ছাদ থেকে ছেড়ে দেওয়া হলো। মাটিতে লেগে বলটি 5 m উচ্চতা পর্যন্ত লাফিয়ে উঠল। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$2 kg ভরের একটি বল 20 m উঁচু ছাদ থেকে ছেড়ে দেওয়া হলো। মাটিতে লেগে বলটি 5 m উচ্চতা পর্যন্ত লাফিয়ে উঠল। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$শক্তির সংরক্ষণ নীতি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শক্তির সৃষ্টি বা বিনাশ নেই, শুধু এক রূপ থেকে অন্য রূপে রূপান্তর হয়; মোট শক্তি ধ্রুব।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$মুক্তভাবে পড়ন্ত বস্তুর যান্ত্রিক শক্তি সংরক্ষিত থাকে কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শুধু সংরক্ষণশীল অভিকর্ষ বল কাজ করে; বিভব শক্তি যতটা কমে গতিশক্তি ততটা বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$মাটিতে আঘাতের ঠিক আগে বলটির গতিশক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$KE = mgh = 2×9.8×20 = 392 J।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$সংঘর্ষে কত শতাংশ যান্ত্রিক শক্তি হারায় এবং বলটি কত বেগে লাফিয়ে ওঠে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শেষ শক্তি mg×5 = 98 J; ক্ষয় = 294 J = 75%; ওঠার বেগ √(2g×5) = 9.9 m/s।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 5, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিং-বন্দুকের স্প্রিংকে 0.1 m সংকুচিত করে 0.05 kg ভরের একটি গুলি খাড়া উপরে ছোড়া হলো। (g = 9.8 m/s², ঘর্ষণ উপেক্ষণীয়)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$200 N/m স্প্রিং ধ্রুবকের একটি স্প্রিং-বন্দুকের স্প্রিংকে 0.1 m সংকুচিত করে 0.05 kg ভরের একটি গুলি খাড়া উপরে ছোড়া হলো। (g = 9.8 m/s², ঘর্ষণ উপেক্ষণীয়)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$স্প্রিং ধ্রুবক কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একক দৈর্ঘ্য প্রসারণ বা সংকোচনের জন্য প্রয়োজনীয় বল (k = F/x)।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$স্প্রিং প্রসারণে কৃতকাজ ½kx² হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$বল 0 থেকে kx পর্যন্ত রৈখিকভাবে বাড়ে; গড় বল ½kx × সরণ x।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$স্প্রিংয়ে সঞ্চিত বিভব শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$U = ½kx² = ½×200×0.1² = 1 J।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$গুলিটি 2 m উঁচু একটি তাক পর্যন্ত পৌঁছাবে কি না — গাণিতিকভাবে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$½kx² = mgH → H = 1/(0.05×9.8) = 2.04 m > 2 m → পৌঁছাবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 5, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি পানির পাম্প প্রতি মিনিটে 500 kg পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের মোটরের কর্মদক্ষতা 80%। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি পানির পাম্প প্রতি মিনিটে 500 kg পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের মোটরের কর্মদক্ষতা 80%। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ক্ষমতা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কাজ করার হার বা একক সময়ে কৃতকাজকে ক্ষমতা বলে।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কর্মদক্ষতা কখনো 100% হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘর্ষণ, তাপ ও শব্দে কিছু শক্তি অপচয় হয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$পাম্পের লভ্য ক্ষমতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = mgh/t = 500×9.8×15/60 = 1225 W।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$1 hp মোটর দিয়ে কাজটি করা সম্ভব কি না বিশ্লেষণ করো (1 hp = 746 W)।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রয়োজনীয় প্রদত্ত ক্ষমতা = 1225/0.8 = 1531.25 W > 746 W → সম্ভব নয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 5, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$4 kg ভরের একটি ব্লক অনুভূমিক তলে 10 m/s বেগে চলা শুরু করে এবং 8 N ধ্রুব ঘর্ষণ বলের কারণে থেমে যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$4 kg ভরের একটি ব্লক অনুভূমিক তলে 10 m/s বেগে চলা শুরু করে এবং 8 N ধ্রুব ঘর্ষণ বলের কারণে থেমে যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$কাজ-শক্তি উপপাদ্যটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো বস্তুর ওপর লব্ধি বলের কৃতকাজ বস্তুর গতিশক্তির পরিবর্তনের সমান।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ঘর্ষণ বলের কাজ ঋণাত্মক কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘর্ষণ বল সরণের বিপরীতে কাজ করে (θ = 180°, cos 180° = −1)।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ব্লকটি থামার আগে কত দূর যাবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$½mu² = fd → d = 200/8 = 25 m।$s$::text), null);
  tid := pg_temp.tid('phy1', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$আদিবেগ দ্বিগুণ হলে থামার দূরত্ব ও সময় কীভাবে বদলায় — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$d ∝ u² → 4 গুণ (100 m); a = f/m ধ্রুব, t = u/a ∝ u → 2 গুণ (5 s থেকে 10 s)।$s$::text), null);
end $do$;
