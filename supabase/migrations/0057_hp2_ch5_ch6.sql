-- HSC Physics 2nd paper ch5 (EM induction, AC) + ch6 (geometric optics): engine items, snapshots, board CQs
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.1.t001', pg_temp.tid('phy2', 5, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.1.t001","topic":1,"level":2,"vars":{"N":{"set":[50,100,200]},"d":{"set":[2,4,5,10]},"t":{"set":[0.1,0.2,0.5]}},"variants":[{"stems":["{N} পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স {t} s এ {d}×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?"],"answer":"N*d*1e-3/t","format":"r2","positive":true,"distractors":[{"expr":"d*1e-3/t","why":"পাকসংখ্যা গুণ।"},{"expr":"N*d*1e-3*t","why":"সময় দিয়ে ভাগ।"},{"expr":"N*d/t","why":"10⁻³ গুণ।"}],"solution":["ε = N dΦ/dt = {N} × {d}×10⁻³/{t}।","= {=N*d*1e-3/t|r2} V।"],"unit":"V"}],"concept":["ফ্যারাডের সূত্র: ε = −N dΦ/dt।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.02 V"},{"key":"d","text":"1000 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N dΦ/dt = 50 × 10×10⁻³/0.5।
= 1 V।

অন্যগুলো কেন নয়:
- **ক:** সময় দিয়ে ভাগ।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** 10⁻³ গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"2000 V"},{"key":"c","text":"0.08 V"},{"key":"d","text":"0.02 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = N dΦ/dt = 100 × 4×10⁻³/0.2।
= 2 V।

অন্যগুলো কেন নয়:
- **খ:** 10⁻³ গুণ।
- **গ:** সময় দিয়ে ভাগ।
- **ঘ:** পাকসংখ্যা গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1000 V"},{"key":"b","text":"1 V"},{"key":"c","text":"0.02 V"},{"key":"d","text":"0.25 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N dΦ/dt = 50 × 10×10⁻³/0.5।
= 1 V।

অন্যগুলো কেন নয়:
- **ক:** 10⁻³ গুণ।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** সময় দিয়ে ভাগ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 5×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1250 V"},{"key":"b","text":"1.25 V"},{"key":"c","text":"0.05 V"},{"key":"d","text":"0.03 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 5×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N dΦ/dt = 50 × 5×10⁻³/0.2।
= 1.25 V।

অন্যগুলো কেন নয়:
- **ক:** 10⁻³ গুণ।
- **গ:** সময় দিয়ে ভাগ।
- **ঘ:** পাকসংখ্যা গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.1 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.08 V"},{"key":"b","text":"8000 V"},{"key":"c","text":"0.04 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.1 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = N dΦ/dt = 200 × 4×10⁻³/0.1।
= 8 V।

অন্যগুলো কেন নয়:
- **ক:** সময় দিয়ে ভাগ।
- **খ:** 10⁻³ গুণ।
- **গ:** পাকসংখ্যা গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 2×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.01 V"},{"key":"b","text":"0.02 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"500 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$50 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 2×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = N dΦ/dt = 50 × 2×10⁻³/0.2।
= 0.5 V।

অন্যগুলো কেন নয়:
- **ক:** পাকসংখ্যা গুণ।
- **খ:** সময় দিয়ে ভাগ।
- **ঘ:** 10⁻³ গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 V"},{"key":"b","text":"5 V"},{"key":"c","text":"5000 V"},{"key":"d","text":"0.05 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N dΦ/dt = 100 × 10×10⁻³/0.2।
= 5 V।

অন্যগুলো কেন নয়:
- **ক:** সময় দিয়ে ভাগ।
- **গ:** 10⁻³ গুণ।
- **ঘ:** পাকসংখ্যা গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"0.05 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"5000 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.2 s এ 10×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = N dΦ/dt = 100 × 10×10⁻³/0.2।
= 5 V।

অন্যগুলো কেন নয়:
- **খ:** পাকসংখ্যা গুণ।
- **গ:** সময় দিয়ে ভাগ।
- **ঘ:** 10⁻³ গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.1 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 V"},{"key":"b","text":"8 V"},{"key":"c","text":"4000 V"},{"key":"d","text":"0.04 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$100 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.1 s এ 4×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = N dΦ/dt = 100 × 4×10⁻³/0.1।
= 4 V।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** 10⁻³ গুণ।
- **ঘ:** পাকসংখ্যা গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 2×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 V"},{"key":"b","text":"0.8 V"},{"key":"c","text":"1.6 V"},{"key":"d","text":"800 V"}]$j$::jsonb, 'engine:HP2.5.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$200 পাকের একটি কুণ্ডলীর মধ্য দিয়ে চৌম্বক ফ্লাক্স 0.5 s এ 2×10⁻³ Wb পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = N dΦ/dt = 200 × 2×10⁻³/0.5।
= 0.8 V।

অন্যগুলো কেন নয়:
- **ক:** সময় দিয়ে ভাগ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 10⁻³ গুণ।

> ফ্যারাডের সূত্র: ε = −N dΦ/dt।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.1.t002', pg_temp.tid('phy2', 5, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.1.t002","topic":1,"level":2,"vars":{"B":{"set":[0.2,0.5,1]},"L":{"set":[0.2,0.5,1]},"v":{"set":[2,5,10]}},"variants":[{"stems":["{L} m লম্বা একটি দণ্ড {B} T চৌম্বক ক্ষেত্রের লম্বভাবে {v} m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?"],"answer":"B*L*v","format":"r2","positive":true,"distractors":[{"expr":"B*v","why":"দৈর্ঘ্য গুণ।"},{"expr":"B*L/v","why":"ε = BLv।"},{"expr":"B*L*v/2","why":"ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।"}],"solution":["ε = BLv = {B} × {L} × {v}।","= {=B*L*v|r2} V।"],"unit":"V"}],"concept":["গতিজ তড়িচ্চালক শক্তি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি দণ্ড 0.2 T চৌম্বক ক্ষেত্রের লম্বভাবে 5 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.04 V"},{"key":"b","text":"0.5 V"},{"key":"c","text":"1 V"},{"key":"d","text":"2 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি দণ্ড 0.2 T চৌম্বক ক্ষেত্রের লম্বভাবে 5 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = BLv = 0.2 × 1 × 5।
= 1 V।

অন্যগুলো কেন নয়:
- **ক:** ε = BLv।
- **খ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **ঘ:** A common slip value — recheck each step.

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 V"},{"key":"b","text":"0.5 V"},{"key":"c","text":"2 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = BLv = 0.5 × 1 × 2।
= 1 V।

অন্যগুলো কেন নয়:
- **ক:** ε = BLv।
- **খ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **গ:** A common slip value — recheck each step.

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 V"},{"key":"b","text":"0.13 V"},{"key":"c","text":"0.5 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = BLv = 0.5 × 0.5 × 2।
= 0.5 V।

অন্যগুলো কেন নয়:
- **ক:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **খ:** ε = BLv।
- **ঘ:** দৈর্ঘ্য গুণ।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি দণ্ড 0.2 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 V"},{"key":"b","text":"0.4 V"},{"key":"c","text":"0.05 V"},{"key":"d","text":"0.2 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি দণ্ড 0.2 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = BLv = 0.2 × 0.5 × 2।
= 0.2 V।

অন্যগুলো কেন নয়:
- **ক:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **খ:** দৈর্ঘ্য গুণ।
- **গ:** ε = BLv।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি দণ্ড 1 T চৌম্বক ক্ষেত্রের লম্বভাবে 5 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 V"},{"key":"b","text":"2.5 V"},{"key":"c","text":"5 V"},{"key":"d","text":"1.25 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি দণ্ড 1 T চৌম্বক ক্ষেত্রের লম্বভাবে 5 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = BLv = 1 × 0.5 × 5।
= 2.5 V।

অন্যগুলো কেন নয়:
- **ক:** ε = BLv।
- **গ:** দৈর্ঘ্য গুণ।
- **ঘ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"0.5 V"},{"key":"c","text":"0.01 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = BLv = 0.5 × 0.2 × 10।
= 1 V।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য গুণ।
- **খ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **গ:** ε = BLv।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 V"},{"key":"b","text":"0.1 V"},{"key":"c","text":"0.2 V"},{"key":"d","text":"1 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.2 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = BLv = 0.5 × 0.2 × 2।
= 0.2 V।

অন্যগুলো কেন নয়:
- **ক:** ε = BLv।
- **খ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **ঘ:** দৈর্ঘ্য গুণ।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m লম্বা একটি দণ্ড 1 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 V"},{"key":"b","text":"5 V"},{"key":"c","text":"0.1 V"},{"key":"d","text":"20 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$1 m লম্বা একটি দণ্ড 1 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = BLv = 1 × 1 × 10।
= 10 V।

অন্যগুলো কেন নয়:
- **খ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **গ:** ε = BLv।
- **ঘ:** A common slip value — recheck each step.

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 V"},{"key":"b","text":"0.5 V"},{"key":"c","text":"0.25 V"},{"key":"d","text":"0.13 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 2 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = BLv = 0.5 × 0.5 × 2।
= 0.5 V।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য গুণ।
- **গ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।
- **ঘ:** ε = BLv।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 V"},{"key":"b","text":"0.03 V"},{"key":"c","text":"2.5 V"},{"key":"d","text":"1.25 V"}]$j$::jsonb, 'engine:HP2.5.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$0.5 m লম্বা একটি দণ্ড 0.5 T চৌম্বক ক্ষেত্রের লম্বভাবে 10 m/s বেগে চলছে। দণ্ডের দুই প্রান্তে আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = BLv = 0.5 × 0.5 × 10।
= 2.5 V।

অন্যগুলো কেন নয়:
- **ক:** দৈর্ঘ্য গুণ।
- **খ:** ε = BLv।
- **ঘ:** ঘূর্ণায়মান দণ্ডে ½BωL², এখানে চলন।

> গতিজ তড়িচ্চালক শক্তি।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.2.t001', pg_temp.tid('phy2', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.2.t001","topic":2,"level":2,"vars":{"L":{"set":[0.1,0.2,0.5]},"di":{"set":[2,4,5]},"dt":{"set":[0.01,0.02,0.05]}},"variants":[{"stems":["{L} H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ {dt} s এ {di} A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?"],"answer":"L*di/dt","format":"r1","positive":true,"distractors":[{"expr":"L*di*dt","why":"ভাগ হবে।"},{"expr":"di/dt","why":"L গুণ।"},{"expr":"L*dt/di","why":"ε = L di/dt।"}],"solution":["ε = L di/dt = {L} × {di}/{dt}।","= {=L*di/dt|r1} V।"],"unit":"V"}],"concept":["স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50 V"},{"key":"b","text":"250 V"},{"key":"c","text":"12.5 V"},{"key":"d","text":"25 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = L di/dt = 0.1 × 5/0.02।
= 25 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** L গুণ।
- **গ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 V"},{"key":"b","text":"20 V"},{"key":"c","text":"10 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε = L di/dt = 0.1 × 2/0.02।
= 10 V।

অন্যগুলো কেন নয়:
- **ক:** L গুণ।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500 V"},{"key":"b","text":"100 V"},{"key":"c","text":"25 V"},{"key":"d","text":"50 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = L di/dt = 0.1 × 5/0.01।
= 50 V।

অন্যগুলো কেন নয়:
- **ক:** L গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.05 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"40 V"},{"key":"c","text":"8 V"},{"key":"d","text":"4 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.05 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = L di/dt = 0.1 × 2/0.05।
= 4 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** L গুণ।
- **গ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 V"},{"key":"b","text":"10 V"},{"key":"c","text":"5 V"},{"key":"d","text":"100 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 2 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = L di/dt = 0.1 × 2/0.02।
= 10 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** L গুণ।

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 V"},{"key":"b","text":"50 V"},{"key":"c","text":"12.5 V"},{"key":"d","text":"250 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.1 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = L di/dt = 0.1 × 5/0.02।
= 25 V।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** L গুণ।

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.05 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 V"},{"key":"b","text":"40 V"},{"key":"c","text":"0.1 V"},{"key":"d","text":"20 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.2 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.05 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ε = L di/dt = 0.2 × 5/0.05।
= 20 V।

অন্যগুলো কেন নয়:
- **ক:** L গুণ।
- **খ:** A common slip value — recheck each step.
- **গ:** ভাগ হবে।

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250 V"},{"key":"b","text":"125 V"},{"key":"c","text":"500 V"},{"key":"d","text":"250.1 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.5 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = L di/dt = 0.5 × 5/0.01।
= 250 V।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** L গুণ।
- **ঘ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 4 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"40 V"},{"key":"b","text":"80 V"},{"key":"c","text":"20 V"},{"key":"d","text":"200 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.2 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.02 s এ 4 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε = L di/dt = 0.2 × 4/0.02।
= 40 V।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** L গুণ।

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"250.1 V"},{"key":"b","text":"250 V"},{"key":"c","text":"500 V"},{"key":"d","text":"125 V"}]$j$::jsonb, 'engine:HP2.5.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.5 H স্বকীয় আবেশাঙ্কের একটি কুণ্ডলীতে প্রবাহ 0.01 s এ 5 A পরিবর্তিত হলো। আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε = L di/dt = 0.5 × 5/0.01।
= 250 V।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** L গুণ।
- **ঘ:** A common slip value — recheck each step.

> স্বকীয় আবেশ প্রবাহের পরিবর্তনে বাধা দেয় (লেঞ্জ)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.2.t002', pg_temp.tid('phy2', 5, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.2.t002","topic":2,"level":2,"vars":{"L":{"set":[0.2,0.5,2]},"I":{"set":[2,4,5]}},"variants":[{"stems":["{L} H আবেশকের মধ্য দিয়ে {I} A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?"],"answer":"0.5*L*I*I","format":"r2","positive":true,"distractors":[{"expr":"L*I*I","why":"U = ½LI²।"},{"expr":"0.5*L*I","why":"I² নিতে হবে।"},{"expr":"L*I","why":"U = ½LI²।"}],"solution":["U = ½LI² = ½ × {L} × {I}²।","= {=0.5*L*I*I|r2} J।"],"unit":"J"}],"concept":["আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 J"},{"key":"b","text":"0.5 J"},{"key":"c","text":"1.01 J"},{"key":"d","text":"2 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.5 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½LI² = ½ × 0.5 × 2²।
= 1 J।

অন্যগুলো কেন নয়:
- **খ:** I² নিতে হবে।
- **গ:** A common slip value — recheck each step.
- **ঘ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 J"},{"key":"b","text":"4 J"},{"key":"c","text":"32 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$2 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½LI² = ½ × 2 × 4²।
= 16 J।

অন্যগুলো কেন নয়:
- **খ:** I² নিতে হবে।
- **গ:** U = ½LI²।
- **ঘ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 H আবেশকের মধ্য দিয়ে 5 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 J"},{"key":"b","text":"5 J"},{"key":"c","text":"0.5 J"},{"key":"d","text":"2.5 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.2 H আবেশকের মধ্য দিয়ে 5 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = ½LI² = ½ × 0.2 × 5²।
= 2.5 J।

অন্যগুলো কেন নয়:
- **ক:** U = ½LI²।
- **খ:** U = ½LI²।
- **গ:** I² নিতে হবে।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8 J"},{"key":"b","text":"4 J"},{"key":"c","text":"16 J"},{"key":"d","text":"32 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$2 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$U = ½LI² = ½ × 2 × 4²।
= 16 J।

অন্যগুলো কেন নয়:
- **ক:** U = ½LI²।
- **খ:** I² নিতে হবে।
- **ঘ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 H আবেশকের মধ্য দিয়ে 5 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 J"},{"key":"b","text":"25 J"},{"key":"c","text":"5 J"},{"key":"d","text":"50 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$2 H আবেশকের মধ্য দিয়ে 5 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½LI² = ½ × 2 × 5²।
= 25 J।

অন্যগুলো কেন নয়:
- **ক:** U = ½LI²।
- **গ:** I² নিতে হবে।
- **ঘ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"1 J"},{"key":"c","text":"2 J"},{"key":"d","text":"8 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.5 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½LI² = ½ × 0.5 × 4²।
= 4 J।

অন্যগুলো কেন নয়:
- **খ:** I² নিতে হবে।
- **গ:** U = ½LI²।
- **ঘ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.5 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 J"},{"key":"b","text":"8 J"},{"key":"c","text":"2 J"},{"key":"d","text":"1 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.5 H আবেশকের মধ্য দিয়ে 4 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½LI² = ½ × 0.5 × 4²।
= 4 J।

অন্যগুলো কেন নয়:
- **খ:** U = ½LI²।
- **গ:** U = ½LI²।
- **ঘ:** I² নিতে হবে।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.4 J"},{"key":"b","text":"0.8 J"},{"key":"c","text":"0.41 J"},{"key":"d","text":"0.2 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$U = ½LI² = ½ × 0.2 × 2²।
= 0.4 J।

অন্যগুলো কেন নয়:
- **খ:** U = ½LI²।
- **গ:** A common slip value — recheck each step.
- **ঘ:** I² নিতে হবে।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$0.2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.41 J"},{"key":"b","text":"0.4 J"},{"key":"c","text":"0.8 J"},{"key":"d","text":"0.2 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$0.2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$U = ½LI² = ½ × 0.2 × 2²।
= 0.4 J।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** U = ½LI²।
- **ঘ:** I² নিতে হবে।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 J"},{"key":"b","text":"4.01 J"},{"key":"c","text":"8 J"},{"key":"d","text":"4 J"}]$j$::jsonb, 'engine:HP2.5.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 2) and not exists (select 1 from questions x where x.body = $j$2 H আবেশকের মধ্য দিয়ে 2 A প্রবাহ চললে এতে সঞ্চিত চৌম্বক শক্তি কত J?$j$ and x.source_note = 'engine:HP2.5.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$U = ½LI² = ½ × 2 × 2²।
= 4 J।

অন্যগুলো কেন নয়:
- **ক:** I² নিতে হবে।
- **খ:** A common slip value — recheck each step.
- **গ:** U = ½LI²।

> আবেশকে শক্তি চৌম্বক ক্ষেত্রে সঞ্চিত থাকে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.4.t001', pg_temp.tid('phy2', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.4.t001","topic":4,"level":2,"vars":{"V0":{"set":[100,155.6,311,340]}},"variants":[{"stems":["একটি পরিবর্তী বিভবের শীর্ষমান {V0} V। এর rms মান কত V?"],"answer":"V0/1.4142","format":"r0","positive":true,"distractors":[{"expr":"V0*1.4142","why":"rms = শীর্ষ/√2।"},{"expr":"V0/2","why":"√2 দিয়ে ভাগ।"},{"expr":"V0*0.637","why":"এটা অর্ধচক্রের গড় মান।"}],"solution":["V_rms = V₀/√2 = {V0}/1.414।","≈ {=V0/1.4142|r0} V।"],"unit":"V"}],"concept":["বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240 V"},{"key":"b","text":"170 V"},{"key":"c","text":"481 V"},{"key":"d","text":"217 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V_rms = V₀/√2 = 340/1.414।
≈ 240 V।

অন্যগুলো কেন নয়:
- **খ:** √2 দিয়ে ভাগ।
- **গ:** rms = শীর্ষ/√2।
- **ঘ:** এটা অর্ধচক্রের গড় মান।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 311 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"156 V"},{"key":"c","text":"198 V"},{"key":"d","text":"440 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 311 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V_rms = V₀/√2 = 311/1.414।
≈ 220 V।

অন্যগুলো কেন নয়:
- **খ:** √2 দিয়ে ভাগ।
- **গ:** এটা অর্ধচক্রের গড় মান।
- **ঘ:** rms = শীর্ষ/√2।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 155.6 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"110 V"},{"key":"b","text":"99 V"},{"key":"c","text":"220 V"},{"key":"d","text":"78 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 155.6 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V_rms = V₀/√2 = 155.6/1.414।
≈ 110 V।

অন্যগুলো কেন নয়:
- **খ:** এটা অর্ধচক্রের গড় মান।
- **গ:** rms = শীর্ষ/√2।
- **ঘ:** √2 দিয়ে ভাগ।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"141 V"},{"key":"b","text":"71 V"},{"key":"c","text":"64 V"},{"key":"d","text":"50 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V_rms = V₀/√2 = 100/1.414।
≈ 71 V।

অন্যগুলো কেন নয়:
- **ক:** rms = শীর্ষ/√2।
- **গ:** এটা অর্ধচক্রের গড় মান।
- **ঘ:** √2 দিয়ে ভাগ।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"170 V"},{"key":"b","text":"217 V"},{"key":"c","text":"240 V"},{"key":"d","text":"481 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V_rms = V₀/√2 = 340/1.414।
≈ 240 V।

অন্যগুলো কেন নয়:
- **ক:** √2 দিয়ে ভাগ।
- **খ:** এটা অর্ধচক্রের গড় মান।
- **ঘ:** rms = শীর্ষ/√2।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"71 V"},{"key":"b","text":"141 V"},{"key":"c","text":"50 V"},{"key":"d","text":"64 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V_rms = V₀/√2 = 100/1.414।
≈ 71 V।

অন্যগুলো কেন নয়:
- **খ:** rms = শীর্ষ/√2।
- **গ:** √2 দিয়ে ভাগ।
- **ঘ:** এটা অর্ধচক্রের গড় মান।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"64 V"},{"key":"b","text":"71 V"},{"key":"c","text":"141 V"},{"key":"d","text":"50 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 100 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V_rms = V₀/√2 = 100/1.414।
≈ 71 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অর্ধচক্রের গড় মান।
- **গ:** rms = শীর্ষ/√2।
- **ঘ:** √2 দিয়ে ভাগ।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"481 V"},{"key":"b","text":"217 V"},{"key":"c","text":"240 V"},{"key":"d","text":"170 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V_rms = V₀/√2 = 340/1.414।
≈ 240 V।

অন্যগুলো কেন নয়:
- **ক:** rms = শীর্ষ/√2।
- **খ:** এটা অর্ধচক্রের গড় মান।
- **ঘ:** √2 দিয়ে ভাগ।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"217 V"},{"key":"b","text":"170 V"},{"key":"c","text":"240 V"},{"key":"d","text":"481 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 340 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V_rms = V₀/√2 = 340/1.414।
≈ 240 V।

অন্যগুলো কেন নয়:
- **ক:** এটা অর্ধচক্রের গড় মান।
- **খ:** √2 দিয়ে ভাগ।
- **ঘ:** rms = শীর্ষ/√2।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি পরিবর্তী বিভবের শীর্ষমান 155.6 V। এর rms মান কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"78 V"},{"key":"c","text":"99 V"},{"key":"d","text":"110 V"}]$j$::jsonb, 'engine:HP2.5.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$একটি পরিবর্তী বিভবের শীর্ষমান 155.6 V। এর rms মান কত V?$j$ and x.source_note = 'engine:HP2.5.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V_rms = V₀/√2 = 155.6/1.414।
≈ 110 V।

অন্যগুলো কেন নয়:
- **ক:** rms = শীর্ষ/√2।
- **খ:** √2 দিয়ে ভাগ।
- **গ:** এটা অর্ধচক্রের গড় মান।

> বাসার 220 V হলো rms মান; শীর্ষমান ≈ 311 V।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.4.t002', pg_temp.tid('phy2', 5, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.4.t002","topic":4,"level":2,"vars":{"f":{"set":[50,60]}},"variants":[{"stems":["{f} Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?"],"answer":"2*f","format":"int","positive":true,"distractors":[{"expr":"f","why":"প্রতি চক্রে দুবার।"},{"expr":"f/2","why":"দিক বদল প্রতি চক্রে 2 বার।"},{"expr":"4*f","why":"শূন্য অতিক্রম 2 বার।"}],"solution":["প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।","→ 2 × {f} = {=2*f} বার।"]}],"concept":["f = প্রতি সেকেন্ডে চক্রসংখ্যা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200"},{"key":"b","text":"25"},{"key":"c","text":"50"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 50 = 100 বার।

অন্যগুলো কেন নয়:
- **ক:** শূন্য অতিক্রম 2 বার।
- **খ:** দিক বদল প্রতি চক্রে 2 বার।
- **গ:** প্রতি চক্রে দুবার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100"},{"key":"b","text":"25"},{"key":"c","text":"50"},{"key":"d","text":"200"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 50 = 100 বার।

অন্যগুলো কেন নয়:
- **খ:** দিক বদল প্রতি চক্রে 2 বার।
- **গ:** প্রতি চক্রে দুবার।
- **ঘ:** শূন্য অতিক্রম 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"100"},{"key":"c","text":"50"},{"key":"d","text":"200"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 50 = 100 বার।

অন্যগুলো কেন নয়:
- **ক:** দিক বদল প্রতি চক্রে 2 বার।
- **গ:** প্রতি চক্রে দুবার।
- **ঘ:** শূন্য অতিক্রম 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"240"},{"key":"c","text":"120"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 60 = 120 বার।

অন্যগুলো কেন নয়:
- **ক:** প্রতি চক্রে দুবার।
- **খ:** শূন্য অতিক্রম 2 বার।
- **ঘ:** দিক বদল প্রতি চক্রে 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120"},{"key":"b","text":"60"},{"key":"c","text":"30"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 60 = 120 বার।

অন্যগুলো কেন নয়:
- **খ:** প্রতি চক্রে দুবার।
- **গ:** দিক বদল প্রতি চক্রে 2 বার।
- **ঘ:** শূন্য অতিক্রম 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"30"},{"key":"c","text":"120"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 60 = 120 বার।

অন্যগুলো কেন নয়:
- **ক:** প্রতি চক্রে দুবার।
- **খ:** দিক বদল প্রতি চক্রে 2 বার।
- **ঘ:** শূন্য অতিক্রম 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"120"},{"key":"c","text":"30"},{"key":"d","text":"240"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 60 = 120 বার।

অন্যগুলো কেন নয়:
- **ক:** প্রতি চক্রে দুবার।
- **গ:** দিক বদল প্রতি চক্রে 2 বার।
- **ঘ:** শূন্য অতিক্রম 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"240"},{"key":"b","text":"60"},{"key":"c","text":"30"},{"key":"d","text":"120"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$60 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 60 = 120 বার।

অন্যগুলো কেন নয়:
- **ক:** শূন্য অতিক্রম 2 বার।
- **খ:** প্রতি চক্রে দুবার।
- **গ:** দিক বদল প্রতি চক্রে 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"50"},{"key":"b","text":"200"},{"key":"c","text":"25"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 50 = 100 বার।

অন্যগুলো কেন নয়:
- **ক:** প্রতি চক্রে দুবার।
- **খ:** শূন্য অতিক্রম 2 বার।
- **গ:** দিক বদল প্রতি চক্রে 2 বার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25"},{"key":"b","text":"200"},{"key":"c","text":"50"},{"key":"d","text":"100"}]$j$::jsonb, 'engine:HP2.5.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 4) and not exists (select 1 from questions x where x.body = $j$50 Hz কম্পাঙ্কের পরিবর্তী প্রবাহ প্রতি সেকেন্ডে কতবার দিক পরিবর্তন করে?$j$ and x.source_note = 'engine:HP2.5.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রতি চক্রে প্রবাহ দুবার দিক বদলায়।
→ 2 × 50 = 100 বার।

অন্যগুলো কেন নয়:
- **ক:** দিক বদল প্রতি চক্রে 2 বার।
- **খ:** শূন্য অতিক্রম 2 বার।
- **গ:** প্রতি চক্রে দুবার।

> f = প্রতি সেকেন্ডে চক্রসংখ্যা।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.5.t001', pg_temp.tid('phy2', 5, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.5.t001","topic":5,"level":2,"vars":{"Np":{"set":[500,1000,2000]},"Vp":{"set":[220]},"Ns":{"set":[50,100,25]}},"variants":[{"stems":["একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে {Np} পাক ও গৌণ কুণ্ডলীতে {Ns} পাক। মুখ্যতে {Vp} V প্রয়োগ করলে গৌণ বিভব কত V?"],"answer":"Vp*Ns/Np","format":"r1","positive":true,"distractors":[{"expr":"Vp*Np/Ns","why":"Vs/Vp = Ns/Np।"},{"expr":"Vp","why":"পাক অনুপাত গুণ।"},{"expr":"Vp*Ns/Np/2","why":"আদর্শ ট্রান্সফরমার।"}],"solution":["Vs = Vp × Ns/Np = {Vp} × {Ns}/{Np}।","= {=Vp*Ns/Np|r1} V।"],"unit":"V"}],"concept":["অবনমন ট্রান্সফরমারে Ns < Np।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 V"},{"key":"b","text":"11 V"},{"key":"c","text":"2200 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 50/500।
= 22 V।

অন্যগুলো কেন নয়:
- **খ:** আদর্শ ট্রান্সফরমার।
- **গ:** Vs/Vp = Ns/Np।
- **ঘ:** পাক অনুপাত গুণ।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"11 V"},{"key":"c","text":"22 V"},{"key":"d","text":"2200 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 100/1000।
= 22 V।

অন্যগুলো কেন নয়:
- **ক:** পাক অনুপাত গুণ।
- **খ:** আদর্শ ট্রান্সফরমার।
- **ঘ:** Vs/Vp = Ns/Np।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8800 V"},{"key":"b","text":"220 V"},{"key":"c","text":"2.8 V"},{"key":"d","text":"5.5 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 50/2000।
= 5.5 V।

অন্যগুলো কেন নয়:
- **ক:** Vs/Vp = Ns/Np।
- **খ:** পাক অনুপাত গুণ।
- **গ:** আদর্শ ট্রান্সফরমার।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"220 V"},{"key":"b","text":"11 V"},{"key":"c","text":"4400 V"},{"key":"d","text":"5.5 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 100/2000।
= 11 V।

অন্যগুলো কেন নয়:
- **ক:** পাক অনুপাত গুণ।
- **গ:** Vs/Vp = Ns/Np।
- **ঘ:** আদর্শ ট্রান্সফরমার।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.8 V"},{"key":"b","text":"1.4 V"},{"key":"c","text":"220 V"},{"key":"d","text":"17600 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 25/2000।
= 2.8 V।

অন্যগুলো কেন নয়:
- **খ:** আদর্শ ট্রান্সফরমার।
- **গ:** পাক অনুপাত গুণ।
- **ঘ:** Vs/Vp = Ns/Np।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4400 V"},{"key":"b","text":"220 V"},{"key":"c","text":"5.5 V"},{"key":"d","text":"11 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 25/500।
= 11 V।

অন্যগুলো কেন নয়:
- **ক:** Vs/Vp = Ns/Np।
- **খ:** পাক অনুপাত গুণ।
- **গ:** আদর্শ ট্রান্সফরমার।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.8 V"},{"key":"b","text":"17600 V"},{"key":"c","text":"220 V"},{"key":"d","text":"1.4 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 2000 পাক ও গৌণ কুণ্ডলীতে 25 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 25/2000।
= 2.8 V।

অন্যগুলো কেন নয়:
- **খ:** Vs/Vp = Ns/Np।
- **গ:** পাক অনুপাত গুণ।
- **ঘ:** আদর্শ ট্রান্সফরমার।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 V"},{"key":"b","text":"1100 V"},{"key":"c","text":"44 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 100 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 100/500।
= 44 V।

অন্যগুলো কেন নয়:
- **ক:** আদর্শ ট্রান্সফরমার।
- **খ:** Vs/Vp = Ns/Np।
- **ঘ:** পাক অনুপাত গুণ।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.5 V"},{"key":"b","text":"11 V"},{"key":"c","text":"4400 V"},{"key":"d","text":"220 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 1000 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 50/1000।
= 11 V।

অন্যগুলো কেন নয়:
- **ক:** আদর্শ ট্রান্সফরমার।
- **গ:** Vs/Vp = Ns/Np।
- **ঘ:** পাক অনুপাত গুণ।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"22 V"},{"key":"b","text":"220 V"},{"key":"c","text":"2200 V"},{"key":"d","text":"11 V"}]$j$::jsonb, 'engine:HP2.5.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে 500 পাক ও গৌণ কুণ্ডলীতে 50 পাক। মুখ্যতে 220 V প্রয়োগ করলে গৌণ বিভব কত V?$j$ and x.source_note = 'engine:HP2.5.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Vs = Vp × Ns/Np = 220 × 50/500।
= 22 V।

অন্যগুলো কেন নয়:
- **খ:** পাক অনুপাত গুণ।
- **গ:** Vs/Vp = Ns/Np।
- **ঘ:** আদর্শ ট্রান্সফরমার।

> অবনমন ট্রান্সফরমারে Ns < Np।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.5.t002', pg_temp.tid('phy2', 5, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.5.5.t002","topic":5,"level":2,"vars":{"Vp":{"set":[220]},"Ip":{"set":[1,2,5]},"Vs":{"set":[11,22,12]},"e":{"set":[80,90,100]}},"variants":[{"stems":["একটি ট্রান্সফরমার {Vp} V, {Ip} A ইনপুট নিয়ে {Vs} V আউটপুট দেয়। দক্ষতা {e}% হলে গৌণ প্রবাহ কত A?"],"answer":"e/100*Vp*Ip/Vs","format":"r1","positive":true,"distractors":[{"expr":"Vp*Ip/Vs","why":"দক্ষতা গুণ।"},{"expr":"Vs*Ip/Vp","why":"উল্টো অনুপাত।"},{"expr":"e/100*Ip","why":"বিভব অনুপাত গুণ।"}],"solution":["আউটপুট ক্ষমতা = {e}% × {Vp} × {Ip}।","Is = {=e/100*Vp*Ip/Vs|r1} A।"],"unit":"A"}],"concept":["ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 11 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 A"},{"key":"b","text":"80 A"},{"key":"c","text":"4 A"},{"key":"d","text":"100 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 11 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট ক্ষমতা = 80% × 220 × 5।
Is = 80 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** বিভব অনুপাত গুণ।
- **ঘ:** দক্ষতা গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"183.3 A"},{"key":"b","text":"0.3 A"},{"key":"c","text":"91.7 A"},{"key":"d","text":"5 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আউটপুট ক্ষমতা = 100% × 220 × 5।
Is = 91.7 A।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** উল্টো অনুপাত।
- **ঘ:** বিভব অনুপাত গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.8 A"},{"key":"b","text":"0.1 A"},{"key":"c","text":"8 A"},{"key":"d","text":"10 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আউটপুট ক্ষমতা = 80% × 220 × 1।
Is = 8 A।

অন্যগুলো কেন নয়:
- **ক:** বিভব অনুপাত গুণ।
- **খ:** উল্টো অনুপাত।
- **ঘ:** দক্ষতা গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16 A"},{"key":"b","text":"0.2 A"},{"key":"c","text":"1.6 A"},{"key":"d","text":"20 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আউটপুট ক্ষমতা = 80% × 220 × 2।
Is = 16 A।

অন্যগুলো কেন নয়:
- **খ:** উল্টো অনুপাত।
- **গ:** বিভব অনুপাত গুণ।
- **ঘ:** দক্ষতা গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1 A"},{"key":"b","text":"18.3 A"},{"key":"c","text":"36.7 A"},{"key":"d","text":"0.1 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট ক্ষমতা = 100% × 220 × 1।
Is = 18.3 A।

অন্যগুলো কেন নয়:
- **ক:** বিভব অনুপাত গুণ।
- **গ:** A common slip value — recheck each step.
- **ঘ:** উল্টো অনুপাত।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 A"},{"key":"b","text":"1 A"},{"key":"c","text":"18.3 A"},{"key":"d","text":"36.7 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 12 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আউটপুট ক্ষমতা = 100% × 220 × 1।
Is = 18.3 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** বিভব অনুপাত গুণ।
- **ঘ:** A common slip value — recheck each step.

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 11 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.3 A"},{"key":"b","text":"100 A"},{"key":"c","text":"200 A"},{"key":"d","text":"5 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 5 A ইনপুট নিয়ে 11 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট ক্ষমতা = 100% × 220 × 5।
Is = 100 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **গ:** A common slip value — recheck each step.
- **ঘ:** বিভব অনুপাত গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 90% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 A"},{"key":"b","text":"18 A"},{"key":"c","text":"1.8 A"},{"key":"d","text":"0.2 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 90% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আউটপুট ক্ষমতা = 90% × 220 × 2।
Is = 18 A।

অন্যগুলো কেন নয়:
- **ক:** দক্ষতা গুণ।
- **গ:** বিভব অনুপাত গুণ।
- **ঘ:** উল্টো অনুপাত।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 A"},{"key":"b","text":"20 A"},{"key":"c","text":"16 A"},{"key":"d","text":"1.6 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 2 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 80% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আউটপুট ক্ষমতা = 80% × 220 × 2।
Is = 16 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** দক্ষতা গুণ।
- **ঘ:** বিভব অনুপাত গুণ।

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.1 A"},{"key":"b","text":"1 A"},{"key":"c","text":"10 A"},{"key":"d","text":"20 A"}]$j$::jsonb, 'engine:HP2.5.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$একটি ট্রান্সফরমার 220 V, 1 A ইনপুট নিয়ে 22 V আউটপুট দেয়। দক্ষতা 100% হলে গৌণ প্রবাহ কত A?$j$ and x.source_note = 'engine:HP2.5.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আউটপুট ক্ষমতা = 100% × 220 × 1।
Is = 10 A।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** বিভব অনুপাত গুণ।
- **ঘ:** A common slip value — recheck each step.

> ট্রান্সফরমারে ক্ষমতা প্রায় সংরক্ষিত: VpIp ≈ VsIs।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.3.t001', pg_temp.tid('phy2', 5, 3), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP2.5.3.t001","topic":3,"level":3,"vars":{"N":{"set":[50,100]},"A":{"set":[0.01,0.02,0.05]},"B":{"set":[0.2,0.5]},"f":{"set":[50]}},"variants":[{"stems":["{N} পাকের {A} m² ক্ষেত্রফলের একটি কুণ্ডলী {B} T ক্ষেত্রে {f} Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?"],"answer":"N*A*B*2*3.1416*f","format":"r0","positive":true,"distractors":[{"expr":"N*A*B*f","why":"ω = 2πf।"},{"expr":"N*A*B*2*3.1416*f/1.4142","why":"এটা rms, শীর্ষ নয়।"},{"expr":"A*B*2*3.1416*f","why":"পাকসংখ্যা গুণ।"}],"solution":["ε₀ = NABω, ω = 2πf।","= {N} × {A} × {B} × 2π × {f} ≈ {=N*A*B*2*3.1416*f|r0} V।"],"unit":"V"}],"concept":["জেনারেটরে ε = NABω sinωt।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের 0.02 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"20 V"},{"key":"b","text":"126 V"},{"key":"c","text":"1 V"},{"key":"d","text":"89 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাকের 0.02 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 100 × 0.02 × 0.2 × 2π × 50 ≈ 126 V।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** এটা rms, শীর্ষ নয়।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"31 V"},{"key":"b","text":"22 V"},{"key":"c","text":"1 V"},{"key":"d","text":"5 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 50 × 0.01 × 0.2 × 2π × 50 ≈ 31 V।

অন্যগুলো কেন নয়:
- **খ:** এটা rms, শীর্ষ নয়।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** ω = 2πf।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"555 V"},{"key":"b","text":"785 V"},{"key":"c","text":"8 V"},{"key":"d","text":"125 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 100 × 0.05 × 0.5 × 2π × 50 ≈ 785 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms, শীর্ষ নয়।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** ω = 2πf।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"278 V"},{"key":"b","text":"63 V"},{"key":"c","text":"393 V"},{"key":"d","text":"8 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 50 × 0.05 × 0.5 × 2π × 50 ≈ 393 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms, শীর্ষ নয়।
- **খ:** ω = 2πf।
- **ঘ:** পাকসংখ্যা গুণ।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"2 V"},{"key":"b","text":"25 V"},{"key":"c","text":"157 V"},{"key":"d","text":"111 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 100 × 0.01 × 0.5 × 2π × 50 ≈ 157 V।

অন্যগুলো কেন নয়:
- **ক:** পাকসংখ্যা গুণ।
- **খ:** ω = 2πf।
- **ঘ:** এটা rms, শীর্ষ নয়।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"79 V"},{"key":"b","text":"2 V"},{"key":"c","text":"56 V"},{"key":"d","text":"13 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 50 × 0.01 × 0.5 × 2π × 50 ≈ 79 V।

অন্যগুলো কেন নয়:
- **খ:** পাকসংখ্যা গুণ।
- **গ:** এটা rms, শীর্ষ নয়।
- **ঘ:** ω = 2πf।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"44 V"},{"key":"b","text":"63 V"},{"key":"c","text":"1 V"},{"key":"d","text":"10 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাকের 0.01 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 100 × 0.01 × 0.2 × 2π × 50 ≈ 63 V।

অন্যগুলো কেন নয়:
- **ক:** এটা rms, শীর্ষ নয়।
- **গ:** পাকসংখ্যা গুণ।
- **ঘ:** ω = 2πf।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"8 V"},{"key":"b","text":"125 V"},{"key":"c","text":"785 V"},{"key":"d","text":"555 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$100 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 100 × 0.05 × 0.5 × 2π × 50 ≈ 785 V।

অন্যগুলো কেন নয়:
- **ক:** পাকসংখ্যা গুণ।
- **খ:** ω = 2πf।
- **ঘ:** এটা rms, শীর্ষ নয়।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"25 V"},{"key":"b","text":"111 V"},{"key":"c","text":"157 V"},{"key":"d","text":"3 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.2 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 50 × 0.05 × 0.2 × 2π × 50 ≈ 157 V।

অন্যগুলো কেন নয়:
- **ক:** ω = 2πf।
- **খ:** এটা rms, শীর্ষ নয়।
- **ঘ:** পাকসংখ্যা গুণ।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"8 V"},{"key":"b","text":"393 V"},{"key":"c","text":"63 V"},{"key":"d","text":"278 V"}]$j$::jsonb, 'engine:HP2.5.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 3) and not exists (select 1 from questions x where x.body = $j$50 পাকের 0.05 m² ক্ষেত্রফলের একটি কুণ্ডলী 0.5 T ক্ষেত্রে 50 Hz কম্পাঙ্কে ঘুরছে। সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি কত V?$j$ and x.source_note = 'engine:HP2.5.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$ε₀ = NABω, ω = 2πf।
= 50 × 0.05 × 0.5 × 2π × 50 ≈ 393 V।

অন্যগুলো কেন নয়:
- **ক:** পাকসংখ্যা গুণ।
- **গ:** ω = 2πf।
- **ঘ:** এটা rms, শীর্ষ নয়।

> জেনারেটরে ε = NABω sinωt।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.1.p001', pg_temp.tid('phy2', 5, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.5.1.p001","topic":1,"level":2,"stems":{"pick_true":["তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?"],"pick_false":["তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।","why":"আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।"},{"text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।","why":"ফ্যারাডে।"},{"text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।","why":"আবেশ।"},{"text":"ট্রান্সফরমার DC তে কাজ করে না।","why":"ফ্লাক্স পরিবর্তন হয় না।"}],"false":[{"text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।","why":"পারে না।"},{"text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।","why":"ফ্লাক্স পরিবর্তন লাগে।"},{"text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।","why":"শক্তির সংরক্ষণ।"},{"text":"মোটর তড়িৎ আবেশের নীতিতে চলে।","why":"মোটর চলে চৌম্বক বলে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ট্রান্সফরমার DC তে কাজ করে না।"},{"key":"b","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"c","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"d","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ফ্লাক্স পরিবর্তন হয় না।

অন্যগুলো কেন নয়:
- **খ:** False: শক্তির সংরক্ষণ।
- **গ:** False: পারে না।
- **ঘ:** False: ফ্লাক্স পরিবর্তন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"b","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"c","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"d","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **ক:** False: মোটর চলে চৌম্বক বলে।
- **গ:** False: পারে না।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"c","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"d","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **গ:** False: পারে না।
- **ঘ:** False: ফ্লাক্স পরিবর্তন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"b","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"c","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"d","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **খ:** False: শক্তির সংরক্ষণ।
- **গ:** False: মোটর চলে চৌম্বক বলে।
- **ঘ:** False: পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"c","text":"ট্রান্সফরমার DC তে কাজ করে না।"},{"key":"d","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: শক্তির সংরক্ষণ।

অন্যগুলো কেন নয়:
- **খ:** True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।
- **গ:** True: ফ্লাক্স পরিবর্তন হয় না।
- **ঘ:** True: আবেশ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"b","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"c","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"d","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **খ:** False: ফ্লাক্স পরিবর্তন লাগে।
- **গ:** False: মোটর চলে চৌম্বক বলে।
- **ঘ:** False: পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"b","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"c","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"d","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।

অন্যগুলো কেন নয়:
- **ক:** False: ফ্লাক্স পরিবর্তন লাগে।
- **খ:** False: মোটর চলে চৌম্বক বলে।
- **গ:** False: পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"b","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"c","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"d","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।

অন্যগুলো কেন নয়:
- **ক:** False: মোটর চলে চৌম্বক বলে।
- **খ:** False: পারে না।
- **গ:** False: ফ্লাক্স পরিবর্তন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"b","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"c","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"d","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ফ্লাক্স পরিবর্তন লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: আবেশ।
- **গ:** True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।
- **ঘ:** True: ফ্যারাডে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"b","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"c","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"d","text":"ট্রান্সফরমার DC তে কাজ করে না।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ফ্লাক্স পরিবর্তন লাগে।

অন্যগুলো কেন নয়:
- **ক:** True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।
- **গ:** True: আবেশ।
- **ঘ:** True: ফ্লাক্স পরিবর্তন হয় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"b","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"c","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"d","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: আবেশ।

অন্যগুলো কেন নয়:
- **খ:** False: মোটর চলে চৌম্বক বলে।
- **গ:** False: শক্তির সংরক্ষণ।
- **ঘ:** False: ফ্লাক্স পরিবর্তন লাগে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"b","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"c","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"d","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **ক:** False: মোটর চলে চৌম্বক বলে।
- **গ:** False: ফ্লাক্স পরিবর্তন লাগে।
- **ঘ:** False: পারে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"b","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"c","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"d","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: আবেশ।

অন্যগুলো কেন নয়:
- **ক:** False: ফ্লাক্স পরিবর্তন লাগে।
- **খ:** False: মোটর চলে চৌম্বক বলে।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"c","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"d","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: পারে না।
- **ঘ:** False: মোটর চলে চৌম্বক বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"b","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"c","text":"ট্রান্সফরমার DC তে কাজ করে না।"},{"key":"d","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: মোটর চলে চৌম্বক বলে।

অন্যগুলো কেন নয়:
- **ক:** True: আবেশ।
- **গ:** True: ফ্লাক্স পরিবর্তন হয় না।
- **ঘ:** True: ফ্যারাডে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"b","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"c","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"d","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।

অন্যগুলো কেন নয়:
- **ক:** False: ফ্লাক্স পরিবর্তন লাগে।
- **গ:** False: মোটর চলে চৌম্বক বলে।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"b","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"c","text":"লেঞ্জের সূত্র শক্তির সংরক্ষণ নীতি মেনে চলে।"},{"key":"d","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: আবিষ্ট প্রবাহ পরিবর্তনে বাধা দেয়।

অন্যগুলো কেন নয়:
- **ক:** False: পারে না।
- **খ:** False: ফ্লাক্স পরিবর্তন লাগে।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"c","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"d","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: পারে না।
- **গ:** False: মোটর চলে চৌম্বক বলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"},{"key":"b","text":"ট্রান্সফরমার DC বিভব বাড়াতে পারে।"},{"key":"c","text":"ফ্লাক্সের পরিবর্তনের হার যত বেশি আবিষ্ট তড়িচ্চালক শক্তি তত বেশি।"},{"key":"d","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ফ্যারাডে।

অন্যগুলো কেন নয়:
- **ক:** False: ফ্লাক্স পরিবর্তন লাগে।
- **খ:** False: পারে না।
- **ঘ:** False: শক্তির সংরক্ষণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লেঞ্জের সূত্র আধানের সংরক্ষণ থেকে আসে।"},{"key":"b","text":"মোটর তড়িৎ আবেশের নীতিতে চলে।"},{"key":"c","text":"জেনারেটর যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।"},{"key":"d","text":"চুম্বক স্থির রাখলেও কুণ্ডলীতে প্রবাহ আবিষ্ট হয়।"}]$j$::jsonb, 'engine:HP2.5.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 1) and not exists (select 1 from questions x where x.body = $j$তড়িৎচুম্বকীয় আবেশ সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.5.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: আবেশ।

অন্যগুলো কেন নয়:
- **ক:** False: শক্তির সংরক্ষণ।
- **খ:** False: মোটর চলে চৌম্বক বলে।
- **ঘ:** False: ফ্লাক্স পরিবর্তন লাগে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.5.5.q001', pg_temp.tid('phy2', 5, 5), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.5.5.q001","topic":5,"level":2,"stems":["ট্রান্সফরমারের কোর স্তরিত (laminated) করা হয় কেন?"],"options":["এডি প্রবাহজনিত শক্তিক্ষয় কমাতে","ফ্লাক্স বাড়াতে","ওজন কমাতে","বিভব বাড়াতে"],"answer":0,"why_wrong":{"1":"ফ্লাক্স মূলত লোহার কারণে বাড়ে।","2":"মূল কারণ নয়।","3":"পাক অনুপাতের কাজ।"},"explanation":["পাতলা অন্তরিত স্তর এডি প্রবাহের পথ ছোট করে, তাপক্ষয় কমায়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ট্রান্সফরমারের কোর স্তরিত (laminated) করা হয় কেন?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিভব বাড়াতে"},{"key":"b","text":"ওজন কমাতে"},{"key":"c","text":"এডি প্রবাহজনিত শক্তিক্ষয় কমাতে"},{"key":"d","text":"ফ্লাক্স বাড়াতে"}]$j$::jsonb, 'engine:HP2.5.5.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 5, 5) and not exists (select 1 from questions x where x.body = $j$ট্রান্সফরমারের কোর স্তরিত (laminated) করা হয় কেন?$j$ and x.source_note = 'engine:HP2.5.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$পাতলা অন্তরিত স্তর এডি প্রবাহের পথ ছোট করে, তাপক্ষয় কমায়।

অন্যগুলো কেন নয়:
- **ক:** পাক অনুপাতের কাজ।
- **খ:** মূল কারণ নয়।
- **ঘ:** ফ্লাক্স মূলত লোহার কারণে বাড়ে।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 200 পাকের কুণ্ডলীর ক্ষেত্রফল 0.05 m²। কুণ্ডলীটি 0.4 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে রাখা আছে। 0.2 s সময়ে কুণ্ডলীটিকে ঘুরিয়ে এর তল ক্ষেত্রের সমান্তরাল করা হলো। কুণ্ডলীর রোধ 10 Ω।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 200 পাকের কুণ্ডলীর ক্ষেত্রফল 0.05 m²। কুণ্ডলীটি 0.4 T সুষম চৌম্বক ক্ষেত্রের লম্বভাবে রাখা আছে। 0.2 s সময়ে কুণ্ডলীটিকে ঘুরিয়ে এর তল ক্ষেত্রের সমান্তরাল করা হলো। কুণ্ডলীর রোধ 10 Ω।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লেঞ্জের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আবিষ্ট প্রবাহের দিক এমন হয় যে তা যে কারণে সৃষ্ট সেই কারণকেই বাধা দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চুম্বককে কুণ্ডলীর দিকে আনতে কাজ করতে হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$লেঞ্জের সূত্র অনুযায়ী আবিষ্ট প্রবাহ চুম্বককে বিকর্ষণ করে; এই বাধা অতিক্রমের কাজই তড়িৎ শক্তিতে রূপ নেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কুণ্ডলীতে গড় আবিষ্ট তড়িচ্চালক শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ΔΦ = BA − 0 = 0.4 × 0.05 = 0.02 Wb; ε = NΔΦ/Δt = 200 × 0.02/0.2 = 20 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কুণ্ডলী দিয়ে প্রবাহিত মোট আধান নির্ণয় করো এবং ঘোরানো দ্রুত করলে আধান বদলাবে কি না — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Q = NΔΦ/R = 200 × 0.02/10 = 0.4 C। Q সময়ের উপর নির্ভর করে না; দ্রুত ঘোরালে ε ও I বাড়বে কিন্তু মোট আধান একই থাকবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বিদ্যুৎকেন্দ্র 11 kV এ 1.1 MW ক্ষমতা উৎপাদন করে। সঞ্চালন লাইনের মোট রোধ 10 Ω। সাবস্টেশনে একটি অবনমন ট্রান্সফরমার বিভবকে 220 V এ নামায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বিদ্যুৎকেন্দ্র 11 kV এ 1.1 MW ক্ষমতা উৎপাদন করে। সঞ্চালন লাইনের মোট রোধ 10 Ω। সাবস্টেশনে একটি অবনমন ট্রান্সফরমার বিভবকে 220 V এ নামায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ট্রান্সফরমার কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে স্থির যন্ত্র পারস্পরিক আবেশের মাধ্যমে পরিবর্তী বিভবের মান বাড়ায় বা কমায়, কম্পাঙ্ক অপরিবর্তিত রেখে।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$উচ্চ বিভবে বিদ্যুৎ সঞ্চালন করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একই ক্ষমতায় উচ্চ বিভবে প্রবাহ কম, ফলে লাইনে I²R তাপক্ষয় অনেক কম হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সঞ্চালন লাইনে প্রবাহ ও ক্ষমতা ক্ষয় নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I = P/V = 1.1×10⁶/11000 = 100 A; ক্ষয় = I²R = 100² × 10 = 10⁵ W = 100 kW।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$একই ক্ষমতা 132 kV এ পাঠালে ক্ষয় কত শতাংশ হবে — তুলনামূলক বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I = 1.1×10⁶/132000 ≈ 8.33 A; ক্ষয় = 694 W ≈ 0.06%। 11 kV এ ক্ষয় 9.09%; বিভব 12 গুণে ক্ষয় 144 গুণ কমে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$বাসার বিদ্যুৎ লাইনের বিভব v = 311 sin(100πt) V। লাইনে 100 Ω এর একটি হিটার যুক্ত।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$বাসার বিদ্যুৎ লাইনের বিভব v = 311 sin(100πt) V। লাইনে 100 Ω এর একটি হিটার যুক্ত।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$পরিবর্তী প্রবাহের rms মান কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে স্থির প্রবাহ একটি রোধে একই সময়ে পরিবর্তী প্রবাহের সমান তাপ উৎপন্ন করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পূর্ণ চক্রে পরিবর্তী প্রবাহের গড় মান শূন্য কিন্তু তাপ উৎপন্ন হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ধনাত্মক ও ঋণাত্মক অর্ধচক্র কাটাকাটি হয়, কিন্তু তাপ I² এর উপর নির্ভর করে যা সর্বদা ধনাত্মক।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$লাইনের rms বিভব ও কম্পাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$V_rms = 311/√2 ≈ 220 V; ω = 100π → f = 50 Hz।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$হিটারের গড় ক্ষমতা নির্ণয় করো এবং 220 V DC লাইনে একই হিটার কেমন কাজ করবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = V²_rms/R = 220²/100 = 484 W। 220 V DC তে একই 484 W — কারণ rms মানই তাপের দিক থেকে সমতুল্য DC মান।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 0.5 H স্বকীয় আবেশাঙ্কের কুণ্ডলীতে 4 A প্রবাহ চলছিল। সুইচ বন্ধ করায় 0.01 s এ প্রবাহ শূন্য হলো। পাশের একটি কুণ্ডলীর সাথে এর পারস্পরিক আবেশাঙ্ক 0.2 H।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 0.5 H স্বকীয় আবেশাঙ্কের কুণ্ডলীতে 4 A প্রবাহ চলছিল। সুইচ বন্ধ করায় 0.01 s এ প্রবাহ শূন্য হলো। পাশের একটি কুণ্ডলীর সাথে এর পারস্পরিক আবেশাঙ্ক 0.2 H।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$স্বকীয় আবেশ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো কুণ্ডলীতে প্রবাহ পরিবর্তনের ফলে ঐ কুণ্ডলীতেই তড়িচ্চালক শক্তি আবিষ্ট হওয়া।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$আবেশী বর্তনীর সুইচ হঠাৎ বন্ধ করলে স্ফুলিঙ্গ দেখা যায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রবাহ খুব দ্রুত শূন্য হওয়ায় di/dt বিশাল, ফলে বিপুল স্বাবিষ্ট তড়িচ্চালক শক্তি সুইচের ফাঁকে বাতাস আয়নিত করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রথম কুণ্ডলীতে আবিষ্ট তড়িচ্চালক শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ε = L di/dt = 0.5 × 4/0.01 = 200 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পাশের কুণ্ডলীতে আবিষ্ট তড়িচ্চালক শক্তি ও প্রথম কুণ্ডলীতে সঞ্চিত শক্তি নির্ণয় করে শক্তি কোথায় যায় বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ε₂ = M di/dt = 0.2 × 400 = 80 V; সঞ্চিত শক্তি = ½LI² = ½ × 0.5 × 16 = 4 J — সুইচ খোলার সময় এই শক্তি স্ফুলিঙ্গে আলো-তাপ ও পাশের কুণ্ডলীতে প্রবাহ হিসেবে বের হয়।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি এসি জেনারেটরের আয়তাকার কুণ্ডলীর পাকসংখ্যা 100, ক্ষেত্রফল 0.02 m²। কুণ্ডলীটি 0.5 T চৌম্বক ক্ষেত্রে প্রতি মিনিটে 3000 বার ঘোরে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি এসি জেনারেটরের আয়তাকার কুণ্ডলীর পাকসংখ্যা 100, ক্ষেত্রফল 0.02 m²। কুণ্ডলীটি 0.5 T চৌম্বক ক্ষেত্রে প্রতি মিনিটে 3000 বার ঘোরে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$তড়িৎ জেনারেটর কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে যন্ত্র তড়িৎচুম্বকীয় আবেশের মাধ্যমে যান্ত্রিক শক্তিকে তড়িৎ শক্তিতে রূপান্তর করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কুণ্ডলীর তল চৌম্বক ক্ষেত্রের সমান্তরাল হলে আবিষ্ট তড়িচ্চালক শক্তি সর্বোচ্চ কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তখন ফ্লাক্স শূন্য কিন্তু এর পরিবর্তনের হার সর্বোচ্চ; ε = NABω sinωt এ sinωt = 1।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সর্বোচ্চ আবিষ্ট তড়িচ্চালক শক্তি নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$f = 50 Hz, ω = 100π; ε₀ = NABω = 100 × 0.02 × 0.5 × 100π ≈ 314.2 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$rms বিভব নির্ণয় করো এবং ঘূর্ণন দ্বিগুণ করলে বিভব ও কম্পাঙ্কে কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$V_rms = 314.2/√2 ≈ 222.1 V। ঘূর্ণন দ্বিগুণে ω দ্বিগুণ → ε₀ দ্বিগুণ ও f = 100 Hz।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি মোবাইল চার্জারের ভেতরের ট্রান্সফরমার 220 V কে 5.5 V এ নামায়। এর মুখ্য কুণ্ডলীতে 2000 পাক। চার্জারটি ফোনকে 2 A প্রবাহ দেয় এবং এর দক্ষতা 88%।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি মোবাইল চার্জারের ভেতরের ট্রান্সফরমার 220 V কে 5.5 V এ নামায়। এর মুখ্য কুণ্ডলীতে 2000 পাক। চার্জারটি ফোনকে 2 A প্রবাহ দেয় এবং এর দক্ষতা 88%।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$উন্নায়ক ট্রান্সফরমার কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ট্রান্সফরমার গৌণ কুণ্ডলীতে বেশি পাক রেখে বিভব বাড়ায়।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ট্রান্সফরমারে শক্তি ক্ষয়ের দুটি কারণ লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কুণ্ডলীর তারে I²R তাপ (তামা ক্ষয়) এবং কোরে এডি প্রবাহ ও হিস্টেরেসিস (লৌহ ক্ষয়)।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$গৌণ কুণ্ডলীর পাকসংখ্যা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Ns = Np × Vs/Vp = 2000 × 5.5/220 = 50 পাক।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$মুখ্য কুণ্ডলীর প্রবাহ নির্ণয় করো এবং আদর্শ ট্রান্সফরমারের সাথে তুলনা করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আউটপুট = 5.5 × 2 = 11 W; ইনপুট = 11/0.88 = 12.5 W; Ip = 12.5/220 ≈ 56.8 mA। আদর্শ হলে Ip = 11/220 = 50 mA — অপচয়ের জন্য বেশি প্রবাহ লাগে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি উড়োজাহাজের ডানার দৈর্ঘ্য (এক প্রান্ত থেকে অন্য প্রান্ত) 40 m। উড়োজাহাজটি 900 km/h বেগে অনুভূমিকভাবে উড়ছে, যেখানে পৃথিবীর চৌম্বক ক্ষেত্রের উল্লম্ব উপাংশ 4×10⁻⁵ T।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি উড়োজাহাজের ডানার দৈর্ঘ্য (এক প্রান্ত থেকে অন্য প্রান্ত) 40 m। উড়োজাহাজটি 900 km/h বেগে অনুভূমিকভাবে উড়ছে, যেখানে পৃথিবীর চৌম্বক ক্ষেত্রের উল্লম্ব উপাংশ 4×10⁻⁵ T।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$চৌম্বক ফ্লাক্স কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো তলের মধ্য দিয়ে লম্বভাবে অতিক্রান্ত চৌম্বক বলরেখার সংখ্যা; Φ = B·A।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ফ্লাক্স পরিবর্তন না হলে আবিষ্ট তড়িচ্চালক শক্তি হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ফ্যারাডের সূত্র অনুযায়ী ε = −dΦ/dt; ফ্লাক্স ধ্রুব হলে dΦ/dt = 0।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ডানার দুই প্রান্তের মধ্যে আবিষ্ট বিভব পার্থক্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = 250 m/s; ε = BLv = 4×10⁻⁵ × 40 × 250 = 0.4 V।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ডানার প্রান্তদ্বয় একটি তার দিয়ে যুক্ত করলে উড়োজাহাজের ভেতরের তারে কি প্রবাহ চলবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$না। জোড়া তারও একই ক্ষেত্রে একই বেগে চলে, তাতেও সমান তড়িচ্চালক শক্তি আবিষ্ট হয়; বদ্ধ লুপে মোট ফ্লাক্সের পরিবর্তন শূন্য, তাই প্রবাহ নেই।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 5, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি LR বর্তনীতে 2 H আবেশক ও 10 Ω রোধ শ্রেণিতে 20 V ব্যাটারির সাথে যুক্ত। সুইচ চালু করার পর প্রবাহ ধীরে ধীরে বাড়তে থাকে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি LR বর্তনীতে 2 H আবেশক ও 10 Ω রোধ শ্রেণিতে 20 V ব্যাটারির সাথে যুক্ত। সুইচ চালু করার পর প্রবাহ ধীরে ধীরে বাড়তে থাকে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আবেশাঙ্কের একক কী?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$হেনরি (H)।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সুইচ চালু করার সাথে সাথে প্রবাহ সর্বোচ্চ হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রবাহ বাড়ার সময় আবেশকে বিপরীত তড়িচ্চালক শক্তি আবিষ্ট হয় যা বৃদ্ধিতে বাধা দেয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বর্তনীর সর্বোচ্চ প্রবাহ ও কাল ধ্রুবক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I₀ = 20/10 = 2 A; τ = L/R = 0.2 s।$s$::text), null);
  tid := pg_temp.tid('phy2', 5, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$চালু করার 0.2 s পর প্রবাহ এবং তখন আবেশকে সঞ্চিত শক্তি নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch5') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$I = I₀(1 − e⁻¹) = 2 × 0.632 ≈ 1.26 A; U = ½LI² = ½ × 2 × 1.26² ≈ 1.6 J (সর্বোচ্চ 4 J এর প্রায় 40%)।$s$::text), null);
end $do$;
-- next

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.1.t001', pg_temp.tid('phy2', 6, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.1.t001","topic":1,"level":2,"vars":{"f":{"set":[10,15,20]},"u":{"set":[30,40,60]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে {u} cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?"],"answer":"u*f/(u-f)","format":"r1","positive":true,"distractors":[{"expr":"u*f/(u+f)","why":"1/v = 1/f − 1/u।"},{"expr":"u-f","why":"দর্পণ সূত্র ব্যবহার করো।"},{"expr":"u*f/(u-f)/2","why":"সূত্র আবার দেখো।"}],"solution":["1/v = 1/{f} − 1/{u}।","v ≈ {=u*f/(u-f)|r1} cm (বাস্তব)।"],"unit":"cm"}],"concept":["অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।"],"constraints":["u > f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"60 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/20 − 1/30।
v ≈ 60 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **গ:** দর্পণ সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"60 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/20 − 1/30।
v ≈ 60 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** দর্পণ সূত্র ব্যবহার করো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/20 − 1/30।
v ≈ 60 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **খ:** সূত্র আবার দেখো।
- **গ:** 1/v = 1/f − 1/u।
- **ঘ:** দর্পণ সূত্র ব্যবহার করো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6.7 cm"},{"key":"b","text":"8 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"13.3 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/10 − 1/40।
v ≈ 13.3 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** সূত্র আবার দেখো।
- **খ:** 1/v = 1/f − 1/u।
- **গ:** দর্পণ সূত্র ব্যবহার করো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"13.3 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/20 − 1/40।
v ≈ 40 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** দর্পণ সূত্র ব্যবহার করো।
- **ঘ:** 1/v = 1/f − 1/u।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"30 cm"},{"key":"d","text":"7.5 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30।
v ≈ 15 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **খ:** দর্পণ সূত্র ব্যবহার করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** 1/v = 1/f − 1/u।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.6 cm"},{"key":"b","text":"50 cm"},{"key":"c","text":"6 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/10 − 1/60।
v ≈ 12 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** দর্পণ সূত্র ব্যবহার করো।
- **গ:** সূত্র আবার দেখো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"45 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 60 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/15 − 1/60।
v ≈ 20 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **গ:** দর্পণ সূত্র ব্যবহার করো।
- **ঘ:** সূত্র আবার দেখো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.5 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 30 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/10 − 1/30।
v ≈ 15 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** 1/v = 1/f − 1/u।
- **খ:** A common slip value — recheck each step.
- **ঘ:** দর্পণ সূত্র ব্যবহার করো।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"13.3 cm"},{"key":"c","text":"6.7 cm"},{"key":"d","text":"8 cm"}]$j$::jsonb, 'engine:HP2.6.1.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি অবতল দর্পণ থেকে 40 cm দূরে একটি বস্তু রাখা হলো। প্রতিবিম্ব দর্পণ থেকে কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/v = 1/10 − 1/40।
v ≈ 13.3 cm (বাস্তব)।

অন্যগুলো কেন নয়:
- **ক:** দর্পণ সূত্র ব্যবহার করো।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** 1/v = 1/f − 1/u।

> অবতল দর্পণে বস্তু f এর বাইরে থাকলে বাস্তব প্রতিবিম্ব।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.1.t002', pg_temp.tid('phy2', 6, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.1.t002","topic":1,"level":2,"vars":{"f":{"set":[10,20,30]},"u":{"set":[30,60,90]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের অবতল দর্পণ থেকে {u} cm দূরে বস্তু থাকলে বিবর্ধন কত?"],"answer":"f/(u-f)","format":"r2","positive":true,"distractors":[{"expr":"u/f","why":"m = v/u।"},{"expr":"(u-f)/f","why":"উল্টো অনুপাত।"},{"expr":"f/u","why":"m = f/(u − f)।"}],"solution":["v = uf/(u − f), m = v/u = f/(u − f)।","≈ {=f/(u-f)|r2}।"]}],"concept":["m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।"],"constraints":["u > f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 60 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.33"},{"key":"b","text":"0.5"},{"key":"c","text":"2"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 60 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** m = f/(u − f)।
- **গ:** উল্টো অনুপাত।
- **ঘ:** m = v/u।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5"},{"key":"b","text":"3.5"},{"key":"c","text":"0.22"},{"key":"d","text":"0.29"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.29।

অন্যগুলো কেন নয়:
- **ক:** m = v/u।
- **খ:** উল্টো অনুপাত।
- **গ:** m = f/(u − f)।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.29"},{"key":"b","text":"4.5"},{"key":"c","text":"0.22"},{"key":"d","text":"3.5"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.29।

অন্যগুলো কেন নয়:
- **খ:** m = v/u।
- **গ:** m = f/(u − f)।
- **ঘ:** উল্টো অনুপাত।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 30 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5"},{"key":"b","text":"2"},{"key":"c","text":"0.33"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 30 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **খ:** উল্টো অনুপাত।
- **গ:** m = f/(u − f)।
- **ঘ:** m = v/u।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"0.5"},{"key":"c","text":"0.33"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** m = v/u।
- **গ:** m = f/(u − f)।
- **ঘ:** উল্টো অনুপাত।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 30 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0.33"},{"key":"c","text":"0.5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 30 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** m = f/(u − f)।
- **ঘ:** m = v/u।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.13"},{"key":"b","text":"0.11"},{"key":"c","text":"8"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.13।

অন্যগুলো কেন নয়:
- **খ:** m = f/(u − f)।
- **গ:** উল্টো অনুপাত।
- **ঘ:** m = v/u।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"3"},{"key":"c","text":"0.33"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** উল্টো অনুপাত।
- **খ:** m = v/u।
- **গ:** m = f/(u − f)।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.33"},{"key":"b","text":"2"},{"key":"c","text":"0.5"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$30 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.5।

অন্যগুলো কেন নয়:
- **ক:** m = f/(u − f)।
- **খ:** উল্টো অনুপাত।
- **ঘ:** m = v/u।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.22"},{"key":"b","text":"0.29"},{"key":"c","text":"4.5"},{"key":"d","text":"3.5"}]$j$::jsonb, 'engine:HP2.6.1.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 1) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের অবতল দর্পণ থেকে 90 cm দূরে বস্তু থাকলে বিবর্ধন কত?$j$ and x.source_note = 'engine:HP2.6.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = uf/(u − f), m = v/u = f/(u − f)।
≈ 0.29।

অন্যগুলো কেন নয়:
- **ক:** m = f/(u − f)।
- **গ:** m = v/u।
- **ঘ:** উল্টো অনুপাত।

> m > 1 হলে বিবর্ধিত, m < 1 হলে ক্ষুদ্রতর।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.2.t001', pg_temp.tid('phy2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.2.t001","topic":2,"level":2,"vars":{"n":{"set":[1.33,1.5,2.42]}},"variants":[{"stems":["কোনো মাধ্যমের প্রতিসরাঙ্ক {n}। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)"],"answer":"3/n","format":"r2","positive":true,"distractors":[{"expr":"3*n","why":"v = c/n।"},{"expr":"n/3","why":"উল্টো।"},{"expr":"3/(n*n)","why":"n দিয়ে একবার ভাগ।"}],"solution":["v = c/n = 3/{n} ×10⁸।","≈ {=3/n|r2}×10⁸ m/s।"]}],"concept":["ঘন মাধ্যমে আলোর বেগ কমে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7.26"},{"key":"b","text":"0.51"},{"key":"c","text":"1.24"},{"key":"d","text":"0.81"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = c/n = 3/2.42 ×10⁸।
≈ 1.24×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = c/n।
- **খ:** n দিয়ে একবার ভাগ।
- **ঘ:** উল্টো।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4.5"},{"key":"c","text":"1.33"},{"key":"d","text":"0.5"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.5 ×10⁸।
≈ 2×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = c/n।
- **গ:** n দিয়ে একবার ভাগ।
- **ঘ:** উল্টো।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"0.5"},{"key":"c","text":"4.5"},{"key":"d","text":"1.33"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.5 ×10⁸।
≈ 2×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** উল্টো।
- **গ:** v = c/n।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.26"},{"key":"b","text":"3.99"},{"key":"c","text":"0.44"},{"key":"d","text":"1.7"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.33 ×10⁸।
≈ 2.26×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = c/n।
- **গ:** উল্টো।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.81"},{"key":"b","text":"7.26"},{"key":"c","text":"1.24"},{"key":"d","text":"0.51"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = c/n = 3/2.42 ×10⁸।
≈ 1.24×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **খ:** v = c/n।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.99"},{"key":"b","text":"1.7"},{"key":"c","text":"0.44"},{"key":"d","text":"2.26"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.33। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = c/n = 3/1.33 ×10⁸।
≈ 2.26×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** v = c/n।
- **খ:** n দিয়ে একবার ভাগ।
- **গ:** উল্টো।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"4.5"},{"key":"c","text":"0.5"},{"key":"d","text":"1.33"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 1.5। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/1.5 ×10⁸।
≈ 2×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = c/n।
- **গ:** উল্টো।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.24"},{"key":"b","text":"0.51"},{"key":"c","text":"7.26"},{"key":"d","text":"0.81"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/2.42 ×10⁸।
≈ 1.24×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** n দিয়ে একবার ভাগ।
- **গ:** v = c/n।
- **ঘ:** উল্টো।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.81"},{"key":"b","text":"1.24"},{"key":"c","text":"7.26"},{"key":"d","text":"0.51"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = c/n = 3/2.42 ×10⁸।
≈ 1.24×10⁸ m/s।

অন্যগুলো কেন নয়:
- **ক:** উল্টো।
- **গ:** v = c/n।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.24"},{"key":"b","text":"7.26"},{"key":"c","text":"0.81"},{"key":"d","text":"0.51"}]$j$::jsonb, 'engine:HP2.6.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$কোনো মাধ্যমের প্রতিসরাঙ্ক 2.42। ঐ মাধ্যমে আলোর বেগ কত ×10⁸ m/s? (c = 3×10⁸ m/s)$j$ and x.source_note = 'engine:HP2.6.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = c/n = 3/2.42 ×10⁸।
≈ 1.24×10⁸ m/s।

অন্যগুলো কেন নয়:
- **খ:** v = c/n।
- **গ:** উল্টো।
- **ঘ:** n দিয়ে একবার ভাগ।

> ঘন মাধ্যমে আলোর বেগ কমে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.2.t002', pg_temp.tid('phy2', 6, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.2.t002","topic":2,"level":2,"vars":{"d":{"set":[1,2,3,4]},"n":{"set":[1.33,1.5]}},"variants":[{"stems":["{d} m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক {n})"],"answer":"d/n","format":"r2","positive":true,"distractors":[{"expr":"d*n","why":"আপাত গভীরতা কম।"},{"expr":"d-n","why":"ভাগ হবে।"},{"expr":"d/(n*n)","why":"একবার ভাগ।"}],"solution":["আপাত গভীরতা = প্রকৃত গভীরতা/n = {d}/{n}।","≈ {=d/n|r2} m।"],"unit":"m"}],"concept":["প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4.5 m"},{"key":"b","text":"2 m"},{"key":"c","text":"1.33 m"},{"key":"d","text":"1.5 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$3 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 3/1.5।
≈ 2 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **গ:** একবার ভাগ।
- **ঘ:** ভাগ হবে।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5.32 m"},{"key":"b","text":"3.01 m"},{"key":"c","text":"2.26 m"},{"key":"d","text":"2.67 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$4 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 4/1.33।
≈ 3.01 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **গ:** একবার ভাগ।
- **ঘ:** ভাগ হবে।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.33 m"},{"key":"b","text":"1.5 m"},{"key":"c","text":"0.57 m"},{"key":"d","text":"0.75 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 1/1.33।
≈ 0.75 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** A common slip value — recheck each step.
- **গ:** একবার ভাগ।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.33 m"},{"key":"b","text":"0.67 m"},{"key":"c","text":"0.44 m"},{"key":"d","text":"1.5 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 1/1.5।
≈ 0.67 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** একবার ভাগ।
- **ঘ:** আপাত গভীরতা কম।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.13 m"},{"key":"b","text":"0.67 m"},{"key":"c","text":"1.5 m"},{"key":"d","text":"2.66 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 2/1.33।
≈ 1.5 m।

অন্যগুলো কেন নয়:
- **ক:** একবার ভাগ।
- **খ:** ভাগ হবে।
- **ঘ:** আপাত গভীরতা কম।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.33 m"},{"key":"b","text":"3 m"},{"key":"c","text":"0.89 m"},{"key":"d","text":"0.5 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 2/1.5।
≈ 1.33 m।

অন্যগুলো কেন নয়:
- **খ:** আপাত গভীরতা কম।
- **গ:** একবার ভাগ।
- **ঘ:** ভাগ হবে।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2.66 m"},{"key":"b","text":"0.67 m"},{"key":"c","text":"1.13 m"},{"key":"d","text":"1.5 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$2 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 2/1.33।
≈ 1.5 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** ভাগ হবে।
- **গ:** একবার ভাগ।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5 m"},{"key":"b","text":"1.33 m"},{"key":"c","text":"0.75 m"},{"key":"d","text":"0.57 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$1 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 1/1.33।
≈ 0.75 m।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** আপাত গভীরতা কম।
- **ঘ:** একবার ভাগ।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3.99 m"},{"key":"b","text":"1.7 m"},{"key":"c","text":"1.67 m"},{"key":"d","text":"2.26 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$3 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.33)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 3/1.33।
≈ 2.26 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **খ:** একবার ভাগ।
- **গ:** ভাগ হবে।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6 m"},{"key":"b","text":"2.67 m"},{"key":"c","text":"1.78 m"},{"key":"d","text":"2.5 m"}]$j$::jsonb, 'engine:HP2.6.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 2) and not exists (select 1 from questions x where x.body = $j$4 m গভীর পুকুরের তলদেশ উপর থেকে লম্বভাবে দেখলে কত গভীর মনে হবে? (পানির প্রতিসরাঙ্ক 1.5)$j$ and x.source_note = 'engine:HP2.6.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপাত গভীরতা = প্রকৃত গভীরতা/n = 4/1.5।
≈ 2.67 m।

অন্যগুলো কেন নয়:
- **ক:** আপাত গভীরতা কম।
- **গ:** একবার ভাগ।
- **ঘ:** ভাগ হবে।

> প্রতিসরণের ফলে তলদেশ উপরে উঠে আসা মনে হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.3.t001', pg_temp.tid('phy2', 6, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.3.t001","topic":3,"level":2,"vars":{"z":{"set":[1]}},"contexts":[{"n":"1.5","c":"41.8","a":"48.2","b":"33.7","e":"26.4","w":"কাচ"},{"n":"1.33","c":"48.8","a":"41.2","b":"36.9","e":"34.4","w":"পানি"},{"n":"2.42","c":"24.4","a":"65.6","b":"22.5","e":"9.8","w":"হীরা"},{"n":"2","c":"30","a":"60","b":"26.6","e":"14.5","w":"একটি মাধ্যম"}],"variants":[{"stems":["{w} (n = {n}) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?"],"answer_text":"{c}°","distractors":[{"text":"{a}°","why":"cos θc নয়, sin θc = 1/n।"},{"text":"{b}°","why":"tan নয়, sin θc = 1/n।"},{"text":"{e}°","why":"sin θc = 1/n, 1/n² নয়।"}],"solution":["sin θc = 1/n = 1/{n}।","θc ≈ {c}°।"]}],"concept":["আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"65.6°"},{"key":"b","text":"24.4°"},{"key":"c","text":"22.5°"},{"key":"d","text":"9.8°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$sin θc = 1/n = 1/2.42।
θc ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** cos θc নয়, sin θc = 1/n।
- **গ:** tan নয়, sin θc = 1/n।
- **ঘ:** sin θc = 1/n, 1/n² নয়।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8°"},{"key":"b","text":"65.6°"},{"key":"c","text":"22.5°"},{"key":"d","text":"24.4°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin θc = 1/n = 1/2.42।
θc ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** sin θc = 1/n, 1/n² নয়।
- **খ:** cos θc নয়, sin θc = 1/n।
- **গ:** tan নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14.5°"},{"key":"b","text":"26.6°"},{"key":"c","text":"30°"},{"key":"d","text":"60°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θc = 1/n = 1/2।
θc ≈ 30°।

অন্যগুলো কেন নয়:
- **ক:** sin θc = 1/n, 1/n² নয়।
- **খ:** tan নয়, sin θc = 1/n।
- **ঘ:** cos θc নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পানি (n = 1.33) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"34.4°"},{"key":"b","text":"41.2°"},{"key":"c","text":"48.8°"},{"key":"d","text":"36.9°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পানি (n = 1.33) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θc = 1/n = 1/1.33।
θc ≈ 48.8°।

অন্যগুলো কেন নয়:
- **ক:** sin θc = 1/n, 1/n² নয়।
- **খ:** cos θc নয়, sin θc = 1/n।
- **ঘ:** tan নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পানি (n = 1.33) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48.8°"},{"key":"b","text":"34.4°"},{"key":"c","text":"36.9°"},{"key":"d","text":"41.2°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পানি (n = 1.33) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θc = 1/n = 1/1.33।
θc ≈ 48.8°।

অন্যগুলো কেন নয়:
- **খ:** sin θc = 1/n, 1/n² নয়।
- **গ:** tan নয়, sin θc = 1/n।
- **ঘ:** cos θc নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9.8°"},{"key":"b","text":"22.5°"},{"key":"c","text":"65.6°"},{"key":"d","text":"24.4°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$হীরা (n = 2.42) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$sin θc = 1/n = 1/2.42।
θc ≈ 24.4°।

অন্যগুলো কেন নয়:
- **ক:** sin θc = 1/n, 1/n² নয়।
- **খ:** tan নয়, sin θc = 1/n।
- **গ:** cos θc নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30°"},{"key":"b","text":"14.5°"},{"key":"c","text":"26.6°"},{"key":"d","text":"60°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θc = 1/n = 1/2।
θc ≈ 30°।

অন্যগুলো কেন নয়:
- **খ:** sin θc = 1/n, 1/n² নয়।
- **গ:** tan নয়, sin θc = 1/n।
- **ঘ:** cos θc নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কাচ (n = 1.5) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"33.7°"},{"key":"b","text":"48.2°"},{"key":"c","text":"41.8°"},{"key":"d","text":"26.4°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$কাচ (n = 1.5) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θc = 1/n = 1/1.5।
θc ≈ 41.8°।

অন্যগুলো কেন নয়:
- **ক:** tan নয়, sin θc = 1/n।
- **খ:** cos θc নয়, sin θc = 1/n।
- **ঘ:** sin θc = 1/n, 1/n² নয়।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কাচ (n = 1.5) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"41.8°"},{"key":"b","text":"48.2°"},{"key":"c","text":"26.4°"},{"key":"d","text":"33.7°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$কাচ (n = 1.5) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$sin θc = 1/n = 1/1.5।
θc ≈ 41.8°।

অন্যগুলো কেন নয়:
- **খ:** cos θc নয়, sin θc = 1/n।
- **গ:** sin θc = 1/n, 1/n² নয়।
- **ঘ:** tan নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60°"},{"key":"b","text":"14.5°"},{"key":"c","text":"30°"},{"key":"d","text":"26.6°"}]$j$::jsonb, 'engine:HP2.6.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$একটি মাধ্যম (n = 2) থেকে বায়ুতে আলো যাওয়ার সংকট কোণ কত?$j$ and x.source_note = 'engine:HP2.6.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$sin θc = 1/n = 1/2।
θc ≈ 30°।

অন্যগুলো কেন নয়:
- **ক:** cos θc নয়, sin θc = 1/n।
- **খ:** sin θc = 1/n, 1/n² নয়।
- **ঘ:** tan নয়, sin θc = 1/n।

> আপতন কোণ সংকট কোণের বেশি হলে পূর্ণ অভ্যন্তরীণ প্রতিফলন।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.4.t001', pg_temp.tid('phy2', 6, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.4.t001","topic":4,"level":2,"vars":{"A":{"set":[60]},"D":{"set":[30,38.9,46.4]}},"variants":[{"stems":["{A}° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ {D}°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?"],"answer":"sin((A+D)/2)/sin(A/2)","format":"r2","positive":true,"distractors":[{"expr":"sin(A+D)/sin(A)","why":"অর্ধেক কোণ নাও।"},{"expr":"(A+D)/A","why":"sin নিতে হবে।"},{"expr":"sin(D)/sin(A)","why":"μ = sin((A+δm)/2)/sin(A/2)।"}],"solution":["μ = sin((A + δm)/2)/sin(A/2)।","= sin({=(A+D)/2}°)/sin({=A/2}°) ≈ {=sin((A+D)/2)/sin(A/2)|r2}।"]}],"concept":["ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.73"},{"key":"b","text":"1.65"},{"key":"c","text":"1.52"},{"key":"d","text":"1.14"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(49.45°)/sin(30°) ≈ 1.52।

অন্যগুলো কেন নয়:
- **ক:** μ = sin((A+δm)/2)/sin(A/2)।
- **খ:** sin নিতে হবে।
- **ঘ:** অর্ধেক কোণ নাও।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5"},{"key":"b","text":"1.41"},{"key":"c","text":"1.15"},{"key":"d","text":"0.58"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(45°)/sin(30°) ≈ 1.41।

অন্যগুলো কেন নয়:
- **ক:** sin নিতে হবে।
- **গ:** অর্ধেক কোণ নাও।
- **ঘ:** μ = sin((A+δm)/2)/sin(A/2)।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.73"},{"key":"b","text":"1.52"},{"key":"c","text":"1.14"},{"key":"d","text":"1.65"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(49.45°)/sin(30°) ≈ 1.52।

অন্যগুলো কেন নয়:
- **ক:** μ = sin((A+δm)/2)/sin(A/2)।
- **গ:** অর্ধেক কোণ নাও।
- **ঘ:** sin নিতে হবে।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.15"},{"key":"b","text":"0.58"},{"key":"c","text":"1.5"},{"key":"d","text":"1.41"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(45°)/sin(30°) ≈ 1.41।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক কোণ নাও।
- **খ:** μ = sin((A+δm)/2)/sin(A/2)।
- **গ:** sin নিতে হবে।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.73"},{"key":"b","text":"1.65"},{"key":"c","text":"1.14"},{"key":"d","text":"1.52"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(49.45°)/sin(30°) ≈ 1.52।

অন্যগুলো কেন নয়:
- **ক:** μ = sin((A+δm)/2)/sin(A/2)।
- **খ:** sin নিতে হবে।
- **গ:** অর্ধেক কোণ নাও।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.5"},{"key":"b","text":"1.15"},{"key":"c","text":"1.41"},{"key":"d","text":"0.58"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(45°)/sin(30°) ≈ 1.41।

অন্যগুলো কেন নয়:
- **ক:** sin নিতে হবে।
- **খ:** অর্ধেক কোণ নাও।
- **ঘ:** μ = sin((A+δm)/2)/sin(A/2)।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.65"},{"key":"b","text":"1.14"},{"key":"c","text":"0.73"},{"key":"d","text":"1.52"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 38.9°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(49.45°)/sin(30°) ≈ 1.52।

অন্যগুলো কেন নয়:
- **ক:** sin নিতে হবে।
- **খ:** অর্ধেক কোণ নাও।
- **গ:** μ = sin((A+δm)/2)/sin(A/2)।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 46.4°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.84"},{"key":"b","text":"1.11"},{"key":"c","text":"1.6"},{"key":"d","text":"1.77"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 46.4°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(53.2°)/sin(30°) ≈ 1.6।

অন্যগুলো কেন নয়:
- **ক:** μ = sin((A+δm)/2)/sin(A/2)।
- **খ:** অর্ধেক কোণ নাও।
- **ঘ:** sin নিতে হবে।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 46.4°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.11"},{"key":"b","text":"1.77"},{"key":"c","text":"0.84"},{"key":"d","text":"1.6"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 46.4°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(53.2°)/sin(30°) ≈ 1.6।

অন্যগুলো কেন নয়:
- **ক:** অর্ধেক কোণ নাও।
- **খ:** sin নিতে হবে।
- **গ:** μ = sin((A+δm)/2)/sin(A/2)।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1.41"},{"key":"b","text":"1.5"},{"key":"c","text":"0.58"},{"key":"d","text":"1.15"}]$j$::jsonb, 'engine:HP2.6.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$60° কোণের একটি প্রিজমের ন্যূনতম বিচ্যুতি কোণ 30°। প্রিজমের উপাদানের প্রতিসরাঙ্ক কত?$j$ and x.source_note = 'engine:HP2.6.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$μ = sin((A + δm)/2)/sin(A/2)।
= sin(45°)/sin(30°) ≈ 1.41।

অন্যগুলো কেন নয়:
- **খ:** sin নিতে হবে।
- **গ:** μ = sin((A+δm)/2)/sin(A/2)।
- **ঘ:** অর্ধেক কোণ নাও।

> ন্যূনতম বিচ্যুতিতে আলো প্রিজমের ভেতরে ভূমির সমান্তরালে চলে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.5.t001', pg_temp.tid('phy2', 6, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.5.t001","topic":5,"level":2,"vars":{"f":{"set":[10,15,20]},"u":{"set":[30,40,60]}},"variants":[{"stems":["{f} cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে {u} cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?"],"answer":"u*f/(u-f)","format":"r1","positive":true,"distractors":[{"expr":"u*f/(u+f)","why":"উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।"},{"expr":"u+f","why":"লেন্স সূত্র।"},{"expr":"f*f/u","why":"সূত্র আবার দেখো।"}],"solution":["1/v = 1/{f} − 1/{u}।","v ≈ {=u*f/(u-f)|r1} cm।"],"unit":"cm"}],"concept":["উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।"],"constraints":["u > f"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"80 cm"},{"key":"c","text":"6.7 cm"},{"key":"d","text":"15 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/20 − 1/60।
v ≈ 30 cm।

অন্যগুলো কেন নয়:
- **খ:** লেন্স সূত্র।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"7.5 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"3.3 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30।
v ≈ 15 cm।

অন্যগুলো কেন নয়:
- **খ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **গ:** লেন্স সূত্র।
- **ঘ:** সূত্র আবার দেখো।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 cm"},{"key":"b","text":"7.5 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/15 − 1/30।
v ≈ 30 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্স সূত্র।
- **খ:** সূত্র আবার দেখো।
- **গ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.6 cm"},{"key":"b","text":"1.7 cm"},{"key":"c","text":"12 cm"},{"key":"d","text":"70 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/10 − 1/60।
v ≈ 12 cm।

অন্যগুলো কেন নয়:
- **ক:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **খ:** সূত্র আবার দেখো।
- **ঘ:** লেন্স সূত্র।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"45 cm"},{"key":"c","text":"7.5 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/15 − 1/30।
v ≈ 30 cm।

অন্যগুলো কেন নয়:
- **খ:** লেন্স সূত্র।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 cm"},{"key":"b","text":"12 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"3.8 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/15 − 1/60।
v ≈ 20 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্স সূত্র।
- **খ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **ঘ:** সূত্র আবার দেখো।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 cm"},{"key":"b","text":"8.6 cm"},{"key":"c","text":"1.7 cm"},{"key":"d","text":"70 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/60।
v ≈ 12 cm।

অন্যগুলো কেন নয়:
- **খ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **গ:** সূত্র আবার দেখো।
- **ঘ:** লেন্স সূত্র।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 40 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"55 cm"},{"key":"b","text":"10.9 cm"},{"key":"c","text":"5.6 cm"},{"key":"d","text":"24 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 40 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/v = 1/15 − 1/40।
v ≈ 24 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্স সূত্র।
- **খ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **গ:** সূত্র আবার দেখো।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"75 cm"},{"key":"b","text":"3.8 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"12 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$15 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 60 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/v = 1/15 − 1/60।
v ≈ 20 cm।

অন্যগুলো কেন নয়:
- **ক:** লেন্স সূত্র।
- **খ:** সূত্র আবার দেখো।
- **ঘ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"15 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"7.5 cm"},{"key":"d","text":"3.3 cm"}]$j$::jsonb, 'engine:HP2.6.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ফোকাস দূরত্বের একটি উত্তল লেন্স থেকে 30 cm দূরে একটি বস্তু রাখলে প্রতিবিম্ব কত cm দূরে গঠিত হবে?$j$ and x.source_note = 'engine:HP2.6.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/v = 1/10 − 1/30।
v ≈ 15 cm।

অন্যগুলো কেন নয়:
- **খ:** লেন্স সূত্র।
- **গ:** উত্তল লেন্স: 1/v = 1/f − 1/u (বাস্তব-ধনাত্মক)।
- **ঘ:** সূত্র আবার দেখো।

> উত্তল লেন্সে বস্তু 2f এ থাকলে প্রতিবিম্ব 2f এ, সমান আকারে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.5.t002', pg_temp.tid('phy2', 6, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.5.t002","topic":5,"level":2,"vars":{"f":{"set":[20,25,40,50,100]}},"variants":[{"stems":["একটি লেন্সের ফোকাস দূরত্ব {f} cm। এর ক্ষমতা কত ডায়প্টার?"],"answer":"100/f","format":"r2","positive":true,"distractors":[{"expr":"f/100","why":"P = 1/f (মিটারে)।"},{"expr":"1/f","why":"cm → m।"},{"expr":"10/f","why":"100/f (cm)।"}],"solution":["P = 1/f(m) = 100/{f}।","= {=100/f|r2} D।"],"unit":"D"}],"concept":["উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.02 D"},{"key":"b","text":"2 D"},{"key":"c","text":"0.5 D"},{"key":"d","text":"0.2 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = 1/f(m) = 100/50।
= 2 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** P = 1/f (মিটারে)।
- **ঘ:** 100/f (cm)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 D"},{"key":"b","text":"0.5 D"},{"key":"c","text":"0.05 D"},{"key":"d","text":"0.2 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **খ:** 100/f (cm)।
- **গ:** cm → m।
- **ঘ:** P = 1/f (মিটারে)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.05 D"},{"key":"b","text":"5 D"},{"key":"c","text":"0.2 D"},{"key":"d","text":"0.5 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **ক:** cm → m।
- **গ:** P = 1/f (মিটারে)।
- **ঘ:** 100/f (cm)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 D"},{"key":"b","text":"0.2 D"},{"key":"c","text":"0.02 D"},{"key":"d","text":"2 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P = 1/f(m) = 100/50।
= 2 D।

অন্যগুলো কেন নয়:
- **ক:** P = 1/f (মিটারে)।
- **খ:** 100/f (cm)।
- **গ:** cm → m।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.5 D"},{"key":"b","text":"5 D"},{"key":"c","text":"0.2 D"},{"key":"d","text":"0.05 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **ক:** 100/f (cm)।
- **গ:** P = 1/f (মিটারে)।
- **ঘ:** cm → m।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 D"},{"key":"b","text":"0.5 D"},{"key":"c","text":"0.02 D"},{"key":"d","text":"0.2 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 50 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/50।
= 2 D।

অন্যগুলো কেন নয়:
- **খ:** P = 1/f (মিটারে)।
- **গ:** cm → m।
- **ঘ:** 100/f (cm)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 D"},{"key":"b","text":"0.25 D"},{"key":"c","text":"0.4 D"},{"key":"d","text":"0.04 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **খ:** P = 1/f (মিটারে)।
- **গ:** 100/f (cm)।
- **ঘ:** cm → m।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4 D"},{"key":"b","text":"0.4 D"},{"key":"c","text":"0.04 D"},{"key":"d","text":"0.25 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **খ:** 100/f (cm)।
- **গ:** cm → m।
- **ঘ:** P = 1/f (মিটারে)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.2 D"},{"key":"b","text":"0.5 D"},{"key":"c","text":"5 D"},{"key":"d","text":"0.05 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 20 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = 1/f(m) = 100/20।
= 5 D।

অন্যগুলো কেন নয়:
- **ক:** P = 1/f (মিটারে)।
- **খ:** 100/f (cm)।
- **ঘ:** cm → m।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0.25 D"},{"key":"b","text":"0.04 D"},{"key":"c","text":"4 D"},{"key":"d","text":"0.4 D"}]$j$::jsonb, 'engine:HP2.6.5.t002', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$একটি লেন্সের ফোকাস দূরত্ব 25 cm। এর ক্ষমতা কত ডায়প্টার?$j$ and x.source_note = 'engine:HP2.6.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P = 1/f(m) = 100/25।
= 4 D।

অন্যগুলো কেন নয়:
- **ক:** P = 1/f (মিটারে)।
- **খ:** cm → m।
- **ঘ:** 100/f (cm)।

> উত্তল লেন্সের ক্ষমতা ধনাত্মক, অবতলের ঋণাত্মক।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.5.t003', pg_temp.tid('phy2', 6, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.5.t003","topic":5,"level":2,"vars":{"a":{"set":[10,20,25]},"b":{"set":[20,40,50]}},"variants":[{"stems":["{a} cm ও {b} cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?"],"answer":"a*b/(a+b)","format":"r2","positive":true,"distractors":[{"expr":"a+b","why":"ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।"},{"expr":"(a+b)/2","why":"গড় নয়।"},{"expr":"a*b/(b-a)","why":"দুটিই উত্তল।"}],"solution":["1/F = 1/{a} + 1/{b}।","F ≈ {=a*b/(a+b)|r2} cm।"],"unit":"cm"}],"concept":["সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও 40 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"13.33 cm"},{"key":"b","text":"8 cm"},{"key":"c","text":"50 cm"},{"key":"d","text":"25 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও 40 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/F = 1/10 + 1/40।
F ≈ 8 cm।

অন্যগুলো কেন নয়:
- **ক:** দুটিই উত্তল।
- **গ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **ঘ:** গড় নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"30 cm"},{"key":"b","text":"6.67 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/F = 1/10 + 1/20।
F ≈ 6.67 cm।

অন্যগুলো কেন নয়:
- **ক:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **গ:** গড় নয়।
- **ঘ:** দুটিই উত্তল।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11.11 cm"},{"key":"b","text":"22.22 cm"},{"key":"c","text":"22.5 cm"},{"key":"d","text":"45 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/F = 1/25 + 1/20।
F ≈ 11.11 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** গড় নয়।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও 40 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"65 cm"},{"key":"b","text":"32.5 cm"},{"key":"c","text":"66.67 cm"},{"key":"d","text":"15.38 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও 40 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/F = 1/25 + 1/40।
F ≈ 15.38 cm।

অন্যগুলো কেন নয়:
- **ক:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **খ:** গড় নয়।
- **গ:** দুটিই উত্তল।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 cm"},{"key":"b","text":"5 cm"},{"key":"c","text":"40 cm"},{"key":"d","text":"20 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$1/F = 1/20 + 1/20।
F ≈ 10 cm।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **ঘ:** গড় নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$25 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"45 cm"},{"key":"b","text":"11.11 cm"},{"key":"c","text":"22.22 cm"},{"key":"d","text":"22.5 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$25 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/F = 1/25 + 1/20।
F ≈ 11.11 cm।

অন্যগুলো কেন নয়:
- **ক:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** গড় নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"40 cm"},{"key":"c","text":"20 cm"},{"key":"d","text":"10 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$1/F = 1/20 + 1/20।
F ≈ 10 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **গ:** গড় নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 cm"},{"key":"b","text":"20 cm"},{"key":"c","text":"10 cm"},{"key":"d","text":"40 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$20 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/F = 1/20 + 1/20।
F ≈ 10 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** গড় নয়।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও 50 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 cm"},{"key":"b","text":"30 cm"},{"key":"c","text":"8.33 cm"},{"key":"d","text":"12.5 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও 50 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$1/F = 1/10 + 1/50।
F ≈ 8.33 cm।

অন্যগুলো কেন নয়:
- **ক:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।
- **খ:** গড় নয়।
- **ঘ:** দুটিই উত্তল।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 cm"},{"key":"b","text":"6.67 cm"},{"key":"c","text":"15 cm"},{"key":"d","text":"30 cm"}]$j$::jsonb, 'engine:HP2.6.5.t003', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 5) and not exists (select 1 from questions x where x.body = $j$10 cm ও 20 cm ফোকাস দূরত্বের দুটি উত্তল লেন্স সংস্পর্শে রাখা হলো। সমবায়ের ফোকাস দূরত্ব কত cm?$j$ and x.source_note = 'engine:HP2.6.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$1/F = 1/10 + 1/20।
F ≈ 6.67 cm।

অন্যগুলো কেন নয়:
- **ক:** দুটিই উত্তল।
- **গ:** গড় নয়।
- **ঘ:** ক্ষমতা যোগ হয়, ফোকাস দূরত্ব নয়।

> সংস্পর্শে থাকা লেন্সের ক্ষমতা যোগ হয়: P = P₁ + P₂।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.6.t001', pg_temp.tid('phy2', 6, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP2.6.6.t001","topic":6,"level":2,"vars":{"fo":{"set":[100,150,200]},"fe":{"set":[5,10,20]}},"variants":[{"stems":["একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব {fo} cm ও অভিনেত্রের {fe} cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?"],"answer":"fo/fe","format":"r1","positive":true,"distractors":[{"expr":"fe/fo","why":"m = fo/fe।"},{"expr":"fo*fe","why":"ভাগ হবে।"},{"expr":"fo/fe+1","why":"স্বাভাবিক সমন্বয়ে m = fo/fe।"}],"solution":["m = fo/fe = {fo}/{fe} = {=fo/fe|r1}।","নলের দৈর্ঘ্য L = fo + fe = {=fo+fe} cm।"]}],"concept":["দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60"},{"key":"b","text":"31"},{"key":"c","text":"30"},{"key":"d","text":"750"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = fo/fe = 150/5 = 30।
নলের দৈর্ঘ্য L = fo + fe = 155 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **ঘ:** ভাগ হবে।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8.5"},{"key":"b","text":"3000"},{"key":"c","text":"0.1"},{"key":"d","text":"7.5"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = fo/fe = 150/20 = 7.5।
নলের দৈর্ঘ্য L = fo + fe = 170 cm।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **খ:** ভাগ হবে।
- **গ:** m = fo/fe।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"500"},{"key":"b","text":"0.1"},{"key":"c","text":"20"},{"key":"d","text":"21"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = fo/fe = 100/5 = 20।
নলের দৈর্ঘ্য L = fo + fe = 105 cm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **খ:** m = fo/fe।
- **ঘ:** স্বাভাবিক সমন্বয়ে m = fo/fe।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"500"},{"key":"c","text":"21"},{"key":"d","text":"0.1"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = fo/fe = 100/5 = 20।
নলের দৈর্ঘ্য L = fo + fe = 105 cm।

অন্যগুলো কেন নয়:
- **খ:** ভাগ হবে।
- **গ:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **ঘ:** m = fo/fe।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0.2"},{"key":"c","text":"5"},{"key":"d","text":"2000"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$m = fo/fe = 100/20 = 5।
নলের দৈর্ঘ্য L = fo + fe = 120 cm।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **খ:** m = fo/fe।
- **ঘ:** ভাগ হবে।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 10 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.1"},{"key":"c","text":"11"},{"key":"d","text":"1000"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 10 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = fo/fe = 100/10 = 10।
নলের দৈর্ঘ্য L = fo + fe = 110 cm।

অন্যগুলো কেন নয়:
- **খ:** m = fo/fe।
- **গ:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **ঘ:** ভাগ হবে।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2000"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"0.2"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$m = fo/fe = 100/20 = 5।
নলের দৈর্ঘ্য L = fo + fe = 120 cm।

অন্যগুলো কেন নয়:
- **ক:** ভাগ হবে।
- **গ:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **ঘ:** m = fo/fe।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 200 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"0.1"},{"key":"c","text":"11"},{"key":"d","text":"4000"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 200 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$m = fo/fe = 200/20 = 10।
নলের দৈর্ঘ্য L = fo + fe = 220 cm।

অন্যগুলো কেন নয়:
- **খ:** m = fo/fe।
- **গ:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **ঘ:** ভাগ হবে।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 200 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"80"},{"key":"b","text":"1000"},{"key":"c","text":"41"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 200 cm ও অভিনেত্রের 5 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = fo/fe = 200/5 = 40।
নলের দৈর্ঘ্য L = fo + fe = 205 cm।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** ভাগ হবে।
- **গ:** স্বাভাবিক সমন্বয়ে m = fo/fe।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"0.2"},{"key":"c","text":"2000"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP2.6.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 6) and not exists (select 1 from questions x where x.body = $j$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 100 cm ও অভিনেত্রের 20 cm। স্বাভাবিক ব্যবহারে বিবর্ধন ও নলের দৈর্ঘ্য কত?$j$ and x.source_note = 'engine:HP2.6.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$m = fo/fe = 100/20 = 5।
নলের দৈর্ঘ্য L = fo + fe = 120 cm।

অন্যগুলো কেন নয়:
- **ক:** স্বাভাবিক সমন্বয়ে m = fo/fe।
- **খ:** m = fo/fe।
- **গ:** ভাগ হবে।

> দূরবীক্ষণে অভিলক্ষ্যের ফোকাস দূরত্ব বড় হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.3.p001', pg_temp.tid('phy2', 6, 3), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP2.6.3.p001","topic":3,"level":2,"stems":{"pick_true":["পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?"],"pick_false":["পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।","why":"শর্ত ১।"},{"text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।","why":"শর্ত ২।"},{"text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।","why":"প্রয়োগ।"},{"text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।","why":"24.4°।"}],"false":[{"text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।","why":"ঘন থেকে হালকায়।"},{"text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।","why":"কমে।"},{"text":"এতে কিছু আলো প্রতিসৃত হয়।","why":"সম্পূর্ণ প্রতিফলিত হয়।"},{"text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।","why":"প্রতিসরণ ও পূর্ণ প্রতিফলন।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"b","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"},{"key":"c","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"d","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 24.4°।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: ঘন থেকে হালকায়।
- **ঘ:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"b","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"c","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"d","text":"এতে কিছু আলো প্রতিসৃত হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রয়োগ।

অন্যগুলো কেন নয়:
- **খ:** False: ঘন থেকে হালকায়।
- **গ:** False: কমে।
- **ঘ:** False: সম্পূর্ণ প্রতিফলিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"b","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"c","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"d","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 24.4°।

অন্যগুলো কেন নয়:
- **ক:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **খ:** False: কমে।
- **গ:** False: ঘন থেকে হালকায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"b","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"c","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"},{"key":"d","text":"এতে কিছু আলো প্রতিসৃত হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: প্রয়োগ।

অন্যগুলো কেন নয়:
- **খ:** False: কমে।
- **গ:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।
- **ঘ:** False: সম্পূর্ণ প্রতিফলিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"b","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"c","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"},{"key":"d","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: প্রতিসরণ ও পূর্ণ প্রতিফলন।

অন্যগুলো কেন নয়:
- **ক:** True: প্রয়োগ।
- **খ:** True: শর্ত ১।
- **ঘ:** True: শর্ত ২।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"b","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"c","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"},{"key":"d","text":"এতে কিছু আলো প্রতিসৃত হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শর্ত ২।

অন্যগুলো কেন নয়:
- **ক:** False: ঘন থেকে হালকায়।
- **খ:** False: কমে।
- **ঘ:** False: সম্পূর্ণ প্রতিফলিত হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"b","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"c","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"d","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: ঘন থেকে হালকায়।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত ১।
- **গ:** True: প্রয়োগ।
- **ঘ:** True: শর্ত ২।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"},{"key":"b","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"},{"key":"c","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত ২।

অন্যগুলো কেন নয়:
- **খ:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।
- **গ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"b","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"c","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: প্রয়োগ।

অন্যগুলো কেন নয়:
- **ক:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **গ:** False: ঘন থেকে হালকায়।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"b","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"c","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: শর্ত ২।

অন্যগুলো কেন নয়:
- **ক:** False: ঘন থেকে হালকায়।
- **খ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"},{"key":"b","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"c","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"d","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: প্রয়োগ।

অন্যগুলো কেন নয়:
- **ক:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।
- **খ:** False: কমে।
- **ঘ:** False: ঘন থেকে হালকায়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"b","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"c","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"},{"key":"d","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সম্পূর্ণ প্রতিফলিত হয়।

অন্যগুলো কেন নয়:
- **খ:** True: শর্ত ১।
- **গ:** True: 24.4°।
- **ঘ:** True: প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"b","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"},{"key":"c","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 24.4°।

অন্যগুলো কেন নয়:
- **ক:** False: ঘন থেকে হালকায়।
- **গ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"},{"key":"b","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"c","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"d","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: 24.4°।
- **গ:** True: প্রয়োগ।
- **ঘ:** True: শর্ত ২।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"b","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"c","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"},{"key":"d","text":"এতে কিছু আলো প্রতিসৃত হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সম্পূর্ণ প্রতিফলিত হয়।

অন্যগুলো কেন নয়:
- **ক:** True: প্রয়োগ।
- **খ:** True: শর্ত ১।
- **গ:** True: শর্ত ২।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"b","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"c","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত ১।

অন্যগুলো কেন নয়:
- **খ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **গ:** False: ঘন থেকে হালকায়।
- **ঘ:** False: কমে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"b","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"c","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"d","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত ১।

অন্যগুলো কেন নয়:
- **খ:** False: ঘন থেকে হালকায়।
- **গ:** False: কমে।
- **ঘ:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আপতন কোণ সংকট কোণের চেয়ে বড় হতে হবে।"},{"key":"b","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"c","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"},{"key":"d","text":"মরীচিকা প্রতিসরণের কারণে নয়, বিচ্ছুরণে হয়।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: শর্ত ২।

অন্যগুলো কেন নয়:
- **খ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **গ:** False: ঘন থেকে হালকায়।
- **ঘ:** False: প্রতিসরণ ও পূর্ণ প্রতিফলন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"আলো ঘন মাধ্যম থেকে হালকা মাধ্যমে যেতে হবে।"},{"key":"b","text":"হীরার উজ্জ্বলতার কারণ এর ক্ষুদ্র সংকট কোণ।"},{"key":"c","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"d","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: কমে।

অন্যগুলো কেন নয়:
- **ক:** True: শর্ত ১।
- **খ:** True: 24.4°।
- **গ:** True: প্রয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রতিসরাঙ্ক বাড়লে সংকট কোণ বাড়ে।"},{"key":"b","text":"অপটিক্যাল ফাইবার এই নীতিতে কাজ করে।"},{"key":"c","text":"এতে কিছু আলো প্রতিসৃত হয়।"},{"key":"d","text":"আলো হালকা থেকে ঘন মাধ্যমে গেলে ঘটে।"}]$j$::jsonb, 'engine:HP2.6.3.p001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 3) and not exists (select 1 from questions x where x.body = $j$পূর্ণ অভ্যন্তরীণ প্রতিফলন সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP2.6.3.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: প্রয়োগ।

অন্যগুলো কেন নয়:
- **ক:** False: কমে।
- **গ:** False: সম্পূর্ণ প্রতিফলিত হয়।
- **ঘ:** False: ঘন থেকে হালকায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP2.6.4.q001', pg_temp.tid('phy2', 6, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HP2.6.4.q001","topic":4,"level":2,"stems":["সাদা আলো প্রিজমে বিচ্ছুরিত হলে কোন বর্ণের বিচ্যুতি সবচেয়ে বেশি?"],"options":["বেগুনি","লাল","সবুজ","হলুদ"],"answer":0,"why_wrong":{"1":"লালের বিচ্যুতি সবচেয়ে কম।","2":"মাঝামাঝি।","3":"মাঝামাঝি।"},"explanation":["বেগুনির তরঙ্গদৈর্ঘ্য কম, প্রতিসরাঙ্ক বেশি → বিচ্যুতি বেশি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সাদা আলো প্রিজমে বিচ্ছুরিত হলে কোন বর্ণের বিচ্যুতি সবচেয়ে বেশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"লাল"},{"key":"b","text":"সবুজ"},{"key":"c","text":"হলুদ"},{"key":"d","text":"বেগুনি"}]$j$::jsonb, 'engine:HP2.6.4.q001', 'approved' from topics t where t.id = pg_temp.tid('phy2', 6, 4) and not exists (select 1 from questions x where x.body = $j$সাদা আলো প্রিজমে বিচ্ছুরিত হলে কোন বর্ণের বিচ্যুতি সবচেয়ে বেশি?$j$ and x.source_note = 'engine:HP2.6.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$বেগুনির তরঙ্গদৈর্ঘ্য কম, প্রতিসরাঙ্ক বেশি → বিচ্যুতি বেশি।

অন্যগুলো কেন নয়:
- **ক:** লালের বিচ্যুতি সবচেয়ে কম।
- **খ:** মাঝামাঝি।
- **গ:** মাঝামাঝি।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 1); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন ছাত্র 20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 5 cm উঁচু একটি মোমবাতি রাখল। প্রথমে মোমবাতিটি দর্পণ থেকে 30 cm দূরে, পরে 10 cm দূরে রাখা হলো।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন ছাত্র 20 cm ফোকাস দূরত্বের একটি অবতল দর্পণের সামনে 5 cm উঁচু একটি মোমবাতি রাখল। প্রথমে মোমবাতিটি দর্পণ থেকে 30 cm দূরে, পরে 10 cm দূরে রাখা হলো।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$প্রধান ফোকাস কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রধান অক্ষের সমান্তরাল রশ্মিগুচ্ছ দর্পণে প্রতিফলনের পর প্রধান অক্ষের যে বিন্দুতে মিলিত হয় (বা মিলিত হচ্ছে বলে মনে হয়)।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$গাড়ির পেছন দেখার আয়নায় উত্তল দর্পণ ব্যবহার করা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$উত্তল দর্পণ সর্বদা সোজা, ছোট অবাস্তব প্রতিবিম্ব দেয় এবং দর্শনক্ষেত্র বড়।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$প্রথম অবস্থানে প্রতিবিম্বের অবস্থান ও উচ্চতা নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/v = 1/20 − 1/30 = 1/60 → v = 60 cm (বাস্তব); m = 60/30 = 2, উচ্চতা 10 cm, উল্টো।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দ্বিতীয় অবস্থানে প্রতিবিম্বের প্রকৃতি প্রথমটি থেকে কীভাবে ভিন্ন — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/v = 1/20 − 1/10 = −1/20 → v = −20 cm (দর্পণের পেছনে, অবাস্তব); m = 2, সোজা, 10 cm। প্রথমটি বাস্তব-উল্টো, পর্দায় ধরা যায়; দ্বিতীয়টি অবাস্তব-সোজা (শেভিং আয়নার মতো)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি অপটিক্যাল ফাইবারের কোরের প্রতিসরাঙ্ক 1.6 এবং আবরণের (cladding) প্রতিসরাঙ্ক 1.4। ফাইবারের এক প্রান্তে বায়ু থেকে আলো প্রবেশ করানো হয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি অপটিক্যাল ফাইবারের কোরের প্রতিসরাঙ্ক 1.6 এবং আবরণের (cladding) প্রতিসরাঙ্ক 1.4। ফাইবারের এক প্রান্তে বায়ু থেকে আলো প্রবেশ করানো হয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সংকট কোণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ঘন মাধ্যম থেকে হালকা মাধ্যমে যাওয়ার সময় যে আপতন কোণে প্রতিসরণ কোণ 90° হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$হীরা এত উজ্জ্বল দেখায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$হীরার প্রতিসরাঙ্ক বেশি (2.42), সংকট কোণ মাত্র 24.4°; ভেতরে আলো বারবার পূর্ণ অভ্যন্তরীণ প্রতিফলিত হয়ে নির্দিষ্ট তল দিয়ে বের হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$কোর-আবরণ বিভেদতলে সংকট কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$sin θc = 1.4/1.6 = 0.875 → θc ≈ 61°।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রবেশ প্রান্তে সর্বোচ্চ কত কোণে আলো ঢোকালে তা ফাইবারে আটকা থাকবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোরে প্রতিসরণ কোণ r ≤ 90° − θc ≈ 29°; sin i = 1.6 sin r = √(1.6² − 1.4²) = √0.6 ≈ 0.775 → i ≈ 50.8°। এর চেয়ে বড় কোণে আলো আবরণে বেরিয়ে যাবে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি সমবাহু কাচের প্রিজমের (A = 60°) উপর আলো ফেলে ন্যূনতম বিচ্যুতি কোণ লাল আলোর জন্য 38.9° এবং বেগুনি আলোর জন্য 41.0° পাওয়া গেল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি সমবাহু কাচের প্রিজমের (A = 60°) উপর আলো ফেলে ন্যূনতম বিচ্যুতি কোণ লাল আলোর জন্য 38.9° এবং বেগুনি আলোর জন্য 41.0° পাওয়া গেল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আলোর বিচ্ছুরণ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যৌগিক আলো প্রিজমের মধ্য দিয়ে যাওয়ার সময় বিভিন্ন বর্ণে বিভক্ত হওয়া।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ন্যূনতম বিচ্যুতির অবস্থানে প্রিজমের ভেতরে রশ্মি ভূমির সমান্তরাল কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$তখন আপতন ও নির্গমন কোণ সমান, প্রতিসরণ কোণদ্বয় সমান (r = A/2), ফলে রশ্মি প্রতিসম পথে চলে।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$লাল আলোর জন্য কাচের প্রতিসরাঙ্ক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$μ = sin((60 + 38.9)/2)/sin30° = sin49.45°/0.5 ≈ 1.52।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বেগুনি আলোর প্রতিসরাঙ্ক নির্ণয় করে প্রিজমের বিচ্ছুরণ ক্ষমতা নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$μv = sin50.5°/0.5 ≈ 1.543; গড় μ ≈ 1.531; ω = (μv − μr)/(μ − 1) ≈ 0.044।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একজন দীর্ঘদৃষ্টিসম্পন্ন ব্যক্তির নিকটবিন্দু 75 cm দূরে। তিনি বই 25 cm দূরে রেখে পড়তে চান। দোকানদার তাকে +2 D ও +3 D দুটি লেন্স দেখালেন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একজন দীর্ঘদৃষ্টিসম্পন্ন ব্যক্তির নিকটবিন্দু 75 cm দূরে। তিনি বই 25 cm দূরে রেখে পড়তে চান। দোকানদার তাকে +2 D ও +3 D দুটি লেন্স দেখালেন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$লেন্সের ক্ষমতা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আলোকরশ্মিকে অভিসারী বা অপসারী করার সামর্থ্য; মিটারে প্রকাশিত ফোকাস দূরত্বের বিপরীত সংখ্যা।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$উত্তল লেন্সকে অভিসারী লেন্স বলা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$সমান্তরাল রশ্মিগুচ্ছকে প্রতিসরণের পর একটি বিন্দুতে মিলিত করে।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$তার প্রয়োজনীয় লেন্সের ফোকাস দূরত্ব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$u = 25 cm, v = −75 cm (অবাস্তব): 1/f = 1/25 − 1/75 = 2/75 → f = 37.5 cm।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দোকানদারের কোন লেন্সটি তার জন্য উপযুক্ত — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রয়োজনীয় P = 100/37.5 ≈ 2.67 D। +2 D দিয়ে যে বস্তুর প্রতিবিম্ব 75 cm এ পড়ে: 1/u = 0.02 + 1/75 → u = 30 cm — 25 cm এ বই পড়া যাবে না। +3 D এ 1/u = 0.03 + 1/75 → u ≈ 23 cm — 25 cm এ পড়া যাবে। তাই +3 D লেন্স উপযুক্ত।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি যৌগিক অণুবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 1 cm ও অভিনেত্রের 5 cm। একটি বস্তু অভিলক্ষ্য থেকে 1.1 cm দূরে রাখা হলে চূড়ান্ত প্রতিবিম্ব স্পষ্ট দর্শনের ন্যূনতম দূরত্বে (25 cm) গঠিত হয়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি যৌগিক অণুবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 1 cm ও অভিনেত্রের 5 cm। একটি বস্তু অভিলক্ষ্য থেকে 1.1 cm দূরে রাখা হলে চূড়ান্ত প্রতিবিম্ব স্পষ্ট দর্শনের ন্যূনতম দূরত্বে (25 cm) গঠিত হয়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$স্পষ্ট দর্শনের ন্যূনতম দূরত্ব কত?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্বাভাবিক চোখের জন্য 25 cm।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$অণুবীক্ষণ যন্ত্রে অভিলক্ষ্যের ফোকাস দূরত্ব ছোট রাখা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$ছোট f এ অভিলক্ষ্য বেশি বিবর্ধিত প্রথম প্রতিবিম্ব দেয়, মোট বিবর্ধন বাড়ে।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$অভিলক্ষ্য দ্বারা গঠিত প্রতিবিম্বের অবস্থান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/v = 1/1 − 1/1.1 = 0.1/1.1 → v = 11 cm।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$যন্ত্রটির মোট বিবর্ধন ও লেন্সদ্বয়ের দূরত্ব নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$mo = 11/1.1 = 10; me = 1 + 25/5 = 6; m = 60। অভিনেত্রে u: 1/u = 1/5 + 1/25 = 6/25 → u ≈ 4.17 cm; দূরত্ব = 11 + 4.17 ≈ 15.17 cm।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 4 m গভীর সুইমিং পুলের তলদেশে একটি মুদ্রা পড়ে আছে। পানির প্রতিসরাঙ্ক 4/3। পুলের পাড়ে দাঁড়িয়ে একজন লোক লম্বভাবে নিচের দিকে তাকাল।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 4 m গভীর সুইমিং পুলের তলদেশে একটি মুদ্রা পড়ে আছে। পানির প্রতিসরাঙ্ক 4/3। পুলের পাড়ে দাঁড়িয়ে একজন লোক লম্বভাবে নিচের দিকে তাকাল।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আলোর প্রতিসরণের স্নেলের সূত্রটি লেখো।$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি নির্দিষ্ট মাধ্যম ও নির্দিষ্ট বর্ণের আলোর জন্য আপতন কোণের sine ও প্রতিসরণ কোণের sine এর অনুপাত ধ্রুবক: sin i/sin r = n₂/n₁।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$পানিতে ডোবানো সোজা লাঠি বাঁকা দেখায় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পানির নিচের অংশ থেকে আসা আলো বায়ুতে প্রতিসরিত হয়ে অভিলম্ব থেকে দূরে সরে যায়, ফলে নিচের অংশ উপরে উঠে আছে বলে মনে হয়।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$মুদ্রাটি কত গভীরে আছে বলে মনে হবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আপাত গভীরতা = 4/(4/3) = 3 m।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$পুলের উপরে 1 m পুরু 1.5 প্রতিসরাঙ্কের তেলের স্তর থাকলে মুদ্রাটি কত নিচে মনে হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$আপাত গভীরতা = 1/1.5 + 4/(4/3) = 0.67 + 3 ≈ 3.67 m (তেলের তল থেকে)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$দুটি পাতলা লেন্স — একটি উত্তল (f = 20 cm) ও একটি অবতল (f = 30 cm) — পরস্পর সংস্পর্শে রাখা হলো। সমবায়টি থেকে 40 cm দূরে একটি বস্তু রাখা আছে।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$দুটি পাতলা লেন্স — একটি উত্তল (f = 20 cm) ও একটি অবতল (f = 30 cm) — পরস্পর সংস্পর্শে রাখা হলো। সমবায়টি থেকে 40 cm দূরে একটি বস্তু রাখা আছে।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ডায়প্টার কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1 m ফোকাস দূরত্বের লেন্সের ক্ষমতা।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$সংস্পর্শে থাকা দুটি লেন্সের ক্ষমতা যোগ হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$প্রথম লেন্সের প্রতিবিম্ব দ্বিতীয়টির বস্তু হয়; পাতলা লেন্স ও শূন্য দূরত্বে 1/F = 1/f₁ + 1/f₂।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সমবায়ের ক্ষমতা ও ফোকাস দূরত্ব নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$P = 5 − 3.33 = 1.67 D; F = 60 cm (উত্তল প্রকৃতির)।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$প্রতিবিম্বের অবস্থান ও প্রকৃতি নির্ণয় করো এবং অবতল লেন্স সরিয়ে নিলে কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$1/v = 1/60 − 1/40 = −1/120 → v = −120 cm: অবাস্তব, সোজা, m = 3। অবতল সরালে 1/v = 1/20 − 1/40 → v = 40 cm: বাস্তব, উল্টো, সমান আকার।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy2', 6, 6); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm এবং অভিনেত্রের ফোকাস দূরত্ব 5 cm। যন্ত্রটি দিয়ে চাঁদ দেখা হচ্ছে। চাঁদের ব্যাস 3.5×10⁶ m এবং পৃথিবী থেকে দূরত্ব 3.8×10⁸ m।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি নভোদূরবীক্ষণ যন্ত্রের অভিলক্ষ্যের ফোকাস দূরত্ব 150 cm এবং অভিনেত্রের ফোকাস দূরত্ব 5 cm। যন্ত্রটি দিয়ে চাঁদ দেখা হচ্ছে। চাঁদের ব্যাস 3.5×10⁶ m এবং পৃথিবী থেকে দূরত্ব 3.8×10⁸ m।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$দূরবীক্ষণ যন্ত্রের বিবর্ধন ক্ষমতা কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$চূড়ান্ত প্রতিবিম্ব চোখে যে কোণ উৎপন্ন করে এবং খালি চোখে বস্তু যে কোণ উৎপন্ন করে তাদের অনুপাত।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$নভোদূরবীক্ষণে উল্টো প্রতিবিম্ব কোনো সমস্যা নয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$মহাকাশের বস্তু গোল বা বিন্দুসদৃশ; উল্টো হলেও পর্যবেক্ষণে অসুবিধা হয় না।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$স্বাভাবিক সমন্বয়ে বিবর্ধন ও নলের দৈর্ঘ্য নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$m = 150/5 = 30; L = 155 cm।$s$::text), null);
  tid := pg_temp.tid('phy2', 6, 6);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$অভিলক্ষ্য দ্বারা গঠিত চাঁদের প্রতিবিম্বের ব্যাস নির্ণয় করো এবং চূড়ান্ত প্রতিবিম্ব চোখে কত কোণ উৎপন্ন করবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp2-ch6') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$খালি চোখে কোণ = 3.5×10⁶/3.8×10⁸ ≈ 0.0092 rad; প্রতিবিম্বের ব্যাস = f × কোণ = 150 × 0.0092 ≈ 1.38 cm; চূড়ান্ত কোণ = 30 × 0.0092 ≈ 0.276 rad (≈ 15.8°)।$s$::text), null);
end $do$;
