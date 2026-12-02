-- HSC Physics 1st paper ch5-10: admission-standard MCQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.1.t001', pg_temp.tid('phy1', 5, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.1.t001","topic":1,"level":3,"vars":{"k":{"set":[100,200,400,500]},"x1":{"set":[0.05,0.1]},"x2":{"set":[0.15,0.2,0.3]}},"variants":[{"stems":["{k} N/m ধ্রুবকের একটি স্প্রিংকে {x1} m প্রসারিত অবস্থা থেকে {x2} m পর্যন্ত টানতে কত J কাজ করতে হবে?"],"answer":"k*(x2*x2 - x1*x1)/2","format":"r2","positive":true,"distractors":[{"expr":"k*(x2 - x1)^2/2","why":"প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।"},{"expr":"k*x2*x2/2","why":"আগের প্রসারণের শক্তি বাদ দিতে হবে।"},{"expr":"k*(x2*x2 - x1*x1)","why":"½ বাদ পড়েছে।"}],"solution":["W = ½k(x₂² − x₁²) = ½×{k}×({x2}² − {x1}²)।","= {=k*(x2*x2 - x1*x1)/2|r2} J।"],"unit":"J"}],"concept":["পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 J"},{"key":"b","text":"8 J"},{"key":"c","text":"4 J"},{"key":"d","text":"9 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×200×(0.3² − 0.1²)।
= 8 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **গ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **ঘ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.75 J"},{"key":"b","text":"2 J"},{"key":"c","text":"1.88 J"},{"key":"d","text":"1.13 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×100×(0.2² − 0.05²)।
= 1.88 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **ঘ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 J"},{"key":"b","text":"16 J"},{"key":"c","text":"8 J"},{"key":"d","text":"18 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$400 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×400×(0.3² − 0.1²)।
= 16 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **গ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **ঘ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.15 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.63 J"},{"key":"b","text":"0.62 J"},{"key":"c","text":"3.12 J"},{"key":"d","text":"6.25 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.15 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×500×(0.15² − 0.1²)।
= 3.12 J।

অন্যগুলো কেন নয়:
- **ক:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **খ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **ঘ:** ½ বাদ পড়েছে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 J"},{"key":"b","text":"22.5 J"},{"key":"c","text":"10 J"},{"key":"d","text":"20 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×500×(0.3² − 0.1²)।
= 20 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **গ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 J"},{"key":"b","text":"20 J"},{"key":"c","text":"22.5 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×500×(0.3² − 0.1²)।
= 20 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **গ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **ঘ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15.63 J"},{"key":"b","text":"21.88 J"},{"key":"c","text":"22.5 J"},{"key":"d","text":"43.75 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.3 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×500×(0.3² − 0.05²)।
= 21.88 J।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **গ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **ঘ:** ½ বাদ পড়েছে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.15 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.25 J"},{"key":"b","text":"0.25 J"},{"key":"c","text":"2.25 J"},{"key":"d","text":"2.5 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.15 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×200×(0.15² − 0.1²)।
= 1.25 J।

অন্যগুলো কেন নয়:
- **খ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **গ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **ঘ:** ½ বাদ পড়েছে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"15 J"},{"key":"b","text":"2.5 J"},{"key":"c","text":"7.5 J"},{"key":"d","text":"10 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$500 N/m ধ্রুবকের একটি স্প্রিংকে 0.1 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×500×(0.2² − 0.1²)।
= 7.5 J।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **ঘ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.25 J"},{"key":"b","text":"3.75 J"},{"key":"c","text":"4 J"},{"key":"d","text":"7.5 J"}]$j$::jsonb, 'engine:AP1.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 N/m ধ্রুবকের একটি স্প্রিংকে 0.05 m প্রসারিত অবস্থা থেকে 0.2 m পর্যন্ত টানতে কত J কাজ করতে হবে?$j$ and x.source_note = 'engine:AP1.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$W = ½k(x₂² − x₁²) = ½×200×(0.2² − 0.05²)।
= 3.75 J।

অন্যগুলো কেন নয়:
- **ক:** প্রসারণের বর্গের পার্থক্য, পার্থক্যের বর্গ নয়।
- **গ:** আগের প্রসারণের শক্তি বাদ দিতে হবে।
- **ঘ:** ½ বাদ পড়েছে।

> পরিবর্তনশীল বলের কাজ = F–x লেখচিত্রের ক্ষেত্রফল (এখানে ট্রাপিজিয়াম)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.3.t001', pg_temp.tid('phy1', 5, 3), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.3.t001","topic":3,"level":4,"vars":{"m":{"set":[0.5,1,2]},"h":{"set":[0.2,0.5,1]},"k":{"set":[500,1000,2000]}},"variants":[{"stems":["{m} kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের ({k} N/m) মাথা থেকে {h} m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)"],"answer":"(m*9.8 + sqrt((m*9.8)^2 + 2*k*m*9.8*h))/k","format":"r2","positive":true,"distractors":[{"expr":"sqrt(2*m*9.8*h/k)","why":"সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।"},{"expr":"m*9.8/k","why":"এটা স্থির অবস্থার সংকোচন।"},{"expr":"(sqrt((m*9.8)^2 + 2*k*m*9.8*h) - m*9.8)/k","why":"ধনাত্মক মূলটি নাও।"}],"solution":["mg(h + x) = ½kx² → ½{k}x² − {=m*9.8|r2}x − {=m*9.8*h|r2} = 0।","x = [mg + √(m²g² + 2kmgh)]/k ≈ {=(m*9.8 + sqrt((m*9.8)^2 + 2*k*m*9.8*h))/k|r2} m।"],"unit":"m"}],"concept":["সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.16 m"},{"key":"b","text":"0.12 m"},{"key":"c","text":"0.02 m"},{"key":"d","text":"0.14 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg(h + x) = ½kx² → ½500x² − 9.8x − 4.9 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.16 m।

অন্যগুলো কেন নয়:
- **খ:** ধনাত্মক মূলটি নাও।
- **গ:** এটা স্থির অবস্থার সংকোচন।
- **ঘ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 m"},{"key":"b","text":"0.05 m"},{"key":"c","text":"0.07 m"},{"key":"d","text":"0.06 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg(h + x) = ½kx² → ½500x² − 4.9x − 0.98 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.07 m।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির অবস্থার সংকোচন।
- **খ:** ধনাত্মক মূলটি নাও।
- **ঘ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.08 m"},{"key":"b","text":"0.15 m"},{"key":"c","text":"0.07 m"},{"key":"d","text":"0.04 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg(h + x) = ½kx² → ½2000x² − 9.8x − 4.9 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.08 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।
- **ঘ:** A common slip value — recheck each step.

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.08 m"},{"key":"b","text":"0.04 m"},{"key":"c","text":"0.07 m"},{"key":"d","text":"0.15 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg(h + x) = ½kx² → ½2000x² − 9.8x − 4.9 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.08 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।
- **ঘ:** A common slip value — recheck each step.

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.07 m"},{"key":"b","text":"0.02 m"},{"key":"c","text":"0.04 m"},{"key":"d","text":"0.03 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg(h + x) = ½kx² → ½2000x² − 4.9x − 0.98 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.03 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (1000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.07 m"},{"key":"b","text":"0.11 m"},{"key":"c","text":"0.09 m"},{"key":"d","text":"0.02 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (1000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$mg(h + x) = ½kx² → ½1000x² − 19.6x − 3.92 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.11 m।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক মূলটি নাও।
- **গ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।
- **ঘ:** এটা স্থির অবস্থার সংকোচন।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 1 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 m"},{"key":"b","text":"0.14 m"},{"key":"c","text":"0.13 m"},{"key":"d","text":"0.15 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (500 N/m) মাথা থেকে 1 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg(h + x) = ½kx² → ½500x² − 4.9x − 4.9 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.15 m।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির অবস্থার সংকোচন।
- **খ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।
- **গ:** ধনাত্মক মূলটি নাও।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 1 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.09 m"},{"key":"b","text":"0.05 m"},{"key":"c","text":"0.21 m"},{"key":"d","text":"0.1 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$1 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 1 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$mg(h + x) = ½kx² → ½2000x² − 9.8x − 9.8 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.1 m।

অন্যগুলো কেন নয়:
- **ক:** ধনাত্মক মূলটি নাও।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.01 m"},{"key":"b","text":"0.09 m"},{"key":"c","text":"0.11 m"},{"key":"d","text":"0.1 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (2000 N/m) মাথা থেকে 0.5 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$mg(h + x) = ½kx² → ½2000x² − 19.6x − 9.8 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.11 m।

অন্যগুলো কেন নয়:
- **ক:** এটা স্থির অবস্থার সংকোচন।
- **খ:** ধনাত্মক মূলটি নাও।
- **ঘ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (1000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.05 m"},{"key":"b","text":"0.02 m"},{"key":"c","text":"0.1 m"},{"key":"d","text":"0.04 m"}]$j$::jsonb, 'engine:AP1.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 3) and not exists (select 1 from questions x where x.body = $j$0.5 kg ভরের একটি বস্তু একটি খাড়া স্প্রিংয়ের (1000 N/m) মাথা থেকে 0.2 m উপর থেকে পড়ল। স্প্রিং সর্বোচ্চ কত m সংকুচিত হবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$mg(h + x) = ½kx² → ½1000x² − 4.9x − 0.98 = 0।
x = [mg + √(m²g² + 2kmgh)]/k ≈ 0.05 m।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** সংকোচনের সময় বস্তু আরও x নামে — mg(h + x)।

> সংকোচনের সময়ও অভিকর্ষ কাজ করে — এটা অনেকে বাদ দেয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.5.t001', pg_temp.tid('phy1', 5, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.5.t001","topic":5,"level":3,"vars":{"V":{"set":[500,1000,1500]},"h":{"set":[10,15,20]},"t":{"set":[5,10]},"e":{"set":[60,70,80]}},"variants":[{"stems":["একটি পাম্প {t} মিনিটে {V} লিটার পানি {h} m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা {e}% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)"],"answer":"V*9.8*h*100/(t*60*e)","format":"r0","positive":true,"distractors":[{"expr":"V*9.8*h/(t*60)","why":"এটা আউটপুট ক্ষমতা।"},{"expr":"V*9.8*h*e/(t*60*100)","why":"দক্ষতা দিয়ে ভাগ করো, গুণ নয়।"},{"expr":"V*9.8*h*100/(t*e)","why":"মিনিট → সেকেন্ড।"}],"solution":["আউটপুট = {V}×9.8×{h}/({t}×60) ≈ {=V*9.8*h/(t*60)|r0} W।","ইনপুট = আউটপুট ÷ {=e/100|r2} ≈ {=V*9.8*h*100/(t*60*e)|r0} W।"],"unit":"W"}],"concept":["দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1633 W"},{"key":"b","text":"980 W"},{"key":"c","text":"98000 W"},{"key":"d","text":"588 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আউটপুট = 1500×9.8×20/(5×60) ≈ 980 W।
ইনপুট = আউটপুট ÷ 0.6 ≈ 1633 W।

অন্যগুলো কেন নয়:
- **খ:** এটা আউটপুট ক্ষমতা।
- **গ:** মিনিট → সেকেন্ড।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 500 লিটার পানি 10 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"272 W"},{"key":"b","text":"16333 W"},{"key":"c","text":"163 W"},{"key":"d","text":"98 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 500 লিটার পানি 10 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আউটপুট = 500×9.8×10/(5×60) ≈ 163 W।
ইনপুট = আউটপুট ÷ 0.6 ≈ 272 W।

অন্যগুলো কেন নয়:
- **খ:** মিনিট → সেকেন্ড।
- **গ:** এটা আউটপুট ক্ষমতা।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"73500 W"},{"key":"b","text":"1225 W"},{"key":"c","text":"735 W"},{"key":"d","text":"441 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1500×9.8×15/(5×60) ≈ 735 W।
ইনপুট = আউটপুট ÷ 0.6 ≈ 1225 W।

অন্যগুলো কেন নয়:
- **ক:** মিনিট → সেকেন্ড।
- **গ:** এটা আউটপুট ক্ষমতা।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1000 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"490 W"},{"key":"b","text":"613 W"},{"key":"c","text":"36750 W"},{"key":"d","text":"392 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1000 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1000×9.8×15/(5×60) ≈ 490 W।
ইনপুট = আউটপুট ÷ 0.8 ≈ 613 W।

অন্যগুলো কেন নয়:
- **ক:** এটা আউটপুট ক্ষমতা।
- **গ:** মিনিট → সেকেন্ড।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 মিনিটে 1500 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"31500 W"},{"key":"b","text":"525 W"},{"key":"c","text":"368 W"},{"key":"d","text":"257 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 মিনিটে 1500 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1500×9.8×15/(10×60) ≈ 368 W।
ইনপুট = আউটপুট ÷ 0.7 ≈ 525 W।

অন্যগুলো কেন নয়:
- **ক:** মিনিট → সেকেন্ড।
- **গ:** এটা আউটপুট ক্ষমতা।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 10 মিনিটে 1000 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"327 W"},{"key":"b","text":"467 W"},{"key":"c","text":"229 W"},{"key":"d","text":"28000 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 10 মিনিটে 1000 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1000×9.8×20/(10×60) ≈ 327 W।
ইনপুট = আউটপুট ÷ 0.7 ≈ 467 W।

অন্যগুলো কেন নয়:
- **ক:** এটা আউটপুট ক্ষমতা।
- **গ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।
- **ঘ:** মিনিট → সেকেন্ড।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"73500 W"},{"key":"b","text":"1225 W"},{"key":"c","text":"980 W"},{"key":"d","text":"784 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1500×9.8×20/(5×60) ≈ 980 W।
ইনপুট = আউটপুট ÷ 0.8 ≈ 1225 W।

অন্যগুলো কেন নয়:
- **ক:** মিনিট → সেকেন্ড।
- **গ:** এটা আউটপুট ক্ষমতা।
- **ঘ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 500 লিটার পানি 10 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"114 W"},{"key":"b","text":"163 W"},{"key":"c","text":"14000 W"},{"key":"d","text":"233 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 500 লিটার পানি 10 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 70% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আউটপুট = 500×9.8×10/(5×60) ≈ 163 W।
ইনপুট = আউটপুট ÷ 0.7 ≈ 233 W।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।
- **খ:** এটা আউটপুট ক্ষমতা।
- **গ:** মিনিট → সেকেন্ড।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1000 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"490 W"},{"key":"b","text":"817 W"},{"key":"c","text":"294 W"},{"key":"d","text":"49000 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1000 লিটার পানি 15 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 60% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট = 1000×9.8×15/(5×60) ≈ 490 W।
ইনপুট = আউটপুট ÷ 0.6 ≈ 817 W।

অন্যগুলো কেন নয়:
- **ক:** এটা আউটপুট ক্ষমতা।
- **গ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।
- **ঘ:** মিনিট → সেকেন্ড।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"980 W"},{"key":"b","text":"784 W"},{"key":"c","text":"73500 W"},{"key":"d","text":"1225 W"}]$j$::jsonb, 'engine:AP1.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি পাম্প 5 মিনিটে 1500 লিটার পানি 20 m উঁচু ট্যাংকে তোলে। পাম্পের দক্ষতা 80% হলে এর ইনপুট ক্ষমতা কত W? (1 লিটার পানি = 1 kg, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আউটপুট = 1500×9.8×20/(5×60) ≈ 980 W।
ইনপুট = আউটপুট ÷ 0.8 ≈ 1225 W।

অন্যগুলো কেন নয়:
- **ক:** এটা আউটপুট ক্ষমতা।
- **খ:** দক্ষতা দিয়ে ভাগ করো, গুণ নয়।
- **গ:** মিনিট → সেকেন্ড।

> দক্ষতা = আউটপুট/ইনপুট; ইনপুট সবসময় বেশি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.5.t002', pg_temp.tid('phy1', 5, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.5.t002","topic":5,"level":3,"vars":{"m":{"set":[1000,1200,1500]},"th":{"set":[5,10]},"v":{"set":[10,15,20]},"f":{"set":[200,500]}},"variants":[{"stems":["{m} kg ভরের একটি গাড়ি {th}° ঢালু রাস্তায় {v} m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা {f} N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)"],"answer":"(m*9.8*sin(th) + f)*v/1000","format":"r2","positive":true,"distractors":[{"expr":"f*v/1000","why":"ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।"},{"expr":"m*9.8*sin(th)*v/1000","why":"বাধা বলও যোগ করো।"},{"expr":"(m*9.8*cos(th) + f)*v/1000","why":"ঢাল বরাবর উপাংশ mg sinθ।"}],"solution":["প্রয়োজনীয় বল = mg sinθ + f ≈ {=m*9.8*sin(th) + f|r0} N।","P = Fv ≈ {=(m*9.8*sin(th) + f)*v/1000|r2} kW।"],"unit":"kW"}],"concept":["ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.87 kW"},{"key":"b","text":"183.23 kW"},{"key":"c","text":"7.5 kW"},{"key":"d","text":"15.37 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1525 N।
P = Fv ≈ 22.87 kW।

অন্যগুলো কেন নয়:
- **খ:** ঢাল বরাবর উপাংশ mg sinθ।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** বাধা বলও যোগ করো।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 kW"},{"key":"b","text":"199.25 kW"},{"key":"c","text":"21.08 kW"},{"key":"d","text":"17.08 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1054 N।
P = Fv ≈ 21.08 kW।

অন্যগুলো কেন নয়:
- **ক:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **খ:** ঢাল বরাবর উপাংশ mg sinθ।
- **ঘ:** বাধা বলও যোগ করো।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 kg ভরের একটি গাড়ি 10° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"220.15 kW"},{"key":"b","text":"41.29 kW"},{"key":"c","text":"3 kW"},{"key":"d","text":"38.29 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1500 kg ভরের একটি গাড়ি 10° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 2753 N।
P = Fv ≈ 41.29 kW।

অন্যগুলো কেন নয়:
- **ক:** ঢাল বরাবর উপাংশ mg sinθ।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** বাধা বলও যোগ করো।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.5 kW"},{"key":"b","text":"4 kW"},{"key":"c","text":"24.5 kW"},{"key":"d","text":"238.3 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1225 N।
P = Fv ≈ 24.5 kW।

অন্যগুলো কেন নয়:
- **ক:** বাধা বলও যোগ করো।
- **খ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.5 kW"},{"key":"b","text":"4 kW"},{"key":"c","text":"20.5 kW"},{"key":"d","text":"238.3 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1225 N।
P = Fv ≈ 24.5 kW।

অন্যগুলো কেন নয়:
- **খ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **গ:** বাধা বলও যোগ করো।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"99.63 kW"},{"key":"b","text":"8.54 kW"},{"key":"c","text":"2 kW"},{"key":"d","text":"10.54 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1054 N।
P = Fv ≈ 10.54 kW।

অন্যগুলো কেন নয়:
- **ক:** ঢাল বরাবর উপাংশ mg sinθ।
- **খ:** বাধা বলও যোগ করো।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"24.5 kW"},{"key":"b","text":"20.5 kW"},{"key":"c","text":"4 kW"},{"key":"d","text":"238.3 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1200 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 20 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 200 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1225 N।
P = Fv ≈ 24.5 kW।

অন্যগুলো কেন নয়:
- **খ:** বাধা বলও যোগ করো।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1200 kg ভরের একটি গাড়ি 10° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25.42 kW"},{"key":"b","text":"20.42 kW"},{"key":"c","text":"120.81 kW"},{"key":"d","text":"5 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1200 kg ভরের একটি গাড়ি 10° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 2542 N।
P = Fv ≈ 25.42 kW।

অন্যগুলো কেন নয়:
- **খ:** বাধা বলও যোগ করো।
- **গ:** ঢাল বরাবর উপাংশ mg sinθ।
- **ঘ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.81 kW"},{"key":"b","text":"20.31 kW"},{"key":"c","text":"7.5 kW"},{"key":"d","text":"153.94 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1000 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 15 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1354 N।
P = Fv ≈ 20.31 kW।

অন্যগুলো কেন নয়:
- **ক:** বাধা বলও যোগ করো।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** ঢাল বরাবর উপাংশ mg sinθ।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1500 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"151.44 kW"},{"key":"b","text":"17.81 kW"},{"key":"c","text":"5 kW"},{"key":"d","text":"12.81 kW"}]$j$::jsonb, 'engine:AP1.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 5) and not exists (select 1 from questions x where x.body = $j$1500 kg ভরের একটি গাড়ি 5° ঢালু রাস্তায় 10 m/s ধ্রুব বেগে উপরে উঠছে; বাতাস ও ঘর্ষণের মোট বাধা 500 N। ইঞ্জিনের ক্ষমতা কত kW? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রয়োজনীয় বল = mg sinθ + f ≈ 1781 N।
P = Fv ≈ 17.81 kW।

অন্যগুলো কেন নয়:
- **ক:** ঢাল বরাবর উপাংশ mg sinθ।
- **গ:** ঢালে ওজনের উপাংশও অতিক্রম করতে হয়।
- **ঘ:** বাধা বলও যোগ করো।

> ধ্রুব বেগে নিট বল শূন্য — ইঞ্জিনের বল সব বাধার সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.4.t001', pg_temp.tid('phy1', 5, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.4.t001","topic":4,"level":3,"vars":{"L":{"set":[0.5,1,2]},"th":{"set":[30,45,60,90]}},"variants":[{"stems":["{L} m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে {th}° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)"],"answer":"sqrt(2*9.8*L*(1 - cos(th)))","format":"r2","positive":true,"distractors":[{"expr":"sqrt(2*9.8*L)","why":"উচ্চতা L(1 − cosθ), L নয়।"},{"expr":"sqrt(2*9.8*L*cos(th))","why":"উচ্চতার পার্থক্য L − Lcosθ।"},{"expr":"sqrt(2*9.8*L*sin(th))","why":"h = L(1 − cosθ)।"}],"solution":["উচ্চতা h = L(1 − cosθ) = {=L*(1 - cos(th))|r2} m।","v = √(2gh) ≈ {=sqrt(2*9.8*L*(1 - cos(th)))|r2} m/s।"],"unit":"m/s"}],"concept":["সুতার টান কাজ করে না — শুধু অভিকর্ষ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.26 m/s"},{"key":"b","text":"0 m/s"},{"key":"c","text":"12.52 m/s"},{"key":"d","text":"3.13 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 2 m।
v = √(2gh) ≈ 6.26 m/s।

অন্যগুলো কেন নয়:
- **খ:** উচ্চতার পার্থক্য L − Lcosθ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0 m/s"},{"key":"b","text":"2.21 m/s"},{"key":"c","text":"8.85 m/s"},{"key":"d","text":"4.43 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 1 m।
v = √(2gh) ≈ 4.43 m/s।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতার পার্থক্য L − Lcosθ।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.26 m/s"},{"key":"b","text":"4.43 m/s"},{"key":"c","text":"3.13 m/s"},{"key":"d","text":"4.12 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.5 m।
v = √(2gh) ≈ 3.13 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উচ্চতা L(1 − cosθ), L নয়।
- **ঘ:** h = L(1 − cosθ)।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.57 m/s"},{"key":"b","text":"6.26 m/s"},{"key":"c","text":"3.13 m/s"},{"key":"d","text":"0 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 90° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.5 m।
v = √(2gh) ≈ 3.13 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** উচ্চতার পার্থক্য L − Lcosθ।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 45° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.13 m/s"},{"key":"b","text":"3.39 m/s"},{"key":"c","text":"2.63 m/s"},{"key":"d","text":"1.69 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 45° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.15 m।
v = √(2gh) ≈ 1.69 m/s।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতা L(1 − cosθ), L নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** উচ্চতার পার্থক্য L − Lcosθ।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.13 m/s"},{"key":"b","text":"4.43 m/s"},{"key":"c","text":"2.91 m/s"},{"key":"d","text":"2.21 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.25 m।
v = √(2gh) ≈ 2.21 m/s।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতা L(1 − cosθ), L নয়।
- **খ:** A common slip value — recheck each step.
- **গ:** h = L(1 − cosθ)।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 30° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.43 m/s"},{"key":"b","text":"2.29 m/s"},{"key":"c","text":"5.83 m/s"},{"key":"d","text":"6.26 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 30° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.27 m।
v = √(2gh) ≈ 2.29 m/s।

অন্যগুলো কেন নয়:
- **ক:** h = L(1 − cosθ)।
- **গ:** উচ্চতার পার্থক্য L − Lcosθ।
- **ঘ:** উচ্চতা L(1 − cosθ), L নয়।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.43 m/s"},{"key":"b","text":"3.13 m/s"},{"key":"c","text":"6.26 m/s"},{"key":"d","text":"4.12 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.5 m।
v = √(2gh) ≈ 3.13 m/s।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতা L(1 − cosθ), L নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** h = L(1 − cosθ)।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 30° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.91 m/s"},{"key":"b","text":"2.21 m/s"},{"key":"c","text":"3.13 m/s"},{"key":"d","text":"1.15 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 30° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 0.07 m।
v = √(2gh) ≈ 1.15 m/s।

অন্যগুলো কেন নয়:
- **ক:** উচ্চতার পার্থক্য L − Lcosθ।
- **খ:** h = L(1 − cosθ)।
- **গ:** উচ্চতা L(1 − cosθ), L নয়।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.43 m/s"},{"key":"b","text":"8.85 m/s"},{"key":"c","text":"6.26 m/s"},{"key":"d","text":"5.83 m/s"}]$j$::jsonb, 'engine:AP1.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা একটি সরল দোলকের ববকে উল্লম্বের সাথে 60° কোণে সরিয়ে ছেড়ে দেওয়া হলো। সর্বনিম্ন বিন্দুতে ববের দ্রুতি কত m/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$উচ্চতা h = L(1 − cosθ) = 1 m।
v = √(2gh) ≈ 4.43 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** উচ্চতা L(1 − cosθ), L নয়।
- **ঘ:** h = L(1 − cosθ)।

> সুতার টান কাজ করে না — শুধু অভিকর্ষ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.4.t002', pg_temp.tid('phy1', 5, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.4.t002","topic":4,"level":3,"vars":{"R":{"set":[2,5,8,10]}},"variants":[{"stems":["একটি মসৃণ বাঁকা পথে {R} m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?"],"answer":"2.5*R","format":"r1","positive":true,"distractors":[{"expr":"2*R","why":"শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।"},{"expr":"R","why":"শীর্ষে পৌঁছাতেই 2R লাগে।"},{"expr":"3*R","why":"mg(h − 2R) = ½m(gR) → h = 2.5R।"}],"solution":["শীর্ষে ন্যূনতম v² = gR।","mgh = mg(2R) + ½mgR → h = 2.5R = {=2.5*R|r1} m।"],"unit":"m"}],"concept":["শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"12.5 m"},{"key":"c","text":"5 m"},{"key":"d","text":"15 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 12.5 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **গ:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **ঘ:** mg(h − 2R) = ½m(gR) → h = 2.5R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 m"},{"key":"b","text":"5 m"},{"key":"c","text":"15 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 12.5 m।

অন্যগুলো কেন নয়:
- **খ:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **গ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **ঘ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 10 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"25 m"},{"key":"c","text":"30 m"},{"key":"d","text":"20 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 10 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 25 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **গ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **ঘ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 10 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"25 m"},{"key":"c","text":"30 m"},{"key":"d","text":"10 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 10 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 25 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **গ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **ঘ:** শীর্ষে পৌঁছাতেই 2R লাগে।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 m"},{"key":"b","text":"16 m"},{"key":"c","text":"20 m"},{"key":"d","text":"24 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 20 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **খ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **ঘ:** mg(h − 2R) = ½m(gR) → h = 2.5R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 m"},{"key":"b","text":"24 m"},{"key":"c","text":"20 m"},{"key":"d","text":"8 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 20 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **খ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **ঘ:** শীর্ষে পৌঁছাতেই 2R লাগে।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 m"},{"key":"b","text":"15 m"},{"key":"c","text":"5 m"},{"key":"d","text":"12.5 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 12.5 m।

অন্যগুলো কেন নয়:
- **ক:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **খ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **গ:** শীর্ষে পৌঁছাতেই 2R লাগে।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 2 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 m"},{"key":"b","text":"2 m"},{"key":"c","text":"6 m"},{"key":"d","text":"4 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 2 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 5 m।

অন্যগুলো কেন নয়:
- **খ:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **গ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **ঘ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.5 m"},{"key":"b","text":"10 m"},{"key":"c","text":"5 m"},{"key":"d","text":"15 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 5 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 12.5 m।

অন্যগুলো কেন নয়:
- **খ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।
- **গ:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **ঘ:** mg(h − 2R) = ½m(gR) → h = 2.5R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 m"},{"key":"b","text":"24 m"},{"key":"c","text":"8 m"},{"key":"d","text":"16 m"}]$j$::jsonb, 'engine:AP1.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি মসৃণ বাঁকা পথে 8 m ব্যাসার্ধের উল্লম্ব বৃত্তাকার লুপ আছে। লুপটি পুরো ঘুরতে হলে বস্তুকে লুপের তলদেশ থেকে ন্যূনতম কত m উচ্চতা থেকে ছাড়তে হবে?$j$ and x.source_note = 'engine:AP1.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শীর্ষে ন্যূনতম v² = gR।
mgh = mg(2R) + ½mgR → h = 2.5R = 20 m।

অন্যগুলো কেন নয়:
- **খ:** mg(h − 2R) = ½m(gR) → h = 2.5R।
- **গ:** শীর্ষে পৌঁছাতেই 2R লাগে।
- **ঘ:** শীর্ষে √(gR) বেগ লাগে — বাড়তি ½R।

> শীর্ষে অভিকর্ষই কেন্দ্রমুখী বল জোগালে সর্বনিম্ন বেগ √(gR)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.2.t001', pg_temp.tid('phy1', 5, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.2.t001","topic":2,"level":3,"vars":{"p":{"set":[10,20,50,100]}},"variants":[{"stems":["একটি বস্তুর ভরবেগ {p}% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?"],"answer":"((1 + p/100)^2 - 1)*100","format":"r1","positive":true,"distractors":[{"expr":"p","why":"K = p²/2m — বর্গ।"},{"expr":"2*p","why":"এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।"},{"expr":"(1 + p/100)^2*100","why":"বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।"}],"solution":["K ∝ p² → K₂/K₁ = (1 + {p}/100)² = {=(1 + p/100)^2|r2}।","বৃদ্ধি ≈ {=((1 + p/100)^2 - 1)*100|r1}%।"],"unit":"%"}],"concept":["K = p²/2m।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"200 %"},{"key":"b","text":"400 %"},{"key":"c","text":"100 %"},{"key":"d","text":"300 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 100/100)² = 4।
বৃদ্ধি ≈ 300%।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **খ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **গ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"200 %"},{"key":"b","text":"300 %"},{"key":"c","text":"400 %"},{"key":"d","text":"100 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 100/100)² = 4।
বৃদ্ধি ≈ 300%।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **গ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **ঘ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"400 %"},{"key":"b","text":"200 %"},{"key":"c","text":"100 %"},{"key":"d","text":"300 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 100% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 100/100)² = 4।
বৃদ্ধি ≈ 300%।

অন্যগুলো কেন নয়:
- **ক:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **খ:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **গ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"121 %"},{"key":"b","text":"20 %"},{"key":"c","text":"10 %"},{"key":"d","text":"21 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 10/100)² = 1.21।
বৃদ্ধি ≈ 21%।

অন্যগুলো কেন নয়:
- **ক:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **খ:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **গ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"20 %"},{"key":"c","text":"121 %"},{"key":"d","text":"21 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 10/100)² = 1.21।
বৃদ্ধি ≈ 21%।

অন্যগুলো কেন নয়:
- **ক:** K = p²/2m — বর্গ।
- **খ:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **গ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 %"},{"key":"b","text":"121 %"},{"key":"c","text":"21 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 10/100)² = 1.21।
বৃদ্ধি ≈ 21%।

অন্যগুলো কেন নয়:
- **ক:** K = p²/2m — বর্গ।
- **খ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **ঘ:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 50% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 %"},{"key":"b","text":"125 %"},{"key":"c","text":"50 %"},{"key":"d","text":"225 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 50% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 50/100)² = 2.25।
বৃদ্ধি ≈ 125%।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **গ:** K = p²/2m — বর্গ।
- **ঘ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 20% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 %"},{"key":"b","text":"144 %"},{"key":"c","text":"44 %"},{"key":"d","text":"20 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 20% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 20/100)² = 1.44।
বৃদ্ধি ≈ 44%।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **খ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **ঘ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20 %"},{"key":"b","text":"121 %"},{"key":"c","text":"21 %"},{"key":"d","text":"10 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 10/100)² = 1.21।
বৃদ্ধি ≈ 21%।

অন্যগুলো কেন নয়:
- **ক:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।
- **খ:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **ঘ:** K = p²/2m — বর্গ।

> K = p²/2m।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"121 %"},{"key":"b","text":"10 %"},{"key":"c","text":"20 %"},{"key":"d","text":"21 %"}]$j$::jsonb, 'engine:AP1.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 2) and not exists (select 1 from questions x where x.body = $j$একটি বস্তুর ভরবেগ 10% বাড়ানো হলো। এর গতিশক্তি শতকরা কত বাড়বে?$j$ and x.source_note = 'engine:AP1.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K ∝ p² → K₂/K₁ = (1 + 10/100)² = 1.21।
বৃদ্ধি ≈ 21%।

অন্যগুলো কেন নয়:
- **ক:** বৃদ্ধি চাওয়া হয়েছে, নতুন মান নয়।
- **খ:** K = p²/2m — বর্গ।
- **গ:** এটা শুধু ক্ষুদ্র পরিবর্তনে আসন্ন মান।

> K = p²/2m।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.5.1.t002', pg_temp.tid('phy1', 5, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.5.1.t002","topic":1,"level":3,"vars":{"M":{"set":[2,4,6]},"L":{"set":[1,2,3]},"n":{"set":[3,4,5]}},"variants":[{"stems":["{M} kg ভরের ও {L} m লম্বা একটি সুষম শিকলের 1/{n} অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)"],"answer":"M*9.8*L/(2*n*n)","format":"r2","positive":true,"distractors":[{"expr":"M*9.8*L/n","why":"ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।"},{"expr":"M*9.8*L/(n*n)","why":"ভারকেন্দ্র মাঝখানে — ½।"},{"expr":"M*9.8*L/(2*n)","why":"ভর ও উচ্চতা দুটোই 1/n।"}],"solution":["ঝুলন্ত ভর = {M}/{n}, ভারকেন্দ্র {L}/(2×{n}) নিচে।","W = (M/n)g(L/2n) = {=M*9.8*L/(2*n*n)|r2} J।"],"unit":"J"}],"concept":["বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.9 J"},{"key":"b","text":"0.61 J"},{"key":"c","text":"1.23 J"},{"key":"d","text":"2.45 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ঝুলন্ত ভর = 2/4, ভারকেন্দ্র 1/(2×4) নিচে।
W = (M/n)g(L/2n) = 0.61 J।

অন্যগুলো কেন নয়:
- **ক:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।
- **গ:** ভারকেন্দ্র মাঝখানে — ½।
- **ঘ:** ভর ও উচ্চতা দুটোই 1/n।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/3 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.27 J"},{"key":"b","text":"9.8 J"},{"key":"c","text":"6.53 J"},{"key":"d","text":"19.6 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/3 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ঝুলন্ত ভর = 6/3, ভারকেন্দ্র 1/(2×3) নিচে।
W = (M/n)g(L/2n) = 3.27 J।

অন্যগুলো কেন নয়:
- **খ:** ভর ও উচ্চতা দুটোই 1/n।
- **গ:** ভারকেন্দ্র মাঝখানে — ½।
- **ঘ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 J"},{"key":"b","text":"3.14 J"},{"key":"c","text":"15.68 J"},{"key":"d","text":"1.57 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ঝুলন্ত ভর = 4/5, ভারকেন্দ্র 2/(2×5) নিচে।
W = (M/n)g(L/2n) = 1.57 J।

অন্যগুলো কেন নয়:
- **ক:** ভর ও উচ্চতা দুটোই 1/n।
- **খ:** ভারকেন্দ্র মাঝখানে — ½।
- **গ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.84 J"},{"key":"b","text":"7.35 J"},{"key":"c","text":"3.68 J"},{"key":"d","text":"14.7 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ঝুলন্ত ভর = 6/4, ভারকেন্দ্র 1/(2×4) নিচে।
W = (M/n)g(L/2n) = 1.84 J।

অন্যগুলো কেন নয়:
- **খ:** ভর ও উচ্চতা দুটোই 1/n।
- **গ:** ভারকেন্দ্র মাঝখানে — ½।
- **ঘ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.18 J"},{"key":"b","text":"2.35 J"},{"key":"c","text":"11.76 J"},{"key":"d","text":"5.88 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ঝুলন্ত ভর = 6/5, ভারকেন্দ্র 1/(2×5) নিচে।
W = (M/n)g(L/2n) = 1.18 J।

অন্যগুলো কেন নয়:
- **খ:** ভারকেন্দ্র মাঝখানে — ½।
- **গ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।
- **ঘ:** ভর ও উচ্চতা দুটোই 1/n।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35 J"},{"key":"b","text":"29.4 J"},{"key":"c","text":"14.7 J"},{"key":"d","text":"3.68 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$6 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ঝুলন্ত ভর = 6/4, ভারকেন্দ্র 2/(2×4) নিচে।
W = (M/n)g(L/2n) = 3.68 J।

অন্যগুলো কেন নয়:
- **ক:** ভারকেন্দ্র মাঝখানে — ½।
- **খ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।
- **গ:** ভর ও উচ্চতা দুটোই 1/n।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.61 J"},{"key":"b","text":"1.23 J"},{"key":"c","text":"2.45 J"},{"key":"d","text":"4.9 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$2 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ঝুলন্ত ভর = 2/4, ভারকেন্দ্র 1/(2×4) নিচে।
W = (M/n)g(L/2n) = 0.61 J।

অন্যগুলো কেন নয়:
- **খ:** ভারকেন্দ্র মাঝখানে — ½।
- **গ:** ভর ও উচ্চতা দুটোই 1/n।
- **ঘ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 J"},{"key":"b","text":"3.92 J"},{"key":"c","text":"1.57 J"},{"key":"d","text":"0.78 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ঝুলন্ত ভর = 4/5, ভারকেন্দ্র 1/(2×5) নিচে।
W = (M/n)g(L/2n) = 0.78 J।

অন্যগুলো কেন নয়:
- **ক:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।
- **খ:** ভর ও উচ্চতা দুটোই 1/n।
- **গ:** ভারকেন্দ্র মাঝখানে — ½।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.14 J"},{"key":"b","text":"7.84 J"},{"key":"c","text":"15.68 J"},{"key":"d","text":"1.57 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$4 kg ভরের ও 2 m লম্বা একটি সুষম শিকলের 1/5 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ঝুলন্ত ভর = 4/5, ভারকেন্দ্র 2/(2×5) নিচে।
W = (M/n)g(L/2n) = 1.57 J।

অন্যগুলো কেন নয়:
- **ক:** ভারকেন্দ্র মাঝখানে — ½।
- **খ:** ভর ও উচ্চতা দুটোই 1/n।
- **গ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35 J"},{"key":"b","text":"3.68 J"},{"key":"c","text":"1.84 J"},{"key":"d","text":"14.7 J"}]$j$::jsonb, 'engine:AP1.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 5, 1) and not exists (select 1 from questions x where x.body = $j$6 kg ভরের ও 1 m লম্বা একটি সুষম শিকলের 1/4 অংশ টেবিলের কিনারা থেকে ঝুলছে। ঝুলন্ত অংশ টেবিলে টেনে তুলতে কত J কাজ লাগবে? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ঝুলন্ত ভর = 6/4, ভারকেন্দ্র 1/(2×4) নিচে।
W = (M/n)g(L/2n) = 1.84 J।

অন্যগুলো কেন নয়:
- **ক:** ভর ও উচ্চতা দুটোই 1/n।
- **খ:** ভারকেন্দ্র মাঝখানে — ½।
- **ঘ:** ঝুলন্ত অংশের ভর M/n, ভারকেন্দ্র L/2n নিচে।

> বিস্তৃত বস্তুর বিভব শক্তি ভারকেন্দ্রের উচ্চতা দিয়ে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.2.t001', pg_temp.tid('phy1', 6, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.2.t001","topic":2,"level":3,"vars":{"h":{"set":[400,1600,3200,6400]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে {h} km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)"],"answer":"9.8*(6400/(6400 + h))^2","format":"r2","positive":true,"distractors":[{"expr":"9.8*(1 - 2*h/6400)","why":"বড় উচ্চতায় আসন্ন সূত্র চলে না।"},{"expr":"9.8*6400/(6400 + h)","why":"দূরত্বের বর্গ লাগবে।"},{"expr":"9.8*(1 - h/6400)","why":"এটা গভীরতার সূত্র।"}],"solution":["g_h = g[R/(R + h)]² = 9.8 × (6400/{=6400+h|int})²।","≈ {=9.8*(6400/(6400 + h))^2|r2} m/s²।"],"unit":"m/s²"}],"concept":["h ≪ R হলে g_h ≈ g(1 − 2h/R)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.9 m/s²"},{"key":"b","text":"0 m/s²"},{"key":"c","text":"6.53 m/s²"},{"key":"d","text":"4.36 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/9600)²।
≈ 4.36 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা গভীরতার সূত্র।
- **খ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **গ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"4.36 m/s²"},{"key":"d","text":"6.53 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/9600)²।
≈ 4.36 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **খ:** এটা গভীরতার সূত্র।
- **ঘ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.36 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"0 m/s²"},{"key":"d","text":"6.53 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/9600)²।
≈ 4.36 m/s²।

অন্যগুলো কেন নয়:
- **খ:** এটা গভীরতার সূত্র।
- **গ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **ঘ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.27 m/s²"},{"key":"b","text":"7.84 m/s²"},{"key":"c","text":"7.35 m/s²"},{"key":"d","text":"4.9 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/8000)²।
≈ 6.27 m/s²।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের বর্গ লাগবে।
- **গ:** এটা গভীরতার সূত্র।
- **ঘ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"7.35 m/s²"},{"key":"c","text":"6.27 m/s²"},{"key":"d","text":"4.9 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/8000)²।
≈ 6.27 m/s²।

অন্যগুলো কেন নয়:
- **ক:** দূরত্বের বর্গ লাগবে।
- **খ:** এটা গভীরতার সূত্র।
- **ঘ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 400 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.19 m/s²"},{"key":"b","text":"8.68 m/s²"},{"key":"c","text":"8.58 m/s²"},{"key":"d","text":"9.22 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 400 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/6800)²।
≈ 8.68 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা গভীরতার সূত্র।
- **গ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **ঘ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.27 m/s²"},{"key":"b","text":"7.84 m/s²"},{"key":"c","text":"4.9 m/s²"},{"key":"d","text":"7.35 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/8000)²।
≈ 6.27 m/s²।

অন্যগুলো কেন নয়:
- **খ:** দূরত্বের বর্গ লাগবে।
- **গ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **ঘ:** এটা গভীরতার সূত্র।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.27 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"7.35 m/s²"},{"key":"d","text":"7.84 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/8000)²।
≈ 6.27 m/s²।

অন্যগুলো কেন নয়:
- **খ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **গ:** এটা গভীরতার সূত্র।
- **ঘ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0 m/s²"},{"key":"b","text":"4.36 m/s²"},{"key":"c","text":"4.9 m/s²"},{"key":"d","text":"6.53 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3200 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/9600)²।
≈ 4.36 m/s²।

অন্যগুলো কেন নয়:
- **ক:** বড় উচ্চতায় আসন্ন সূত্র চলে না।
- **গ:** এটা গভীরতার সূত্র।
- **ঘ:** দূরত্বের বর্গ লাগবে।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 400 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.19 m/s²"},{"key":"b","text":"9.22 m/s²"},{"key":"c","text":"8.68 m/s²"},{"key":"d","text":"8.58 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 400 km উচ্চতায় অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, ভূপৃষ্ঠে g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_h = g[R/(R + h)]² = 9.8 × (6400/6800)²।
≈ 8.68 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা গভীরতার সূত্র।
- **খ:** দূরত্বের বর্গ লাগবে।
- **ঘ:** বড় উচ্চতায় আসন্ন সূত্র চলে না।

> h ≪ R হলে g_h ≈ g(1 − 2h/R)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.2.t002', pg_temp.tid('phy1', 6, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.2.t002","topic":2,"level":3,"vars":{"d":{"set":[32,64,640,1600,3200]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে {d} km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)"],"answer":"9.8*(1 - d/6400)","format":"r2","positive":true,"distractors":[{"expr":"9.8*(6400/(6400 + d))^2","why":"এটা উচ্চতার সূত্র।"},{"expr":"9.8*(1 - 2*d/6400)","why":"গভীরতায় 2 নেই।"},{"expr":"9.8*d/6400","why":"g_d = g(1 − d/R)।"}],"solution":["g_d = g(1 − d/R) = 9.8(1 − {d}/6400)।","≈ {=9.8*(1 - d/6400)|r2} m/s²।"],"unit":"m/s²"}],"concept":["কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 32 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.05 m/s²"},{"key":"b","text":"19.5 m/s²"},{"key":"c","text":"9.75 m/s²"},{"key":"d","text":"9.7 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 32 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 32/6400)।
≈ 9.75 m/s²।

অন্যগুলো কেন নয়:
- **ক:** g_d = g(1 − d/R)।
- **খ:** A common slip value — recheck each step.
- **ঘ:** এটা উচ্চতার সূত্র।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 32 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.75 m/s²"},{"key":"b","text":"19.5 m/s²"},{"key":"c","text":"9.7 m/s²"},{"key":"d","text":"0.05 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 32 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 32/6400)।
≈ 9.75 m/s²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা উচ্চতার সূত্র।
- **ঘ:** g_d = g(1 − d/R)।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3200 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.36 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"9.8 m/s²"},{"key":"d","text":"0 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3200 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 3200/6400)।
≈ 4.9 m/s²।

অন্যগুলো কেন নয়:
- **ক:** এটা উচ্চতার সূত্র।
- **গ:** A common slip value — recheck each step.
- **ঘ:** গভীরতায় 2 নেই।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"6.27 m/s²"},{"key":"d","text":"2.45 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 1600/6400)।
≈ 7.35 m/s²।

অন্যগুলো কেন নয়:
- **খ:** গভীরতায় 2 নেই।
- **গ:** এটা উচ্চতার সূত্র।
- **ঘ:** g_d = g(1 − d/R)।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 64 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.7 m/s²"},{"key":"b","text":"9.6 m/s²"},{"key":"c","text":"9.61 m/s²"},{"key":"d","text":"0.1 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 64 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 64/6400)।
≈ 9.7 m/s²।

অন্যগুলো কেন নয়:
- **খ:** গভীরতায় 2 নেই।
- **গ:** এটা উচ্চতার সূত্র।
- **ঘ:** g_d = g(1 − d/R)।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 64 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.7 m/s²"},{"key":"b","text":"0.1 m/s²"},{"key":"c","text":"9.61 m/s²"},{"key":"d","text":"9.6 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 64 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 64/6400)।
≈ 9.7 m/s²।

অন্যগুলো কেন নয়:
- **খ:** g_d = g(1 − d/R)।
- **গ:** এটা উচ্চতার সূত্র।
- **ঘ:** গভীরতায় 2 নেই।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 640 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.84 m/s²"},{"key":"b","text":"8.1 m/s²"},{"key":"c","text":"0.98 m/s²"},{"key":"d","text":"8.82 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 640 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 640/6400)।
≈ 8.82 m/s²।

অন্যগুলো কেন নয়:
- **ক:** গভীরতায় 2 নেই।
- **খ:** এটা উচ্চতার সূত্র।
- **গ:** g_d = g(1 − d/R)।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"7.35 m/s²"},{"key":"c","text":"4.9 m/s²"},{"key":"d","text":"6.27 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 1600/6400)।
≈ 7.35 m/s²।

অন্যগুলো কেন নয়:
- **ক:** g_d = g(1 − d/R)।
- **গ:** গভীরতায় 2 নেই।
- **ঘ:** এটা উচ্চতার সূত্র।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35 m/s²"},{"key":"b","text":"4.9 m/s²"},{"key":"c","text":"2.45 m/s²"},{"key":"d","text":"6.27 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 1600/6400)।
≈ 7.35 m/s²।

অন্যগুলো কেন নয়:
- **খ:** গভীরতায় 2 নেই।
- **গ:** g_d = g(1 − d/R)।
- **ঘ:** এটা উচ্চতার সূত্র।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.45 m/s²"},{"key":"b","text":"7.35 m/s²"},{"key":"c","text":"6.27 m/s²"},{"key":"d","text":"4.9 m/s²"}]$j$::jsonb, 'engine:AP1.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 2) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1600 km গভীরে অভিকর্ষজ ত্বরণ কত m/s²? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_d = g(1 − d/R) = 9.8(1 − 1600/6400)।
≈ 7.35 m/s²।

অন্যগুলো কেন নয়:
- **ক:** g_d = g(1 − d/R)।
- **গ:** এটা উচ্চতার সূত্র।
- **ঘ:** গভীরতায় 2 নেই।

> কেন্দ্রে g = 0; একই ক্ষুদ্র হ্রাসে গভীরতা = 2 × উচ্চতা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.5.t001', pg_temp.tid('phy1', 6, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.5.t001","topic":5,"level":3,"vars":{"h":{"set":[600,1000,3600]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে {h} km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)"],"answer":"sqrt(9.8*6.4e6*6.4e6/((6400 + h)*1000))/1000","format":"r2","positive":true,"distractors":[{"expr":"sqrt(9.8*6.4e6)/1000","why":"এটা ভূপৃষ্ঠের কাছের বেগ।"},{"expr":"sqrt(2*9.8*6.4e6*6.4e6/((6400 + h)*1000))/1000","why":"এটা ঐ উচ্চতায় মুক্তিবেগ।"},{"expr":"sqrt(9.8*(6400 + h)*1000)/1000","why":"v = √(gR²/(R + h))।"}],"solution":["v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / ({=6400+h|int}×10³))।","≈ {=sqrt(9.8*6.4e6*6.4e6/((6400 + h)*1000))/1000|r2} km/s।"],"unit":"km/s"}],"concept":["উচ্চতা বাড়লে কক্ষপথ বেগ কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.92 km/s"},{"key":"b","text":"8.52 km/s"},{"key":"c","text":"7.37 km/s"},{"key":"d","text":"10.42 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7400×10³))।
≈ 7.37 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **খ:** v = √(gR²/(R + h))।
- **ঘ:** এটা ঐ উচ্চতায় মুক্তিবেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.37 km/s"},{"key":"b","text":"10.42 km/s"},{"key":"c","text":"8.52 km/s"},{"key":"d","text":"7.92 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7400×10³))।
≈ 7.37 km/s।

অন্যগুলো কেন নয়:
- **খ:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **গ:** v = √(gR²/(R + h))।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের বেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.9 km/s"},{"key":"b","text":"8.96 km/s"},{"key":"c","text":"6.34 km/s"},{"key":"d","text":"7.92 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (10000×10³))।
≈ 6.34 km/s।

অন্যগুলো কেন নয়:
- **ক:** v = √(gR²/(R + h))।
- **খ:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের বেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.92 km/s"},{"key":"b","text":"8.28 km/s"},{"key":"c","text":"10.71 km/s"},{"key":"d","text":"7.57 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7000×10³))।
≈ 7.57 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **খ:** v = √(gR²/(R + h))।
- **গ:** এটা ঐ উচ্চতায় মুক্তিবেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.96 km/s"},{"key":"b","text":"9.9 km/s"},{"key":"c","text":"7.92 km/s"},{"key":"d","text":"6.34 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (10000×10³))।
≈ 6.34 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **খ:** v = √(gR²/(R + h))।
- **গ:** এটা ভূপৃষ্ঠের কাছের বেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.71 km/s"},{"key":"b","text":"7.92 km/s"},{"key":"c","text":"8.28 km/s"},{"key":"d","text":"7.57 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7000×10³))।
≈ 7.57 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **খ:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **গ:** v = √(gR²/(R + h))।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8.52 km/s"},{"key":"b","text":"7.92 km/s"},{"key":"c","text":"10.42 km/s"},{"key":"d","text":"7.37 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7400×10³))।
≈ 7.37 km/s।

অন্যগুলো কেন নয়:
- **ক:** v = √(gR²/(R + h))।
- **খ:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **গ:** এটা ঐ উচ্চতায় মুক্তিবেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.57 km/s"},{"key":"b","text":"10.71 km/s"},{"key":"c","text":"7.92 km/s"},{"key":"d","text":"8.28 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7000×10³))।
≈ 7.57 km/s।

অন্যগুলো কেন নয়:
- **খ:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **গ:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **ঘ:** v = √(gR²/(R + h))।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10.71 km/s"},{"key":"b","text":"8.28 km/s"},{"key":"c","text":"7.57 km/s"},{"key":"d","text":"7.92 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7000×10³))।
≈ 7.57 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **খ:** v = √(gR²/(R + h))।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের বেগ।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.92 km/s"},{"key":"b","text":"7.57 km/s"},{"key":"c","text":"10.71 km/s"},{"key":"d","text":"8.28 km/s"}]$j$::jsonb, 'engine:AP1.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতায় ঘূর্ণায়মান একটি কৃত্রিম উপগ্রহের কক্ষপথ বেগ কত km/s? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = √(gR²/(R + h)) = √(9.8 × (6.4×10⁶)² / (7000×10³))।
≈ 7.57 km/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূপৃষ্ঠের কাছের বেগ।
- **গ:** এটা ঐ উচ্চতায় মুক্তিবেগ।
- **ঘ:** v = √(gR²/(R + h))।

> উচ্চতা বাড়লে কক্ষপথ বেগ কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.5.t002', pg_temp.tid('phy1', 6, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.5.t002","topic":5,"level":4,"vars":{"h":{"set":[600,1000,3600]}},"variants":[{"stems":["ভূপৃষ্ঠ থেকে {h} km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)"],"answer":"2*pi*sqrt(((6400 + h)*1000)^3/(9.8*6.4e6*6.4e6))/60","format":"r1","positive":true,"distractors":[{"expr":"2*pi*sqrt(6.4e6/9.8)/60","why":"এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।"},{"expr":"2*pi*sqrt(((6400 + h)*1000)^3/(9.8*6.4e6*6.4e6))","why":"সেকেন্ডকে মিনিটে।"},{"expr":"pi*sqrt(((6400 + h)*1000)^3/(9.8*6.4e6*6.4e6))/60","why":"T = 2π√(r³/GM)।"}],"solution":["T = 2π√(r³/gR²), r = {=6400+h|int}×10³ m।","≈ {=2*pi*sqrt(((6400 + h)*1000)^3/(9.8*6.4e6*6.4e6))/60|r1} মিনিট।"],"unit":"মিনিট"}],"concept":["T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"6313 মিনিট"},{"key":"b","text":"84.6 মিনিট"},{"key":"c","text":"52.6 মিনিট"},{"key":"d","text":"105.2 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7400×10³ m।
≈ 105.2 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ডকে মিনিটে।
- **খ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **গ:** T = 2π√(r³/GM)।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"165.3 মিনিট"},{"key":"b","text":"82.6 মিনিট"},{"key":"c","text":"9917.1 মিনিট"},{"key":"d","text":"84.6 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(r³/gR²), r = 10000×10³ m।
≈ 165.3 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** T = 2π√(r³/GM)।
- **গ:** সেকেন্ডকে মিনিটে।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"96.8 মিনিট"},{"key":"b","text":"48.4 মিনিট"},{"key":"c","text":"84.6 মিনিট"},{"key":"d","text":"5808.1 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7000×10³ m।
≈ 96.8 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** T = 2π√(r³/GM)।
- **গ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **ঘ:** সেকেন্ডকে মিনিটে।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"48.4 মিনিট"},{"key":"b","text":"5808.1 মিনিট"},{"key":"c","text":"84.6 মিনিট"},{"key":"d","text":"96.8 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7000×10³ m।
≈ 96.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(r³/GM)।
- **খ:** সেকেন্ডকে মিনিটে।
- **গ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"165.3 মিনিট"},{"key":"b","text":"84.6 মিনিট"},{"key":"c","text":"82.6 মিনিট"},{"key":"d","text":"9917.1 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(r³/gR²), r = 10000×10³ m।
≈ 165.3 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **গ:** T = 2π√(r³/GM)।
- **ঘ:** সেকেন্ডকে মিনিটে।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"105.2 মিনিট"},{"key":"b","text":"6313 মিনিট"},{"key":"c","text":"52.6 মিনিট"},{"key":"d","text":"84.6 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7400×10³ m।
≈ 105.2 মিনিট।

অন্যগুলো কেন নয়:
- **খ:** সেকেন্ডকে মিনিটে।
- **গ:** T = 2π√(r³/GM)।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"82.6 মিনিট"},{"key":"b","text":"84.6 মিনিট"},{"key":"c","text":"9917.1 মিনিট"},{"key":"d","text":"165.3 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 3600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T = 2π√(r³/gR²), r = 10000×10³ m।
≈ 165.3 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(r³/GM)।
- **খ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **গ:** সেকেন্ডকে মিনিটে।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"5808.1 মিনিট"},{"key":"b","text":"84.6 মিনিট"},{"key":"c","text":"96.8 মিনিট"},{"key":"d","text":"48.4 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7000×10³ m।
≈ 96.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** সেকেন্ডকে মিনিটে।
- **খ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **ঘ:** T = 2π√(r³/GM)।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"84.6 মিনিট"},{"key":"b","text":"105.2 মিনিট"},{"key":"c","text":"6313 মিনিট"},{"key":"d","text":"52.6 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 1000 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7400×10³ m।
≈ 105.2 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।
- **গ:** সেকেন্ডকে মিনিটে।
- **ঘ:** T = 2π√(r³/GM)।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"48.4 মিনিট"},{"key":"b","text":"5808.1 মিনিট"},{"key":"c","text":"96.8 মিনিট"},{"key":"d","text":"84.6 মিনিট"}]$j$::jsonb, 'engine:AP1.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 5) and not exists (select 1 from questions x where x.body = $j$ভূপৃষ্ঠ থেকে 600 km উচ্চতার একটি উপগ্রহের পর্যায়কাল কত মিনিট? (R = 6400 km, g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T = 2π√(r³/gR²), r = 7000×10³ m।
≈ 96.8 মিনিট।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(r³/GM)।
- **খ:** সেকেন্ডকে মিনিটে।
- **ঘ:** এটা ভূপৃষ্ঠের কাছের পর্যায়কাল।

> T² ∝ r³ (কেপলারের তৃতীয় সূত্র)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.4.t001', pg_temp.tid('phy1', 6, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.4.t001","topic":4,"level":3,"vars":{"k":{"set":[2,4,8,9]},"m":{"set":[2,3,4]}},"variants":[{"stems":["একটি গ্রহের ভর পৃথিবীর {k} গুণ ও ব্যাসার্ধ {m} গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)"],"answer":"11.2*sqrt(k/m)","format":"r2","positive":true,"distractors":[{"expr":"11.2*k/m","why":"বর্গমূল লাগবে।"},{"expr":"11.2*sqrt(m/k)","why":"vₑ ∝ √(M/R)।"},{"expr":"11.2*sqrt(k*m)","why":"ব্যাসার্ধ হরে।"}],"solution":["vₑ ∝ √(M/R) → vₑ = 11.2√({k}/{m})।","≈ {=11.2*sqrt(k/m)|r2} km/s।"],"unit":"km/s"}],"concept":["মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।"],"constraints":["k != m"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"14.93 km/s"},{"key":"b","text":"12.93 km/s"},{"key":"c","text":"9.7 km/s"},{"key":"d","text":"38.8 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(4/3)।
≈ 12.93 km/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** vₑ ∝ √(M/R)।
- **ঘ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.47 km/s"},{"key":"b","text":"67.2 km/s"},{"key":"c","text":"16.8 km/s"},{"key":"d","text":"25.2 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(9/4)।
≈ 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** vₑ ∝ √(M/R)।
- **খ:** ব্যাসার্ধ হরে।
- **ঘ:** বর্গমূল লাগবে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 2 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50.4 km/s"},{"key":"b","text":"23.76 km/s"},{"key":"c","text":"5.28 km/s"},{"key":"d","text":"47.52 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 2 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(9/2)।
≈ 23.76 km/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** vₑ ∝ √(M/R)।
- **ঘ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.86 km/s"},{"key":"b","text":"18.29 km/s"},{"key":"c","text":"54.87 km/s"},{"key":"d","text":"29.87 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(8/3)।
≈ 18.29 km/s।

অন্যগুলো কেন নয়:
- **ক:** vₑ ∝ √(M/R)।
- **গ:** ব্যাসার্ধ হরে।
- **ঘ:** বর্গমূল লাগবে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67.2 km/s"},{"key":"b","text":"16.8 km/s"},{"key":"c","text":"25.2 km/s"},{"key":"d","text":"7.47 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(9/4)।
≈ 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** ব্যাসার্ধ হরে।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** vₑ ∝ √(M/R)।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"27.43 km/s"},{"key":"b","text":"9.14 km/s"},{"key":"c","text":"7.47 km/s"},{"key":"d","text":"13.72 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 2 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(2/3)।
≈ 9.14 km/s।

অন্যগুলো কেন নয়:
- **ক:** ব্যাসার্ধ হরে।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** vₑ ∝ √(M/R)।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9.7 km/s"},{"key":"b","text":"12.93 km/s"},{"key":"c","text":"14.93 km/s"},{"key":"d","text":"38.8 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(4/3)।
≈ 12.93 km/s।

অন্যগুলো কেন নয়:
- **ক:** vₑ ∝ √(M/R)।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25.2 km/s"},{"key":"b","text":"7.47 km/s"},{"key":"c","text":"67.2 km/s"},{"key":"d","text":"16.8 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 9 গুণ ও ব্যাসার্ধ 4 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(9/4)।
≈ 16.8 km/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **খ:** vₑ ∝ √(M/R)।
- **গ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"29.87 km/s"},{"key":"b","text":"18.29 km/s"},{"key":"c","text":"6.86 km/s"},{"key":"d","text":"54.87 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 8 গুণ ও ব্যাসার্ধ 3 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(8/3)।
≈ 18.29 km/s।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল লাগবে।
- **গ:** vₑ ∝ √(M/R)।
- **ঘ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.92 km/s"},{"key":"b","text":"22.4 km/s"},{"key":"c","text":"31.68 km/s"},{"key":"d","text":"15.84 km/s"}]$j$::jsonb, 'engine:AP1.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 4) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের ভর পৃথিবীর 4 গুণ ও ব্যাসার্ধ 2 গুণ। গ্রহটির মুক্তিবেগ কত km/s? (পৃথিবীতে 11.2 km/s)$j$ and x.source_note = 'engine:AP1.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$vₑ ∝ √(M/R) → vₑ = 11.2√(4/2)।
≈ 15.84 km/s।

অন্যগুলো কেন নয়:
- **ক:** vₑ ∝ √(M/R)।
- **খ:** বর্গমূল লাগবে।
- **গ:** ব্যাসার্ধ হরে।

> মুক্তিবেগ নিক্ষিপ্ত বস্তুর ভরের উপর নির্ভর করে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.6.t001', pg_temp.tid('phy1', 6, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.6.t001","topic":6,"level":3,"vars":{"T1":{"set":[1,2]},"r":{"set":[2,4,9]}},"variants":[{"stems":["একটি গ্রহের পর্যায়কাল {T1} বছর। অন্য একটি গ্রহ সূর্য থেকে এর {r} গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?"],"answer":"T1*r^1.5","format":"r2","positive":true,"distractors":[{"expr":"T1*r","why":"T² ∝ r³।"},{"expr":"T1*r*r","why":"ঘাত 3/2।"},{"expr":"T1*sqrt(r)","why":"ঘাত 3/2, ½ নয়।"}],"solution":["T₂ = T₁(r₂/r₁)^(3/2) = {T1} × {r}^(3/2)।","= {=T1*r^1.5|r2} বছর।"],"unit":"বছর"}],"concept":["দূরের গ্রহের বছর অনেক লম্বা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বছর"},{"key":"b","text":"2.83 বছর"},{"key":"c","text":"5.66 বছর"},{"key":"d","text":"4 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 2^(3/2)।
= 5.66 বছর।

অন্যগুলো কেন নয়:
- **ক:** ঘাত 3/2।
- **খ:** ঘাত 3/2, ½ নয়।
- **ঘ:** T² ∝ r³।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 বছর"},{"key":"b","text":"8 বছর"},{"key":"c","text":"32 বছর"},{"key":"d","text":"4 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 4^(3/2)।
= 16 বছর।

অন্যগুলো কেন নয়:
- **খ:** T² ∝ r³।
- **গ:** ঘাত 3/2।
- **ঘ:** ঘাত 3/2, ½ নয়।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বছর"},{"key":"b","text":"4 বছর"},{"key":"c","text":"16 বছর"},{"key":"d","text":"32 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 4^(3/2)।
= 16 বছর।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **খ:** ঘাত 3/2, ½ নয়।
- **ঘ:** ঘাত 3/2।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 9 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"9 বছর"},{"key":"b","text":"3 বছর"},{"key":"c","text":"81 বছর"},{"key":"d","text":"27 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 9 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 1 × 9^(3/2)।
= 27 বছর।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **খ:** ঘাত 3/2, ½ নয়।
- **গ:** ঘাত 3/2।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 বছর"},{"key":"b","text":"4 বছর"},{"key":"c","text":"5.66 বছর"},{"key":"d","text":"2.83 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 2^(3/2)।
= 5.66 বছর।

অন্যগুলো কেন নয়:
- **ক:** ঘাত 3/2।
- **খ:** T² ∝ r³।
- **ঘ:** ঘাত 3/2, ½ নয়।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বছর"},{"key":"b","text":"5.66 বছর"},{"key":"c","text":"8 বছর"},{"key":"d","text":"2.83 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 2^(3/2)।
= 5.66 বছর।

অন্যগুলো কেন নয়:
- **ক:** T² ∝ r³।
- **গ:** ঘাত 3/2।
- **ঘ:** ঘাত 3/2, ½ নয়।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বছর"},{"key":"b","text":"32 বছর"},{"key":"c","text":"16 বছর"},{"key":"d","text":"8 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 4^(3/2)।
= 16 বছর।

অন্যগুলো কেন নয়:
- **ক:** ঘাত 3/2, ½ নয়।
- **খ:** ঘাত 3/2।
- **ঘ:** T² ∝ r³।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 বছর"},{"key":"b","text":"2 বছর"},{"key":"c","text":"2.83 বছর"},{"key":"d","text":"1.41 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 1 × 2^(3/2)।
= 2.83 বছর।

অন্যগুলো কেন নয়:
- **ক:** ঘাত 3/2।
- **খ:** T² ∝ r³।
- **ঘ:** ঘাত 3/2, ½ নয়।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"16 বছর"},{"key":"b","text":"4 বছর"},{"key":"c","text":"32 বছর"},{"key":"d","text":"8 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 2 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 4 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 2 × 4^(3/2)।
= 16 বছর।

অন্যগুলো কেন নয়:
- **খ:** ঘাত 3/2, ½ নয়।
- **গ:** ঘাত 3/2।
- **ঘ:** T² ∝ r³।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41 বছর"},{"key":"b","text":"4 বছর"},{"key":"c","text":"2.83 বছর"},{"key":"d","text":"2 বছর"}]$j$::jsonb, 'engine:AP1.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি গ্রহের পর্যায়কাল 1 বছর। অন্য একটি গ্রহ সূর্য থেকে এর 2 গুণ দূরে থাকলে তার পর্যায়কাল কত বছর?$j$ and x.source_note = 'engine:AP1.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = T₁(r₂/r₁)^(3/2) = 1 × 2^(3/2)।
= 2.83 বছর।

অন্যগুলো কেন নয়:
- **ক:** ঘাত 3/2, ½ নয়।
- **খ:** ঘাত 3/2।
- **ঘ:** T² ∝ r³।

> দূরের গ্রহের বছর অনেক লম্বা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.6.1.t001', pg_temp.tid('phy1', 6, 1), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.6.1.t001","topic":1,"level":4,"vars":{"k":{"set":[3,9]},"d":{"set":[60,90,120]}},"variants":[{"stems":["দুটি গ্রহের ভরের অনুপাত {=k*k|int} : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব {d}×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?"],"answer":"d*k/(k + 1)","format":"r2","positive":true,"distractors":[{"expr":"d/(k + 1)","why":"এটা ছোট গ্রহ থেকে দূরত্ব।"},{"expr":"d*k*k/(k*k + 1)","why":"বর্গমূলের অনুপাতে ভাগ হয়।"},{"expr":"d/2","why":"ভর অসমান।"}],"solution":["GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = {k}।","x = {d}×{k}/{=k+1|int} = {=d*k/(k + 1)|r2} ×10⁴ km।"],"unit":"×10⁴ km"}],"concept":["নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"90 ×10⁴ km"},{"key":"b","text":"108 ×10⁴ km"},{"key":"c","text":"60 ×10⁴ km"},{"key":"d","text":"30 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 120×3/4 = 90 ×10⁴ km।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূলের অনুপাতে ভাগ হয়।
- **গ:** ভর অসমান।
- **ঘ:** এটা ছোট গ্রহ থেকে দূরত্ব।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 90×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"22.5 ×10⁴ km"},{"key":"b","text":"45 ×10⁴ km"},{"key":"c","text":"67.5 ×10⁴ km"},{"key":"d","text":"81 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 90×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 90×3/4 = 67.5 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **খ:** ভর অসমান।
- **ঘ:** বর্গমূলের অনুপাতে ভাগ হয়।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"59.27 ×10⁴ km"},{"key":"b","text":"6 ×10⁴ km"},{"key":"c","text":"30 ×10⁴ km"},{"key":"d","text":"54 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 9।
x = 60×9/10 = 54 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের অনুপাতে ভাগ হয়।
- **খ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **গ:** ভর অসমান।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"60 ×10⁴ km"},{"key":"b","text":"12 ×10⁴ km"},{"key":"c","text":"108 ×10⁴ km"},{"key":"d","text":"118.54 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 9।
x = 120×9/10 = 108 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** ভর অসমান।
- **খ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **ঘ:** বর্গমূলের অনুপাতে ভাগ হয়।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 90×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"81 ×10⁴ km"},{"key":"b","text":"22.5 ×10⁴ km"},{"key":"c","text":"45 ×10⁴ km"},{"key":"d","text":"67.5 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 90×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 90×3/4 = 67.5 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের অনুপাতে ভাগ হয়।
- **খ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **গ:** ভর অসমান।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"108 ×10⁴ km"},{"key":"b","text":"30 ×10⁴ km"},{"key":"c","text":"60 ×10⁴ km"},{"key":"d","text":"90 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 120×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 120×3/4 = 90 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের অনুপাতে ভাগ হয়।
- **খ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **গ:** ভর অসমান।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"54 ×10⁴ km"},{"key":"b","text":"30 ×10⁴ km"},{"key":"c","text":"6 ×10⁴ km"},{"key":"d","text":"59.27 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 9।
x = 60×9/10 = 54 ×10⁴ km।

অন্যগুলো কেন নয়:
- **খ:** ভর অসমান।
- **গ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **ঘ:** বর্গমূলের অনুপাতে ভাগ হয়।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"54 ×10⁴ km"},{"key":"b","text":"45 ×10⁴ km"},{"key":"c","text":"30 ×10⁴ km"},{"key":"d","text":"15 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 60×3/4 = 45 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের অনুপাতে ভাগ হয়।
- **গ:** ভর অসমান।
- **ঘ:** এটা ছোট গ্রহ থেকে দূরত্ব।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"30 ×10⁴ km"},{"key":"b","text":"15 ×10⁴ km"},{"key":"c","text":"54 ×10⁴ km"},{"key":"d","text":"45 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 9 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 3।
x = 60×3/4 = 45 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** ভর অসমান।
- **খ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **গ:** বর্গমূলের অনুপাতে ভাগ হয়।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"59.27 ×10⁴ km"},{"key":"b","text":"54 ×10⁴ km"},{"key":"c","text":"6 ×10⁴ km"},{"key":"d","text":"30 ×10⁴ km"}]$j$::jsonb, 'engine:AP1.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 6, 1) and not exists (select 1 from questions x where x.body = $j$দুটি গ্রহের ভরের অনুপাত 81 : 1 এবং কেন্দ্রদ্বয়ের দূরত্ব 60×10⁴ km। সংযোগ রেখার উপর বড় গ্রহ থেকে কত ×10⁴ km দূরে লব্ধি মহাকর্ষীয় প্রাবল্য শূন্য?$j$ and x.source_note = 'engine:AP1.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$GM/x² = Gm/(d − x)² → x/(d − x) = √(M/m) = 9।
x = 60×9/10 = 54 ×10⁴ km।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূলের অনুপাতে ভাগ হয়।
- **গ:** এটা ছোট গ্রহ থেকে দূরত্ব।
- **ঘ:** ভর অসমান।

> নিরপেক্ষ বিন্দু ছোট ভরের কাছে থাকে।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.2.t001', pg_temp.tid('phy1', 7, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.2.t001","topic":2,"level":3,"vars":{"L":{"set":[1,2,3]},"d":{"set":[0.5,1,2]},"m":{"set":[5,10,20]},"Y":{"set":[1,2]}},"variants":[{"stems":["{L} m লম্বা ও {d} mm ব্যাসের একটি তারে {m} kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক {Y}×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)"],"answer":"m*9.8*L/(pi*(d/2000)^2*Y*1e11)*1000","format":"r2","positive":true,"distractors":[{"expr":"m*9.8*L/(pi*(d/1000)^2*Y*1e11)*1000","why":"ব্যাস দেওয়া — ব্যাসার্ধ d/2।"},{"expr":"m*L/(pi*(d/2000)^2*Y*1e11)*1000","why":"বল = mg।"},{"expr":"m*9.8*L/((d/2000)^2*Y*1e11)*1000","why":"ক্ষেত্রফল πr²।"}],"solution":["A = π({d}/2 ×10⁻³)² ≈ {=pi*(d/2000)^2|sig3} m²; F = {=m*9.8|r1} N।","ΔL = FL/(AY) ≈ {=m*9.8*L/(pi*(d/2000)^2*Y*1e11)*1000|r2} mm।"],"unit":"mm"}],"concept":["ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 1 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.03 mm"},{"key":"b","text":"0.98 mm"},{"key":"c","text":"0.31 mm"},{"key":"d","text":"0.08 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 1 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(1/2 ×10⁻³)² ≈ $7.85\times10^{-7}$ m²; F = 49 N।
ΔL = FL/(AY) ≈ 0.31 mm।

অন্যগুলো কেন নয়:
- **ক:** বল = mg।
- **খ:** ক্ষেত্রফল πr²।
- **ঘ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.5 mm"},{"key":"b","text":"7.84 mm"},{"key":"c","text":"0.25 mm"},{"key":"d","text":"0.62 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A = π(1/2 ×10⁻³)² ≈ $7.85\times10^{-7}$ m²; F = 98 N।
ΔL = FL/(AY) ≈ 2.5 mm।

অন্যগুলো কেন নয়:
- **খ:** ক্ষেত্রফল πr²।
- **গ:** বল = mg।
- **ঘ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.12 mm"},{"key":"b","text":"0.47 mm"},{"key":"c","text":"0.05 mm"},{"key":"d","text":"1.47 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A = π(2/2 ×10⁻³)² ≈ $3.14\times10^{-6}$ m²; F = 49 N।
ΔL = FL/(AY) ≈ 0.47 mm।

অন্যগুলো কেন নয়:
- **ক:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **গ:** বল = mg।
- **ঘ:** ক্ষেত্রফল πr²।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.62 mm"},{"key":"b","text":"0.16 mm"},{"key":"c","text":"0.06 mm"},{"key":"d","text":"1.96 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A = π(1/2 ×10⁻³)² ≈ $7.85\times10^{-7}$ m²; F = 98 N।
ΔL = FL/(AY) ≈ 0.62 mm।

অন্যগুলো কেন নয়:
- **খ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **গ:** বল = mg।
- **ঘ:** ক্ষেত্রফল πr²।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.02 mm"},{"key":"b","text":"31.36 mm"},{"key":"c","text":"9.98 mm"},{"key":"d","text":"2.5 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(0.5/2 ×10⁻³)² ≈ $1.96\times10^{-7}$ m²; F = 98 N।
ΔL = FL/(AY) ≈ 9.98 mm।

অন্যগুলো কেন নয়:
- **ক:** বল = mg।
- **খ:** ক্ষেত্রফল πr²।
- **ঘ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.49 mm"},{"key":"b","text":"0.04 mm"},{"key":"c","text":"0.16 mm"},{"key":"d","text":"0.02 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(2/2 ×10⁻³)² ≈ $3.14\times10^{-6}$ m²; F = 49 N।
ΔL = FL/(AY) ≈ 0.16 mm।

অন্যগুলো কেন নয়:
- **ক:** ক্ষেত্রফল πr²।
- **খ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **ঘ:** বল = mg।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 20 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.25 mm"},{"key":"b","text":"0.51 mm"},{"key":"c","text":"4.99 mm"},{"key":"d","text":"15.68 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 20 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(0.5/2 ×10⁻³)² ≈ $1.96\times10^{-7}$ m²; F = 196 N।
ΔL = FL/(AY) ≈ 4.99 mm।

অন্যগুলো কেন নয়:
- **ক:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **খ:** বল = mg।
- **ঘ:** ক্ষেত্রফল πr²।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.49 mm"},{"key":"b","text":"0.76 mm"},{"key":"c","text":"1.87 mm"},{"key":"d","text":"23.52 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m লম্বা ও 0.5 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A = π(0.5/2 ×10⁻³)² ≈ $1.96\times10^{-7}$ m²; F = 49 N।
ΔL = FL/(AY) ≈ 7.49 mm।

অন্যগুলো কেন নয়:
- **খ:** বল = mg।
- **গ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **ঘ:** ক্ষেত্রফল πr²।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.06 mm"},{"key":"b","text":"0.74 mm"},{"key":"c","text":"0.23 mm"},{"key":"d","text":"0.02 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m লম্বা ও 2 mm ব্যাসের একটি তারে 5 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 2×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(2/2 ×10⁻³)² ≈ $3.14\times10^{-6}$ m²; F = 49 N।
ΔL = FL/(AY) ≈ 0.23 mm।

অন্যগুলো কেন নয়:
- **ক:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **খ:** ক্ষেত্রফল πr²।
- **ঘ:** বল = mg।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.38 mm"},{"key":"b","text":"0.94 mm"},{"key":"c","text":"3.74 mm"},{"key":"d","text":"11.76 mm"}]$j$::jsonb, 'engine:AP1.7.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 2) and not exists (select 1 from questions x where x.body = $j$3 m লম্বা ও 1 mm ব্যাসের একটি তারে 10 kg ভর ঝোলানো হলো। তারের ইয়ং গুণাঙ্ক 1×10¹¹ Pa হলে দৈর্ঘ্য বৃদ্ধি কত mm? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A = π(1/2 ×10⁻³)² ≈ $7.85\times10^{-7}$ m²; F = 98 N।
ΔL = FL/(AY) ≈ 3.74 mm।

অন্যগুলো কেন নয়:
- **ক:** বল = mg।
- **খ:** ব্যাস দেওয়া — ব্যাসার্ধ d/2।
- **ঘ:** ক্ষেত্রফল πr²।

> ব্যাস দ্বিগুণ হলে প্রসারণ এক-চতুর্থাংশ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.4.t001', pg_temp.tid('phy1', 7, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.4.t001","topic":4,"level":3,"vars":{"r":{"set":[1,2,3]},"rho":{"set":[2500,7800,8900]},"eta":{"set":[0.8,1.5]}},"variants":[{"stems":["{r} mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব {rho} kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ {eta} Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)"],"answer":"2*(r/1000)^2*(rho - 1260)*9.8/(9*eta)*100","format":"r2","positive":true,"distractors":[{"expr":"2*(r/1000)^2*rho*9.8/(9*eta)*100","why":"প্লবতা বাদ পড়েছে — (ρ − σ)।"},{"expr":"2*(r/1000)*(rho - 1260)*9.8/(9*eta)*100","why":"ব্যাসার্ধের বর্গ লাগবে।"},{"expr":"(r/1000)^2*(rho - 1260)*9.8/(9*eta)*100","why":"সূত্রে 2 আছে।"}],"solution":["v = 2r²(ρ − σ)g/(9η) = 2×({r}×10⁻³)²×{=rho-1260|int}×9.8/(9×{eta})।","≈ {=2*(r/1000)^2*(rho - 1260)*9.8/(9*eta)*100|r2} cm/s।"],"unit":"cm/s"}],"concept":["প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.45 cm/s"},{"key":"b","text":"360.06 cm/s"},{"key":"c","text":"0.72 cm/s"},{"key":"d","text":"0.36 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(2×10⁻³)²×1240×9.8/(9×1.5)।
≈ 0.72 cm/s।

অন্যগুলো কেন নয়:
- **ক:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **খ:** ব্যাসার্ধের বর্গ লাগবে।
- **ঘ:** সূত্রে 2 আছে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1780.33 cm/s"},{"key":"b","text":"2.12 cm/s"},{"key":"c","text":"0.89 cm/s"},{"key":"d","text":"1.78 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(1×10⁻³)²×6540×9.8/(9×0.8)।
≈ 1.78 cm/s।

অন্যগুলো কেন নয়:
- **ক:** ব্যাসার্ধের বর্গ লাগবে।
- **খ:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **গ:** সূত্রে 2 আছে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.72 cm/s"},{"key":"b","text":"1.45 cm/s"},{"key":"c","text":"0.36 cm/s"},{"key":"d","text":"360.06 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(2×10⁻³)²×1240×9.8/(9×1.5)।
≈ 0.72 cm/s।

অন্যগুলো কেন নয়:
- **খ:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **গ:** সূত্রে 2 আছে।
- **ঘ:** ব্যাসার্ধের বর্গ লাগবে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.95 cm/s"},{"key":"b","text":"949.51 cm/s"},{"key":"c","text":"1.13 cm/s"},{"key":"d","text":"0.47 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(1×10⁻³)²×6540×9.8/(9×1.5)।
≈ 0.95 cm/s।

অন্যগুলো কেন নয়:
- **খ:** ব্যাসার্ধের বর্গ লাগবে।
- **গ:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **ঘ:** সূত্রে 2 আছে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.35 cm/s"},{"key":"b","text":"675.11 cm/s"},{"key":"c","text":"0.68 cm/s"},{"key":"d","text":"2.72 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(2×10⁻³)²×1240×9.8/(9×0.8)।
≈ 1.35 cm/s।

অন্যগুলো কেন নয়:
- **খ:** ব্যাসার্ধের বর্গ লাগবে।
- **গ:** সূত্রে 2 আছে।
- **ঘ:** প্লবতা বাদ পড়েছে — (ρ − σ)।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3560.67 cm/s"},{"key":"b","text":"8.49 cm/s"},{"key":"c","text":"3.56 cm/s"},{"key":"d","text":"7.12 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(2×10⁻³)²×6540×9.8/(9×0.8)।
≈ 7.12 cm/s।

অন্যগুলো কেন নয়:
- **ক:** ব্যাসার্ধের বর্গ লাগবে।
- **খ:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **গ:** সূত্রে 2 আছে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.17 cm/s"},{"key":"b","text":"0.34 cm/s"},{"key":"c","text":"0.68 cm/s"},{"key":"d","text":"337.56 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 2500 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(1×10⁻³)²×1240×9.8/(9×0.8)।
≈ 0.34 cm/s।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2 আছে।
- **গ:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **ঘ:** ব্যাসার্ধের বর্গ লাগবে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.89 cm/s"},{"key":"b","text":"1780.33 cm/s"},{"key":"c","text":"2.12 cm/s"},{"key":"d","text":"1.78 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(1×10⁻³)²×6540×9.8/(9×0.8)।
≈ 1.78 cm/s।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2 আছে।
- **খ:** ব্যাসার্ধের বর্গ লাগবে।
- **গ:** প্লবতা বাদ পড়েছে — (ρ − σ)।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.56 cm/s"},{"key":"b","text":"3560.67 cm/s"},{"key":"c","text":"8.49 cm/s"},{"key":"d","text":"7.12 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 7800 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 0.8 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(2×10⁻³)²×6540×9.8/(9×0.8)।
≈ 7.12 cm/s।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2 আছে।
- **খ:** ব্যাসার্ধের বর্গ লাগবে।
- **গ:** প্লবতা বাদ পড়েছে — (ρ − σ)।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 8900 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.63 cm/s"},{"key":"b","text":"9.98 cm/s"},{"key":"c","text":"3327.64 cm/s"},{"key":"d","text":"4.99 cm/s"}]$j$::jsonb, 'engine:AP1.7.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 4) and not exists (select 1 from questions x where x.body = $j$3 mm ব্যাসার্ধের একটি ধাতব গোলক (ঘনত্ব 8900 kg/m³) গ্লিসারিনে (ঘনত্ব 1260 kg/m³, সান্দ্রতা সহগ 1.5 Pa s) পড়ছে। এর প্রান্তিক বেগ কত cm/s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.7.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = 2r²(ρ − σ)g/(9η) = 2×(3×10⁻³)²×7640×9.8/(9×1.5)।
≈ 9.98 cm/s।

অন্যগুলো কেন নয়:
- **ক:** প্লবতা বাদ পড়েছে — (ρ − σ)।
- **গ:** ব্যাসার্ধের বর্গ লাগবে।
- **ঘ:** সূত্রে 2 আছে।

> প্রান্তিক বেগে ওজন = প্লবতা + সান্দ্র বল।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.5.t001', pg_temp.tid('phy1', 7, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.5.t001","topic":5,"level":3,"vars":{"r":{"set":[0.2,0.25,0.5]},"T":{"set":[0.072,0.07]}},"variants":[{"stems":["{r} mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান {T} N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)"],"answer":"2*T/(r/1000*1000*9.8)*100","format":"r2","positive":true,"distractors":[{"expr":"T/(r/1000*1000*9.8)*100","why":"সূত্রে 2T।"},{"expr":"2*T/(2*r/1000*1000*9.8)*100","why":"ব্যাসার্ধ দেওয়া, ব্যাস নয়।"},{"expr":"2*T/(r*1000*9.8)*100","why":"mm → m।"}],"solution":["h = 2T/(rρg) = 2×{T}/({r}×10⁻³×1000×9.8)।","≈ {=2*T/(r/1000*1000*9.8)*100|r2} cm।"],"unit":"cm"}],"concept":["নল সরু হলে কৈশিক উচ্চতা বাড়ে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.87 cm"},{"key":"b","text":"2.86 cm"},{"key":"c","text":"5.71 cm"},{"key":"d","text":"1.43 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.5×10⁻³×1000×9.8)।
≈ 2.86 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্রে 2T।

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.67 cm"},{"key":"b","text":"0.01 cm"},{"key":"c","text":"14.69 cm"},{"key":"d","text":"7.35 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = 2T/(rρg) = 2×$7.2\times10^{-2}$/(0.2×10⁻³×1000×9.8)।
≈ 7.35 cm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2T।
- **খ:** mm → m।
- **গ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.35 cm"},{"key":"b","text":"0.01 cm"},{"key":"c","text":"14.69 cm"},{"key":"d","text":"3.67 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T/(rρg) = 2×$7.2\times10^{-2}$/(0.2×10⁻³×1000×9.8)।
≈ 7.35 cm।

অন্যগুলো কেন নয়:
- **খ:** mm → m।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্রে 2T।

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.47 cm"},{"key":"b","text":"5.88 cm"},{"key":"c","text":"2.95 cm"},{"key":"d","text":"2.94 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = 2T/(rρg) = 2×$7.2\times10^{-2}$/(0.5×10⁻³×1000×9.8)।
≈ 2.94 cm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 2T।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.14 cm"},{"key":"b","text":"3.57 cm"},{"key":"c","text":"14.29 cm"},{"key":"d","text":"0.01 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.2×10⁻³×1000×9.8)।
≈ 7.14 cm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে 2T।
- **গ:** A common slip value — recheck each step.
- **ঘ:** mm → m।

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"11.43 cm"},{"key":"b","text":"2.86 cm"},{"key":"c","text":"5.71 cm"},{"key":"d","text":"0.01 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.25 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.25×10⁻³×1000×9.8)।
≈ 5.71 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** সূত্রে 2T।
- **ঘ:** mm → m।

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.01 cm"},{"key":"b","text":"3.67 cm"},{"key":"c","text":"7.35 cm"},{"key":"d","text":"14.69 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান $7.2\times10^{-2}$ N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$h = 2T/(rρg) = 2×$7.2\times10^{-2}$/(0.2×10⁻³×1000×9.8)।
≈ 7.35 cm।

অন্যগুলো কেন নয়:
- **ক:** mm → m।
- **খ:** সূত্রে 2T।
- **ঘ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.14 cm"},{"key":"b","text":"0.01 cm"},{"key":"c","text":"3.57 cm"},{"key":"d","text":"14.29 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.2 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.2×10⁻³×1000×9.8)।
≈ 7.14 cm।

অন্যগুলো কেন নয়:
- **খ:** mm → m।
- **গ:** সূত্রে 2T।
- **ঘ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.87 cm"},{"key":"b","text":"2.86 cm"},{"key":"c","text":"1.43 cm"},{"key":"d","text":"5.71 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.5×10⁻³×1000×9.8)।
≈ 2.86 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** সূত্রে 2T।
- **ঘ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.87 cm"},{"key":"b","text":"1.43 cm"},{"key":"c","text":"5.71 cm"},{"key":"d","text":"2.86 cm"}]$j$::jsonb, 'engine:AP1.7.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$0.5 mm ব্যাসার্ধের একটি কাচের নলে পানি (পৃষ্ঠটান 0.07 N/m, স্পর্শ কোণ 0°) কত cm উপরে উঠবে? (g = 9.8 m/s², ঘনত্ব 1000 kg/m³)$j$ and x.source_note = 'engine:AP1.7.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$h = 2T/(rρg) = 2×0.07/(0.5×10⁻³×1000×9.8)।
≈ 2.86 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** সূত্রে 2T।
- **গ:** A common slip value — recheck each step.

> নল সরু হলে কৈশিক উচ্চতা বাড়ে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.5.t002', pg_temp.tid('phy1', 7, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.5.t002","topic":5,"level":4,"vars":{"n":{"set":[8,27,64,1000]},"r":{"set":[1,2]},"T":{"set":[0.072]}},"variants":[{"stems":["{r} mm ব্যাসার্ধের {n}টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান {T} N/m)। কত J শক্তি মুক্ত হবে?"],"answer":"4*pi*(r/1000)^2*T*n*(1 - n^(-1/3))","format":"sig3","positive":true,"distractors":[{"expr":"4*pi*(r/1000)^2*T*n","why":"বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।"},{"expr":"4*pi*(r/1000)^2*T*(n - 1)","why":"বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।"},{"expr":"8*pi*(r/1000)^2*T*n*(1 - n^(-1/3))","why":"ফোঁটার একটাই পৃষ্ঠ।"}],"solution":["বড় ফোঁটার ব্যাসার্ধ R = {=n^(1/3)|r0} × r।","ΔE = T × 4π(nr² − R²) ≈ {=4*pi*(r/1000)^2*T*n*(1 - n^(-1/3))|sig3} J।"],"unit":"J"}],"concept":["পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$2.53\\times10^{-5}$ J"},{"key":"b","text":"$2.9\\times10^{-5}$ J"},{"key":"c","text":"$7.24\\times10^{-6}$ J"},{"key":"d","text":"$1.45\\times10^{-5}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 2 × r।
ΔE = T × 4π(nr² − R²) ≈ $1.45\times10^{-5}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **খ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **গ:** A common slip value — recheck each step.

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 64টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$4.34\\times10^{-5}$ J"},{"key":"b","text":"$5.7\\times10^{-5}$ J"},{"key":"c","text":"$5.79\\times10^{-5}$ J"},{"key":"d","text":"$8.69\\times10^{-5}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 64টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 4 × r।
ΔE = T × 4π(nr² − R²) ≈ $4.34\times10^{-5}$ J।

অন্যগুলো কেন নয়:
- **খ:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **গ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **ঘ:** ফোঁটার একটাই পৃষ্ঠ।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$9.04\\times10^{-4}$ J"},{"key":"b","text":"0.00163 J"},{"key":"c","text":"$9.05\\times10^{-4}$ J"},{"key":"d","text":"$8.14\\times10^{-4}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 10 × r।
ΔE = T × 4π(nr² − R²) ≈ $8.14\times10^{-4}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **খ:** ফোঁটার একটাই পৃষ্ঠ।
- **গ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.00326 J"},{"key":"b","text":"0.00651 J"},{"key":"c","text":"0.00362 J"},{"key":"d","text":"0.00163 J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 10 × r।
ΔE = T × 4π(nr² − R²) ≈ 0.00326 J।

অন্যগুলো কেন নয়:
- **খ:** ফোঁটার একটাই পৃষ্ঠ।
- **গ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **ঘ:** A common slip value — recheck each step.

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$6.33\\times10^{-6}$ J"},{"key":"b","text":"$7.24\\times10^{-6}$ J"},{"key":"c","text":"$3.62\\times10^{-6}$ J"},{"key":"d","text":"$1.81\\times10^{-6}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 2 × r।
ΔE = T × 4π(nr² − R²) ≈ $3.62\times10^{-6}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **খ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **ঘ:** A common slip value — recheck each step.

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$7.24\\times10^{-6}$ J"},{"key":"b","text":"$3.62\\times10^{-6}$ J"},{"key":"c","text":"$6.33\\times10^{-6}$ J"},{"key":"d","text":"$1.81\\times10^{-6}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 8টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 2 × r।
ΔE = T × 4π(nr² − R²) ≈ $3.62\times10^{-6}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **গ:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **ঘ:** A common slip value — recheck each step.

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$2.35\\times10^{-5}$ J"},{"key":"b","text":"$3.26\\times10^{-5}$ J"},{"key":"c","text":"$1.63\\times10^{-5}$ J"},{"key":"d","text":"$2.44\\times10^{-5}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 3 × r।
ΔE = T × 4π(nr² − R²) ≈ $1.63\times10^{-5}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **খ:** ফোঁটার একটাই পৃষ্ঠ।
- **ঘ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"0.00163 J"},{"key":"b","text":"0.00362 J"},{"key":"c","text":"0.00326 J"},{"key":"d","text":"0.00651 J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 mm ব্যাসার্ধের 1000টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 10 × r।
ΔE = T × 4π(nr² − R²) ≈ 0.00326 J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **ঘ:** ফোঁটার একটাই পৃষ্ঠ।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$1.63\\times10^{-5}$ J"},{"key":"b","text":"$2.44\\times10^{-5}$ J"},{"key":"c","text":"$2.35\\times10^{-5}$ J"},{"key":"d","text":"$3.26\\times10^{-5}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 3 × r।
ΔE = T × 4π(nr² − R²) ≈ $1.63\times10^{-5}$ J।

অন্যগুলো কেন নয়:
- **খ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।
- **গ:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **ঘ:** ফোঁটার একটাই পৃষ্ঠ।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"$2.35\\times10^{-5}$ J"},{"key":"b","text":"$3.26\\times10^{-5}$ J"},{"key":"c","text":"$2.44\\times10^{-5}$ J"},{"key":"d","text":"$1.63\\times10^{-5}$ J"}]$j$::jsonb, 'engine:AP1.7.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 mm ব্যাসার্ধের 27টি পানির ফোঁটা মিলে একটি বড় ফোঁটা তৈরি হলো (পৃষ্ঠটান $7.2\times10^{-2}$ N/m)। কত J শক্তি মুক্ত হবে?$j$ and x.source_note = 'engine:AP1.7.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বড় ফোঁটার ব্যাসার্ধ R = 3 × r।
ΔE = T × 4π(nr² − R²) ≈ $1.63\times10^{-5}$ J।

অন্যগুলো কেন নয়:
- **ক:** বড় ফোঁটার ব্যাসার্ধ n^(1/3) r।
- **খ:** ফোঁটার একটাই পৃষ্ঠ।
- **গ:** বড় ফোঁটার পৃষ্ঠশক্তি বিয়োগ করো।

> পৃষ্ঠের ক্ষেত্রফল কমলে শক্তি মুক্ত হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.5.t003', pg_temp.tid('phy1', 7, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.5.t003","topic":5,"level":3,"vars":{"r":{"set":[1,2,5]},"T":{"set":[0.03,0.04]}},"variants":[{"stems":["{r} cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান {T} N/m) ভিতরে অতিরিক্ত চাপ কত Pa?"],"answer":"4*T/(r/100)","format":"r2","positive":true,"distractors":[{"expr":"2*T/(r/100)","why":"বুদবুদের দুটি পৃষ্ঠ — 4T/r।"},{"expr":"4*T/r","why":"cm → m।"},{"expr":"8*T/(r/100)","why":"4T/r, 8 নয়।"}],"solution":["ΔP = 4T/r = 4×{T}/({r}×10⁻²)।","= {=4*T/(r/100)|r2} Pa।"],"unit":"Pa"}],"concept":["ছোট বুদবুদে চাপ বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.06 Pa"},{"key":"b","text":"6 Pa"},{"key":"c","text":"12 Pa"},{"key":"d","text":"3 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP = 4T/r = 4×0.03/(2×10⁻²)।
= 6 Pa।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** 4T/r, 8 নয়।
- **ঘ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.6 Pa"},{"key":"b","text":"0.03 Pa"},{"key":"c","text":"3.2 Pa"},{"key":"d","text":"6.4 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(5×10⁻²)।
= 3.2 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **খ:** cm → m।
- **ঘ:** 4T/r, 8 নয়।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 Pa"},{"key":"b","text":"12 Pa"},{"key":"c","text":"0.12 Pa"},{"key":"d","text":"24 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP = 4T/r = 4×0.03/(1×10⁻²)।
= 12 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **গ:** cm → m।
- **ঘ:** 4T/r, 8 নয়।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.2 Pa"},{"key":"b","text":"1.6 Pa"},{"key":"c","text":"6.4 Pa"},{"key":"d","text":"0.03 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(5×10⁻²)।
= 3.2 Pa।

অন্যগুলো কেন নয়:
- **খ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **গ:** 4T/r, 8 নয়।
- **ঘ:** cm → m।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.16 Pa"},{"key":"b","text":"32 Pa"},{"key":"c","text":"8 Pa"},{"key":"d","text":"16 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(1×10⁻²)।
= 16 Pa।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **খ:** 4T/r, 8 নয়।
- **গ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12 Pa"},{"key":"b","text":"0.12 Pa"},{"key":"c","text":"6 Pa"},{"key":"d","text":"24 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.03 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔP = 4T/r = 4×0.03/(1×10⁻²)।
= 12 Pa।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **ঘ:** 4T/r, 8 নয়।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 Pa"},{"key":"b","text":"16 Pa"},{"key":"c","text":"32 Pa"},{"key":"d","text":"0.16 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(1×10⁻²)।
= 16 Pa।

অন্যগুলো কেন নয়:
- **ক:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **গ:** 4T/r, 8 নয়।
- **ঘ:** cm → m।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.03 Pa"},{"key":"b","text":"3.2 Pa"},{"key":"c","text":"1.6 Pa"},{"key":"d","text":"6.4 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$5 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(5×10⁻²)।
= 3.2 Pa।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **ঘ:** 4T/r, 8 নয়।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 Pa"},{"key":"b","text":"8 Pa"},{"key":"c","text":"16 Pa"},{"key":"d","text":"0.16 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$1 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(1×10⁻²)।
= 16 Pa।

অন্যগুলো কেন নয়:
- **ক:** 4T/r, 8 নয়।
- **খ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।
- **ঘ:** cm → m।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8 Pa"},{"key":"b","text":"0.08 Pa"},{"key":"c","text":"16 Pa"},{"key":"d","text":"4 Pa"}]$j$::jsonb, 'engine:AP1.7.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 5) and not exists (select 1 from questions x where x.body = $j$2 cm ব্যাসার্ধের একটি সাবানের বুদবুদের (পৃষ্ঠটান 0.04 N/m) ভিতরে অতিরিক্ত চাপ কত Pa?$j$ and x.source_note = 'engine:AP1.7.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔP = 4T/r = 4×0.04/(2×10⁻²)।
= 8 Pa।

অন্যগুলো কেন নয়:
- **খ:** cm → m।
- **গ:** 4T/r, 8 নয়।
- **ঘ:** বুদবুদের দুটি পৃষ্ঠ — 4T/r।

> ছোট বুদবুদে চাপ বেশি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.7.3.t001', pg_temp.tid('phy1', 7, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.7.3.t001","topic":3,"level":3,"vars":{"F":{"set":[50,100,200]},"dl":{"set":[0.5,1,2]},"A":{"set":[1,2]},"L":{"set":[1,2]}},"variants":[{"stems":["{L} m লম্বা, {A} mm² প্রস্থচ্ছেদের একটি তার {F} N বলে {dl} mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?"],"answer":"0.5*(F/(A*1e-6))*(dl/1000/L)/1000","format":"r2","positive":true,"distractors":[{"expr":"0.5*F*dl/1000","why":"এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।"},{"expr":"(F/(A*1e-6))*(dl/1000/L)/1000","why":"½ বাদ পড়েছে।"},{"expr":"0.5*(F/(A*1e-6))*(dl/L)/1000","why":"mm → m।"}],"solution":["পীড়ন = {F}/({A}×10⁻⁶) = {=F/(A*1e-6)|sig3} Pa; বিকৃতি = {dl}×10⁻³/{L} = {=dl/1000/L|sig3}।","u = ½ × পীড়ন × বিকৃতি ≈ {=0.5*(F/(A*1e-6))*(dl/1000/L)/1000|r2} kJ/m³।"],"unit":"kJ/m³"}],"concept":["একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 kJ/m³"},{"key":"b","text":"100000 kJ/m³"},{"key":"c","text":"200 kJ/m³"},{"key":"d","text":"100 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = 100/(1×10⁻⁶) = $1\times10^{8}$ Pa; বিকৃতি = 2×10⁻³/1 = 0.002।
u = ½ × পীড়ন × বিকৃতি ≈ 100 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **খ:** mm → m।
- **গ:** ½ বাদ পড়েছে।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা, 2 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.05 kJ/m³"},{"key":"b","text":"25 kJ/m³"},{"key":"c","text":"25000 kJ/m³"},{"key":"d","text":"50 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা, 2 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$পীড়ন = 50/(2×10⁻⁶) = $2.5\times10^{7}$ Pa; বিকৃতি = 2×10⁻³/1 = 0.002।
u = ½ × পীড়ন × বিকৃতি ≈ 25 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **গ:** mm → m।
- **ঘ:** ½ বাদ পড়েছে।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 1 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"25 kJ/m³"},{"key":"b","text":"12500 kJ/m³"},{"key":"c","text":"12.5 kJ/m³"},{"key":"d","text":"0.03 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 1 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পীড়ন = 50/(1×10⁻⁶) = $5\times10^{7}$ Pa; বিকৃতি = 1×10⁻³/2 = $5\times10^{-4}$।
u = ½ × পীড়ন × বিকৃতি ≈ 12.5 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** mm → m।
- **ঘ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 kJ/m³"},{"key":"b","text":"50000 kJ/m³"},{"key":"c","text":"50 kJ/m³"},{"key":"d","text":"0.05 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পীড়ন = 50/(1×10⁻⁶) = $5\times10^{7}$ Pa; বিকৃতি = 2×10⁻³/1 = 0.002।
u = ½ × পীড়ন × বিকৃতি ≈ 50 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** mm → m।
- **ঘ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 0.5 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12500 kJ/m³"},{"key":"b","text":"25 kJ/m³"},{"key":"c","text":"12.5 kJ/m³"},{"key":"d","text":"0.03 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 0.5 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পীড়ন = 100/(1×10⁻⁶) = $1\times10^{8}$ Pa; বিকৃতি = 0.5×10⁻³/2 = $2.5\times10^{-4}$।
u = ½ × পীড়ন × বিকৃতি ≈ 12.5 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** mm → m।
- **খ:** ½ বাদ পড়েছে।
- **ঘ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 1 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 kJ/m³"},{"key":"b","text":"100 kJ/m³"},{"key":"c","text":"50000 kJ/m³"},{"key":"d","text":"50 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 1 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = 200/(1×10⁻⁶) = $2\times10^{8}$ Pa; বিকৃতি = 1×10⁻³/2 = $5\times10^{-4}$।
u = ½ × পীড়ন × বিকৃতি ≈ 50 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **খ:** ½ বাদ পড়েছে।
- **গ:** mm → m।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 kJ/m³"},{"key":"b","text":"0.2 kJ/m³"},{"key":"c","text":"100000 kJ/m³"},{"key":"d","text":"200 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পীড়ন = 200/(1×10⁻⁶) = $2\times10^{8}$ Pa; বিকৃতি = 2×10⁻³/2 = 0.001।
u = ½ × পীড়ন × বিকৃতি ≈ 100 kJ/m³।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **গ:** mm → m।
- **ঘ:** ½ বাদ পড়েছে।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা, 2 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 kJ/m³"},{"key":"b","text":"0.1 kJ/m³"},{"key":"c","text":"50000 kJ/m³"},{"key":"d","text":"100 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা, 2 mm² প্রস্থচ্ছেদের একটি তার 100 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পীড়ন = 100/(2×10⁻⁶) = $5\times10^{7}$ Pa; বিকৃতি = 2×10⁻³/1 = 0.002।
u = ½ × পীড়ন × বিকৃতি ≈ 50 kJ/m³।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **গ:** mm → m।
- **ঘ:** ½ বাদ পড়েছে।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"200 kJ/m³"},{"key":"b","text":"0.2 kJ/m³"},{"key":"c","text":"200000 kJ/m³"},{"key":"d","text":"400 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 200 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$পীড়ন = 200/(1×10⁻⁶) = $2\times10^{8}$ Pa; বিকৃতি = 2×10⁻³/1 = 0.002।
u = ½ × পীড়ন × বিকৃতি ≈ 200 kJ/m³।

অন্যগুলো কেন নয়:
- **খ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।
- **গ:** mm → m।
- **ঘ:** ½ বাদ পড়েছে।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"50 kJ/m³"},{"key":"b","text":"25000 kJ/m³"},{"key":"c","text":"0.05 kJ/m³"},{"key":"d","text":"25 kJ/m³"}]$j$::jsonb, 'engine:AP1.7.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 7, 3) and not exists (select 1 from questions x where x.body = $j$2 m লম্বা, 1 mm² প্রস্থচ্ছেদের একটি তার 50 N বলে 2 mm প্রসারিত হলো। তারে একক আয়তনে সঞ্চিত স্থিতিস্থাপক শক্তি কত kJ/m³?$j$ and x.source_note = 'engine:AP1.7.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$পীড়ন = 50/(1×10⁻⁶) = $5\times10^{7}$ Pa; বিকৃতি = 2×10⁻³/2 = 0.001।
u = ½ × পীড়ন × বিকৃতি ≈ 25 kJ/m³।

অন্যগুলো কেন নয়:
- **ক:** ½ বাদ পড়েছে।
- **খ:** mm → m।
- **গ:** এটা মোট শক্তি (J), প্রতি একক আয়তনে নয়।

> একক আয়তনে শক্তি = ½ × পীড়ন × বিকৃতি।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.1.t001', pg_temp.tid('phy1', 8, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.1.t001","topic":1,"level":3,"vars":{"T":{"set":[1.2,2.4,3.6,6]}},"variants":[{"stems":["সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল {T} s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?"],"answer":"T/12","format":"r2","positive":true,"distractors":[{"expr":"T/4","why":"এটা প্রান্তে পৌঁছাতে সময়।"},{"expr":"T/8","why":"x = A sinωt → ωt = π/6।"},{"expr":"T/6","why":"π/6 ÷ 2π = 1/12।"}],"solution":["A/2 = A sin(2πt/T) → 2πt/T = π/6।","t = T/12 = {=T/12|r2} s।"],"unit":"s"}],"concept":["সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6 s"},{"key":"b","text":"0.9 s"},{"key":"c","text":"0.3 s"},{"key":"d","text":"0.45 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.3 s।

অন্যগুলো কেন নয়:
- **ক:** π/6 ÷ 2π = 1/12।
- **খ:** এটা প্রান্তে পৌঁছাতে সময়।
- **ঘ:** x = A sinωt → ωt = π/6।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.3 s"},{"key":"b","text":"0.2 s"},{"key":"c","text":"0.6 s"},{"key":"d","text":"0.4 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.2 s।

অন্যগুলো কেন নয়:
- **ক:** x = A sinωt → ωt = π/6।
- **গ:** এটা প্রান্তে পৌঁছাতে সময়।
- **ঘ:** π/6 ÷ 2π = 1/12।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 1.2 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.3 s"},{"key":"b","text":"0.2 s"},{"key":"c","text":"0.15 s"},{"key":"d","text":"0.1 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 1.2 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.1 s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রান্তে পৌঁছাতে সময়।
- **খ:** π/6 ÷ 2π = 1/12।
- **গ:** x = A sinωt → ωt = π/6।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.9 s"},{"key":"b","text":"0.45 s"},{"key":"c","text":"0.3 s"},{"key":"d","text":"0.6 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.3 s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রান্তে পৌঁছাতে সময়।
- **খ:** x = A sinωt → ωt = π/6।
- **ঘ:** π/6 ÷ 2π = 1/12।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 s"},{"key":"b","text":"1 s"},{"key":"c","text":"0.75 s"},{"key":"d","text":"1.5 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.5 s।

অন্যগুলো কেন নয়:
- **খ:** π/6 ÷ 2π = 1/12।
- **গ:** x = A sinωt → ωt = π/6।
- **ঘ:** এটা প্রান্তে পৌঁছাতে সময়।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.3 s"},{"key":"b","text":"0.4 s"},{"key":"c","text":"0.6 s"},{"key":"d","text":"0.2 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.2 s।

অন্যগুলো কেন নয়:
- **ক:** x = A sinωt → ωt = π/6।
- **খ:** π/6 ÷ 2π = 1/12।
- **গ:** এটা প্রান্তে পৌঁছাতে সময়।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.45 s"},{"key":"b","text":"0.3 s"},{"key":"c","text":"0.6 s"},{"key":"d","text":"0.9 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.3 s।

অন্যগুলো কেন নয়:
- **ক:** x = A sinωt → ωt = π/6।
- **গ:** π/6 ÷ 2π = 1/12।
- **ঘ:** এটা প্রান্তে পৌঁছাতে সময়।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.3 s"},{"key":"b","text":"0.6 s"},{"key":"c","text":"0.4 s"},{"key":"d","text":"0.2 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 2.4 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.2 s।

অন্যগুলো কেন নয়:
- **ক:** x = A sinωt → ωt = π/6।
- **খ:** এটা প্রান্তে পৌঁছাতে সময়।
- **গ:** π/6 ÷ 2π = 1/12।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 s"},{"key":"b","text":"0.75 s"},{"key":"c","text":"1 s"},{"key":"d","text":"1.5 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.5 s।

অন্যগুলো কেন নয়:
- **খ:** x = A sinωt → ωt = π/6।
- **গ:** π/6 ÷ 2π = 1/12।
- **ঘ:** এটা প্রান্তে পৌঁছাতে সময়।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.9 s"},{"key":"b","text":"0.6 s"},{"key":"c","text":"0.3 s"},{"key":"d","text":"0.45 s"}]$j$::jsonb, 'engine:AP1.8.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে একটি কণার পর্যায়কাল 3.6 s। সাম্যাবস্থা থেকে অর্ধেক বিস্তারে পৌঁছাতে ন্যূনতম কত s লাগবে?$j$ and x.source_note = 'engine:AP1.8.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A/2 = A sin(2πt/T) → 2πt/T = π/6।
t = T/12 = 0.3 s।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রান্তে পৌঁছাতে সময়।
- **খ:** π/6 ÷ 2π = 1/12।
- **ঘ:** x = A sinωt → ωt = π/6।

> সাম্যাবস্থার কাছে কণা দ্রুত, তাই প্রথম অর্ধেক পথে সময় কম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.1.t002', pg_temp.tid('phy1', 8, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.1.t002","topic":1,"level":3,"vars":{"A":{"set":[0.1,0.2,0.25]},"w":{"set":[4,5,10]},"x":{"set":[0.05,0.06,0.08]}},"variants":[{"stems":["x = {A} sin({w}t) (SI) সমীকরণে চলা কণার x = {x} m অবস্থানে বেগ কত m/s?"],"answer":"w*sqrt(A*A - x*x)","format":"r2","positive":true,"distractors":[{"expr":"w*A","why":"এটা সর্বোচ্চ বেগ।"},{"expr":"w*w*x","why":"এটা ত্বরণের মান।"},{"expr":"w*sqrt(A*A + x*x)","why":"√(A² − x²)।"}],"solution":["v = ω√(A² − x²) = {w}√({A}² − {x}²)।","≈ {=w*sqrt(A*A - x*x)|r2} m/s।"],"unit":"m/s"}],"concept":["প্রান্তে v = 0, মাঝে v = ωA।"],"constraints":["x < A"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.97 m/s"},{"key":"b","text":"1.25 m/s"},{"key":"c","text":"1 m/s"},{"key":"d","text":"1.03 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.2² − 0.05²)।
≈ 0.97 m/s।

অন্যগুলো কেন নয়:
- **খ:** এটা ত্বরণের মান।
- **গ:** এটা সর্বোচ্চ বেগ।
- **ঘ:** √(A² − x²)।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.25 sin(5t) (SI) সমীকরণে চলা কণার x = 0.06 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.25 m/s"},{"key":"b","text":"1.21 m/s"},{"key":"c","text":"1.29 m/s"},{"key":"d","text":"1.5 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.25 sin(5t) (SI) সমীকরণে চলা কণার x = 0.06 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.25² − 0.06²)।
≈ 1.21 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **গ:** √(A² − x²)।
- **ঘ:** এটা ত্বরণের মান।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.1 sin(10t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.6 m/s"},{"key":"b","text":"1.28 m/s"},{"key":"c","text":"1 m/s"},{"key":"d","text":"8 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.1 sin(10t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = ω√(A² − x²) = 10√(0.1² − 0.08²)।
≈ 0.6 m/s।

অন্যগুলো কেন নয়:
- **খ:** √(A² − x²)।
- **গ:** এটা সর্বোচ্চ বেগ।
- **ঘ:** এটা ত্বরণের মান।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.06 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.5 m/s"},{"key":"b","text":"1.04 m/s"},{"key":"c","text":"0.95 m/s"},{"key":"d","text":"1 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.06 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.2² − 0.06²)।
≈ 0.95 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ত্বরণের মান।
- **খ:** √(A² − x²)।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.1 sin(5t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.56 m/s"},{"key":"b","text":"0.43 m/s"},{"key":"c","text":"1.25 m/s"},{"key":"d","text":"0.5 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.1 sin(5t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.1² − 0.05²)।
≈ 0.43 m/s।

অন্যগুলো কেন নয়:
- **ক:** √(A² − x²)।
- **গ:** এটা ত্বরণের মান।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.1 sin(10t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.28 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"1 m/s"},{"key":"d","text":"0.6 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.1 sin(10t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = ω√(A² − x²) = 10√(0.1² − 0.08²)।
≈ 0.6 m/s।

অন্যগুলো কেন নয়:
- **ক:** √(A² − x²)।
- **খ:** এটা ত্বরণের মান।
- **গ:** এটা সর্বোচ্চ বেগ।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"1 m/s"},{"key":"c","text":"0.92 m/s"},{"key":"d","text":"1.08 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.2² − 0.08²)।
≈ 0.92 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ত্বরণের মান।
- **খ:** এটা সর্বোচ্চ বেগ।
- **ঘ:** √(A² − x²)।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.2 sin(4t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.77 m/s"},{"key":"b","text":"1.55 m/s"},{"key":"c","text":"0.8 m/s"},{"key":"d","text":"0.82 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.2 sin(4t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = ω√(A² − x²) = 4√(0.2² − 0.05²)।
≈ 0.77 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** এটা সর্বোচ্চ বেগ।
- **ঘ:** √(A² − x²)।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"1.08 m/s"},{"key":"c","text":"0.92 m/s"},{"key":"d","text":"1 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.2 sin(5t) (SI) সমীকরণে চলা কণার x = 0.08 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = ω√(A² − x²) = 5√(0.2² − 0.08²)।
≈ 0.92 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা ত্বরণের মান।
- **খ:** √(A² − x²)।
- **ঘ:** এটা সর্বোচ্চ বেগ।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$x = 0.25 sin(4t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 m/s"},{"key":"b","text":"0.98 m/s"},{"key":"c","text":"1.02 m/s"},{"key":"d","text":"0.8 m/s"}]$j$::jsonb, 'engine:AP1.8.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 1) and not exists (select 1 from questions x where x.body = $j$x = 0.25 sin(4t) (SI) সমীকরণে চলা কণার x = 0.05 m অবস্থানে বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.8.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = ω√(A² − x²) = 4√(0.25² − 0.05²)।
≈ 0.98 m/s।

অন্যগুলো কেন নয়:
- **ক:** এটা সর্বোচ্চ বেগ।
- **গ:** √(A² − x²)।
- **ঘ:** এটা ত্বরণের মান।

> প্রান্তে v = 0, মাঝে v = ωA।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.2.t001', pg_temp.tid('phy1', 8, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.2.t001","topic":2,"level":3,"vars":{"L":{"set":[0.5,1,1.5]},"a":{"set":[1.2,2.2,3.2]}},"variants":[{"stems":["{L} m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট {a} m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)"],"answer":"2*pi*sqrt(L/(9.8 + a))","format":"r2","positive":true,"distractors":[{"expr":"2*pi*sqrt(L/9.8)","why":"লিফটের ত্বরণে কার্যকর g বদলায়।"},{"expr":"2*pi*sqrt(L/(9.8 - a))","why":"উপরে ত্বরণে g_eff = g + a।"},{"expr":"2*pi*sqrt((9.8 + a)/L)","why":"T = 2π√(L/g)।"}],"solution":["g_eff = 9.8 + {a} = {=9.8 + a|r1} m/s²।","T = 2π√({L}/{=9.8 + a|r1}) ≈ {=2*pi*sqrt(L/(9.8 + a))|r2} s।"],"unit":"s"}],"concept":["মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"22.65 s"},{"key":"b","text":"2.45 s"},{"key":"c","text":"2.01 s"},{"key":"d","text":"1.74 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g_eff = 9.8 + 3.2 = 13 m/s²।
T = 2π√(1/13) ≈ 1.74 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(L/g)।
- **খ:** উপরে ত্বরণে g_eff = g + a।
- **গ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.77 s"},{"key":"b","text":"1.81 s"},{"key":"c","text":"2.01 s"},{"key":"d","text":"2.28 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_eff = 9.8 + 2.2 = 12 m/s²।
T = 2π√(1/12) ≈ 1.81 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(L/g)।
- **গ:** লিফটের ত্বরণে কার্যকর g বদলায়।
- **ঘ:** উপরে ত্বরণে g_eff = g + a।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"17.01 s"},{"key":"b","text":"2.62 s"},{"key":"c","text":"2.32 s"},{"key":"d","text":"2.46 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$1.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_eff = 9.8 + 1.2 = 11 m/s²।
T = 2π√(1.5/11) ≈ 2.32 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(L/g)।
- **খ:** উপরে ত্বরণে g_eff = g + a।
- **ঘ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.52 s"},{"key":"b","text":"29.47 s"},{"key":"c","text":"1.42 s"},{"key":"d","text":"1.34 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g_eff = 9.8 + 1.2 = 11 m/s²।
T = 2π√(0.5/11) ≈ 1.34 s।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণে g_eff = g + a।
- **খ:** T = 2π√(L/g)।
- **গ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.73 s"},{"key":"b","text":"32.04 s"},{"key":"c","text":"1.23 s"},{"key":"d","text":"1.42 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_eff = 9.8 + 3.2 = 13 m/s²।
T = 2π√(0.5/13) ≈ 1.23 s।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণে g_eff = g + a।
- **খ:** T = 2π√(L/g)।
- **ঘ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.42 s"},{"key":"b","text":"1.73 s"},{"key":"c","text":"1.23 s"},{"key":"d","text":"32.04 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 3.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$g_eff = 9.8 + 3.2 = 13 m/s²।
T = 2π√(0.5/13) ≈ 1.23 s।

অন্যগুলো কেন নয়:
- **ক:** লিফটের ত্বরণে কার্যকর g বদলায়।
- **খ:** উপরে ত্বরণে g_eff = g + a।
- **ঘ:** T = 2π√(L/g)।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.52 s"},{"key":"b","text":"1.34 s"},{"key":"c","text":"29.47 s"},{"key":"d","text":"1.42 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_eff = 9.8 + 1.2 = 11 m/s²।
T = 2π√(0.5/11) ≈ 1.34 s।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণে g_eff = g + a।
- **গ:** T = 2π√(L/g)।
- **ঘ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.79 s"},{"key":"b","text":"2.22 s"},{"key":"c","text":"17.77 s"},{"key":"d","text":"2.46 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$1.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_eff = 9.8 + 2.2 = 12 m/s²।
T = 2π√(1.5/12) ≈ 2.22 s।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণে g_eff = g + a।
- **গ:** T = 2π√(L/g)।
- **ঘ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"30.78 s"},{"key":"b","text":"1.61 s"},{"key":"c","text":"1.42 s"},{"key":"d","text":"1.28 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 2.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$g_eff = 9.8 + 2.2 = 12 m/s²।
T = 2π√(0.5/12) ≈ 1.28 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(L/g)।
- **খ:** উপরে ত্বরণে g_eff = g + a।
- **গ:** লিফটের ত্বরণে কার্যকর g বদলায়।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.14 s"},{"key":"b","text":"1.89 s"},{"key":"c","text":"2.01 s"},{"key":"d","text":"20.84 s"}]$j$::jsonb, 'engine:AP1.8.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি সরল দোলক একটি লিফটে ঝুলছে। লিফট 1.2 m/s² ত্বরণে উপরে উঠলে দোলকের পর্যায়কাল কত s? (g = 9.8 m/s²)$j$ and x.source_note = 'engine:AP1.8.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$g_eff = 9.8 + 1.2 = 11 m/s²।
T = 2π√(1/11) ≈ 1.89 s।

অন্যগুলো কেন নয়:
- **ক:** উপরে ত্বরণে g_eff = g + a।
- **গ:** লিফটের ত্বরণে কার্যকর g বদলায়।
- **ঘ:** T = 2π√(L/g)।

> মুক্ত পতনে (a = g, নিচে) দোলক দোলে না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.2.t002', pg_temp.tid('phy1', 8, 2), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.2.t002","topic":2,"level":4,"vars":{"p":{"set":[1,2,0.5]}},"variants":[{"stems":["একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে {p}% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?"],"answer":"86400*p/200","format":"r0","positive":true,"distractors":[{"expr":"86400*p/100","why":"T ∝ √L → শতকরা পরিবর্তন অর্ধেক।"},{"expr":"86400*p/400","why":"ΔT/T = ½ ΔL/L।"},{"expr":"p*60","why":"দিনে 86400 s।"}],"solution":["ΔT/T = ½ × ΔL/L = {=p/2|r2}%।","দিনে হারায় ≈ 86400 × {=p/200|sig3} = {=86400*p/200|r0} s।"],"unit":"s"}],"concept":["দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"216 s"},{"key":"b","text":"108 s"},{"key":"c","text":"432 s"},{"key":"d","text":"30 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.25%।
দিনে হারায় ≈ 86400 × 0.0025 = 216 s।

অন্যগুলো কেন নয়:
- **খ:** ΔT/T = ½ ΔL/L।
- **গ:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **ঘ:** দিনে 86400 s।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"432 s"},{"key":"b","text":"864 s"},{"key":"c","text":"120 s"},{"key":"d","text":"1728 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 1%।
দিনে হারায় ≈ 86400 × 0.01 = 864 s।

অন্যগুলো কেন নয়:
- **ক:** ΔT/T = ½ ΔL/L।
- **গ:** দিনে 86400 s।
- **ঘ:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 1% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"432 s"},{"key":"b","text":"60 s"},{"key":"c","text":"216 s"},{"key":"d","text":"864 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 1% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.5%।
দিনে হারায় ≈ 86400 × 0.005 = 432 s।

অন্যগুলো কেন নয়:
- **খ:** দিনে 86400 s।
- **গ:** ΔT/T = ½ ΔL/L।
- **ঘ:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 1% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"864 s"},{"key":"b","text":"432 s"},{"key":"c","text":"216 s"},{"key":"d","text":"60 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 1% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.5%।
দিনে হারায় ≈ 86400 × 0.005 = 432 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **গ:** ΔT/T = ½ ΔL/L।
- **ঘ:** দিনে 86400 s।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1728 s"},{"key":"b","text":"864 s"},{"key":"c","text":"432 s"},{"key":"d","text":"120 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 1%।
দিনে হারায় ≈ 86400 × 0.01 = 864 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **গ:** ΔT/T = ½ ΔL/L।
- **ঘ:** দিনে 86400 s।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"432 s"},{"key":"b","text":"30 s"},{"key":"c","text":"108 s"},{"key":"d","text":"216 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.25%।
দিনে হারায় ≈ 86400 × 0.0025 = 216 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **খ:** দিনে 86400 s।
- **গ:** ΔT/T = ½ ΔL/L।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"120 s"},{"key":"b","text":"864 s"},{"key":"c","text":"432 s"},{"key":"d","text":"1728 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 1%।
দিনে হারায় ≈ 86400 × 0.01 = 864 s।

অন্যগুলো কেন নয়:
- **ক:** দিনে 86400 s।
- **গ:** ΔT/T = ½ ΔL/L।
- **ঘ:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"432 s"},{"key":"b","text":"108 s"},{"key":"c","text":"30 s"},{"key":"d","text":"216 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.25%।
দিনে হারায় ≈ 86400 × 0.0025 = 216 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **খ:** ΔT/T = ½ ΔL/L।
- **গ:** দিনে 86400 s।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"30 s"},{"key":"b","text":"432 s"},{"key":"c","text":"108 s"},{"key":"d","text":"216 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 0.5% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 0.25%।
দিনে হারায় ≈ 86400 × 0.0025 = 216 s।

অন্যগুলো কেন নয়:
- **ক:** দিনে 86400 s।
- **খ:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **গ:** ΔT/T = ½ ΔL/L।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1728 s"},{"key":"b","text":"432 s"},{"key":"c","text":"120 s"},{"key":"d","text":"864 s"}]$j$::jsonb, 'engine:AP1.8.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 2) and not exists (select 1 from questions x where x.body = $j$একটি সেকেন্ড দোলক ঘড়ির দোলকের দৈর্ঘ্য গরমে 2% বেড়ে গেল। ঘড়িটি দিনে প্রায় কত সেকেন্ড হারাবে?$j$ and x.source_note = 'engine:AP1.8.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ΔT/T = ½ × ΔL/L = 1%।
দিনে হারায় ≈ 86400 × 0.01 = 864 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ √L → শতকরা পরিবর্তন অর্ধেক।
- **খ:** ΔT/T = ½ ΔL/L।
- **গ:** দিনে 86400 s।

> দৈর্ঘ্য বাড়লে দোলক ধীর — ঘড়ি স্লো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.3.t001', pg_temp.tid('phy1', 8, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.3.t001","topic":3,"level":3,"vars":{"m":{"set":[0.5,1,2]},"k1":{"set":[100,200]},"k2":{"set":[300,400]}},"variants":[{"stems":["{k1} N/m ও {k2} N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে {m} kg ভর ঝোলানো হলো। দোলনকাল কত s?"],"answer":"2*pi*sqrt(m*(k1 + k2)/(k1*k2))","format":"r2","positive":true,"distractors":[{"expr":"2*pi*sqrt(m/(k1 + k2))","why":"এটা সমান্তরাল সংযোগে।"},{"expr":"2*pi*sqrt(m/k1)","why":"দুটি স্প্রিংই হিসাব করো।"},{"expr":"2*pi*sqrt((k1*k2)/(m*(k1 + k2)))","why":"T = 2π√(m/k)।"}],"solution":["শ্রেণিতে k = k₁k₂/(k₁ + k₂) = {=k1*k2/(k1 + k2)|r2} N/m।","T = 2π√({m}/{=k1*k2/(k1 + k2)|r2}) ≈ {=2*pi*sqrt(m*(k1 + k2)/(k1*k2))|r2} s।"],"unit":"s"}],"concept":["স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.41 s"},{"key":"b","text":"0.31 s"},{"key":"c","text":"0.2 s"},{"key":"d","text":"97.34 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 120 N/m।
T = 2π√(0.5/120) ≈ 0.41 s।

অন্যগুলো কেন নয়:
- **খ:** দুটি স্প্রিংই হিসাব করো।
- **গ:** এটা সমান্তরাল সংযোগে।
- **ঘ:** T = 2π√(m/k)।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.18 s"},{"key":"b","text":"0.38 s"},{"key":"c","text":"0.31 s"},{"key":"d","text":"102.6 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 133.33 N/m।
T = 2π√(0.5/133.33) ≈ 0.38 s।

অন্যগুলো কেন নয়:
- **ক:** এটা সমান্তরাল সংযোগে।
- **গ:** দুটি স্প্রিংই হিসাব করো।
- **ঘ:** T = 2π√(m/k)।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"54.41 s"},{"key":"b","text":"0.31 s"},{"key":"c","text":"0.73 s"},{"key":"d","text":"0.63 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 75 N/m।
T = 2π√(1/75) ≈ 0.73 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(m/k)।
- **খ:** এটা সমান্তরাল সংযোগে।
- **ঘ:** দুটি স্প্রিংই হিসাব করো।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.41 s"},{"key":"b","text":"97.34 s"},{"key":"c","text":"0.2 s"},{"key":"d","text":"0.31 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 120 N/m।
T = 2π√(0.5/120) ≈ 0.41 s।

অন্যগুলো কেন নয়:
- **খ:** T = 2π√(m/k)।
- **গ:** এটা সমান্তরাল সংযোগে।
- **ঘ:** দুটি স্প্রিংই হিসাব করো।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"68.83 s"},{"key":"b","text":"0.28 s"},{"key":"c","text":"0.44 s"},{"key":"d","text":"0.57 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 120 N/m।
T = 2π√(1/120) ≈ 0.57 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(m/k)।
- **খ:** এটা সমান্তরাল সংযোগে।
- **গ:** দুটি স্প্রিংই হিসাব করো।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 2 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.63 s"},{"key":"b","text":"0.81 s"},{"key":"c","text":"48.67 s"},{"key":"d","text":"0.4 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 2 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 120 N/m।
T = 2π√(2/120) ≈ 0.81 s।

অন্যগুলো কেন নয়:
- **ক:** দুটি স্প্রিংই হিসাব করো।
- **গ:** T = 2π√(m/k)।
- **ঘ:** এটা সমান্তরাল সংযোগে।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"72.55 s"},{"key":"b","text":"0.44 s"},{"key":"c","text":"0.26 s"},{"key":"d","text":"0.54 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 1 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 133.33 N/m।
T = 2π√(1/133.33) ≈ 0.54 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(m/k)।
- **খ:** দুটি স্প্রিংই হিসাব করো।
- **গ:** এটা সমান্তরাল সংযোগে।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.44 s"},{"key":"b","text":"76.95 s"},{"key":"c","text":"0.22 s"},{"key":"d","text":"0.51 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 75 N/m।
T = 2π√(0.5/75) ≈ 0.51 s।

অন্যগুলো কেন নয়:
- **ক:** দুটি স্প্রিংই হিসাব করো।
- **খ:** T = 2π√(m/k)।
- **গ:** এটা সমান্তরাল সংযোগে।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"102.6 s"},{"key":"b","text":"0.18 s"},{"key":"c","text":"0.31 s"},{"key":"d","text":"0.38 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$200 N/m ও 400 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 133.33 N/m।
T = 2π√(0.5/133.33) ≈ 0.38 s।

অন্যগুলো কেন নয়:
- **ক:** T = 2π√(m/k)।
- **খ:** এটা সমান্তরাল সংযোগে।
- **গ:** দুটি স্প্রিংই হিসাব করো।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.44 s"},{"key":"b","text":"0.51 s"},{"key":"c","text":"0.22 s"},{"key":"d","text":"76.95 s"}]$j$::jsonb, 'engine:AP1.8.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$100 N/m ও 300 N/m ধ্রুবকের দুটি স্প্রিং শ্রেণিতে জুড়ে 0.5 kg ভর ঝোলানো হলো। দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$শ্রেণিতে k = k₁k₂/(k₁ + k₂) = 75 N/m।
T = 2π√(0.5/75) ≈ 0.51 s।

অন্যগুলো কেন নয়:
- **ক:** দুটি স্প্রিংই হিসাব করো।
- **গ:** এটা সমান্তরাল সংযোগে।
- **ঘ:** T = 2π√(m/k)।

> স্প্রিংয়ের শ্রেণি সংযোগ ধারকের শ্রেণির মতো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.3.t002', pg_temp.tid('phy1', 8, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.3.t002","topic":3,"level":3,"vars":{"T":{"set":[1,2,3]},"n":{"set":[2,4,9]}},"variants":[{"stems":["একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল {T} s। স্প্রিংটিকে সমান {n} টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?"],"answer":"T/sqrt(n)","format":"r2","positive":true,"distractors":[{"expr":"T*sqrt(n)","why":"ছোট টুকরা শক্ত — k বাড়ে।"},{"expr":"T/n","why":"T ∝ 1/√k।"},{"expr":"T","why":"k বদলায়।"}],"solution":["প্রতি টুকরার k' = {n}k।","T' = T/√{n} ≈ {=T/sqrt(n)|r2} s।"],"unit":"s"}],"concept":["স্প্রিং যত ছোট, তত শক্ত।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"0.25 s"},{"key":"c","text":"0.5 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি টুকরার k' = 4k।
T' = T/√4 ≈ 0.5 s।

অন্যগুলো কেন নয়:
- **ক:** ছোট টুকরা শক্ত — k বাড়ে।
- **খ:** T ∝ 1/√k।
- **ঘ:** k বদলায়।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.5 s"},{"key":"b","text":"1 s"},{"key":"c","text":"2 s"},{"key":"d","text":"0.25 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতি টুকরার k' = 4k।
T' = T/√4 ≈ 0.5 s।

অন্যগুলো কেন নয়:
- **খ:** k বদলায়।
- **গ:** ছোট টুকরা শক্ত — k বাড়ে।
- **ঘ:** T ∝ 1/√k।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 2 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.83 s"},{"key":"b","text":"1.41 s"},{"key":"c","text":"1 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 2 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি টুকরার k' = 2k।
T' = T/√2 ≈ 1.41 s।

অন্যগুলো কেন নয়:
- **ক:** ছোট টুকরা শক্ত — k বাড়ে।
- **গ:** T ∝ 1/√k।
- **ঘ:** k বদলায়।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 3 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.75 s"},{"key":"b","text":"3 s"},{"key":"c","text":"1.5 s"},{"key":"d","text":"6 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 3 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি টুকরার k' = 4k।
T' = T/√4 ≈ 1.5 s।

অন্যগুলো কেন নয়:
- **ক:** T ∝ 1/√k।
- **খ:** k বদলায়।
- **ঘ:** ছোট টুকরা শক্ত — k বাড়ে।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67 s"},{"key":"b","text":"0.22 s"},{"key":"c","text":"6 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতি টুকরার k' = 9k।
T' = T/√9 ≈ 0.67 s।

অন্যগুলো কেন নয়:
- **খ:** T ∝ 1/√k।
- **গ:** ছোট টুকরা শক্ত — k বাড়ে।
- **ঘ:** k বদলায়।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 s"},{"key":"b","text":"2 s"},{"key":"c","text":"0.5 s"},{"key":"d","text":"1 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 4 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি টুকরার k' = 4k।
T' = T/√4 ≈ 1 s।

অন্যগুলো কেন নয়:
- **ক:** ছোট টুকরা শক্ত — k বাড়ে।
- **খ:** k বদলায়।
- **গ:** T ∝ 1/√k।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.67 s"},{"key":"b","text":"6 s"},{"key":"c","text":"0.22 s"},{"key":"d","text":"2 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতি টুকরার k' = 9k।
T' = T/√9 ≈ 0.67 s।

অন্যগুলো কেন নয়:
- **খ:** ছোট টুকরা শক্ত — k বাড়ে।
- **গ:** T ∝ 1/√k।
- **ঘ:** k বদলায়।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 s"},{"key":"b","text":"0.11 s"},{"key":"c","text":"1 s"},{"key":"d","text":"0.33 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি টুকরার k' = 9k।
T' = T/√9 ≈ 0.33 s।

অন্যগুলো কেন নয়:
- **ক:** ছোট টুকরা শক্ত — k বাড়ে।
- **খ:** T ∝ 1/√k।
- **গ:** k বদলায়।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 s"},{"key":"b","text":"6 s"},{"key":"c","text":"0.22 s"},{"key":"d","text":"0.67 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 2 s। স্প্রিংটিকে সমান 9 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি টুকরার k' = 9k।
T' = T/√9 ≈ 0.67 s।

অন্যগুলো কেন নয়:
- **ক:** k বদলায়।
- **খ:** ছোট টুকরা শক্ত — k বাড়ে।
- **গ:** T ∝ 1/√k।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 2 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.41 s"},{"key":"b","text":"1 s"},{"key":"c","text":"0.71 s"},{"key":"d","text":"0.5 s"}]$j$::jsonb, 'engine:AP1.8.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 3) and not exists (select 1 from questions x where x.body = $j$একটি স্প্রিংয়ে ঝোলানো ভরের দোলনকাল 1 s। স্প্রিংটিকে সমান 2 টুকরা করে একটি টুকরায় একই ভর ঝোলালে দোলনকাল কত s?$j$ and x.source_note = 'engine:AP1.8.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি টুকরার k' = 2k।
T' = T/√2 ≈ 0.71 s।

অন্যগুলো কেন নয়:
- **ক:** ছোট টুকরা শক্ত — k বাড়ে।
- **খ:** k বদলায়।
- **ঘ:** T ∝ 1/√k।

> স্প্রিং যত ছোট, তত শক্ত।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.8.4.t001', pg_temp.tid('phy1', 8, 4), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.8.4.t001","topic":4,"level":3,"vars":{"A":{"set":[4,5,10]},"x":{"set":[1,2,3]}},"variants":[{"stems":["সরল ছন্দিত স্পন্দনে বিস্তার {A} cm। সাম্যাবস্থা থেকে {x} cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?"],"answer":"(A*A - x*x)/(A*A)*100","format":"r1","positive":true,"distractors":[{"expr":"x*x/(A*A)*100","why":"এটা বিভব শক্তির অংশ।"},{"expr":"(A - x)/A*100","why":"শক্তি সরণের বর্গে।"},{"expr":"(A*A - x*x)/(A*A)*50","why":"মোট শক্তি = ½kA²।"}],"solution":["K/E = (A² − x²)/A² = ({=A*A|int} − {=x*x|int})/{=A*A|int}।","≈ {=(A*A - x*x)/(A*A)*100|r1}%।"],"unit":"%"}],"concept":["x = A/√2 এ K = U।"],"constraints":["x < A"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 5 cm। সাম্যাবস্থা থেকে 3 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"32 %"},{"key":"b","text":"36 %"},{"key":"c","text":"64 %"},{"key":"d","text":"40 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 5 cm। সাম্যাবস্থা থেকে 3 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$K/E = (A² − x²)/A² = (25 − 9)/25।
≈ 64%।

অন্যগুলো কেন নয়:
- **ক:** মোট শক্তি = ½kA²।
- **খ:** এটা বিভব শক্তির অংশ।
- **ঘ:** শক্তি সরণের বর্গে।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 2 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.5 %"},{"key":"b","text":"50 %"},{"key":"c","text":"25 %"},{"key":"d","text":"75 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 2 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K/E = (A² − x²)/A² = (16 − 4)/16।
≈ 75%।

অন্যগুলো কেন নয়:
- **ক:** মোট শক্তি = ½kA²।
- **খ:** শক্তি সরণের বর্গে।
- **গ:** এটা বিভব শক্তির অংশ।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 5 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"96 %"},{"key":"b","text":"4 %"},{"key":"c","text":"48 %"},{"key":"d","text":"80 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 5 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$K/E = (A² − x²)/A² = (25 − 1)/25।
≈ 96%।

অন্যগুলো কেন নয়:
- **খ:** এটা বিভব শক্তির অংশ।
- **গ:** মোট শক্তি = ½kA²।
- **ঘ:** শক্তি সরণের বর্গে।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 3 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"43.8 %"},{"key":"b","text":"25 %"},{"key":"c","text":"21.9 %"},{"key":"d","text":"56.3 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 3 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$K/E = (A² − x²)/A² = (16 − 9)/16।
≈ 43.8%।

অন্যগুলো কেন নয়:
- **খ:** শক্তি সরণের বর্গে।
- **গ:** মোট শক্তি = ½kA²।
- **ঘ:** এটা বিভব শক্তির অংশ।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"93.8 %"},{"key":"b","text":"46.9 %"},{"key":"c","text":"75 %"},{"key":"d","text":"6.3 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$K/E = (A² − x²)/A² = (16 − 1)/16।
≈ 93.8%।

অন্যগুলো কেন নয়:
- **খ:** মোট শক্তি = ½kA²।
- **গ:** শক্তি সরণের বর্গে।
- **ঘ:** এটা বিভব শক্তির অংশ।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"90 %"},{"key":"b","text":"99 %"},{"key":"c","text":"1 %"},{"key":"d","text":"49.5 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$K/E = (A² − x²)/A² = (100 − 1)/100।
≈ 99%।

অন্যগুলো কেন নয়:
- **ক:** শক্তি সরণের বর্গে।
- **গ:** এটা বিভব শক্তির অংশ।
- **ঘ:** মোট শক্তি = ½kA²।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 2 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"37.5 %"},{"key":"b","text":"25 %"},{"key":"c","text":"50 %"},{"key":"d","text":"75 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 2 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$K/E = (A² − x²)/A² = (16 − 4)/16।
≈ 75%।

অন্যগুলো কেন নয়:
- **ক:** মোট শক্তি = ½kA²।
- **খ:** এটা বিভব শক্তির অংশ।
- **গ:** শক্তি সরণের বর্গে।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.3 %"},{"key":"b","text":"75 %"},{"key":"c","text":"93.8 %"},{"key":"d","text":"46.9 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 4 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$K/E = (A² − x²)/A² = (16 − 1)/16।
≈ 93.8%।

অন্যগুলো কেন নয়:
- **ক:** এটা বিভব শক্তির অংশ।
- **খ:** শক্তি সরণের বর্গে।
- **ঘ:** মোট শক্তি = ½kA²।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 %"},{"key":"b","text":"99 %"},{"key":"c","text":"90 %"},{"key":"d","text":"49.5 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$K/E = (A² − x²)/A² = (100 − 1)/100।
≈ 99%।

অন্যগুলো কেন নয়:
- **ক:** এটা বিভব শক্তির অংশ।
- **গ:** শক্তি সরণের বর্গে।
- **ঘ:** মোট শক্তি = ½kA²।

> x = A/√2 এ K = U।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"99 %"},{"key":"b","text":"1 %"},{"key":"c","text":"49.5 %"},{"key":"d","text":"90 %"}]$j$::jsonb, 'engine:AP1.8.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 8, 4) and not exists (select 1 from questions x where x.body = $j$সরল ছন্দিত স্পন্দনে বিস্তার 10 cm। সাম্যাবস্থা থেকে 1 cm দূরে কণার গতিশক্তি মোট শক্তির শতকরা কত?$j$ and x.source_note = 'engine:AP1.8.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$K/E = (A² − x²)/A² = (100 − 1)/100।
≈ 99%।

অন্যগুলো কেন নয়:
- **খ:** এটা বিভব শক্তির অংশ।
- **গ:** মোট শক্তি = ½kA²।
- **ঘ:** শক্তি সরণের বর্গে।

> x = A/√2 এ K = U।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.1.t001', pg_temp.tid('phy1', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.1.t001","topic":1,"level":3,"vars":{"a":{"set":[100,200,400,600]},"b":{"set":[0.5,1,2,4]}},"variants":[{"stems":["একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin({a}πt − {b}πx) (SI)। তরঙ্গের বেগ কত m/s?"],"answer":"a/b","format":"r1","positive":true,"distractors":[{"expr":"b/a","why":"v = ω/k।"},{"expr":"a/(2*b)","why":"π দুই পাশেই কাটা যায়।"},{"expr":"a*b","why":"v = ω/k।"}],"solution":["ω = {a}π, k = {b}π।","v = ω/k = {a}/{b} = {=a/b|r1} m/s।"],"unit":"m/s"}],"concept":["λ = 2π/k, f = ω/2π, v = fλ = ω/k।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1200 m/s"},{"key":"b","text":"150 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"600 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 600π, k = 2π।
v = ω/k = 600/2 = 300 m/s।

অন্যগুলো কেন নয়:
- **ক:** v = ω/k।
- **খ:** π দুই পাশেই কাটা যায়।
- **ঘ:** A common slip value — recheck each step.

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 0.5πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2400 m/s"},{"key":"b","text":"300 m/s"},{"key":"c","text":"600 m/s"},{"key":"d","text":"1200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 0.5πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ω = 600π, k = 0.5π।
v = ω/k = 600/0.5 = 1200 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = ω/k।
- **গ:** π দুই পাশেই কাটা যায়।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"800 m/s"},{"key":"c","text":"400.1 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 400π, k = 1π।
v = ω/k = 400/1 = 400 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** π দুই পাশেই কাটা যায়।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"600 m/s"},{"key":"b","text":"1200 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"150 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 600π, k = 2π।
v = ω/k = 600/2 = 300 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** v = ω/k।
- **ঘ:** π দুই পাশেই কাটা যায়।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(100πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"100.1 m/s"},{"key":"c","text":"200 m/s"},{"key":"d","text":"50 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(100πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 100π, k = 1π।
v = ω/k = 100/1 = 100 m/s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** π দুই পাশেই কাটা যায়।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"150 m/s"},{"key":"b","text":"600 m/s"},{"key":"c","text":"300 m/s"},{"key":"d","text":"1200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 600π, k = 2π।
v = ω/k = 600/2 = 300 m/s।

অন্যগুলো কেন নয়:
- **ক:** π দুই পাশেই কাটা যায়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** v = ω/k।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(100πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"100 m/s"},{"key":"b","text":"50 m/s"},{"key":"c","text":"25 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(100πt − 2πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 100π, k = 2π।
v = ω/k = 100/2 = 50 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** π দুই পাশেই কাটা যায়।
- **ঘ:** v = ω/k।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"400.1 m/s"},{"key":"b","text":"400 m/s"},{"key":"c","text":"800 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ω = 400π, k = 1π।
v = ω/k = 400/1 = 400 m/s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** π দুই পাশেই কাটা যায়।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 0.5πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"400 m/s"},{"key":"b","text":"1600 m/s"},{"key":"c","text":"800 m/s"},{"key":"d","text":"200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(400πt − 0.5πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ω = 400π, k = 0.5π।
v = ω/k = 400/0.5 = 800 m/s।

অন্যগুলো কেন নয়:
- **ক:** π দুই পাশেই কাটা যায়।
- **খ:** A common slip value — recheck each step.
- **ঘ:** v = ω/k।

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"600 m/s"},{"key":"b","text":"300 m/s"},{"key":"c","text":"600.1 m/s"},{"key":"d","text":"1200 m/s"}]$j$::jsonb, 'engine:AP1.9.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$একটি অগ্রগামী তরঙ্গের সমীকরণ y = 0.02 sin(600πt − 1πx) (SI)। তরঙ্গের বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.9.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ω = 600π, k = 1π।
v = ω/k = 600/1 = 600 m/s।

অন্যগুলো কেন নয়:
- **খ:** π দুই পাশেই কাটা যায়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> λ = 2π/k, f = ω/2π, v = fλ = ω/k।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.1.t002', pg_temp.tid('phy1', 9, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.1.t002","topic":1,"level":3,"vars":{"f":{"set":[200,250,500]},"v":{"set":[330,340,350]},"dx":{"set":[0.1,0.17,0.25]}},"variants":[{"stems":["{f} Hz কম্পাঙ্কের শব্দ বাতাসে {v} m/s বেগে চলছে। তরঙ্গপথে {dx} m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?"],"answer":"360*dx*f/v","format":"r1","positive":true,"distractors":[{"expr":"360*dx*v/f","why":"λ = v/f।"},{"expr":"180*dx*f/v","why":"Δφ = 2πΔx/λ → 360°।"},{"expr":"360*dx/v","why":"λ দিয়ে ভাগ।"}],"solution":["λ = {v}/{f} ≈ {=v/f|r2} m।","Δφ = 360° × {dx}/λ ≈ {=360*dx*f/v|r1}°।"],"unit":"°"}],"concept":["একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"132.4 °"},{"key":"b","text":"61.2 °"},{"key":"c","text":"66.2 °"},{"key":"d","text":"0.3 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 340/500 ≈ 0.68 m।
Δφ = 360° × 0.25/λ ≈ 132.4°।

অন্যগুলো কেন নয়:
- **খ:** λ = v/f।
- **গ:** Δφ = 2πΔx/λ → 360°।
- **ঘ:** λ দিয়ে ভাগ।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"92.7 °"},{"key":"b","text":"40.4 °"},{"key":"c","text":"0.2 °"},{"key":"d","text":"46.4 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 330/500 ≈ 0.66 m।
Δφ = 360° × 0.17/λ ≈ 92.7°।

অন্যগুলো কেন নয়:
- **খ:** λ = v/f।
- **গ:** λ দিয়ে ভাগ।
- **ঘ:** Δφ = 2πΔx/λ → 360°।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"23.2 °"},{"key":"b","text":"46.4 °"},{"key":"c","text":"0.2 °"},{"key":"d","text":"80.8 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = 330/250 ≈ 1.32 m।
Δφ = 360° × 0.17/λ ≈ 46.4°।

অন্যগুলো কেন নয়:
- **ক:** Δφ = 2πΔx/λ → 360°।
- **গ:** λ দিয়ে ভাগ।
- **ঘ:** λ = v/f।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2 °"},{"key":"b","text":"46.4 °"},{"key":"c","text":"40.4 °"},{"key":"d","text":"92.7 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 330 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = 330/500 ≈ 0.66 m।
Δφ = 360° × 0.17/λ ≈ 92.7°।

অন্যগুলো কেন নয়:
- **ক:** λ দিয়ে ভাগ।
- **খ:** Δφ = 2πΔx/λ → 360°।
- **গ:** λ = v/f।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"132.4 °"},{"key":"b","text":"66.2 °"},{"key":"c","text":"0.3 °"},{"key":"d","text":"61.2 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 340/500 ≈ 0.68 m।
Δφ = 360° × 0.25/λ ≈ 132.4°।

অন্যগুলো কেন নয়:
- **খ:** Δφ = 2πΔx/λ → 360°।
- **গ:** λ দিয়ে ভাগ।
- **ঘ:** λ = v/f।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.2 °"},{"key":"b","text":"83.2 °"},{"key":"c","text":"45 °"},{"key":"d","text":"22.5 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.17 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = 340/250 ≈ 1.36 m।
Δφ = 360° × 0.17/λ ≈ 45°।

অন্যগুলো কেন নয়:
- **ক:** λ দিয়ে ভাগ।
- **খ:** λ = v/f।
- **ঘ:** Δφ = 2πΔx/λ → 360°।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 350 m/s বেগে চলছে। তরঙ্গপথে 0.1 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.1 °"},{"key":"b","text":"25.7 °"},{"key":"c","text":"50.4 °"},{"key":"d","text":"12.9 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 350 m/s বেগে চলছে। তরঙ্গপথে 0.1 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = 350/250 ≈ 1.4 m।
Δφ = 360° × 0.1/λ ≈ 25.7°।

অন্যগুলো কেন নয়:
- **ক:** λ দিয়ে ভাগ।
- **গ:** λ = v/f।
- **ঘ:** Δφ = 2πΔx/λ → 360°।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.1 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.2 °"},{"key":"b","text":"26.5 °"},{"key":"c","text":"0.1 °"},{"key":"d","text":"49 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.1 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = 340/250 ≈ 1.36 m।
Δφ = 360° × 0.1/λ ≈ 26.5°।

অন্যগুলো কেন নয়:
- **ক:** Δφ = 2πΔx/λ → 360°।
- **গ:** λ দিয়ে ভাগ।
- **ঘ:** λ = v/f।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"66.2 °"},{"key":"b","text":"61.2 °"},{"key":"c","text":"0.3 °"},{"key":"d","text":"132.4 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$500 Hz কম্পাঙ্কের শব্দ বাতাসে 340 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = 340/500 ≈ 0.68 m।
Δφ = 360° × 0.25/λ ≈ 132.4°।

অন্যগুলো কেন নয়:
- **ক:** Δφ = 2πΔx/λ → 360°।
- **খ:** λ = v/f।
- **গ:** λ দিয়ে ভাগ।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 350 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.3 °"},{"key":"b","text":"32.1 °"},{"key":"c","text":"64.3 °"},{"key":"d","text":"126 °"}]$j$::jsonb, 'engine:AP1.9.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 1) and not exists (select 1 from questions x where x.body = $j$250 Hz কম্পাঙ্কের শব্দ বাতাসে 350 m/s বেগে চলছে। তরঙ্গপথে 0.25 m দূরত্বের দুটি কণার দশা পার্থক্য কত ডিগ্রি?$j$ and x.source_note = 'engine:AP1.9.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = 350/250 ≈ 1.4 m।
Δφ = 360° × 0.25/λ ≈ 64.3°।

অন্যগুলো কেন নয়:
- **ক:** λ দিয়ে ভাগ।
- **খ:** Δφ = 2πΔx/λ → 360°।
- **ঘ:** λ = v/f।

> একটি পূর্ণ তরঙ্গদৈর্ঘ্য = 360° দশা পার্থক্য।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.5.t001', pg_temp.tid('phy1', 9, 5), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.5.t001","topic":5,"level":3,"vars":{"L":{"set":[0.5,0.8,1]},"M":{"set":[2,5,10]},"Ll":{"set":[1,2]},"T":{"set":[50,80,100]}},"variants":[{"stems":["একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য {L} m। তারটির {Ll} m অংশের ভর {M} g এবং টান {T} N। মৌলিক কম্পাঙ্ক কত Hz?"],"answer":"sqrt(T/(M/1000/Ll))/(2*L)","format":"r1","positive":true,"distractors":[{"expr":"sqrt(T/(M/1000/Ll))/L","why":"মৌলিক সুরে λ = 2L।"},{"expr":"sqrt(T/(M/Ll))/(2*L)","why":"g → kg।"},{"expr":"T/(M/1000/Ll)/(2*L)","why":"v = √(T/μ)।"}],"solution":["μ = {M}×10⁻³/{Ll} = {=M/1000/Ll|sig3} kg/m; v = √(T/μ) ≈ {=sqrt(T/(M/1000/Ll))|r1} m/s।","f = v/2L ≈ {=sqrt(T/(M/1000/Ll))/(2*L)|r1} Hz।"],"unit":"Hz"}],"concept":["f ∝ √T, ∝ 1/L, ∝ 1/√μ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 5 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"126.5 Hz"},{"key":"b","text":"4 Hz"},{"key":"c","text":"16000 Hz"},{"key":"d","text":"253 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 5 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$μ = 5×10⁻³/1 = 0.005 kg/m; v = √(T/μ) ≈ 126.5 m/s।
f = v/2L ≈ 126.5 Hz।

অন্যগুলো কেন নয়:
- **খ:** g → kg।
- **গ:** v = √(T/μ)।
- **ঘ:** মৌলিক সুরে λ = 2L।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 2 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.3 Hz"},{"key":"b","text":"400 Hz"},{"key":"c","text":"40000 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 2 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = 2×10⁻³/1 = 0.002 kg/m; v = √(T/μ) ≈ 200 m/s।
f = v/2L ≈ 200 Hz।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** মৌলিক সুরে λ = 2L।
- **গ:** v = √(T/μ)।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 10 g এবং টান 100 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"176.8 Hz"},{"key":"b","text":"2.8 Hz"},{"key":"c","text":"88.4 Hz"},{"key":"d","text":"12500 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 10 g এবং টান 100 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = 10×10⁻³/2 = 0.005 kg/m; v = √(T/μ) ≈ 141.4 m/s।
f = v/2L ≈ 88.4 Hz।

অন্যগুলো কেন নয়:
- **ক:** মৌলিক সুরে λ = 2L।
- **খ:** g → kg।
- **ঘ:** v = √(T/μ)।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 1 m। তারটির 2 m অংশের ভর 10 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"8000 Hz"},{"key":"b","text":"126.5 Hz"},{"key":"c","text":"63.2 Hz"},{"key":"d","text":"2 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 1 m। তারটির 2 m অংশের ভর 10 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = 10×10⁻³/2 = 0.005 kg/m; v = √(T/μ) ≈ 126.5 m/s।
f = v/2L ≈ 63.2 Hz।

অন্যগুলো কেন নয়:
- **ক:** v = √(T/μ)।
- **খ:** মৌলিক সুরে λ = 2L।
- **ঘ:** g → kg।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 10 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"141.4 Hz"},{"key":"b","text":"5000 Hz"},{"key":"c","text":"70.7 Hz"},{"key":"d","text":"2.2 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 10 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = 10×10⁻³/1 = 0.01 kg/m; v = √(T/μ) ≈ 70.7 m/s।
f = v/2L ≈ 70.7 Hz।

অন্যগুলো কেন নয়:
- **ক:** মৌলিক সুরে λ = 2L।
- **খ:** v = √(T/μ)।
- **ঘ:** g → kg।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 1 m অংশের ভর 10 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"44.2 Hz"},{"key":"b","text":"88.4 Hz"},{"key":"c","text":"1.4 Hz"},{"key":"d","text":"3125 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 1 m অংশের ভর 10 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$μ = 10×10⁻³/1 = 0.01 kg/m; v = √(T/μ) ≈ 70.7 m/s।
f = v/2L ≈ 44.2 Hz।

অন্যগুলো কেন নয়:
- **খ:** মৌলিক সুরে λ = 2L।
- **গ:** g → kg।
- **ঘ:** v = √(T/μ)।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 5 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.5 Hz"},{"key":"b","text":"111.8 Hz"},{"key":"c","text":"20000 Hz"},{"key":"d","text":"223.6 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 5 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$μ = 5×10⁻³/2 = 0.0025 kg/m; v = √(T/μ) ≈ 178.9 m/s।
f = v/2L ≈ 111.8 Hz।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **গ:** v = √(T/μ)।
- **ঘ:** মৌলিক সুরে λ = 2L।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 2 g এবং টান 100 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7.1 Hz"},{"key":"b","text":"447.2 Hz"},{"key":"c","text":"50000 Hz"},{"key":"d","text":"223.6 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 2 g এবং টান 100 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = 2×10⁻³/1 = 0.002 kg/m; v = √(T/μ) ≈ 223.6 m/s।
f = v/2L ≈ 223.6 Hz।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** মৌলিক সুরে λ = 2L।
- **গ:** v = √(T/μ)।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 2 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"353.6 Hz"},{"key":"b","text":"50000 Hz"},{"key":"c","text":"5.6 Hz"},{"key":"d","text":"176.8 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.8 m। তারটির 2 m অংশের ভর 2 g এবং টান 80 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = 2×10⁻³/2 = 0.001 kg/m; v = √(T/μ) ≈ 282.8 m/s।
f = v/2L ≈ 176.8 Hz।

অন্যগুলো কেন নয়:
- **ক:** মৌলিক সুরে λ = 2L।
- **খ:** v = √(T/μ)।
- **গ:** g → kg।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 5 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10000 Hz"},{"key":"b","text":"200 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"3.2 Hz"}]$j$::jsonb, 'engine:AP1.9.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 5) and not exists (select 1 from questions x where x.body = $j$একটি টানা তারের দুই প্রান্তের মধ্যবর্তী কম্পমান অংশের দৈর্ঘ্য 0.5 m। তারটির 1 m অংশের ভর 5 g এবং টান 50 N। মৌলিক কম্পাঙ্ক কত Hz?$j$ and x.source_note = 'engine:AP1.9.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = 5×10⁻³/1 = 0.005 kg/m; v = √(T/μ) ≈ 100 m/s।
f = v/2L ≈ 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** v = √(T/μ)।
- **খ:** মৌলিক সুরে λ = 2L।
- **ঘ:** g → kg।

> f ∝ √T, ∝ 1/L, ∝ 1/√μ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.3.t001', pg_temp.tid('phy1', 9, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.3.t001","topic":3,"level":3,"vars":{"L":{"set":[0.25,0.5,0.85]},"v":{"set":[340]}},"variants":[{"stems":["{L} m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ {v} m/s, প্রান্ত সংশোধন নগণ্য)"],"answer":"v/(4*L)","format":"r1","positive":true,"distractors":[{"expr":"v/(2*L)","why":"এটা খোলা নলের।"},{"expr":"v/L","why":"বন্ধ নলে λ = 4L।"},{"expr":"3*v/(4*L)","why":"এটা প্রথম উপসুর।"}],"solution":["বন্ধ নলে মৌলিক সুরে L = λ/4।","f = v/4L = {v}/(4×{L}) = {=v/(4*L)|r1} Hz।"],"unit":"Hz"}],"concept":["বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"680 Hz"},{"key":"b","text":"1020 Hz"},{"key":"c","text":"1360 Hz"},{"key":"d","text":"340 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.25) = 340 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা খোলা নলের।
- **খ:** এটা প্রথম উপসুর।
- **গ:** বন্ধ নলে λ = 4L।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"300 Hz"},{"key":"b","text":"400 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.85) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা প্রথম উপসুর।
- **খ:** বন্ধ নলে λ = 4L।
- **ঘ:** এটা খোলা নলের।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"680 Hz"},{"key":"b","text":"340 Hz"},{"key":"c","text":"1020 Hz"},{"key":"d","text":"1360 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.25) = 340 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা খোলা নলের।
- **গ:** এটা প্রথম উপসুর।
- **ঘ:** বন্ধ নলে λ = 4L।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1360 Hz"},{"key":"b","text":"1020 Hz"},{"key":"c","text":"680 Hz"},{"key":"d","text":"340 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.25) = 340 Hz।

অন্যগুলো কেন নয়:
- **ক:** বন্ধ নলে λ = 4L।
- **খ:** এটা প্রথম উপসুর।
- **গ:** এটা খোলা নলের।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"680 Hz"},{"key":"b","text":"510 Hz"},{"key":"c","text":"170 Hz"},{"key":"d","text":"340 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.5) = 170 Hz।

অন্যগুলো কেন নয়:
- **ক:** বন্ধ নলে λ = 4L।
- **খ:** এটা প্রথম উপসুর।
- **ঘ:** এটা খোলা নলের।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"200 Hz"},{"key":"b","text":"100 Hz"},{"key":"c","text":"400 Hz"},{"key":"d","text":"300 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.85) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা খোলা নলের।
- **গ:** বন্ধ নলে λ = 4L।
- **ঘ:** এটা প্রথম উপসুর।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"340 Hz"},{"key":"b","text":"680 Hz"},{"key":"c","text":"510 Hz"},{"key":"d","text":"170 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.5) = 170 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা খোলা নলের।
- **খ:** বন্ধ নলে λ = 4L।
- **গ:** এটা প্রথম উপসুর।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"340 Hz"},{"key":"b","text":"1360 Hz"},{"key":"c","text":"680 Hz"},{"key":"d","text":"1020 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.25) = 340 Hz।

অন্যগুলো কেন নয়:
- **খ:** বন্ধ নলে λ = 4L।
- **গ:** এটা খোলা নলের।
- **ঘ:** এটা প্রথম উপসুর।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"680 Hz"},{"key":"b","text":"1360 Hz"},{"key":"c","text":"1020 Hz"},{"key":"d","text":"340 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.25 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.25) = 340 Hz।

অন্যগুলো কেন নয়:
- **ক:** এটা খোলা নলের।
- **খ:** বন্ধ নলে λ = 4L।
- **গ:** এটা প্রথম উপসুর।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"400 Hz"},{"key":"b","text":"300 Hz"},{"key":"c","text":"100 Hz"},{"key":"d","text":"200 Hz"}]$j$::jsonb, 'engine:AP1.9.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 3) and not exists (select 1 from questions x where x.body = $j$0.85 m লম্বা একমুখ বন্ধ একটি নলের মৌলিক কম্পাঙ্ক কত Hz? (শব্দের বেগ 340 m/s, প্রান্ত সংশোধন নগণ্য)$j$ and x.source_note = 'engine:AP1.9.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$বন্ধ নলে মৌলিক সুরে L = λ/4।
f = v/4L = 340/(4×0.85) = 100 Hz।

অন্যগুলো কেন নয়:
- **ক:** বন্ধ নলে λ = 4L।
- **খ:** এটা প্রথম উপসুর।
- **ঘ:** এটা খোলা নলের।

> বন্ধ নলে শুধু বিজোড় সমমেল (1, 3, 5…)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.6.t001', pg_temp.tid('phy1', 9, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.6.t001","topic":6,"level":3,"vars":{"n":{"set":[10,100,1000,2]}},"variants":[{"stems":["একটি শব্দের তীব্রতা {n} গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?"],"answer":"10*lg(n)","format":"r1","positive":true,"distractors":[{"expr":"lg(n)","why":"β = 10 log(I/I₀)।"},{"expr":"10*n","why":"লগারিদমিক মাপ।"},{"expr":"20*lg(n)","why":"বিস্তার নয়, তীব্রতা গুণ হয়েছে।"}],"solution":["Δβ = 10 log({n})।","≈ {=10*lg(n)|r1} dB।"],"unit":"dB"}],"concept":["তীব্রতা 10 গুণ → +10 dB।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 dB"},{"key":"b","text":"3 dB"},{"key":"c","text":"20 dB"},{"key":"d","text":"0.3 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 log(2)।
≈ 3 dB।

অন্যগুলো কেন নয়:
- **ক:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **গ:** লগারিদমিক মাপ।
- **ঘ:** β = 10 log(I/I₀)।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 10 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 dB"},{"key":"b","text":"1 dB"},{"key":"c","text":"100 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 10 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 log(10)।
≈ 10 dB।

অন্যগুলো কেন নয়:
- **খ:** β = 10 log(I/I₀)।
- **গ:** লগারিদমিক মাপ।
- **ঘ:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1000 dB"},{"key":"b","text":"2 dB"},{"key":"c","text":"40 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δβ = 10 log(100)।
≈ 20 dB।

অন্যগুলো কেন নয়:
- **ক:** লগারিদমিক মাপ।
- **খ:** β = 10 log(I/I₀)।
- **গ:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 dB"},{"key":"b","text":"20 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"1000 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 log(100)।
≈ 20 dB।

অন্যগুলো কেন নয়:
- **ক:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **গ:** β = 10 log(I/I₀)।
- **ঘ:** লগারিদমিক মাপ।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"40 dB"},{"key":"b","text":"1000 dB"},{"key":"c","text":"2 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 100 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Δβ = 10 log(100)।
≈ 20 dB।

অন্যগুলো কেন নয়:
- **ক:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **খ:** লগারিদমিক মাপ।
- **গ:** β = 10 log(I/I₀)।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 dB"},{"key":"b","text":"6 dB"},{"key":"c","text":"20 dB"},{"key":"d","text":"0.3 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 log(2)।
≈ 3 dB।

অন্যগুলো কেন নয়:
- **খ:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **গ:** লগারিদমিক মাপ।
- **ঘ:** β = 10 log(I/I₀)।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 dB"},{"key":"b","text":"0.3 dB"},{"key":"c","text":"3 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 2 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Δβ = 10 log(2)।
≈ 3 dB।

অন্যগুলো কেন নয়:
- **ক:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **খ:** β = 10 log(I/I₀)।
- **ঘ:** লগারিদমিক মাপ।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 1000 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 dB"},{"key":"b","text":"30 dB"},{"key":"c","text":"10000 dB"},{"key":"d","text":"60 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 1000 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 log(1000)।
≈ 30 dB।

অন্যগুলো কেন নয়:
- **ক:** β = 10 log(I/I₀)।
- **গ:** লগারিদমিক মাপ।
- **ঘ:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 10 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"10 dB"},{"key":"b","text":"100 dB"},{"key":"c","text":"1 dB"},{"key":"d","text":"20 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 10 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Δβ = 10 log(10)।
≈ 10 dB।

অন্যগুলো কেন নয়:
- **খ:** লগারিদমিক মাপ।
- **গ:** β = 10 log(I/I₀)।
- **ঘ:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি শব্দের তীব্রতা 1000 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"60 dB"},{"key":"b","text":"30 dB"},{"key":"c","text":"10000 dB"},{"key":"d","text":"3 dB"}]$j$::jsonb, 'engine:AP1.9.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 6) and not exists (select 1 from questions x where x.body = $j$একটি শব্দের তীব্রতা 1000 গুণ করা হলো। তীব্রতা লেভেল কত dB বাড়বে?$j$ and x.source_note = 'engine:AP1.9.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Δβ = 10 log(1000)।
≈ 30 dB।

অন্যগুলো কেন নয়:
- **ক:** বিস্তার নয়, তীব্রতা গুণ হয়েছে।
- **গ:** লগারিদমিক মাপ।
- **ঘ:** β = 10 log(I/I₀)।

> তীব্রতা 10 গুণ → +10 dB।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.9.2.t001', pg_temp.tid('phy1', 9, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.9.2.t001","topic":2,"level":3,"vars":{"a1":{"set":[3,4,5]},"a2":{"set":[2,3]},"ph":{"set":[60,90,120]}},"variants":[{"stems":["একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার {a1} mm ও {a2} mm, দশা পার্থক্য {ph}°। উপরিপাতনে লব্ধি বিস্তার কত mm?"],"answer":"sqrt(a1*a1 + a2*a2 + 2*a1*a2*cos(ph))","format":"r2","positive":true,"distractors":[{"expr":"a1 + a2","why":"এটা একই দশায়।"},{"expr":"sqrt(a1*a1 + a2*a2)","why":"দশা পার্থক্য 90° নয়।"},{"expr":"sqrt(a1*a1 + a2*a2 - 2*a1*a2*cos(ph))","why":"সূত্রে +2a₁a₂cosφ।"}],"solution":["A² = a₁² + a₂² + 2a₁a₂cosφ।","A ≈ {=sqrt(a1*a1 + a2*a2 + 2*a1*a2*cos(ph))|r2} mm।"],"unit":"mm"}],"concept":["ভেক্টর যোগের মতোই দশাকে কোণ ধরো।"],"constraints":["a1 != a2","ph != 90"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 2 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.29 mm"},{"key":"b","text":"6 mm"},{"key":"c","text":"4.47 mm"},{"key":"d","text":"3.46 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 2 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 5.29 mm।

অন্যগুলো কেন নয়:
- **খ:** এটা একই দশায়।
- **গ:** দশা পার্থক্য 90° নয়।
- **ঘ:** সূত্রে +2a₁a₂cosφ।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.83 mm"},{"key":"b","text":"7 mm"},{"key":"c","text":"8 mm"},{"key":"d","text":"4.36 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 7 mm।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য 90° নয়।
- **গ:** এটা একই দশায়।
- **ঘ:** সূত্রে +2a₁a₂cosφ।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 3 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 mm"},{"key":"b","text":"7 mm"},{"key":"c","text":"6.08 mm"},{"key":"d","text":"3.61 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 3 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 3.61 mm।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য 90° নয়।
- **খ:** এটা একই দশায়।
- **গ:** সূত্রে +2a₁a₂cosφ।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7 mm"},{"key":"b","text":"4.36 mm"},{"key":"c","text":"5.83 mm"},{"key":"d","text":"8 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 7 mm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে +2a₁a₂cosφ।
- **গ:** দশা পার্থক্য 90° নয়।
- **ঘ:** এটা একই দশায়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5.39 mm"},{"key":"b","text":"4.36 mm"},{"key":"c","text":"6.24 mm"},{"key":"d","text":"7 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 4.36 mm।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য 90° নয়।
- **গ:** সূত্রে +2a₁a₂cosφ।
- **ঘ:** এটা একই দশায়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 3 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3.61 mm"},{"key":"b","text":"2.65 mm"},{"key":"c","text":"4.36 mm"},{"key":"d","text":"5 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 3 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 2.65 mm।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য 90° নয়।
- **গ:** সূত্রে +2a₁a₂cosφ।
- **ঘ:** এটা একই দশায়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 mm"},{"key":"b","text":"6.08 mm"},{"key":"c","text":"7 mm"},{"key":"d","text":"3.61 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 4 mm ও 3 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 6.08 mm।

অন্যগুলো কেন নয়:
- **ক:** দশা পার্থক্য 90° নয়।
- **গ:** এটা একই দশায়।
- **ঘ:** সূত্রে +2a₁a₂cosφ।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.36 mm"},{"key":"b","text":"7 mm"},{"key":"c","text":"8 mm"},{"key":"d","text":"5.83 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 3 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 4.36 mm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে +2a₁a₂cosφ।
- **গ:** এটা একই দশায়।
- **ঘ:** দশা পার্থক্য 90° নয়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6.24 mm"},{"key":"b","text":"7 mm"},{"key":"c","text":"5.39 mm"},{"key":"d","text":"4.36 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 5 mm ও 2 mm, দশা পার্থক্য 120°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 4.36 mm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে +2a₁a₂cosφ।
- **খ:** এটা একই দশায়।
- **গ:** দশা পার্থক্য 90° নয়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 3 mm ও 2 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.36 mm"},{"key":"b","text":"5 mm"},{"key":"c","text":"2.65 mm"},{"key":"d","text":"3.61 mm"}]$j$::jsonb, 'engine:AP1.9.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 9, 2) and not exists (select 1 from questions x where x.body = $j$একই কম্পাঙ্কের দুটি তরঙ্গের বিস্তার 3 mm ও 2 mm, দশা পার্থক্য 60°। উপরিপাতনে লব্ধি বিস্তার কত mm?$j$ and x.source_note = 'engine:AP1.9.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A² = a₁² + a₂² + 2a₁a₂cosφ।
A ≈ 4.36 mm।

অন্যগুলো কেন নয়:
- **খ:** এটা একই দশায়।
- **গ:** সূত্রে +2a₁a₂cosφ।
- **ঘ:** দশা পার্থক্য 90° নয়।

> ভেক্টর যোগের মতোই দশাকে কোণ ধরো।$j$ from q;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.3.t001', pg_temp.tid('phy1', 10, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.3.t001","topic":3,"level":3,"vars":{"T":{"set":[300,400,600]},"M":{"set":[2,4,28,32]}},"variants":[{"stems":["{T} K তাপমাত্রায় মোলার ভর {M} g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)"],"answer":"sqrt(3*8.31*T/(M/1000))","format":"r0","positive":true,"distractors":[{"expr":"sqrt(3*8.31*T/M)","why":"g → kg।"},{"expr":"sqrt(8.31*T/(M/1000))","why":"সূত্রে 3।"},{"expr":"sqrt(2*8.31*T/(M/1000))","why":"c = √(3RT/M)।"}],"solution":["c = √(3RT/M) = √(3×8.31×{T}/{=M/1000|sig3})।","≈ {=sqrt(3*8.31*T/(M/1000))|r0} m/s।"],"unit":"m/s"}],"concept":["c ∝ √T, ∝ 1/√M।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1289 m/s"},{"key":"b","text":"1579 m/s"},{"key":"c","text":"912 m/s"},{"key":"d","text":"50 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×400/0.004)।
≈ 1579 m/s।

অন্যগুলো কেন নয়:
- **ক:** c = √(3RT/M)।
- **গ:** সূত্রে 3।
- **ঘ:** g → kg।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1116 m/s"},{"key":"b","text":"1934 m/s"},{"key":"c","text":"61 m/s"},{"key":"d","text":"1579 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×600/0.004)।
≈ 1934 m/s।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 3।
- **গ:** g → kg।
- **ঘ:** c = √(3RT/M)।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1116 m/s"},{"key":"b","text":"789 m/s"},{"key":"c","text":"1367 m/s"},{"key":"d","text":"43 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×300/0.004)।
≈ 1367 m/s।

অন্যগুলো কেন নয়:
- **ক:** c = √(3RT/M)।
- **খ:** সূত্রে 3।
- **ঘ:** g → kg।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"43 m/s"},{"key":"b","text":"1116 m/s"},{"key":"c","text":"1367 m/s"},{"key":"d","text":"789 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×300/0.004)।
≈ 1367 m/s।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **খ:** c = √(3RT/M)।
- **ঘ:** সূত্রে 3।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় মোলার ভর 32 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"395 m/s"},{"key":"b","text":"483 m/s"},{"key":"c","text":"15 m/s"},{"key":"d","text":"279 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় মোলার ভর 32 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×300/0.032)।
≈ 483 m/s।

অন্যগুলো কেন নয়:
- **ক:** c = √(3RT/M)।
- **গ:** g → kg।
- **ঘ:** সূত্রে 3।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় মোলার ভর 28 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"487 m/s"},{"key":"b","text":"19 m/s"},{"key":"c","text":"345 m/s"},{"key":"d","text":"597 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় মোলার ভর 28 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×400/0.028)।
≈ 597 m/s।

অন্যগুলো কেন নয়:
- **ক:** c = √(3RT/M)।
- **খ:** g → kg।
- **গ:** সূত্রে 3।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1579 m/s"},{"key":"b","text":"912 m/s"},{"key":"c","text":"50 m/s"},{"key":"d","text":"1289 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় মোলার ভর 4 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×400/0.004)।
≈ 1579 m/s।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে 3।
- **গ:** g → kg।
- **ঘ:** c = √(3RT/M)।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$400 K তাপমাত্রায় মোলার ভর 2 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"71 m/s"},{"key":"b","text":"2233 m/s"},{"key":"c","text":"1289 m/s"},{"key":"d","text":"1823 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$400 K তাপমাত্রায় মোলার ভর 2 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×400/0.002)।
≈ 2233 m/s।

অন্যগুলো কেন নয়:
- **ক:** g → kg।
- **গ:** সূত্রে 3।
- **ঘ:** c = √(3RT/M)।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$600 K তাপমাত্রায় মোলার ভর 28 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"422 m/s"},{"key":"b","text":"731 m/s"},{"key":"c","text":"23 m/s"},{"key":"d","text":"597 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$600 K তাপমাত্রায় মোলার ভর 28 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×600/0.028)।
≈ 731 m/s।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে 3।
- **গ:** g → kg।
- **ঘ:** c = √(3RT/M)।

> c ∝ √T, ∝ 1/√M।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$300 K তাপমাত্রায় মোলার ভর 2 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1579 m/s"},{"key":"b","text":"1934 m/s"},{"key":"c","text":"61 m/s"},{"key":"d","text":"1116 m/s"}]$j$::jsonb, 'engine:AP1.10.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$300 K তাপমাত্রায় মোলার ভর 2 g/mol এর একটি গ্যাসের অণুর rms বেগ কত m/s? (R = 8.31 J mol⁻¹ K⁻¹)$j$ and x.source_note = 'engine:AP1.10.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$c = √(3RT/M) = √(3×8.31×300/0.002)।
≈ 1934 m/s।

অন্যগুলো কেন নয়:
- **ক:** c = √(3RT/M)।
- **গ:** g → kg।
- **ঘ:** সূত্রে 3।

> c ∝ √T, ∝ 1/√M।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.3.t002', pg_temp.tid('phy1', 10, 3), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.3.t002","topic":3,"level":3,"vars":{"t":{"set":[27,127,-73]},"k":{"set":[2,3]}},"variants":[{"stems":["কোনো গ্যাসের অণুর rms বেগ {t}°C-এ যা, তার {k} গুণ হতে কত °C তাপমাত্রা লাগবে?"],"answer":"k*k*(t + 273) - 273","format":"r0","positive":false,"distractors":[{"expr":"k*t","why":"পরম তাপমাত্রা ব্যবহার করো।"},{"expr":"k*(t + 273) - 273","why":"c ∝ √T → T বাড়ে k² গুণ।"},{"expr":"k*k*t","why":"সেলসিয়াসে গুণ চলে না।"}],"solution":["T₂ = {k}² × {=t+273|int} = {=k*k*(t + 273)|int} K।","= {=k*k*(t + 273) - 273|r0}°C।"],"unit":"°C"}],"concept":["সবসময় কেলভিনে হিসাব করো।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−219 °C"},{"key":"b","text":"1527 °C"},{"key":"c","text":"327 °C"},{"key":"d","text":"−657 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂ = 3² × 200 = 1800 K।
= 1527°C।

অন্যগুলো কেন নয়:
- **ক:** পরম তাপমাত্রা ব্যবহার করো।
- **গ:** c ∝ √T → T বাড়ে k² গুণ।
- **ঘ:** সেলসিয়াসে গুণ চলে না।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"527 °C"},{"key":"b","text":"1327 °C"},{"key":"c","text":"508 °C"},{"key":"d","text":"254 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂ = 2² × 400 = 1600 K।
= 1327°C।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T → T বাড়ে k² গুণ।
- **গ:** সেলসিয়াসে গুণ চলে না।
- **ঘ:** পরম তাপমাত্রা ব্যবহার করো।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"927 °C"},{"key":"b","text":"381 °C"},{"key":"c","text":"1143 °C"},{"key":"d","text":"3327 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₂ = 3² × 400 = 3600 K।
= 3327°C।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T → T বাড়ে k² গুণ।
- **খ:** পরম তাপমাত্রা ব্যবহার করো।
- **গ:** সেলসিয়াসে গুণ চলে না।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"127 °C"},{"key":"b","text":"−292 °C"},{"key":"c","text":"527 °C"},{"key":"d","text":"−146 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = 2² × 200 = 800 K।
= 527°C।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T → T বাড়ে k² গুণ।
- **খ:** সেলসিয়াসে গুণ চলে না।
- **ঘ:** পরম তাপমাত্রা ব্যবহার করো।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"81 °C"},{"key":"b","text":"627 °C"},{"key":"c","text":"243 °C"},{"key":"d","text":"2427 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$T₂ = 3² × 300 = 2700 K।
= 2427°C।

অন্যগুলো কেন নয়:
- **ক:** পরম তাপমাত্রা ব্যবহার করো।
- **খ:** c ∝ √T → T বাড়ে k² গুণ।
- **গ:** সেলসিয়াসে গুণ চলে না।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"627 °C"},{"key":"b","text":"2427 °C"},{"key":"c","text":"81 °C"},{"key":"d","text":"243 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 3 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$T₂ = 3² × 300 = 2700 K।
= 2427°C।

অন্যগুলো কেন নয়:
- **ক:** c ∝ √T → T বাড়ে k² গুণ।
- **গ:** পরম তাপমাত্রা ব্যবহার করো।
- **ঘ:** সেলসিয়াসে গুণ চলে না।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"254 °C"},{"key":"b","text":"508 °C"},{"key":"c","text":"1327 °C"},{"key":"d","text":"527 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = 2² × 400 = 1600 K।
= 1327°C।

অন্যগুলো কেন নয়:
- **ক:** পরম তাপমাত্রা ব্যবহার করো।
- **খ:** সেলসিয়াসে গুণ চলে না।
- **ঘ:** c ∝ √T → T বাড়ে k² গুণ।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"108 °C"},{"key":"b","text":"327 °C"},{"key":"c","text":"927 °C"},{"key":"d","text":"54 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 27°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = 2² × 300 = 1200 K।
= 927°C।

অন্যগুলো কেন নয়:
- **ক:** সেলসিয়াসে গুণ চলে না।
- **খ:** c ∝ √T → T বাড়ে k² গুণ।
- **ঘ:** পরম তাপমাত্রা ব্যবহার করো।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"−146 °C"},{"key":"b","text":"127 °C"},{"key":"c","text":"527 °C"},{"key":"d","text":"−292 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ −73°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$T₂ = 2² × 200 = 800 K।
= 527°C।

অন্যগুলো কেন নয়:
- **ক:** পরম তাপমাত্রা ব্যবহার করো।
- **খ:** c ∝ √T → T বাড়ে k² গুণ।
- **ঘ:** সেলসিয়াসে গুণ চলে না।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1327 °C"},{"key":"b","text":"508 °C"},{"key":"c","text":"254 °C"},{"key":"d","text":"527 °C"}]$j$::jsonb, 'engine:AP1.10.3.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 3) and not exists (select 1 from questions x where x.body = $j$কোনো গ্যাসের অণুর rms বেগ 127°C-এ যা, তার 2 গুণ হতে কত °C তাপমাত্রা লাগবে?$j$ and x.source_note = 'engine:AP1.10.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$T₂ = 2² × 400 = 1600 K।
= 1327°C।

অন্যগুলো কেন নয়:
- **খ:** সেলসিয়াসে গুণ চলে না।
- **গ:** পরম তাপমাত্রা ব্যবহার করো।
- **ঘ:** c ∝ √T → T বাড়ে k² গুণ।

> সবসময় কেলভিনে হিসাব করো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.2.t001', pg_temp.tid('phy1', 10, 2), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.2.t001","topic":2,"level":3,"vars":{"P":{"set":[1,2]},"rho":{"set":[1.2,1.3,0.09]}},"variants":[{"stems":["{P}×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব {rho} kg/m³। গ্যাসের অণুর rms বেগ কত m/s?"],"answer":"sqrt(3*P*1e5/rho)","format":"r0","positive":true,"distractors":[{"expr":"sqrt(P*1e5/rho)","why":"P = ⅓ρc² → c = √(3P/ρ)।"},{"expr":"3*P*1e5/rho","why":"বর্গমূল লাগবে।"},{"expr":"sqrt(3*P/rho)","why":"10⁵ গুণ করো।"}],"solution":["c = √(3P/ρ) = √(3×{P}×10⁵/{rho})।","≈ {=sqrt(3*P*1e5/rho)|r0} m/s।"],"unit":"m/s"}],"concept":["গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"392 m/s"},{"key":"c","text":"679 m/s"},{"key":"d","text":"461538 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/1.3)।
≈ 679 m/s।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ গুণ করো।
- **খ:** P = ⅓ρc² → c = √(3P/ρ)।
- **ঘ:** বর্গমূল লাগবে।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1491 m/s"},{"key":"b","text":"8 m/s"},{"key":"c","text":"2582 m/s"},{"key":"d","text":"6666667 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/0.09)।
≈ 2582 m/s।

অন্যগুলো কেন নয়:
- **ক:** P = ⅓ρc² → c = √(3P/ρ)।
- **খ:** 10⁵ গুণ করো।
- **ঘ:** বর্গমূল লাগবে।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"408 m/s"},{"key":"b","text":"2 m/s"},{"key":"c","text":"707 m/s"},{"key":"d","text":"500000 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/1.2)।
≈ 707 m/s।

অন্যগুলো কেন নয়:
- **ক:** P = ⅓ρc² → c = √(3P/ρ)।
- **খ:** 10⁵ গুণ করো।
- **ঘ:** বর্গমূল লাগবে।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1491 m/s"},{"key":"b","text":"6666667 m/s"},{"key":"c","text":"2582 m/s"},{"key":"d","text":"8 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/0.09)।
≈ 2582 m/s।

অন্যগুলো কেন নয়:
- **ক:** P = ⅓ρc² → c = √(3P/ρ)।
- **খ:** বর্গমূল লাগবে।
- **ঘ:** 10⁵ গুণ করো।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"500000 m/s"},{"key":"c","text":"707 m/s"},{"key":"d","text":"408 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/1.2)।
≈ 707 m/s।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ গুণ করো।
- **খ:** বর্গমূল লাগবে।
- **ঘ:** P = ⅓ρc² → c = √(3P/ρ)।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"679 m/s"},{"key":"b","text":"2 m/s"},{"key":"c","text":"461538 m/s"},{"key":"d","text":"392 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/1.3)।
≈ 679 m/s।

অন্যগুলো কেন নয়:
- **খ:** 10⁵ গুণ করো।
- **গ:** বর্গমূল লাগবে।
- **ঘ:** P = ⅓ρc² → c = √(3P/ρ)।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"6 m/s"},{"key":"b","text":"1054 m/s"},{"key":"c","text":"1826 m/s"},{"key":"d","text":"3333333 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×1×10⁵/0.09)।
≈ 1826 m/s।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ গুণ করো।
- **খ:** P = ⅓ρc² → c = √(3P/ρ)।
- **ঘ:** বর্গমূল লাগবে।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1826 m/s"},{"key":"b","text":"3333333 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"1054 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 0.09 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(3P/ρ) = √(3×1×10⁵/0.09)।
≈ 1826 m/s।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল লাগবে।
- **গ:** 10⁵ গুণ করো।
- **ঘ:** P = ⅓ρc² → c = √(3P/ρ)।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"707 m/s"},{"key":"b","text":"500000 m/s"},{"key":"c","text":"408 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.2 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$c = √(3P/ρ) = √(3×2×10⁵/1.2)।
≈ 707 m/s।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল লাগবে।
- **গ:** P = ⅓ρc² → c = √(3P/ρ)।
- **ঘ:** 10⁵ গুণ করো।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"277 m/s"},{"key":"c","text":"480 m/s"},{"key":"d","text":"230769 m/s"}]$j$::jsonb, 'engine:AP1.10.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 2) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে একটি গ্যাসের ঘনত্ব 1.3 kg/m³। গ্যাসের অণুর rms বেগ কত m/s?$j$ and x.source_note = 'engine:AP1.10.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$c = √(3P/ρ) = √(3×1×10⁵/1.3)।
≈ 480 m/s।

অন্যগুলো কেন নয়:
- **ক:** 10⁵ গুণ করো।
- **খ:** P = ⅓ρc² → c = √(3P/ρ)।
- **ঘ:** বর্গমূল লাগবে।

> গতিতত্ত্বের মূল সমীকরণ P = ⅓ρc̄²।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.1.t001', pg_temp.tid('phy1', 10, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.1.t001","topic":1,"level":3,"vars":{"h":{"set":[10,20,30,40]}},"variants":[{"stems":["একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা {h} m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)"],"answer":"(1e5 + 1000*10*h)/1e5","format":"r2","positive":true,"distractors":[{"expr":"1000*10*h/1e5","why":"উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।"},{"expr":"1e5/(1e5 + 1000*10*h)","why":"উপরে চাপ কম → আয়তন বেশি।"},{"expr":"(1e5 + 1000*10*h)/1e5 + 1","why":"P₁V₁ = P₂V₂।"}],"solution":["তলদেশে চাপ = 10⁵ + 1000×10×{h} = {=1e5 + 1000*10*h|sig3} Pa।","V₂/V₁ = P₁/P₂ = {=(1e5 + 1000*10*h)/1e5|r2}।"],"unit":"গুণ"}],"concept":["বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 গুণ"},{"key":"b","text":"0.33 গুণ"},{"key":"c","text":"2 গুণ"},{"key":"d","text":"4 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×20 = $3\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 3।

অন্যগুলো কেন নয়:
- **খ:** উপরে চাপ কম → আয়তন বেশি।
- **গ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **ঘ:** P₁V₁ = P₂V₂।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 40 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 গুণ"},{"key":"b","text":"6 গুণ"},{"key":"c","text":"4 গুণ"},{"key":"d","text":"0.2 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 40 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×40 = $5\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 5।

অন্যগুলো কেন নয়:
- **খ:** P₁V₁ = P₂V₂।
- **গ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **ঘ:** উপরে চাপ কম → আয়তন বেশি।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 10 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1 গুণ"},{"key":"b","text":"3 গুণ"},{"key":"c","text":"0.5 গুণ"},{"key":"d","text":"2 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 10 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×10 = $2\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 2।

অন্যগুলো কেন নয়:
- **ক:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **খ:** P₁V₁ = P₂V₂।
- **গ:** উপরে চাপ কম → আয়তন বেশি।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 গুণ"},{"key":"b","text":"3 গুণ"},{"key":"c","text":"4 গুণ"},{"key":"d","text":"0.25 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×30 = $4\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 4।

অন্যগুলো কেন নয়:
- **ক:** P₁V₁ = P₂V₂।
- **খ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **ঘ:** উপরে চাপ কম → আয়তন বেশি।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"0.25 গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"5 গুণ"},{"key":"d","text":"3 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×30 = $4\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 4।

অন্যগুলো কেন নয়:
- **ক:** উপরে চাপ কম → আয়তন বেশি।
- **গ:** P₁V₁ = P₂V₂।
- **ঘ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 গুণ"},{"key":"b","text":"4 গুণ"},{"key":"c","text":"0.25 গুণ"},{"key":"d","text":"3 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 30 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×30 = $4\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 4।

অন্যগুলো কেন নয়:
- **ক:** P₁V₁ = P₂V₂।
- **গ:** উপরে চাপ কম → আয়তন বেশি।
- **ঘ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 গুণ"},{"key":"b","text":"3 গুণ"},{"key":"c","text":"0.33 গুণ"},{"key":"d","text":"2 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×20 = $3\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 3।

অন্যগুলো কেন নয়:
- **ক:** P₁V₁ = P₂V₂।
- **গ:** উপরে চাপ কম → আয়তন বেশি।
- **ঘ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 10 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"3 গুণ"},{"key":"b","text":"0.5 গুণ"},{"key":"c","text":"1 গুণ"},{"key":"d","text":"2 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 10 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×10 = $2\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 2।

অন্যগুলো কেন নয়:
- **ক:** P₁V₁ = P₂V₂।
- **খ:** উপরে চাপ কম → আয়তন বেশি।
- **গ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 40 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"5 গুণ"},{"key":"b","text":"0.2 গুণ"},{"key":"c","text":"4 গুণ"},{"key":"d","text":"6 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 40 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×40 = $5\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 5।

অন্যগুলো কেন নয়:
- **খ:** উপরে চাপ কম → আয়তন বেশি।
- **গ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **ঘ:** P₁V₁ = P₂V₂।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4 গুণ"},{"key":"b","text":"2 গুণ"},{"key":"c","text":"3 গুণ"},{"key":"d","text":"0.33 গুণ"}]$j$::jsonb, 'engine:AP1.10.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$একটি হ্রদের তলদেশ থেকে একটি বায়ু বুদবুদ উপরে উঠে পৃষ্ঠে আসলে আয়তন কত গুণ হবে? গভীরতা 20 m, বায়ুমণ্ডলীয় চাপ 10⁵ Pa, পানির ঘনত্ব 1000 kg/m³, তাপমাত্রা স্থির। (g = 10 m/s²)$j$ and x.source_note = 'engine:AP1.10.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$তলদেশে চাপ = 10⁵ + 1000×10×20 = $3\times10^{5}$ Pa।
V₂/V₁ = P₁/P₂ = 3।

অন্যগুলো কেন নয়:
- **ক:** P₁V₁ = P₂V₂।
- **খ:** উপরের বায়ুমণ্ডলীয় চাপও যোগ হবে।
- **ঘ:** উপরে চাপ কম → আয়তন বেশি।

> বয়েলের সূত্র: স্থির তাপমাত্রায় PV ধ্রুব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.1.t002', pg_temp.tid('phy1', 10, 1), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.1.t002","topic":1,"level":3,"vars":{"P":{"set":[1,2,3]},"V":{"set":[1,2,5]},"T":{"set":[273,300,400]}},"variants":[{"stems":["{P}×10⁵ Pa চাপে ও {T} K তাপমাত্রায় {V} লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।"],"answer":"P*1e5*V*1e-3/(1.38e-23*T)/1e22","format":"r2","positive":true,"distractors":[{"expr":"P*1e5*V/(1.38e-23*T)/1e22","why":"লিটার → m³ (10⁻³)।"},{"expr":"P*1e5*V*1e-3/(8.31*T)/1e22","why":"এটা মোল সংখ্যার সূত্র (R)।"},{"expr":"P*V*1e-3/(1.38e-23*T)/1e22","why":"চাপ 10⁵ গুণ।"}],"solution":["N = PV/(kT) = {P}×10⁵ × {V}×10⁻³ / (1.38×10⁻²³ × {T})।","≈ {=P*1e5*V*1e-3/(1.38e-23*T)/1e22|r2} ×10²²।"],"unit":"×10²²"}],"concept":["PV = NkT = nRT।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"53.09 ×10²²"},{"key":"b","text":"13.27 ×10²²"},{"key":"c","text":"26.54 ×10²²"},{"key":"d","text":"26543.5 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N = PV/(kT) = 2×10⁵ × 5×10⁻³ / (1.38×10⁻²³ × 273)।
≈ 26.54 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** লিটার → m³ (10⁻³)।

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 1 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"1.81 ×10²²"},{"key":"b","text":"3.62 ×10²²"},{"key":"c","text":"1811.59 ×10²²"},{"key":"d","text":"0.91 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 1 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = PV/(kT) = 1×10⁵ × 1×10⁻³ / (1.38×10⁻²³ × 400)।
≈ 1.81 ×10²²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** লিটার → m³ (10⁻³)।
- **ঘ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"7246.38 ×10²²"},{"key":"b","text":"7.25 ×10²²"},{"key":"c","text":"3.62 ×10²²"},{"key":"d","text":"14.49 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$N = PV/(kT) = 2×10⁵ × 2×10⁻³ / (1.38×10⁻²³ × 400)।
≈ 7.25 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** লিটার → m³ (10⁻³)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"48.31 ×10²²"},{"key":"b","text":"24154.59 ×10²²"},{"key":"c","text":"24.15 ×10²²"},{"key":"d","text":"12.08 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N = PV/(kT) = 2×10⁵ × 5×10⁻³ / (1.38×10⁻²³ × 300)।
≈ 24.15 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লিটার → m³ (10⁻³)।
- **ঘ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.12 ×10²²"},{"key":"b","text":"72.46 ×10²²"},{"key":"c","text":"36.23 ×10²²"},{"key":"d","text":"36231.88 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$3×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N = PV/(kT) = 3×10⁵ × 5×10⁻³ / (1.38×10⁻²³ × 300)।
≈ 36.23 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **ঘ:** লিটার → m³ (10⁻³)।

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"2.65 ×10²²"},{"key":"b","text":"5308.7 ×10²²"},{"key":"c","text":"10.62 ×10²²"},{"key":"d","text":"5.31 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N = PV/(kT) = 1×10⁵ × 2×10⁻³ / (1.38×10⁻²³ × 273)।
≈ 5.31 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লিটার → m³ (10⁻³)।
- **গ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.53 ×10²²"},{"key":"b","text":"9057.97 ×10²²"},{"key":"c","text":"18.12 ×10²²"},{"key":"d","text":"9.06 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে ও 400 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N = PV/(kT) = 1×10⁵ × 5×10⁻³ / (1.38×10⁻²³ × 400)।
≈ 9.06 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** লিটার → m³ (10⁻³)।
- **গ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"21.23 ×10²²"},{"key":"b","text":"5.31 ×10²²"},{"key":"c","text":"10617.4 ×10²²"},{"key":"d","text":"10.62 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$2×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N = PV/(kT) = 2×10⁵ × 2×10⁻³ / (1.38×10⁻²³ × 273)।
≈ 10.62 ×10²²।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** লিটার → m³ (10⁻³)।

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"13.27 ×10²²"},{"key":"b","text":"26.54 ×10²²"},{"key":"c","text":"13271.75 ×10²²"},{"key":"d","text":"6.64 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে ও 273 K তাপমাত্রায় 5 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = PV/(kT) = 1×10⁵ × 5×10⁻³ / (1.38×10⁻²³ × 273)।
≈ 13.27 ×10²²।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** লিটার → m³ (10⁻³)।
- **ঘ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"4.83 ×10²²"},{"key":"b","text":"4830.92 ×10²²"},{"key":"c","text":"9.66 ×10²²"},{"key":"d","text":"2.42 ×10²²"}]$j$::jsonb, 'engine:AP1.10.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 1) and not exists (select 1 from questions x where x.body = $j$1×10⁵ Pa চাপে ও 300 K তাপমাত্রায় 2 লিটার আয়তনে কতটি গ্যাস অণু আছে? (k = 1.38×10⁻²³ J/K) উত্তর ×10²² এককে।$j$ and x.source_note = 'engine:AP1.10.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N = PV/(kT) = 1×10⁵ × 2×10⁻³ / (1.38×10⁻²³ × 300)।
≈ 4.83 ×10²²।

অন্যগুলো কেন নয়:
- **খ:** লিটার → m³ (10⁻³)।
- **গ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> PV = NkT = nRT।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.5.t001', pg_temp.tid('phy1', 10, 5), 'template', 4, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.5.t001","topic":5,"level":4,"vars":{"d":{"set":[2,3,4]},"n":{"set":[1,2.5,5]}},"variants":[{"stems":["একটি গ্যাসের অণুর ব্যাস {d}×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা {n}×10²⁵। গড় মুক্ত পথ কত nm?"],"answer":"1/(sqrt(2)*pi*(d*1e-10)^2*n*1e25)*1e9","format":"r1","positive":true,"distractors":[{"expr":"1/(pi*(d*1e-10)^2*n*1e25)*1e9","why":"সূত্রে √2 আছে।"},{"expr":"1/(sqrt(2)*pi*(d*1e-10)*n*1e25)*1e9","why":"ব্যাসের বর্গ লাগবে।"},{"expr":"1/(sqrt(2)*pi*(d*0.5e-10)^2*n*1e25)*1e9","why":"সূত্রে ব্যাস, ব্যাসার্ধ নয়।"}],"solution":["λ = 1/(√2 π d² n)।","≈ {=1/(sqrt(2)*pi*(d*1e-10)^2*n*1e25)*1e9|r1} nm।"],"unit":"nm"}],"concept":["চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"28.1 nm"},{"key":"b","text":"112.5 nm"},{"key":"c","text":"39.8 nm"},{"key":"d","text":"56.3 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 28.1 nm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **গ:** সূত্রে √2 আছে।
- **ঘ:** A common slip value — recheck each step.

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"562.7 nm"},{"key":"b","text":"795.8 nm"},{"key":"c","text":"2250.8 nm"},{"key":"d","text":"1125.4 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 562.7 nm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে √2 আছে।
- **গ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **ঘ:** A common slip value — recheck each step.

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"28.1 nm"},{"key":"b","text":"39.8 nm"},{"key":"c","text":"56.3 nm"},{"key":"d","text":"112.5 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 28.1 nm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে √2 আছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"140.7 nm"},{"key":"b","text":"281.3 nm"},{"key":"c","text":"562.7 nm"},{"key":"d","text":"198.9 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 140.7 nm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **ঘ:** সূত্রে √2 আছে।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"112.5 nm"},{"key":"b","text":"39.8 nm"},{"key":"c","text":"56.3 nm"},{"key":"d","text":"28.1 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 4×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 28.1 nm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **খ:** সূত্রে √2 আছে।
- **গ:** A common slip value — recheck each step.

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"1125.4 nm"},{"key":"b","text":"562.7 nm"},{"key":"c","text":"795.8 nm"},{"key":"d","text":"2250.8 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 1×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 562.7 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** সূত্রে √2 আছে।
- **ঘ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"318.3 nm"},{"key":"b","text":"450.2 nm"},{"key":"c","text":"900.3 nm"},{"key":"d","text":"225.1 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 225.1 nm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে √2 আছে।
- **খ:** A common slip value — recheck each step.
- **গ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"225.1 nm"},{"key":"b","text":"112.5 nm"},{"key":"c","text":"450.2 nm"},{"key":"d","text":"159.2 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 2×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 112.5 nm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **ঘ:** সূত্রে √2 আছে।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 3×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"100 nm"},{"key":"b","text":"141.5 nm"},{"key":"c","text":"200.1 nm"},{"key":"d","text":"400.1 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 3×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 100 nm।

অন্যগুলো কেন নয়:
- **খ:** সূত্রে √2 আছে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি গ্যাসের অণুর ব্যাস 3×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 5, $j$[{"key":"a","text":"400.1 nm"},{"key":"b","text":"141.5 nm"},{"key":"c","text":"100 nm"},{"key":"d","text":"200.1 nm"}]$j$::jsonb, 'engine:AP1.10.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 5) and not exists (select 1 from questions x where x.body = $j$একটি গ্যাসের অণুর ব্যাস 3×10⁻¹⁰ m এবং প্রতি ঘনমিটারে অণুর সংখ্যা 2.5×10²⁵। গড় মুক্ত পথ কত nm?$j$ and x.source_note = 'engine:AP1.10.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$λ = 1/(√2 π d² n)।
≈ 100 nm।

অন্যগুলো কেন নয়:
- **ক:** সূত্রে ব্যাস, ব্যাসার্ধ নয়।
- **খ:** সূত্রে √2 আছে।
- **ঘ:** A common slip value — recheck each step.

> চাপ বাড়লে n বাড়ে → গড় মুক্ত পথ কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('AP1.10.6.t001', pg_temp.tid('phy1', 10, 6), 'template', 3, 'admission', 'bn', $j${"kind":"template","id":"AP1.10.6.t001","topic":6,"level":3,"vars":{"f":{"set":[10.5,12.8,15.5,17.5]},"F":{"set":[23.8,31.8,42.2]}},"variants":[{"stems":["বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ {F} mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ {f} mm Hg। আপেক্ষিক আর্দ্রতা কত %?"],"answer":"f/F*100","format":"r1","positive":true,"distractors":[{"expr":"F/f*100","why":"শিশিরাঙ্কের চাপ লবে।"},{"expr":"(F - f)/F*100","why":"অনুপাত লাগবে।"},{"expr":"f/F*50","why":"×100।"}],"solution":["RH = f/F × 100 = {f}/{F} × 100।","≈ {=f/F*100|r1}%।"],"unit":"%"}],"concept":["বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"12.4 %"},{"key":"b","text":"24.9 %"},{"key":"c","text":"401.9 %"},{"key":"d","text":"75.1 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$RH = f/F × 100 = 10.5/42.2 × 100।
≈ 24.9%।

অন্যগুলো কেন নয়:
- **ক:** ×100।
- **গ:** শিশিরাঙ্কের চাপ লবে।
- **ঘ:** অনুপাত লাগবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 15.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"18.4 %"},{"key":"b","text":"63.3 %"},{"key":"c","text":"36.7 %"},{"key":"d","text":"272.3 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 15.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$RH = f/F × 100 = 15.5/42.2 × 100।
≈ 36.7%।

অন্যগুলো কেন নয়:
- **ক:** ×100।
- **খ:** অনুপাত লাগবে।
- **ঘ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"55.9 %"},{"key":"b","text":"22.1 %"},{"key":"c","text":"226.7 %"},{"key":"d","text":"44.1 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$RH = f/F × 100 = 10.5/23.8 × 100।
≈ 44.1%।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **খ:** ×100।
- **গ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 15.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"153.5 %"},{"key":"b","text":"32.6 %"},{"key":"c","text":"34.9 %"},{"key":"d","text":"65.1 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 15.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$RH = f/F × 100 = 15.5/23.8 × 100।
≈ 65.1%।

অন্যগুলো কেন নয়:
- **ক:** শিশিরাঙ্কের চাপ লবে।
- **খ:** ×100।
- **গ:** অনুপাত লাগবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"26.5 %"},{"key":"b","text":"136 %"},{"key":"c","text":"36.8 %"},{"key":"d","text":"73.5 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 23.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$RH = f/F × 100 = 17.5/23.8 × 100।
≈ 73.5%।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **খ:** শিশিরাঙ্কের চাপ লবে।
- **গ:** ×100।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"33 %"},{"key":"b","text":"67 %"},{"key":"c","text":"16.5 %"},{"key":"d","text":"302.9 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$RH = f/F × 100 = 10.5/31.8 × 100।
≈ 33%।

অন্যগুলো কেন নয়:
- **খ:** অনুপাত লাগবে।
- **গ:** ×100।
- **ঘ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.7 %"},{"key":"b","text":"41.5 %"},{"key":"c","text":"58.5 %"},{"key":"d","text":"241.1 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 42.2 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$RH = f/F × 100 = 17.5/42.2 × 100।
≈ 41.5%।

অন্যগুলো কেন নয়:
- **ক:** ×100।
- **গ:** অনুপাত লাগবে।
- **ঘ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"55 %"},{"key":"b","text":"45 %"},{"key":"c","text":"27.5 %"},{"key":"d","text":"181.7 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 17.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$RH = f/F × 100 = 17.5/31.8 × 100।
≈ 55%।

অন্যগুলো কেন নয়:
- **খ:** অনুপাত লাগবে।
- **গ:** ×100।
- **ঘ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 12.8 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"20.1 %"},{"key":"b","text":"59.7 %"},{"key":"c","text":"40.3 %"},{"key":"d","text":"248.4 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 12.8 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$RH = f/F × 100 = 12.8/31.8 × 100।
≈ 40.3%।

অন্যগুলো কেন নয়:
- **ক:** ×100।
- **খ:** অনুপাত লাগবে।
- **ঘ:** শিশিরাঙ্কের চাপ লবে।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'admission', 4, $j$[{"key":"a","text":"67 %"},{"key":"b","text":"33 %"},{"key":"c","text":"302.9 %"},{"key":"d","text":"16.5 %"}]$j$::jsonb, 'engine:AP1.10.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 10, 6) and not exists (select 1 from questions x where x.body = $j$বাতাসের তাপমাত্রায় সম্পৃক্ত বাষ্পচাপ 31.8 mm Hg এবং শিশিরাঙ্কে সম্পৃক্ত বাষ্পচাপ 10.5 mm Hg। আপেক্ষিক আর্দ্রতা কত %?$j$ and x.source_note = 'engine:AP1.10.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$RH = f/F × 100 = 10.5/31.8 × 100।
≈ 33%।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত লাগবে।
- **গ:** শিশিরাঙ্কের চাপ লবে।
- **ঘ:** ×100।

> বাতাসের তাপমাত্রা ও শিশিরাঙ্ক কাছাকাছি হলে আর্দ্রতা বেশি।$j$ from q;
