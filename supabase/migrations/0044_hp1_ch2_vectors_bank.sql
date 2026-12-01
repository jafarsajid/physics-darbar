-- HSC Physics 1st paper ch.2 Vectors: topics in the mentor's teaching order (10 topics, existing ids/notes kept), 4 new topic notes, engine MCQs (bn), board CQs.
do $do$ declare ch uuid; begin
  select c.id into ch from chapters c join subjects s on s.id = c.subject_id where s.code = 'phy1' and c.number = 2;
  if exists (select 1 from topics where chapter_id = ch and position = 10) then return; end if;
  update topics set position = 3, name_bn = 'ভেক্টরের বিভাজন (উপাংশ)', name_en = 'Resolution of vectors (components)' where id = 'edfac35e-1d4e-4140-b2e4-84e1c1954a6f';
  update topics set position = 7, name_bn = 'ডট গুণন ও প্রয়োগ', name_en = 'Dot product and applications' where id = 'bcbb0393-e146-43b0-9372-301c043898aa';
  update topics set position = 4, name_bn = 'নদী-নৌকা সমস্যা', name_en = 'River–boat problems' where id = '8bee1c76-71cc-4c50-b6f4-aa52acce045f';
  update topics set position = 10 where id = 'adb2c2c2-893a-40f4-8547-3f309bd29b85';
  update topics set name_bn = 'স্কেলার ও ভেক্টর রাশি, ভেক্টরের প্রকারভেদ', name_en = 'Scalars, vectors and types of vectors' where id = '53cd6c8a-47dc-4c75-bb6d-8e79eddb0142';
  update topics set name_bn = 'ভেক্টরের যোগ-বিয়োগ ও লব্ধি (মান, দিক, সর্বোচ্চ-সর্বনিম্ন)', name_en = 'Vector addition, subtraction and resultant' where id = '12917a47-0b3a-445f-8a84-a8f5f9fddcf9';
  with t as (insert into topics (chapter_id, position, name_bn, name_en) values (ch, 5, $b$আপেক্ষিক বেগ$b$, $e$Relative velocity$e$) returning id) insert into topic_notes (topic_id, lang, body) select id, 'bn', $n$
## বাস্তব উদাহরণ
বৃষ্টি খাড়া নিচে পড়লেও হাঁটার সময় ছাতা সামনে হেলিয়ে ধরতে হয়। চলন্ত গাড়ির জানালার কাচে বৃষ্টির দাগ তির্যক হয়। কারণ তুমি যা দেখো তা বৃষ্টির **আপেক্ষিক বেগ**।

## ধারণা ধাপে ধাপে
**১.** $B$-এর সাপেক্ষে $A$-এর বেগ: $\vec{v}_{AB} = \vec{v}_A - \vec{v}_B$।

**২.** একই দিকে চললে মান বিয়োগ, বিপরীত দিকে চললে যোগ।

**৩.** লম্বভাবে হলে (বৃষ্টি ↓, মানুষ →): $v_{\text{আপেক্ষিক}} = \sqrt{v_r^2 + v_m^2}$, উল্লম্বের সাথে কোণ $\tan\theta = \dfrac{v_m}{v_r}$।

:::formula ছাতার কোণ
$$\tan\theta = \frac{v_{\text{মানুষ}}}{v_{\text{বৃষ্টি}}}$$
ছাতা হেলাতে হবে **চলার দিকে**, উল্লম্বের সাথে $\theta$ কোণে।
:::

:::tip টোটকা
আপেক্ষিক বেগ = "যে দেখছে তার বেগ উল্টে দিয়ে যোগ"। $\vec{v}_{AB} = \vec{v}_A + (-\vec{v}_B)$।
:::

:::mistake ফাঁদ
ছাতা চলার উল্টো দিকে হেলানো — ভুল। বৃষ্টি তোমার সাপেক্ষে সামনে থেকে আসে।
:::
$n$ from t;
  with t as (insert into topics (chapter_id, position, name_bn, name_en) values (ch, 6, $b$আয়ত একক ভেক্টর ও ত্রিমাত্রিক ভেক্টর$b$, $e$Rectangular unit vectors and 3D vectors$e$) returning id) insert into topic_notes (topic_id, lang, body) select id, 'bn', $n$
## ধারণা
$x, y, z$ অক্ষ বরাবর একক ভেক্টর $\hat{i}, \hat{j}, \hat{k}$। যেকোনো ভেক্টর: $\vec{A} = A_x\hat{i} + A_y\hat{j} + A_z\hat{k}$।

:::formula মূল সূত্র
$$|\vec{A}| = \sqrt{A_x^2 + A_y^2 + A_z^2}, \qquad \hat{a} = \frac{\vec{A}}{|\vec{A}|}$$
$$\vec{A} \pm \vec{B} = (A_x \pm B_x)\hat{i} + (A_y \pm B_y)\hat{j} + (A_z \pm B_z)\hat{k}$$
দুই বিন্দু $P(x_1,y_1,z_1)$, $Q(x_2,y_2,z_2)$: $\vec{PQ} = (x_2-x_1)\hat{i} + (y_2-y_1)\hat{j} + (z_2-z_1)\hat{k}$
:::

**অক্ষের সাথে কোণ (দিক কোসাইন):** $\cos\alpha = \dfrac{A_x}{A}$, $\cos\beta = \dfrac{A_y}{A}$, $\cos\gamma = \dfrac{A_z}{A}$, এবং $\cos^2\alpha + \cos^2\beta + \cos^2\gamma = 1$।

:::example উদাহরণ
$\vec{A} = 2\hat{i} - 3\hat{j} + 6\hat{k}$ হলে $|\vec{A}| = \sqrt{4 + 9 + 36} = 7$, একক ভেক্টর $\dfrac{2\hat{i} - 3\hat{j} + 6\hat{k}}{7}$।
:::

:::mistake ফাঁদ
মান বের করতে ঋণাত্মক উপাংশের বর্গ ধনাত্মক — $(-3)^2 = 9$, $-9$ নয়।
:::
$n$ from t;
  with t as (insert into topics (chapter_id, position, name_bn, name_en) values (ch, 8, $b$ক্রস গুণন ও প্রয়োগ$b$, $e$Cross product and applications$e$) returning id) insert into topic_notes (topic_id, lang, body) select id, 'bn', $n$
## ধারণা
$\vec{A} \times \vec{B} = AB\sin\theta\,\hat{n}$ — ফল একটি **ভেক্টর**, দুটোর তলের লম্ব দিকে (ডান হাতি স্ক্রু নিয়ম)।

:::formula নির্ণায়ক রূপ
$$\vec{A}\times\vec{B} = \begin{vmatrix} \hat{i} & \hat{j} & \hat{k} \\ A_x & A_y & A_z \\ B_x & B_y & B_z \end{vmatrix}$$
:::

:::tip টোটকা (চক্রাকার)
$\hat{i}\times\hat{j} = \hat{k}$, $\hat{j}\times\hat{k} = \hat{i}$, $\hat{k}\times\hat{i} = \hat{j}$; উল্টো ক্রমে ঋণাত্মক। $\hat{i}\times\hat{i} = \vec{0}$।
:::

**প্রয়োগ:**
- সামান্তরিকের ক্ষেত্রফল $= |\vec{A}\times\vec{B}|$; ত্রিভুজের $= \frac12|\vec{A}\times\vec{B}|$।
- দুটোর লম্ব একক ভেক্টর $= \dfrac{\vec{A}\times\vec{B}}{|\vec{A}\times\vec{B}|}$।
- টর্ক $\vec{\tau} = \vec{r}\times\vec{F}$, কৌণিক ভরবেগ $\vec{L} = \vec{r}\times\vec{p}$।
- তিনটি ভেক্টর সমতলীয় হলে $\vec{A}\cdot(\vec{B}\times\vec{C}) = 0$।

:::mistake ফাঁদ
$\vec{A}\times\vec{B} = -\vec{B}\times\vec{A}$ — ক্রম বদলালে চিহ্ন বদলায়।
:::
$n$ from t;
  with t as (insert into topics (chapter_id, position, name_bn, name_en) values (ch, 9, $b$সমান্তরাল ও লম্ব হওয়ার শর্ত$b$, $e$Conditions for parallel and perpendicular vectors$e$) returning id) insert into topic_notes (topic_id, lang, body) select id, 'bn', $n$
:::formula দুই শর্ত
**লম্ব:** $\vec{A}\cdot\vec{B} = 0 \iff A_xB_x + A_yB_y + A_zB_z = 0$

**সমান্তরাল:** $\vec{A}\times\vec{B} = \vec{0} \iff \dfrac{A_x}{B_x} = \dfrac{A_y}{B_y} = \dfrac{A_z}{B_z}$
:::

:::example উদাহরণ
$\vec{A} = 2\hat{i} + m\hat{j} - \hat{k}$, $\vec{B} = \hat{i} - 2\hat{j} + 4\hat{k}$ লম্ব হলে $2 - 2m - 4 = 0 \Rightarrow m = -1$।
:::

:::tip টোটকা
লম্ব → ডট শূন্য; সমান্তরাল → ক্রস শূন্য (উপাংশের অনুপাত সমান)।
:::

:::mistake ফাঁদ
সমান্তরাল শর্তে কোনো উপাংশ শূন্য হলে অনুপাত লেখা যায় না — তখন অন্য দুটোর অনুপাত মেলাও, আর শূন্যটা দুটোতেই শূন্য কি না দেখো।
:::
$n$ from t;
end $do$;
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.1.p001', pg_temp.tid('phy1', 2, 1), 'statement_pool', 1, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.2.1.p001","topic":1,"level":1,"stems":{"pick_true":["নিচের কোনটি ভেক্টর রাশি?"],"pick_false":["নিচের কোনটি স্কেলার রাশি?"]},"true":[{"text":"সরণ","why":"মান ও দিক আছে।"},{"text":"ত্বরণ","why":"দিক আছে।"},{"text":"বল","why":"দিক আছে।"},{"text":"ভরবেগ","why":"mv⃗।"},{"text":"টর্ক","why":"r⃗ × F⃗।"},{"text":"তড়িৎক্ষেত্র","why":"দিক আছে।"}],"false":[{"text":"কাজ","why":"F⃗·s⃗ — ডট গুণফল স্কেলার।"},{"text":"শক্তি","why":"শুধু মান।"},{"text":"তাপমাত্রা","why":"শুধু মান।"},{"text":"দ্রুতি","why":"বেগের মান।"},{"text":"তড়িৎ প্রবাহ","why":"দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।"},{"text":"চাপ","why":"স্কেলার।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"টর্ক"},{"key":"b","text":"চাপ"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"তাপমাত্রা"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: r⃗ × F⃗।

অন্যগুলো কেন নয়:
- **খ:** False: স্কেলার।
- **গ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।
- **ঘ:** False: শুধু মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভরবেগ"},{"key":"b","text":"তড়িৎ প্রবাহ"},{"key":"c","text":"তাপমাত্রা"},{"key":"d","text":"কাজ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: mv⃗।

অন্যগুলো কেন নয়:
- **খ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।
- **গ:** False: শুধু মান।
- **ঘ:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"দ্রুতি"},{"key":"b","text":"চাপ"},{"key":"c","text":"সরণ"},{"key":"d","text":"তড়িৎ প্রবাহ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: মান ও দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: বেগের মান।
- **খ:** False: স্কেলার।
- **ঘ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"টর্ক"},{"key":"b","text":"তড়িৎক্ষেত্র"},{"key":"c","text":"তাপমাত্রা"},{"key":"d","text":"সরণ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: শুধু মান।

অন্যগুলো কেন নয়:
- **ক:** True: r⃗ × F⃗।
- **খ:** True: দিক আছে।
- **ঘ:** True: মান ও দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তাপমাত্রা"},{"key":"b","text":"বল"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"কাজ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু মান।
- **গ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।
- **ঘ:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"কাজ"},{"key":"b","text":"দ্রুতি"},{"key":"c","text":"ত্বরণ"},{"key":"d","text":"তড়িৎ প্রবাহ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।
- **খ:** False: বেগের মান।
- **ঘ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"কাজ"},{"key":"b","text":"ত্বরণ"},{"key":"c","text":"শক্তি"},{"key":"d","text":"তাপমাত্রা"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।
- **গ:** False: শুধু মান।
- **ঘ:** False: শুধু মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ত্বরণ"},{"key":"b","text":"ভরবেগ"},{"key":"c","text":"কাজ"},{"key":"d","text":"বল"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: F⃗·s⃗ — ডট গুণফল স্কেলার।

অন্যগুলো কেন নয়:
- **ক:** True: দিক আছে।
- **খ:** True: mv⃗।
- **ঘ:** True: দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শক্তি"},{"key":"b","text":"চাপ"},{"key":"c","text":"টর্ক"},{"key":"d","text":"কাজ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: r⃗ × F⃗।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু মান।
- **খ:** False: স্কেলার।
- **ঘ:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শক্তি"},{"key":"b","text":"চাপ"},{"key":"c","text":"দ্রুতি"},{"key":"d","text":"ত্বরণ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু মান।
- **খ:** False: স্কেলার।
- **গ:** False: বেগের মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"চাপ"},{"key":"b","text":"তাপমাত্রা"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"বল"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **খ:** False: শুধু মান।
- **গ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"কাজ"},{"key":"b","text":"ভরবেগ"},{"key":"c","text":"সরণ"},{"key":"d","text":"তড়িৎক্ষেত্র"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: F⃗·s⃗ — ডট গুণফল স্কেলার।

অন্যগুলো কেন নয়:
- **খ:** True: mv⃗।
- **গ:** True: মান ও দিক আছে।
- **ঘ:** True: দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তড়িৎক্ষেত্র"},{"key":"b","text":"দ্রুতি"},{"key":"c","text":"তড়িৎ প্রবাহ"},{"key":"d","text":"তাপমাত্রা"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **খ:** False: বেগের মান।
- **গ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।
- **ঘ:** False: শুধু মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"ভরবেগ"},{"key":"b","text":"সরণ"},{"key":"c","text":"ত্বরণ"},{"key":"d","text":"চাপ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: স্কেলার।

অন্যগুলো কেন নয়:
- **ক:** True: mv⃗।
- **খ:** True: মান ও দিক আছে।
- **গ:** True: দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"তাপমাত্রা"},{"key":"b","text":"চাপ"},{"key":"c","text":"তড়িৎক্ষেত্র"},{"key":"d","text":"দ্রুতি"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু মান।
- **খ:** False: স্কেলার।
- **ঘ:** False: বেগের মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"বল"},{"key":"b","text":"কাজ"},{"key":"c","text":"তড়িৎক্ষেত্র"},{"key":"d","text":"সরণ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: F⃗·s⃗ — ডট গুণফল স্কেলার।

অন্যগুলো কেন নয়:
- **ক:** True: দিক আছে।
- **গ:** True: দিক আছে।
- **ঘ:** True: মান ও দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"চাপ"},{"key":"b","text":"কাজ"},{"key":"c","text":"শক্তি"},{"key":"d","text":"ত্বরণ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **খ:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।
- **গ:** False: শুধু মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"সরণ"},{"key":"b","text":"তড়িৎক্ষেত্র"},{"key":"c","text":"ভরবেগ"},{"key":"d","text":"কাজ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: F⃗·s⃗ — ডট গুণফল স্কেলার।

অন্যগুলো কেন নয়:
- **ক:** True: মান ও দিক আছে।
- **খ:** True: দিক আছে।
- **গ:** True: mv⃗।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি স্কেলার রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"দ্রুতি"},{"key":"b","text":"সরণ"},{"key":"c","text":"ত্বরণ"},{"key":"d","text":"বল"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি স্কেলার রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: বেগের মান।

অন্যগুলো কেন নয়:
- **খ:** True: মান ও দিক আছে।
- **গ:** True: দিক আছে।
- **ঘ:** True: দিক আছে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি ভেক্টর রাশি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শক্তি"},{"key":"b","text":"তড়িৎ প্রবাহ"},{"key":"c","text":"তড়িৎক্ষেত্র"},{"key":"d","text":"কাজ"}]$j$::jsonb, 'engine:HP1.2.1.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি ভেক্টর রাশি?$j$ and x.source_note = 'engine:HP1.2.1.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: দিক আছে।

অন্যগুলো কেন নয়:
- **ক:** False: শুধু মান।
- **খ:** False: দিক থাকলেও ভেক্টর যোগের নিয়ম মানে না।
- **ঘ:** False: F⃗·s⃗ — ডট গুণফল স্কেলার।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.1.p002', pg_temp.tid('phy1', 2, 1), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.2.1.p002","topic":1,"level":2,"stems":{"pick_true":["ভেক্টর সম্পর্কে কোনটি সঠিক?"],"pick_false":["ভেক্টর সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।","why":"সংজ্ঞা।"},{"text":"একক ভেক্টরের মান 1।","why":"Â = A⃗/A।"},{"text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।","why":"সংজ্ঞা।"},{"text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।","why":"−A⃗।"},{"text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।","why":"ভেক্টর যোগ মানে না।"}],"false":[{"text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।","why":"সমান ও বিপরীত হলেই শুধু শূন্য।"},{"text":"একক ভেক্টরের একক আছে।","why":"এককহীন।"},{"text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।","why":"ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।"},{"text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।","why":"শূন্য হতে হলে সমতলীয় হতে হবে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"b","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"},{"key":"d","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: সমান ও বিপরীত হলেই শুধু শূন্য।
- **খ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **ঘ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"b","text":"একক ভেক্টরের মান 1।"},{"key":"c","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"},{"key":"d","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: শূন্য হতে হলে সমতলীয় হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: ভেক্টর যোগ মানে না।
- **খ:** True: Â = A⃗/A।
- **গ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"},{"key":"b","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"c","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমান ও বিপরীত হলেই শুধু শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: −A⃗।
- **ঘ:** True: ভেক্টর যোগ মানে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।"},{"key":"b","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"c","text":"একক ভেক্টরের মান 1।"},{"key":"d","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **খ:** True: ভেক্টর যোগ মানে না।
- **গ:** True: Â = A⃗/A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।"},{"key":"b","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"d","text":"একক ভেক্টরের মান 1।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সমান ও বিপরীত হলেই শুধু শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: সংজ্ঞা।
- **গ:** True: −A⃗।
- **ঘ:** True: Â = A⃗/A।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একক ভেক্টরের একক আছে।"},{"key":"b","text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।"},{"key":"c","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"d","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: এককহীন।
- **গ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **ঘ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"b","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"c","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"একক ভেক্টরের একক আছে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ভেক্টর যোগ মানে না।

অন্যগুলো কেন নয়:
- **খ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **গ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **ঘ:** False: এককহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একক ভেক্টরের মান 1।"},{"key":"b","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"d","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: শূন্য হতে হলে সমতলীয় হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** True: Â = A⃗/A।
- **গ:** True: ভেক্টর যোগ মানে না।
- **ঘ:** True: −A⃗।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"b","text":"একক ভেক্টরের মান 1।"},{"key":"c","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সমান ও বিপরীত হলেই শুধু শূন্য।

অন্যগুলো কেন নয়:
- **ক:** True: −A⃗।
- **খ:** True: Â = A⃗/A।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একক ভেক্টরের মান 1।"},{"key":"b","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"একক ভেক্টরের একক আছে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Â = A⃗/A।

অন্যগুলো কেন নয়:
- **খ:** False: সমান ও বিপরীত হলেই শুধু শূন্য।
- **গ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **ঘ:** False: এককহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একক ভেক্টরের একক আছে।"},{"key":"b","text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।"},{"key":"c","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: এককহীন।
- **গ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **ঘ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"b","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"},{"key":"c","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"d","text":"একক ভেক্টরের একক আছে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: সংজ্ঞা।

অন্যগুলো কেন নয়:
- **ক:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **গ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **ঘ:** False: এককহীন।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"b","text":"একক ভেক্টরের একক আছে।"},{"key":"c","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: −A⃗।

অন্যগুলো কেন নয়:
- **খ:** False: এককহীন।
- **গ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **ঘ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"b","text":"শূন্য ভেক্টরের মান শূন্য কিন্তু দিক অনির্দিষ্ট।"},{"key":"c","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"d","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত হলেই শুধু শূন্য।

অন্যগুলো কেন নয়:
- **খ:** True: সংজ্ঞা।
- **গ:** True: ভেক্টর যোগ মানে না।
- **ঘ:** True: −A⃗।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"b","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"একক ভেক্টরের মান 1।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Â = A⃗/A।

অন্যগুলো কেন নয়:
- **ক:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **খ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।
- **গ:** False: সমান ও বিপরীত হলেই শুধু শূন্য।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"b","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"c","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ভেক্টর যোগ মানে না।

অন্যগুলো কেন নয়:
- **খ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **গ:** False: সমান ও বিপরীত হলেই শুধু শূন্য।
- **ঘ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"b","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"c","text":"একক ভেক্টরের মান 1।"},{"key":"d","text":"সমান ভেক্টরের মান ও দিক দুটোই সমান।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সমান ও বিপরীত হলেই শুধু শূন্য।

অন্যগুলো কেন নয়:
- **খ:** True: ভেক্টর যোগ মানে না।
- **গ:** True: Â = A⃗/A।
- **ঘ:** True: সংজ্ঞা।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"b","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"},{"key":"c","text":"একক ভেক্টরের একক আছে।"},{"key":"d","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: −A⃗।

অন্যগুলো কেন নয়:
- **খ:** False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **গ:** False: এককহীন।
- **ঘ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"একক ভেক্টরের একক আছে।"},{"key":"b","text":"দুটি অসমান ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"c","text":"তিনটি অসমতলীয় ভেক্টরের লব্ধি শূন্য হতে পারে।"},{"key":"d","text":"একক ভেক্টরের মান 1।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Â = A⃗/A।

অন্যগুলো কেন নয়:
- **ক:** False: এককহীন।
- **খ:** False: সমান ও বিপরীত হলেই শুধু শূন্য।
- **গ:** False: শূন্য হতে হলে সমতলীয় হতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"তড়িৎ প্রবাহের দিক থাকলেও এটি স্কেলার।"},{"key":"b","text":"বিপরীত ভেক্টরের মান সমান, দিক উল্টো।"},{"key":"c","text":"একক ভেক্টরের মান 1।"},{"key":"d","text":"স্কেলারকে ভেক্টর দিয়ে ভাগ করা যায়।"}]$j$::jsonb, 'engine:HP1.2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 1) and not exists (select 1 from questions x where x.body = $j$ভেক্টর সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.1.p002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ভেক্টর দিয়ে ভাগ সংজ্ঞায়িত নয়।

অন্যগুলো কেন নয়:
- **ক:** True: ভেক্টর যোগ মানে না।
- **খ:** True: −A⃗।
- **গ:** True: Â = A⃗/A।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.2.t001', pg_temp.tid('phy1', 2, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.2.2.t001","topic":2,"level":1,"contexts":[{"th":60,"c":0.5},{"th":90,"c":0},{"th":120,"c":-0.5}],"vars":{"P":{"set":[3,5,6,8]},"Q":{"set":[3,4,5,8]}},"derived":{"R2":"P*P+Q*Q+2*P*Q*c"},"constraints":["isInt(sqrt(R2))"],"variants":[{"stems":["{P} N ও {Q} N মানের দুটি বল {th}° কোণে ক্রিয়া করছে। লব্ধির মান কত?"],"answer":"sqrt(R2)","unit":"N","format":"int","distractors":[{"expr":"P+Q","why":"বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।"},{"expr":"abs(P-Q)","why":"বিপরীত দিকে হলেই শুধু |P − Q|।"},{"expr":"R2","why":"বর্গমূল নিতে ভুলো না।"}],"solution":["R = √(P² + Q² + 2PQ cosθ)।","= √({R2}) = {=sqrt(R2)} N।"]}],"concept":["R² = P² + Q² + 2PQ cosθ।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"7 N"},{"key":"c","text":"49 N"},{"key":"d","text":"8 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত দিকে হলেই শুধু |P − Q|।
- **গ:** বর্গমূল নিতে ভুলো না।
- **ঘ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 N"},{"key":"b","text":"2 N"},{"key":"c","text":"8 N"},{"key":"d","text":"7 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে ভুলো না।
- **খ:** বিপরীত দিকে হলেই শুধু |P − Q|।
- **গ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2 N"},{"key":"b","text":"8 N"},{"key":"c","text":"7 N"},{"key":"d","text":"49 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত দিকে হলেই শুধু |P − Q|।
- **খ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **ঘ:** বর্গমূল নিতে ভুলো না।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49 N"},{"key":"b","text":"7 N"},{"key":"c","text":"8 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে ভুলো না।
- **গ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **ঘ:** বিপরীত দিকে হলেই শুধু |P − Q|।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7 N"},{"key":"b","text":"49 N"},{"key":"c","text":"8 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **খ:** বর্গমূল নিতে ভুলো না।
- **গ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **ঘ:** বিপরীত দিকে হলেই শুধু |P − Q|।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N মানের দুটি বল 90° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1 N"},{"key":"b","text":"5 N"},{"key":"c","text":"25 N"},{"key":"d","text":"7 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N মানের দুটি বল 90° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(25) = 5 N।

অন্যগুলো কেন নয়:
- **ক:** বিপরীত দিকে হলেই শুধু |P − Q|।
- **গ:** বর্গমূল নিতে ভুলো না।
- **ঘ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8 N"},{"key":"b","text":"7 N"},{"key":"c","text":"49 N"},{"key":"d","text":"2 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 3 N মানের দুটি বল 60° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(49) = 7 N।

অন্যগুলো কেন নয়:
- **ক:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **গ:** বর্গমূল নিতে ভুলো না।
- **ঘ:** বিপরীত দিকে হলেই শুধু |P − Q|।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 5 N মানের দুটি বল 120° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"25 N"},{"key":"b","text":"10 N"},{"key":"c","text":"0 N"},{"key":"d","text":"5 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 5 N মানের দুটি বল 120° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(25) = 5 N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে ভুলো না।
- **খ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **গ:** বিপরীত দিকে হলেই শুধু |P − Q|।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 N ও 8 N মানের দুটি বল 120° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"64 N"},{"key":"b","text":"0 N"},{"key":"c","text":"8 N"},{"key":"d","text":"16 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$8 N ও 8 N মানের দুটি বল 120° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(64) = 8 N।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নিতে ভুলো না।
- **খ:** বিপরীত দিকে হলেই শুধু |P − Q|।
- **ঘ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N মানের দুটি বল 90° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5 N"},{"key":"b","text":"7 N"},{"key":"c","text":"25 N"},{"key":"d","text":"1 N"}]$j$::jsonb, 'engine:HP1.2.2.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N মানের দুটি বল 90° কোণে ক্রিয়া করছে। লব্ধির মান কত?$j$ and x.source_note = 'engine:HP1.2.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$R = √(P² + Q² + 2PQ cosθ)।
= √(25) = 5 N।

অন্যগুলো কেন নয়:
- **খ:** বল দুটি একই দিকে নয়: R² = P² + Q² + 2PQcosθ।
- **গ:** বর্গমূল নিতে ভুলো না।
- **ঘ:** বিপরীত দিকে হলেই শুধু |P − Q|।

> R² = P² + Q² + 2PQ cosθ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.2.t002', pg_temp.tid('phy1', 2, 2), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.2.t002","topic":2,"level":2,"vars":{"P":{"set":[3,5,7,10]},"Q":{"set":[4,6,8,12]}},"constraints":["P != Q"],"variants":[{"stems":["{P} N ও {Q} N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —"],"answer_text":"{=P+Q} N ও {=abs(P-Q)} N","distractors":[{"text":"{=P+Q} N ও 0 N","why":"অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।"},{"text":"{=P*Q} N ও {=abs(P-Q)} N","why":"সর্বোচ্চ P + Q (θ = 0°)।"},{"text":"{=sqrt(P*P+Q*Q)|dec1} N ও {=abs(P-Q)} N","why":"সেটা 90° এ।"}],"solution":["θ = 0°: R_max = P + Q = {=P+Q} N।","θ = 180°: R_min = |P − Q| = {=abs(P-Q)} N।"]}],"concept":["|P − Q| ≤ R ≤ P + Q।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 N ও 0 N"},{"key":"b","text":"5 N ও 1 N"},{"key":"c","text":"7 N ও 1 N"},{"key":"d","text":"12 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **ক:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **খ:** সেটা 90° এ।
- **ঘ:** সর্বোচ্চ P + Q (θ = 0°)।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N ও 1 N"},{"key":"b","text":"7 N ও 1 N"},{"key":"c","text":"7 N ও 0 N"},{"key":"d","text":"12 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **ক:** সেটা 90° এ।
- **গ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **ঘ:** সর্বোচ্চ P + Q (θ = 0°)।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5 N ও 1 N"},{"key":"b","text":"7 N ও 0 N"},{"key":"c","text":"7 N ও 1 N"},{"key":"d","text":"12 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **ক:** সেটা 90° এ।
- **খ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **ঘ:** সর্বোচ্চ P + Q (θ = 0°)।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 N ও 0 N"},{"key":"b","text":"7 N ও 1 N"},{"key":"c","text":"5 N ও 1 N"},{"key":"d","text":"12 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **ক:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **গ:** সেটা 90° এ।
- **ঘ:** সর্বোচ্চ P + Q (θ = 0°)।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17 N ও 7 N"},{"key":"b","text":"17 N ও 0 N"},{"key":"c","text":"60 N ও 7 N"},{"key":"d","text":"13 N ও 7 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 0°: R_max = P + Q = 17 N।
θ = 180°: R_min = |P − Q| = 7 N।

অন্যগুলো কেন নয়:
- **খ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **গ:** সর্বোচ্চ P + Q (θ = 0°)।
- **ঘ:** সেটা 90° এ।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"60 N ও 7 N"},{"key":"b","text":"13 N ও 7 N"},{"key":"c","text":"17 N ও 7 N"},{"key":"d","text":"17 N ও 0 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 0°: R_max = P + Q = 17 N।
θ = 180°: R_min = |P − Q| = 7 N।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ P + Q (θ = 0°)।
- **খ:** সেটা 90° এ।
- **ঘ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 N ও 1 N"},{"key":"b","text":"7 N ও 0 N"},{"key":"c","text":"12 N ও 1 N"},{"key":"d","text":"5 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **খ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **গ:** সর্বোচ্চ P + Q (θ = 0°)।
- **ঘ:** সেটা 90° এ।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17 N ও 7 N"},{"key":"b","text":"60 N ও 7 N"},{"key":"c","text":"17 N ও 0 N"},{"key":"d","text":"13 N ও 7 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$θ = 0°: R_max = P + Q = 17 N।
θ = 180°: R_min = |P − Q| = 7 N।

অন্যগুলো কেন নয়:
- **খ:** সর্বোচ্চ P + Q (θ = 0°)।
- **গ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **ঘ:** সেটা 90° এ।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17 N ও 0 N"},{"key":"b","text":"17 N ও 7 N"},{"key":"c","text":"60 N ও 7 N"},{"key":"d","text":"13 N ও 7 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$5 N ও 12 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$θ = 0°: R_max = P + Q = 17 N।
θ = 180°: R_min = |P − Q| = 7 N।

অন্যগুলো কেন নয়:
- **ক:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **গ:** সর্বোচ্চ P + Q (θ = 0°)।
- **ঘ:** সেটা 90° এ।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 N ও 1 N"},{"key":"b","text":"7 N ও 0 N"},{"key":"c","text":"7 N ও 1 N"},{"key":"d","text":"5 N ও 1 N"}]$j$::jsonb, 'engine:HP1.2.2.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$3 N ও 4 N দুটি বলের লব্ধির সর্বোচ্চ ও সর্বনিম্ন মান যথাক্রমে —$j$ and x.source_note = 'engine:HP1.2.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$θ = 0°: R_max = P + Q = 7 N।
θ = 180°: R_min = |P − Q| = 1 N।

অন্যগুলো কেন নয়:
- **ক:** সর্বোচ্চ P + Q (θ = 0°)।
- **খ:** অসমান বলের লব্ধি শূন্য হয় না; সর্বনিম্ন |P − Q|।
- **ঘ:** সেটা 90° এ।

> |P − Q| ≤ R ≤ P + Q।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.2.t003', pg_temp.tid('phy1', 2, 2), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.2.2.t003","topic":2,"level":3,"vars":{"P":{"set":[2,3,4,5,6]}},"variants":[{"stems":["সমান মানের ({P} N) দুটি বলের লব্ধিও {P} N হলে বল দুটির মধ্যবর্তী কোণ কত?"],"answer":"120","unit":"°","format":"int","distractors":[{"expr":"60","why":"P² = 2P² + 2P²cosθ → cosθ = −½।"},{"expr":"90","why":"90° তে R = P√2।"},{"expr":"180","why":"180° তে R = 0।"}],"solution":["P² = P² + P² + 2P²cosθ → cosθ = −½।","θ = 120°।"]},{"stems":["সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?"],"answer":"60","unit":"°","format":"int","distractors":[{"expr":"30","why":"3P² = 2P²(1 + cosθ) → cosθ = ½।"},{"expr":"120","why":"তখন R = P।"},{"expr":"90","why":"তখন R = √2 P।"}],"solution":["3P² = 2P² + 2P²cosθ → cosθ = ½।","θ = 60°।"]}],"concept":["সমান বল: R = 2P cos(θ/2)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"30 °"},{"key":"c","text":"120 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **ক:** তখন R = √2 P।
- **খ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **গ:** তখন R = P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30 °"},{"key":"b","text":"60 °"},{"key":"c","text":"90 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **ক:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **গ:** তখন R = √2 P।
- **ঘ:** তখন R = P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"180 °"},{"key":"b","text":"120 °"},{"key":"c","text":"90 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** 180° তে R = 0।
- **গ:** 90° তে R = P√2।
- **ঘ:** P² = 2P² + 2P²cosθ → cosθ = −½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (4 N) দুটি বলের লব্ধিও 4 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"90 °"},{"key":"c","text":"60 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (4 N) দুটি বলের লব্ধিও 4 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **খ:** 90° তে R = P√2।
- **গ:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **ঘ:** 180° তে R = 0।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"30 °"},{"key":"c","text":"90 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **খ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **গ:** তখন R = √2 P।
- **ঘ:** তখন R = P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"90 °"},{"key":"c","text":"60 °"},{"key":"d","text":"30 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **ক:** তখন R = P।
- **খ:** তখন R = √2 P।
- **ঘ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (2 N) দুটি বলের লব্ধিও 2 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"180 °"},{"key":"c","text":"60 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (2 N) দুটি বলের লব্ধিও 2 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **খ:** 180° তে R = 0।
- **গ:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **ঘ:** 90° তে R = P√2।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"90 °"},{"key":"c","text":"30 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **খ:** তখন R = √2 P।
- **গ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **ঘ:** তখন R = P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"180 °"},{"key":"b","text":"60 °"},{"key":"c","text":"90 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** 180° তে R = 0।
- **খ:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **গ:** 90° তে R = P√2।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"180 °"},{"key":"c","text":"60 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (6 N) দুটি বলের লব্ধিও 6 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** 90° তে R = P√2।
- **খ:** 180° তে R = 0।
- **গ:** P² = 2P² + 2P²cosθ → cosθ = −½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"90 °"},{"key":"c","text":"180 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **খ:** 90° তে R = P√2।
- **গ:** 180° তে R = 0।
- **ঘ:** P² = 2P² + 2P²cosθ → cosθ = −½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"90 °"},{"key":"b","text":"120 °"},{"key":"c","text":"60 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** 90° তে R = P√2।
- **গ:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **ঘ:** 180° তে R = 0।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"30 °"},{"key":"c","text":"60 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **ক:** তখন R = P।
- **খ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **ঘ:** তখন R = √2 P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"30 °"},{"key":"c","text":"120 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের দুটি বলের লব্ধি প্রতিটি বলের √3 গুণ হলে মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$3P² = 2P² + 2P²cosθ → cosθ = ½।
θ = 60°।

অন্যগুলো কেন নয়:
- **খ:** 3P² = 2P²(1 + cosθ) → cosθ = ½।
- **গ:** তখন R = P।
- **ঘ:** তখন R = √2 P।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"90 °"},{"key":"c","text":"180 °"},{"key":"d","text":"60 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **খ:** 90° তে R = P√2।
- **গ:** 180° তে R = 0।
- **ঘ:** P² = 2P² + 2P²cosθ → cosθ = −½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"90 °"},{"key":"c","text":"120 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **খ:** 90° তে R = P√2।
- **ঘ:** 180° তে R = 0।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"180 °"},{"key":"b","text":"90 °"},{"key":"c","text":"60 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** 180° তে R = 0।
- **খ:** 90° তে R = P√2।
- **গ:** P² = 2P² + 2P²cosθ → cosθ = −½।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"120 °"},{"key":"c","text":"180 °"},{"key":"d","text":"90 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (5 N) দুটি বলের লব্ধিও 5 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **গ:** 180° তে R = 0।
- **ঘ:** 90° তে R = P√2।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 °"},{"key":"b","text":"60 °"},{"key":"c","text":"90 °"},{"key":"d","text":"180 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (3 N) দুটি বলের লব্ধিও 3 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **খ:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **গ:** 90° তে R = P√2।
- **ঘ:** 180° তে R = 0।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$সমান মানের (2 N) দুটি বলের লব্ধিও 2 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 °"},{"key":"b","text":"90 °"},{"key":"c","text":"180 °"},{"key":"d","text":"120 °"}]$j$::jsonb, 'engine:HP1.2.2.t003', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 2) and not exists (select 1 from questions x where x.body = $j$সমান মানের (2 N) দুটি বলের লব্ধিও 2 N হলে বল দুটির মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.2.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P² = P² + P² + 2P²cosθ → cosθ = −½।
θ = 120°।

অন্যগুলো কেন নয়:
- **ক:** P² = 2P² + 2P²cosθ → cosθ = −½।
- **খ:** 90° তে R = P√2।
- **গ:** 180° তে R = 0।

> সমান বল: R = 2P cos(θ/2)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.3.t001', pg_temp.tid('phy1', 2, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.2.3.t001","topic":3,"level":1,"contexts":[{"th":30,"x":"\\dfrac{\\sqrt{3}}{2}","y":"\\dfrac{1}{2}"},{"th":60,"x":"\\dfrac{1}{2}","y":"\\dfrac{\\sqrt{3}}{2}"},{"th":45,"x":"\\dfrac{1}{\\sqrt{2}}","y":"\\dfrac{1}{\\sqrt{2}}"}],"vars":{"F":{"set":[10,20,40,50]}},"variants":[{"stems":["অনুভূমিকের সাথে {th}° কোণে ক্রিয়ারত {F} N বলের অনুভূমিক উপাংশ —"],"answer_text":"${F}\\times{x}$ N","distractors":[{"text":"${F}\\times{y}$ N","why":"যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।"},{"text":"${F}$ N","why":"উপাংশ মূল বলের চেয়ে ছোট।"},{"text":"$0$ N","why":"θ ≠ 90°।"}],"solution":["অনুভূমিক উপাংশ = F cosθ = {F} cos{th}°।"]}],"concept":["কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$50\\times{y}$ N"},{"key":"b","text":"$50\\times{x}$ N"},{"key":"c","text":"$0$ N"},{"key":"d","text":"$50$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 50 cos45°।

অন্যগুলো কেন নয়:
- **ক:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **গ:** θ ≠ 90°।
- **ঘ:** উপাংশ মূল বলের চেয়ে ছোট।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$10$ N"},{"key":"b","text":"$10\\times{x}$ N"},{"key":"c","text":"$0$ N"},{"key":"d","text":"$10\\times{y}$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 10 cos30°।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** θ ≠ 90°।
- **ঘ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$0$ N"},{"key":"b","text":"$10$ N"},{"key":"c","text":"$10\\times{x}$ N"},{"key":"d","text":"$10\\times{y}$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 10 cos30°।

অন্যগুলো কেন নয়:
- **ক:** θ ≠ 90°।
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **ঘ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 20 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$20\\times{x}$ N"},{"key":"b","text":"$20$ N"},{"key":"c","text":"$20\\times{y}$ N"},{"key":"d","text":"$0$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 20 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 20 cos45°।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **ঘ:** θ ≠ 90°।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$50\\times{x}$ N"},{"key":"b","text":"$50$ N"},{"key":"c","text":"$50\\times{y}$ N"},{"key":"d","text":"$0$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 50 cos45°।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **ঘ:** θ ≠ 90°।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$10$ N"},{"key":"b","text":"$10\\times{y}$ N"},{"key":"c","text":"$10\\times{x}$ N"},{"key":"d","text":"$0$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 10 cos45°।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **খ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **ঘ:** θ ≠ 90°।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 60° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$10\\times{x}$ N"},{"key":"b","text":"$10$ N"},{"key":"c","text":"$0$ N"},{"key":"d","text":"$10\\times{y}$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 60° কোণে ক্রিয়ারত 10 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 10 cos60°।

অন্যগুলো কেন নয়:
- **খ:** উপাংশ মূল বলের চেয়ে ছোট।
- **গ:** θ ≠ 90°।
- **ঘ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 60° কোণে ক্রিয়ারত 40 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$40\\times{x}$ N"},{"key":"b","text":"$40\\times{y}$ N"},{"key":"c","text":"$0$ N"},{"key":"d","text":"$40$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 60° কোণে ক্রিয়ারত 40 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 40 cos60°।

অন্যগুলো কেন নয়:
- **খ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **গ:** θ ≠ 90°।
- **ঘ:** উপাংশ মূল বলের চেয়ে ছোট।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 40 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$40$ N"},{"key":"b","text":"$40\\times{y}$ N"},{"key":"c","text":"$40\\times{x}$ N"},{"key":"d","text":"$0$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 45° কোণে ক্রিয়ারত 40 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 40 cos45°।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **খ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।
- **ঘ:** θ ≠ 90°।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$50$ N"},{"key":"b","text":"$0$ N"},{"key":"c","text":"$50\\times{x}$ N"},{"key":"d","text":"$50\\times{y}$ N"}]$j$::jsonb, 'engine:HP1.2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 3) and not exists (select 1 from questions x where x.body = $j$অনুভূমিকের সাথে 30° কোণে ক্রিয়ারত 50 N বলের অনুভূমিক উপাংশ —$j$ and x.source_note = 'engine:HP1.2.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুভূমিক উপাংশ = F cosθ = 50 cos30°।

অন্যগুলো কেন নয়:
- **ক:** উপাংশ মূল বলের চেয়ে ছোট।
- **খ:** θ ≠ 90°।
- **ঘ:** যে কোণ দেওয়া তার পাশের অক্ষে cos: অনুভূমিক = F cosθ।

> কোণের পাশের অক্ষে cos, বিপরীত অক্ষে sin।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.4.t001', pg_temp.tid('phy1', 2, 4), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.4.t001","topic":4,"level":2,"vars":{"u":{"set":[3,4,6]},"v":{"set":[5,10]},"d":{"set":[100,200,500]}},"constraints":["u < v"],"variants":[{"stems":["{d} m চওড়া নদীতে স্রোতের বেগ {u} m/s, স্থির পানিতে নৌকার বেগ {v} m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?"],"answer":"d/v","unit":"s","format":"auto","distractors":[{"expr":"d/sqrt(v*v-u*u)","why":"এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।"},{"expr":"d/(v+u)","why":"স্রোত আড়াআড়ি বেগে অবদান রাখে না।"},{"expr":"d/u","why":"পার হওয়ার বেগ নৌকার, স্রোতের নয়।"}],"solution":["মুখ সোজা ওপারে (θ = 90°): t = d/v।","= {d}/{v} = {=d/v} s।"]},{"stems":["{d} m চওড়া নদীতে স্রোতের বেগ {u} m/s, স্থির পানিতে নৌকার বেগ {v} m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?"],"answer":"u*d/v","unit":"m","format":"auto","distractors":[{"expr":"v*d/u","why":"x = u × t = u × d/v।"},{"expr":"0","why":"মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।"},{"expr":"d","why":"x = ud/v।"}],"solution":["t = d/v = {=d/v} s।","x = ut = {u} × {=d/v} = {=u*d/v} m।"]}],"concept":["কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"150 m"},{"key":"b","text":"$\\frac{5000}{3}$ m"},{"key":"c","text":"0 m"},{"key":"d","text":"500 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/v = 50 s।
x = ut = 3 × 50 = 150 m।

অন্যগুলো কেন নয়:
- **খ:** x = u × t = u × d/v।
- **গ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **ঘ:** x = ud/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{100}{3}$ s"},{"key":"b","text":"20 s"},{"key":"c","text":"25 s"},{"key":"d","text":"12.5 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/10 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **গ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।
- **ঘ:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{250}{7}$ s"},{"key":"b","text":"125 s"},{"key":"c","text":"100 s"},{"key":"d","text":"50 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 500/10 = 50 s।

অন্যগুলো কেন নয়:
- **ক:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **খ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **গ:** A common slip value — recheck each step.

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 m"},{"key":"b","text":"$\\frac{500}{3}$ m"},{"key":"c","text":"60 m"},{"key":"d","text":"0 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = d/v = 10 s।
x = ut = 6 × 10 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** x = ud/v।
- **খ:** x = u × t = u × d/v।
- **ঘ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 m"},{"key":"b","text":"500 m"},{"key":"c","text":"150 m"},{"key":"d","text":"$\\frac{5000}{3}$ m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$t = d/v = 50 s।
x = ut = 3 × 50 = 150 m।

অন্যগুলো কেন নয়:
- **ক:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **খ:** x = ud/v।
- **ঘ:** x = u × t = u × d/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"120 m"},{"key":"b","text":"$\\frac{1000}{3}$ m"},{"key":"c","text":"0 m"},{"key":"d","text":"200 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/v = 20 s।
x = ut = 6 × 20 = 120 m।

অন্যগুলো কেন নয়:
- **খ:** x = u × t = u × d/v।
- **গ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **ঘ:** x = ud/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1000}{3}$ m"},{"key":"b","text":"200 m"},{"key":"c","text":"0 m"},{"key":"d","text":"120 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$t = d/v = 40 s।
x = ut = 3 × 40 = 120 m।

অন্যগুলো কেন নয়:
- **ক:** x = u × t = u × d/v।
- **খ:** x = ud/v।
- **গ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{100}{7}$ s"},{"key":"b","text":"50 s"},{"key":"c","text":"40 s"},{"key":"d","text":"20 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/10 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **খ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **গ:** A common slip value — recheck each step.

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12.5 s"},{"key":"b","text":"25 s"},{"key":"c","text":"20 s"},{"key":"d","text":"$\\frac{100}{3}$ s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/10 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **খ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।
- **ঘ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"100 s"},{"key":"b","text":"$\\frac{500}{9}$ s"},{"key":"c","text":"125 s"},{"key":"d","text":"$\\frac{500}{3}$ s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 500/5 = 100 s।

অন্যগুলো কেন নয়:
- **খ:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **গ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **ঘ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 m"},{"key":"b","text":"60 m"},{"key":"c","text":"100 m"},{"key":"d","text":"$\\frac{500}{3}$ m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = d/v = 20 s।
x = ut = 3 × 20 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **গ:** x = ud/v।
- **ঘ:** x = u × t = u × d/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20 s"},{"key":"b","text":"12.5 s"},{"key":"c","text":"25 s"},{"key":"d","text":"$\\frac{100}{3}$ s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/10 = 20 s।

অন্যগুলো কেন নয়:
- **খ:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **গ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।
- **ঘ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 s"},{"key":"b","text":"$\\frac{100}{9}$ s"},{"key":"c","text":"20 s"},{"key":"d","text":"$\\frac{100}{3}$ s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$100 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 100/5 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **খ:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।
- **ঘ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"25 s"},{"key":"b","text":"50 s"},{"key":"c","text":"$\\frac{500}{3}$ s"},{"key":"d","text":"100 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 500/10 = 50 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **ঘ:** A common slip value — recheck each step.

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 m"},{"key":"b","text":"120 m"},{"key":"c","text":"200 m"},{"key":"d","text":"$\\frac{1000}{3}$ m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 6 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = d/v = 20 s।
x = ut = 6 × 20 = 120 m।

অন্যগুলো কেন নয়:
- **ক:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **গ:** x = ud/v।
- **ঘ:** x = u × t = u × d/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 s"},{"key":"b","text":"$\\frac{200}{3}$ s"},{"key":"c","text":"40 s"},{"key":"d","text":"20 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/10 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **গ:** A common slip value — recheck each step.

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"400 m"},{"key":"b","text":"500 m"},{"key":"c","text":"0 m"},{"key":"d","text":"625 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$500 m চওড়া নদীতে স্রোতের বেগ 4 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$t = d/v = 100 s।
x = ut = 4 × 100 = 400 m।

অন্যগুলো কেন নয়:
- **খ:** x = ud/v।
- **গ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **ঘ:** x = u × t = u × d/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0 m"},{"key":"b","text":"60 m"},{"key":"c","text":"$\\frac{2000}{3}$ m"},{"key":"d","text":"200 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$t = d/v = 20 s।
x = ut = 3 × 20 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **গ:** x = u × t = u × d/v।
- **ঘ:** x = ud/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"200 m"},{"key":"b","text":"0 m"},{"key":"c","text":"$\\frac{2000}{3}$ m"},{"key":"d","text":"60 m"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 10 m/s। সবচেয়ে কম সময়ে পার হলে নৌকা ভাটিতে কতটা সরবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$t = d/v = 20 s।
x = ut = 3 × 20 = 60 m।

অন্যগুলো কেন নয়:
- **ক:** x = ud/v।
- **খ:** মুখ সোজা রাখলে স্রোত ভাটিতে টেনে নেয়।
- **গ:** x = u × t = u × d/v।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{200}{3}$ s"},{"key":"b","text":"50 s"},{"key":"c","text":"25 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:HP1.2.4.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$200 m চওড়া নদীতে স্রোতের বেগ 3 m/s, স্থির পানিতে নৌকার বেগ 5 m/s। সবচেয়ে কম সময়ে পার হতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$মুখ সোজা ওপারে (θ = 90°): t = d/v।
= 200/5 = 40 s।

অন্যগুলো কেন নয়:
- **ক:** পার হওয়ার বেগ নৌকার, স্রোতের নয়।
- **খ:** এটা সবচেয়ে কম পথে (সোজা ওপারে) সময়।
- **গ:** স্রোত আড়াআড়ি বেগে অবদান রাখে না।

> কম সময়: মুখ ওপারে; কম পথ: উজানে হেলানো, cosθ = −u/v।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.4.t002', pg_temp.tid('phy1', 2, 4), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.2.4.t002","topic":4,"level":3,"contexts":[{"u":3,"v":5,"w":4},{"u":6,"v":10,"w":8},{"u":5,"v":13,"w":12},{"u":8,"v":10,"w":6}],"vars":{"d":{"set":[120,240,480]}},"variants":[{"stems":["{d} m চওড়া নদীতে স্রোত {u} m/s, নৌকার বেগ {v} m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?"],"answer":"d/w","unit":"s","format":"auto","distractors":[{"expr":"d/v","why":"উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = {w}।"},{"expr":"d/(v-u)","why":"বেগগুলো লম্ব, বিয়োগ নয়।"},{"expr":"d/u","why":"আড়াআড়ি বেগ √(v² − u²)।"}],"solution":["আড়াআড়ি বেগ = √({v}² − {u}²) = {w} m/s।","t = {d}/{w} = {=d/w} s।"]}],"concept":["সোজা ওপারে: t = d/√(v² − u²)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"40 s"},{"key":"b","text":"80 s"},{"key":"c","text":"60 s"},{"key":"d","text":"96 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আড়াআড়ি বেগ = √(13² − 5²) = 12 m/s।
t = 480/12 = 40 s।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** বেগগুলো লম্ব, বিয়োগ নয়।
- **ঘ:** আড়াআড়ি বেগ √(v² − u²)।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"60 s"},{"key":"b","text":"40 s"},{"key":"c","text":"80 s"},{"key":"d","text":"96 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আড়াআড়ি বেগ = √(13² − 5²) = 12 m/s।
t = 480/12 = 40 s।

অন্যগুলো কেন নয়:
- **ক:** বেগগুলো লম্ব, বিয়োগ নয়।
- **গ:** A common slip value — recheck each step.
- **ঘ:** আড়াআড়ি বেগ √(v² − u²)।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$480 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"120 s"},{"key":"b","text":"80 s"},{"key":"c","text":"60 s"},{"key":"d","text":"48 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$480 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আড়াআড়ি বেগ = √(10² − 6²) = 8 m/s।
t = 480/8 = 60 s।

অন্যগুলো কেন নয়:
- **ক:** বেগগুলো লম্ব, বিয়োগ নয়।
- **খ:** আড়াআড়ি বেগ √(v² − u²)।
- **ঘ:** উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = 8।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$240 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30 s"},{"key":"b","text":"40 s"},{"key":"c","text":"24 s"},{"key":"d","text":"60 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$240 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আড়াআড়ি বেগ = √(10² − 6²) = 8 m/s।
t = 240/8 = 30 s।

অন্যগুলো কেন নয়:
- **খ:** আড়াআড়ি বেগ √(v² − u²)।
- **গ:** উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = 8।
- **ঘ:** বেগগুলো লম্ব, বিয়োগ নয়।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$240 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"20 s"},{"key":"b","text":"30 s"},{"key":"c","text":"48 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$240 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আড়াআড়ি বেগ = √(13² − 5²) = 12 m/s।
t = 240/12 = 20 s।

অন্যগুলো কেন নয়:
- **খ:** বেগগুলো লম্ব, বিয়োগ নয়।
- **গ:** আড়াআড়ি বেগ √(v² − u²)।
- **ঘ:** A common slip value — recheck each step.

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 s"},{"key":"b","text":"20 s"},{"key":"c","text":"12 s"},{"key":"d","text":"30 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m চওড়া নদীতে স্রোত 6 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আড়াআড়ি বেগ = √(10² − 6²) = 8 m/s।
t = 120/8 = 15 s।

অন্যগুলো কেন নয়:
- **খ:** আড়াআড়ি বেগ √(v² − u²)।
- **গ:** উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = 8।
- **ঘ:** বেগগুলো লম্ব, বিয়োগ নয়।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"24 s"},{"key":"b","text":"15 s"},{"key":"c","text":"20 s"},{"key":"d","text":"10 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আড়াআড়ি বেগ = √(13² − 5²) = 12 m/s।
t = 120/12 = 10 s।

অন্যগুলো কেন নয়:
- **ক:** আড়াআড়ি বেগ √(v² − u²)।
- **খ:** বেগগুলো লম্ব, বিয়োগ নয়।
- **গ:** A common slip value — recheck each step.

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"96 s"},{"key":"b","text":"80 s"},{"key":"c","text":"60 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$480 m চওড়া নদীতে স্রোত 5 m/s, নৌকার বেগ 13 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আড়াআড়ি বেগ = √(13² − 5²) = 12 m/s।
t = 480/12 = 40 s।

অন্যগুলো কেন নয়:
- **ক:** আড়াআড়ি বেগ √(v² − u²)।
- **খ:** A common slip value — recheck each step.
- **গ:** বেগগুলো লম্ব, বিয়োগ নয়।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$120 m চওড়া নদীতে স্রোত 8 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"15 s"},{"key":"b","text":"20 s"},{"key":"c","text":"12 s"},{"key":"d","text":"60 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$120 m চওড়া নদীতে স্রোত 8 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আড়াআড়ি বেগ = √(10² − 8²) = 6 m/s।
t = 120/6 = 20 s।

অন্যগুলো কেন নয়:
- **ক:** আড়াআড়ি বেগ √(v² − u²)।
- **গ:** উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = 6।
- **ঘ:** বেগগুলো লম্ব, বিয়োগ নয়।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$240 m চওড়া নদীতে স্রোত 8 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"24 s"},{"key":"b","text":"30 s"},{"key":"c","text":"120 s"},{"key":"d","text":"40 s"}]$j$::jsonb, 'engine:HP1.2.4.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 4) and not exists (select 1 from questions x where x.body = $j$240 m চওড়া নদীতে স্রোত 8 m/s, নৌকার বেগ 10 m/s। ঠিক বিপরীত ঘাটে পৌঁছাতে কত সময় লাগবে?$j$ and x.source_note = 'engine:HP1.2.4.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$আড়াআড়ি বেগ = √(10² − 8²) = 6 m/s।
t = 240/6 = 40 s।

অন্যগুলো কেন নয়:
- **ক:** উজানে হেলালে আড়াআড়ি বেগ √(v² − u²) = 6।
- **খ:** আড়াআড়ি বেগ √(v² − u²)।
- **গ:** বেগগুলো লম্ব, বিয়োগ নয়।

> সোজা ওপারে: t = d/√(v² − u²)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.5.t001', pg_temp.tid('phy1', 2, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.5.t001","topic":5,"level":2,"contexts":[{"r":3,"m":4,"R":5},{"r":6,"m":8,"R":10},{"r":4,"m":3,"R":5},{"r":12,"m":5,"R":13}],"variants":[{"stems":["বৃষ্টি {r} m/s বেগে খাড়া নিচে পড়ছে। একজন লোক {m} m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?"],"answer":"R","unit":"m/s","format":"int","distractors":[{"expr":"r+m","why":"বেগ দুটি লম্ব: √(r² + m²)।"},{"expr":"abs(r-m)","why":"লম্ব বেগ বিয়োগ হয় না।"},{"expr":"r","why":"আপেক্ষিক বেগে লোকের বেগও আসে।"}],"solution":["v = √({r}² + {m}²) = {R} m/s।"]},{"stems":["বৃষ্টি {r} m/s বেগে খাড়া নিচে পড়ছে। একজন লোক {m} m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?"],"answer_text":"$\\tan^{-1}\\dfrac{{m}}{{r}}$, চলার দিকে","distractors":[{"text":"$\\tan^{-1}\\dfrac{{r}}{{m}}$, চলার দিকে","why":"উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।"},{"text":"$\\tan^{-1}\\dfrac{{m}}{{r}}$, চলার উল্টো দিকে","why":"বৃষ্টি সামনে থেকে আসে।"},{"text":"খাড়া ধরলেই চলবে","why":"লোক চলছে, তাই হেলাতে হবে।"}],"solution":["আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।","tanθ = {m}/{r}, ছাতা সামনে হেলাতে হবে।"]}],"concept":["আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"14 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"10 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(6² + 8²) = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** লম্ব বেগ বিয়োগ হয় না।
- **খ:** বেগ দুটি লম্ব: √(r² + m²)।
- **গ:** আপেক্ষিক বেগে লোকের বেগও আসে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m/s"},{"key":"b","text":"6 m/s"},{"key":"c","text":"14 m/s"},{"key":"d","text":"2 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(6² + 8²) = 10 m/s।

অন্যগুলো কেন নয়:
- **খ:** আপেক্ষিক বেগে লোকের বেগও আসে।
- **গ:** বেগ দুটি লম্ব: √(r² + m²)।
- **ঘ:** লম্ব বেগ বিয়োগ হয় না।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার উল্টো দিকে"},{"key":"d","text":"খাড়া ধরলেই চলবে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 3/4, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **খ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **গ:** বৃষ্টি সামনে থেকে আসে।
- **ঘ:** লোক চলছে, তাই হেলাতে হবে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"c","text":"খাড়া ধরলেই চলবে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার উল্টো দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 3/4, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **গ:** লোক চলছে, তাই হেলাতে হবে।
- **ঘ:** বৃষ্টি সামনে থেকে আসে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"17 m/s"},{"key":"b","text":"7 m/s"},{"key":"c","text":"12 m/s"},{"key":"d","text":"13 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = √(12² + 5²) = 13 m/s।

অন্যগুলো কেন নয়:
- **ক:** বেগ দুটি লম্ব: √(r² + m²)।
- **খ:** লম্ব বেগ বিয়োগ হয় না।
- **গ:** আপেক্ষিক বেগে লোকের বেগও আসে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার উল্টো দিকে"},{"key":"c","text":"খাড়া ধরলেই চলবে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 4/3, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **খ:** বৃষ্টি সামনে থেকে আসে।
- **গ:** লোক চলছে, তাই হেলাতে হবে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"খাড়া ধরলেই চলবে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার উল্টো দিকে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{12}{5}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 5/12, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** লোক চলছে, তাই হেলাতে হবে।
- **গ:** বৃষ্টি সামনে থেকে আসে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"b","text":"খাড়া ধরলেই চলবে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার উল্টো দিকে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 3/4, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **খ:** লোক চলছে, তাই হেলাতে হবে।
- **গ:** বৃষ্টি সামনে থেকে আসে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7 m/s"},{"key":"b","text":"3 m/s"},{"key":"c","text":"5 m/s"},{"key":"d","text":"1 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(3² + 4²) = 5 m/s।

অন্যগুলো কেন নয়:
- **ক:** বেগ দুটি লম্ব: √(r² + m²)।
- **খ:** আপেক্ষিক বেগে লোকের বেগও আসে।
- **ঘ:** লম্ব বেগ বিয়োগ হয় না।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার উল্টো দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"c","text":"খাড়া ধরলেই চলবে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 3/4, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** বৃষ্টি সামনে থেকে আসে।
- **গ:** লোক চলছে, তাই হেলাতে হবে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 m/s"},{"key":"b","text":"13 m/s"},{"key":"c","text":"17 m/s"},{"key":"d","text":"7 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = √(12² + 5²) = 13 m/s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগে লোকের বেগও আসে।
- **গ:** বেগ দুটি লম্ব: √(r² + m²)।
- **ঘ:** লম্ব বেগ বিয়োগ হয় না।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"খাড়া ধরলেই চলবে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার উল্টো দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার দিকে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{12}{5}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 5/12, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** লোক চলছে, তাই হেলাতে হবে।
- **খ:** বৃষ্টি সামনে থেকে আসে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12 m/s"},{"key":"b","text":"17 m/s"},{"key":"c","text":"13 m/s"},{"key":"d","text":"7 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = √(12² + 5²) = 13 m/s।

অন্যগুলো কেন নয়:
- **ক:** আপেক্ষিক বেগে লোকের বেগও আসে।
- **খ:** বেগ দুটি লম্ব: √(r² + m²)।
- **ঘ:** লম্ব বেগ বিয়োগ হয় না।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার উল্টো দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"c","text":"খাড়া ধরলেই চলবে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 4/3, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** বৃষ্টি সামনে থেকে আসে।
- **গ:** লোক চলছে, তাই হেলাতে হবে।
- **ঘ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার উল্টো দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"d","text":"খাড়া ধরলেই চলবে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 4 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 3 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 3/4, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **খ:** বৃষ্টি সামনে থেকে আসে।
- **ঘ:** লোক চলছে, তাই হেলাতে হবে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার উল্টো দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{5}{12}$, চলার দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{12}{5}$, চলার দিকে"},{"key":"d","text":"খাড়া ধরলেই চলবে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 12 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 5 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 5/12, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** বৃষ্টি সামনে থেকে আসে।
- **গ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **ঘ:** লোক চলছে, তাই হেলাতে হবে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10 m/s"},{"key":"b","text":"14 m/s"},{"key":"c","text":"2 m/s"},{"key":"d","text":"6 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = √(6² + 8²) = 10 m/s।

অন্যগুলো কেন নয়:
- **খ:** বেগ দুটি লম্ব: √(r² + m²)।
- **গ:** লম্ব বেগ বিয়োগ হয় না।
- **ঘ:** আপেক্ষিক বেগে লোকের বেগও আসে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2 m/s"},{"key":"b","text":"10 m/s"},{"key":"c","text":"6 m/s"},{"key":"d","text":"14 m/s"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 6 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 8 m/s বেগে হাঁটছে। লোকটির সাপেক্ষে বৃষ্টির বেগের মান কত?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = √(6² + 8²) = 10 m/s।

অন্যগুলো কেন নয়:
- **ক:** লম্ব বেগ বিয়োগ হয় না।
- **গ:** আপেক্ষিক বেগে লোকের বেগও আসে।
- **ঘ:** বেগ দুটি লম্ব: √(r² + m²)।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"c","text":"খাড়া ধরলেই চলবে"},{"key":"d","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার উল্টো দিকে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 4/3, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **খ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **গ:** লোক চলছে, তাই হেলাতে হবে।
- **ঘ:** বৃষ্টি সামনে থেকে আসে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার উল্টো দিকে"},{"key":"b","text":"$\\tan^{-1}\\dfrac{3}{4}$, চলার দিকে"},{"key":"c","text":"$\\tan^{-1}\\dfrac{4}{3}$, চলার দিকে"},{"key":"d","text":"খাড়া ধরলেই চলবে"}]$j$::jsonb, 'engine:HP1.2.5.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 5) and not exists (select 1 from questions x where x.body = $j$বৃষ্টি 3 m/s বেগে খাড়া নিচে পড়ছে। একজন লোক 4 m/s বেগে হাঁটছে। ছাতাকে উল্লম্বের সাথে কত কোণে ধরতে হবে?$j$ and x.source_note = 'engine:HP1.2.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$আপেক্ষিক বেগ সামনে থেকে তির্যকভাবে আসে।
tanθ = 4/3, ছাতা সামনে হেলাতে হবে।

অন্যগুলো কেন নয়:
- **ক:** বৃষ্টি সামনে থেকে আসে।
- **খ:** উল্লম্বের সাথে কোণ: tanθ = v_লোক/v_বৃষ্টি।
- **ঘ:** লোক চলছে, তাই হেলাতে হবে।

> আপেক্ষিক বেগ v⃗_AB = v⃗_A − v⃗_B।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.6.t001', pg_temp.tid('phy1', 2, 6), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.2.6.t001","topic":6,"level":1,"contexts":[{"a":2,"b":-3,"c":6,"m":7},{"a":1,"b":2,"c":-2,"m":3},{"a":2,"b":6,"c":-3,"m":7},{"a":-4,"b":4,"c":2,"m":6},{"a":3,"b":4,"c":12,"m":13}],"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + ({b})\\hat{j} + ({c})\\hat{k}$ এর মান কত?"],"answer":"m","format":"int","distractors":[{"expr":"a+b+c","why":"|A| = √(Ax² + Ay² + Az²)।"},{"expr":"m*m","why":"বর্গমূল নাও।"},{"expr":"abs(a)+abs(b)+abs(c)","why":"উপাংশের বর্গ যোগ করে বর্গমূল।"}],"solution":["|A| = √({=a*a} + {=b*b} + {=c*c}) = {m}।"]},{"stems":["$\\vec{A} = {a}\\hat{i} + ({b})\\hat{j} + ({c})\\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?"],"answer_text":"$\\dfrac{{a}}{{m}}$","distractors":[{"text":"$\\dfrac{{b}}{{m}}$","why":"x-অক্ষের জন্য A_x/|A|।"},{"text":"$\\dfrac{{m}}{{a}}$","why":"cos ≤ 1।"},{"text":"$\\dfrac{{c}}{{m}}$","why":"এটা z-অক্ষের সাথে।"}],"solution":["cosα = A_x/|A| = {a}/{m}।"]}],"concept":["দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"2"},{"key":"b","text":"36"},{"key":"c","text":"6"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √(16 + 16 + 4) = 6।

অন্যগুলো কেন নয়:
- **ক:** |A| = √(Ax² + Ay² + Az²)।
- **খ:** বর্গমূল নাও।
- **ঘ:** উপাংশের বর্গ যোগ করে বর্গমূল।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"36"},{"key":"b","text":"2"},{"key":"c","text":"10"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √(16 + 16 + 4) = 6।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** |A| = √(Ax² + Ay² + Az²)।
- **গ:** উপাংশের বর্গ যোগ করে বর্গমূল।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{1}{3}$"},{"key":"b","text":"$\\dfrac{3}{1}$"},{"key":"c","text":"$\\dfrac{-2}{3}$"},{"key":"d","text":"$\\dfrac{2}{3}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosα = A_x/|A| = 1/3।

অন্যগুলো কেন নয়:
- **খ:** cos ≤ 1।
- **গ:** এটা z-অক্ষের সাথে।
- **ঘ:** x-অক্ষের জন্য A_x/|A|।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"2"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = √(16 + 16 + 4) = 6।

অন্যগুলো কেন নয়:
- **ক:** উপাংশের বর্গ যোগ করে বর্গমূল।
- **গ:** |A| = √(Ax² + Ay² + Az²)।
- **ঘ:** বর্গমূল নাও।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{-4}{6}$"},{"key":"b","text":"$\\dfrac{4}{6}$"},{"key":"c","text":"$\\dfrac{6}{-4}$"},{"key":"d","text":"$\\dfrac{2}{6}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosα = A_x/|A| = −4/6।

অন্যগুলো কেন নয়:
- **খ:** x-অক্ষের জন্য A_x/|A|।
- **গ:** cos ≤ 1।
- **ঘ:** এটা z-অক্ষের সাথে।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + (6)\hat{j} + (-3)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{-3}{7}$"},{"key":"b","text":"$\\dfrac{7}{2}$"},{"key":"c","text":"$\\dfrac{6}{7}$"},{"key":"d","text":"$\\dfrac{2}{7}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + (6)\hat{j} + (-3)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosα = A_x/|A| = 2/7।

অন্যগুলো কেন নয়:
- **ক:** এটা z-অক্ষের সাথে।
- **খ:** cos ≤ 1।
- **গ:** x-অক্ষের জন্য A_x/|A|।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"169"},{"key":"b","text":"19"},{"key":"c","text":"13"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √(9 + 16 + 144) = 13।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** |A| = √(Ax² + Ay² + Az²)।
- **ঘ:** A common slip value — recheck each step.

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{3}{1}$"},{"key":"b","text":"$\\dfrac{-2}{3}$"},{"key":"c","text":"$\\dfrac{2}{3}$"},{"key":"d","text":"$\\dfrac{1}{3}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosα = A_x/|A| = 1/3।

অন্যগুলো কেন নয়:
- **ক:** cos ≤ 1।
- **খ:** এটা z-অক্ষের সাথে।
- **গ:** x-অক্ষের জন্য A_x/|A|।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"19"},{"key":"c","text":"169"},{"key":"d","text":"26"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$|A| = √(9 + 16 + 144) = 13।

অন্যগুলো কেন নয়:
- **খ:** |A| = √(Ax² + Ay² + Az²)।
- **গ:** বর্গমূল নাও।
- **ঘ:** A common slip value — recheck each step.

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"36"},{"key":"c","text":"6"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √(16 + 16 + 4) = 6।

অন্যগুলো কেন নয়:
- **ক:** উপাংশের বর্গ যোগ করে বর্গমূল।
- **খ:** বর্গমূল নাও।
- **ঘ:** |A| = √(Ax² + Ay² + Az²)।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"10"},{"key":"b","text":"6"},{"key":"c","text":"36"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -4\hat{i} + (4)\hat{j} + (2)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = √(16 + 16 + 4) = 6।

অন্যগুলো কেন নয়:
- **ক:** উপাংশের বর্গ যোগ করে বর্গমূল।
- **গ:** বর্গমূল নাও।
- **ঘ:** |A| = √(Ax² + Ay² + Az²)।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{12}{13}$"},{"key":"b","text":"$\\dfrac{13}{3}$"},{"key":"c","text":"$\\dfrac{4}{13}$"},{"key":"d","text":"$\\dfrac{3}{13}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosα = A_x/|A| = 3/13।

অন্যগুলো কেন নয়:
- **ক:** এটা z-অক্ষের সাথে।
- **খ:** cos ≤ 1।
- **গ:** x-অক্ষের জন্য A_x/|A|।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{6}{7}$"},{"key":"b","text":"$\\dfrac{2}{7}$"},{"key":"c","text":"$\\dfrac{7}{2}$"},{"key":"d","text":"$\\dfrac{-3}{7}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosα = A_x/|A| = 2/7।

অন্যগুলো কেন নয়:
- **ক:** এটা z-অক্ষের সাথে।
- **গ:** cos ≤ 1।
- **ঘ:** x-অক্ষের জন্য A_x/|A|।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"11"},{"key":"c","text":"49"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √(4 + 9 + 36) = 7।

অন্যগুলো কেন নয়:
- **ক:** |A| = √(Ax² + Ay² + Az²)।
- **খ:** উপাংশের বর্গ যোগ করে বর্গমূল।
- **গ:** বর্গমূল নাও।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"169"},{"key":"b","text":"26"},{"key":"c","text":"19"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$|A| = √(9 + 16 + 144) = 13।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **খ:** A common slip value — recheck each step.
- **গ:** |A| = √(Ax² + Ay² + Az²)।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{3}{13}$"},{"key":"b","text":"$\\dfrac{13}{3}$"},{"key":"c","text":"$\\dfrac{4}{13}$"},{"key":"d","text":"$\\dfrac{12}{13}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosα = A_x/|A| = 3/13।

অন্যগুলো কেন নয়:
- **খ:** cos ≤ 1।
- **গ:** x-অক্ষের জন্য A_x/|A|।
- **ঘ:** এটা z-অক্ষের সাথে।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"26"},{"key":"b","text":"19"},{"key":"c","text":"13"},{"key":"d","text":"169"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √(9 + 16 + 144) = 13।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** |A| = √(Ax² + Ay² + Az²)।
- **ঘ:** বর্গমূল নাও।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\dfrac{12}{13}$"},{"key":"b","text":"$\\dfrac{4}{13}$"},{"key":"c","text":"$\\dfrac{3}{13}$"},{"key":"d","text":"$\\dfrac{13}{3}$"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (4)\hat{j} + (12)\hat{k}$ ভেক্টর x-অক্ষের সাথে যে কোণ উৎপন্ন করে তার cos কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosα = A_x/|A| = 3/13।

অন্যগুলো কেন নয়:
- **ক:** এটা z-অক্ষের সাথে।
- **খ:** x-অক্ষের জন্য A_x/|A|।
- **ঘ:** cos ≤ 1।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"49"},{"key":"b","text":"7"},{"key":"c","text":"11"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$|A| = √(4 + 9 + 36) = 7।

অন্যগুলো কেন নয়:
- **ক:** বর্গমূল নাও।
- **গ:** উপাংশের বর্গ যোগ করে বর্গমূল।
- **ঘ:** |A| = √(Ax² + Ay² + Az²)।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"49"},{"key":"c","text":"7"},{"key":"d","text":"11"}]$j$::jsonb, 'engine:HP1.2.6.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 6) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + (-3)\hat{j} + (6)\hat{k}$ এর মান কত?$j$ and x.source_note = 'engine:HP1.2.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$|A| = √(4 + 9 + 36) = 7।

অন্যগুলো কেন নয়:
- **ক:** |A| = √(Ax² + Ay² + Az²)।
- **খ:** বর্গমূল নাও।
- **ঘ:** উপাংশের বর্গ যোগ করে বর্গমূল।

> দিক কোসাইন: cosα = Ax/A; cos²α + cos²β + cos²γ = 1।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.7.t001', pg_temp.tid('phy1', 2, 7), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HP1.2.7.t001","topic":7,"level":1,"vars":{"a1":{"int":[-3,3]},"a2":{"int":[-3,3]},"a3":{"int":[-3,3]},"b1":{"int":[-3,3]},"b2":{"int":[-3,3]},"b3":{"int":[-3,3]}},"constraints":["a1*b1+a2*b2+a3*b3 != 0","a1 != 0","b2 != 0","a3 != 0","b3 != 0","a2 != 0","b1 != 0"],"variants":[{"stems":["$\\vec{A} = {a1}\\hat{i} + ({a2})\\hat{j} + ({a3})\\hat{k}$ ও $\\vec{B} = {b1}\\hat{i} + ({b2})\\hat{j} + ({b3})\\hat{k}$ হলে $\\vec{A}\\cdot\\vec{B}$ = ?"],"answer":"a1*b1+a2*b2+a3*b3","format":"int","distractors":[{"expr":"a1*b1-a2*b2+a3*b3","why":"সব গুণফল যোগ হয়।"},{"expr":"a1*b2+a2*b3+a3*b1","why":"একই অক্ষের উপাংশ গুণ করো।"},{"expr":"-(a1*b1+a2*b2+a3*b3)","why":"চিহ্ন খেয়াল করো।"}],"solution":["A⃗·B⃗ = AxBx + AyBy + AzBz = {=a1*b1+a2*b2+a3*b3}।"]}],"concept":["A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} + (2)\hat{j} + (3)\hat{k}$ ও $\vec{B} = -1\hat{i} + (1)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"−13"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} + (2)\hat{j} + (3)\hat{k}$ ও $\vec{B} = -1\hat{i} + (1)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 13।

অন্যগুলো কেন নয়:
- **খ:** সব গুণফল যোগ হয়।
- **গ:** একই অক্ষের উপাংশ গুণ করো।
- **ঘ:** চিহ্ন খেয়াল করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−10"},{"key":"b","text":"−5"},{"key":"c","text":"−3"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} + (2)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 3।

অন্যগুলো কেন নয়:
- **ক:** একই অক্ষের উপাংশ গুণ করো।
- **খ:** সব গুণফল যোগ হয়।
- **গ:** চিহ্ন খেয়াল করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -3\hat{i} + (-3)\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-1)\hat{j} + (1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"−7"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -3\hat{i} + (-3)\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-1)\hat{j} + (1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = −1।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন খেয়াল করো।
- **গ:** সব গুণফল যোগ হয়।
- **ঘ:** A common slip value — recheck each step.

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (-3)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−7"},{"key":"b","text":"2"},{"key":"c","text":"14"},{"key":"d","text":"−14"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (-3)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 14।

অন্যগুলো কেন নয়:
- **ক:** একই অক্ষের উপাংশ গুণ করো।
- **খ:** সব গুণফল যোগ হয়।
- **ঘ:** চিহ্ন খেয়াল করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + (1)\hat{j} + (3)\hat{k}$ ও $\vec{B} = -3\hat{i} + (3)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"−3"},{"key":"c","text":"9"},{"key":"d","text":"−9"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + (1)\hat{j} + (3)\hat{k}$ ও $\vec{B} = -3\hat{i} + (3)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 9।

অন্যগুলো কেন নয়:
- **ক:** সব গুণফল যোগ হয়।
- **খ:** একই অক্ষের উপাংশ গুণ করো।
- **ঘ:** চিহ্ন খেয়াল করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} + (-3)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = -1\hat{i} + (1)\hat{j} + (-2)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"9"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} + (-3)\hat{j} + (-2)\hat{k}$ ও $\vec{B} = -1\hat{i} + (1)\hat{j} + (-2)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 3।

অন্যগুলো কেন নয়:
- **ক:** একই অক্ষের উপাংশ গুণ করো।
- **গ:** সব গুণফল যোগ হয়।
- **ঘ:** চিহ্ন খেয়াল করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -2\hat{i} + (-1)\hat{j} + (-1)\hat{k}$ ও $\vec{B} = -1\hat{i} + (2)\hat{j} + (-3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"3"},{"key":"b","text":"0"},{"key":"c","text":"−3"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -2\hat{i} + (-1)\hat{j} + (-1)\hat{k}$ ও $\vec{B} = -1\hat{i} + (2)\hat{j} + (-3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 3।

অন্যগুলো কেন নয়:
- **খ:** একই অক্ষের উপাংশ গুণ করো।
- **গ:** চিহ্ন খেয়াল করো।
- **ঘ:** সব গুণফল যোগ হয়।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -1\hat{i} + (-2)\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-1)\hat{j} + (-2)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"−7"},{"key":"c","text":"14"},{"key":"d","text":"−11"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -1\hat{i} + (-2)\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-1)\hat{j} + (-2)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = −7।

অন্যগুলো কেন নয়:
- **ক:** চিহ্ন খেয়াল করো।
- **গ:** একই অক্ষের উপাংশ গুণ করো।
- **ঘ:** সব গুণফল যোগ হয়।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = -3\hat{i} + (-3)\hat{j} + (3)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-3)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−6"},{"key":"b","text":"12"},{"key":"c","text":"−12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = -3\hat{i} + (-3)\hat{j} + (3)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-3)\hat{j} + (3)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = 12।

অন্যগুলো কেন নয়:
- **ক:** সব গুণফল যোগ হয়।
- **গ:** চিহ্ন খেয়াল করো।
- **ঘ:** একই অক্ষের উপাংশ গুণ করো।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + (-1)\hat{j} + (2)\hat{k}$ ও $\vec{B} = -3\hat{i} + (-2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−9"},{"key":"b","text":"9"},{"key":"c","text":"−11"},{"key":"d","text":"−13"}]$j$::jsonb, 'engine:HP1.2.7.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + (-1)\hat{j} + (2)\hat{k}$ ও $\vec{B} = -3\hat{i} + (-2)\hat{j} + (-1)\hat{k}$ হলে $\vec{A}\cdot\vec{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗·B⃗ = AxBx + AyBy + AzBz = −9।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন খেয়াল করো।
- **গ:** একই অক্ষের উপাংশ গুণ করো।
- **ঘ:** সব গুণফল যোগ হয়।

> A⃗·B⃗ = AB cosθ = AxBx + AyBy + AzBz।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.7.t002', pg_temp.tid('phy1', 2, 7), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.7.t002","topic":7,"level":2,"contexts":[{"A":"\\hat{i}+\\hat{j}","B":"\\hat{j}+\\hat{k}","th":"60^\\circ","w1":"30^\\circ","w2":"45^\\circ","w3":"90^\\circ"},{"A":"\\hat{i}+\\hat{j}","B":"\\hat{i}-\\hat{j}","th":"90^\\circ","w1":"45^\\circ","w2":"0^\\circ","w3":"60^\\circ"},{"A":"\\hat{i}","B":"\\hat{i}+\\hat{j}","th":"45^\\circ","w1":"30^\\circ","w2":"60^\\circ","w3":"90^\\circ"},{"A":"\\hat{i}+\\hat{j}+\\hat{k}","B":"-\\hat{i}-\\hat{j}-\\hat{k}","th":"180^\\circ","w1":"0^\\circ","w2":"90^\\circ","w3":"120^\\circ"}],"variants":[{"stems":["$\\vec{A} = {A}$ ও $\\vec{B} = {B}$ এর মধ্যবর্তী কোণ কত?"],"answer_text":"${th}$","distractors":[{"text":"${w1}$","why":"cosθ = A⃗·B⃗/(AB)।"},{"text":"${w2}$","why":"আগে ডট গুণফল, তারপর মান দুটো।"},{"text":"${w3}$","why":"ডট গুণফল শূন্য হলেই শুধু 90°।"}],"solution":["cosθ = A⃗·B⃗ / (|A||B|)।","θ = ${th}$।"]}],"concept":["cosθ = A⃗·B⃗/(AB)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$45^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$30^\\circ$"},{"key":"d","text":"$60^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $45^\circ$।

অন্যগুলো কেন নয়:
- **খ:** ডট গুণফল শূন্য হলেই শুধু 90°।
- **গ:** cosθ = A⃗·B⃗/(AB)।
- **ঘ:** আগে ডট গুণফল, তারপর মান দুটো।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$45^\\circ$"},{"key":"b","text":"$60^\\circ$"},{"key":"c","text":"$30^\\circ$"},{"key":"d","text":"$90^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $60^\circ$।

অন্যগুলো কেন নয়:
- **ক:** আগে ডট গুণফল, তারপর মান দুটো।
- **গ:** cosθ = A⃗·B⃗/(AB)।
- **ঘ:** ডট গুণফল শূন্য হলেই শুধু 90°।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$45^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$60^\\circ$"},{"key":"d","text":"$0^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $90^\circ$।

অন্যগুলো কেন নয়:
- **ক:** cosθ = A⃗·B⃗/(AB)।
- **গ:** ডট গুণফল শূন্য হলেই শুধু 90°।
- **ঘ:** আগে ডট গুণফল, তারপর মান দুটো।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$30^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$45^\\circ$"},{"key":"d","text":"$60^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $45^\circ$।

অন্যগুলো কেন নয়:
- **ক:** cosθ = A⃗·B⃗/(AB)।
- **খ:** ডট গুণফল শূন্য হলেই শুধু 90°।
- **ঘ:** আগে ডট গুণফল, তারপর মান দুটো।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$30^\\circ$"},{"key":"b","text":"$60^\\circ$"},{"key":"c","text":"$45^\\circ$"},{"key":"d","text":"$90^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $60^\circ$।

অন্যগুলো কেন নয়:
- **ক:** cosθ = A⃗·B⃗/(AB)।
- **গ:** আগে ডট গুণফল, তারপর মান দুটো।
- **ঘ:** ডট গুণফল শূন্য হলেই শুধু 90°।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$45^\\circ$"},{"key":"d","text":"$60^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $90^\circ$।

অন্যগুলো কেন নয়:
- **ক:** আগে ডট গুণফল, তারপর মান দুটো।
- **গ:** cosθ = A⃗·B⃗/(AB)।
- **ঘ:** ডট গুণফল শূন্য হলেই শুধু 90°।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$60^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$30^\\circ$"},{"key":"d","text":"$45^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{j}+\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $60^\circ$।

অন্যগুলো কেন নয়:
- **খ:** ডট গুণফল শূন্য হলেই শুধু 90°।
- **গ:** cosθ = A⃗·B⃗/(AB)।
- **ঘ:** আগে ডট গুণফল, তারপর মান দুটো।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$60^\\circ$"},{"key":"b","text":"$45^\\circ$"},{"key":"c","text":"$90^\\circ$"},{"key":"d","text":"$30^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}$ ও $\vec{B} = \hat{i}+\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $45^\circ$।

অন্যগুলো কেন নয়:
- **ক:** আগে ডট গুণফল, তারপর মান দুটো।
- **গ:** ডট গুণফল শূন্য হলেই শুধু 90°।
- **ঘ:** cosθ = A⃗·B⃗/(AB)।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0^\\circ$"},{"key":"b","text":"$45^\\circ$"},{"key":"c","text":"$90^\\circ$"},{"key":"d","text":"$60^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}$ ও $\vec{B} = \hat{i}-\hat{j}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $90^\circ$।

অন্যগুলো কেন নয়:
- **ক:** আগে ডট গুণফল, তারপর মান দুটো।
- **খ:** cosθ = A⃗·B⃗/(AB)।
- **ঘ:** ডট গুণফল শূন্য হলেই শুধু 90°।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = \hat{i}+\hat{j}+\hat{k}$ ও $\vec{B} = -\hat{i}-\hat{j}-\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$0^\\circ$"},{"key":"b","text":"$90^\\circ$"},{"key":"c","text":"$120^\\circ$"},{"key":"d","text":"$180^\\circ$"}]$j$::jsonb, 'engine:HP1.2.7.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 7) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = \hat{i}+\hat{j}+\hat{k}$ ও $\vec{B} = -\hat{i}-\hat{j}-\hat{k}$ এর মধ্যবর্তী কোণ কত?$j$ and x.source_note = 'engine:HP1.2.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$cosθ = A⃗·B⃗ / (|A||B|)।
θ = $180^\circ$।

অন্যগুলো কেন নয়:
- **ক:** cosθ = A⃗·B⃗/(AB)।
- **খ:** আগে ডট গুণফল, তারপর মান দুটো।
- **গ:** ডট গুণফল শূন্য হলেই শুধু 90°।

> cosθ = A⃗·B⃗/(AB)।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.8.t001', pg_temp.tid('phy1', 2, 8), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.8.t001","topic":8,"level":2,"contexts":[{"A":"\\hat{i}","B":"\\hat{j}","R":"\\hat{k}","w1":"-\\hat{k}","w2":"\\vec{0}","w3":"\\hat{i}"},{"A":"\\hat{j}","B":"\\hat{i}","R":"-\\hat{k}","w1":"\\hat{k}","w2":"\\vec{0}","w3":"\\hat{j}"},{"A":"\\hat{j}","B":"\\hat{k}","R":"\\hat{i}","w1":"-\\hat{i}","w2":"\\vec{0}","w3":"\\hat{k}"},{"A":"\\hat{k}","B":"\\hat{i}","R":"\\hat{j}","w1":"-\\hat{j}","w2":"\\vec{0}","w3":"\\hat{k}"},{"A":"\\hat{k}","B":"\\hat{k}","R":"\\vec{0}","w1":"\\hat{k}","w2":"1","w3":"-\\hat{k}"},{"A":"\\hat{i}","B":"\\hat{k}","R":"-\\hat{j}","w1":"\\hat{j}","w2":"\\vec{0}","w3":"\\hat{i}"}],"variants":[{"stems":["${A}\\times{B}$ = ?"],"answer_text":"${R}$","distractors":[{"text":"${w1}$","why":"চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।"},{"text":"${w2}$","why":"একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।"},{"text":"${w3}$","why":"ফল দুটোরই লম্ব।"}],"solution":["i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।","= ${R}$।"]}],"concept":["ক্রস গুণফলের চক্রাকার নিয়ম।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{j}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\hat{i}$"},{"key":"b","text":"$\\vec{0}$"},{"key":"c","text":"$\\hat{k}$"},{"key":"d","text":"$\\hat{i}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{j}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{i}$।

অন্যগুলো কেন নয়:
- **ক:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **খ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **গ:** ফল দুটোরই লম্ব।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{k}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{0}$"},{"key":"b","text":"$-\\hat{k}$"},{"key":"c","text":"$1$"},{"key":"d","text":"$\\hat{k}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{k}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\vec{0}$।

অন্যগুলো কেন নয়:
- **খ:** ফল দুটোরই লম্ব।
- **গ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **ঘ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{i}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\hat{j}$"},{"key":"b","text":"$\\vec{0}$"},{"key":"c","text":"$\\hat{j}$"},{"key":"d","text":"$\\hat{i}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{i}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $-\hat{j}$।

অন্যগুলো কেন নয়:
- **খ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **গ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **ঘ:** ফল দুটোরই লম্ব।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{j}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{k}$"},{"key":"b","text":"$\\vec{0}$"},{"key":"c","text":"$\\hat{j}$"},{"key":"d","text":"$-\\hat{k}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{j}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $-\hat{k}$।

অন্যগুলো কেন নয়:
- **ক:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **খ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **গ:** ফল দুটোরই লম্ব।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{i}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{j}$"},{"key":"b","text":"$-\\hat{j}$"},{"key":"c","text":"$\\hat{i}$"},{"key":"d","text":"$\\vec{0}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{i}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $-\hat{j}$।

অন্যগুলো কেন নয়:
- **ক:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **গ:** ফল দুটোরই লম্ব।
- **ঘ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{k}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{0}$"},{"key":"b","text":"$\\hat{k}$"},{"key":"c","text":"$\\hat{j}$"},{"key":"d","text":"$-\\hat{j}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{k}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{j}$।

অন্যগুলো কেন নয়:
- **ক:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **খ:** ফল দুটোরই লম্ব।
- **ঘ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{i}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{i}$"},{"key":"b","text":"$-\\hat{k}$"},{"key":"c","text":"$\\hat{k}$"},{"key":"d","text":"$\\vec{0}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{i}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{k}$।

অন্যগুলো কেন নয়:
- **ক:** ফল দুটোরই লম্ব।
- **খ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **ঘ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{k}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\hat{j}$"},{"key":"b","text":"$\\hat{k}$"},{"key":"c","text":"$\\vec{0}$"},{"key":"d","text":"$\\hat{j}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{k}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{j}$।

অন্যগুলো কেন নয়:
- **ক:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।
- **খ:** ফল দুটোরই লম্ব।
- **গ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{j}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\hat{i}$"},{"key":"b","text":"$\\vec{0}$"},{"key":"c","text":"$\\hat{k}$"},{"key":"d","text":"$-\\hat{i}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{j}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{i}$।

অন্যগুলো কেন নয়:
- **খ:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **গ:** ফল দুটোরই লম্ব।
- **ঘ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\hat{j}\times{B}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\vec{0}$"},{"key":"b","text":"$\\hat{i}$"},{"key":"c","text":"$\\hat{k}$"},{"key":"d","text":"$-\\hat{i}$"}]$j$::jsonb, 'engine:HP1.2.8.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\hat{j}\times{B}$ = ?$j$ and x.source_note = 'engine:HP1.2.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$i×j = k, j×k = i, k×i = j; উল্টো ক্রমে ঋণাত্মক; নিজের সাথে শূন্য।
= $\hat{i}$।

অন্যগুলো কেন নয়:
- **ক:** একই একক ভেক্টরের ক্রস শূন্য ভেক্টর; ডট হলে 1।
- **গ:** ফল দুটোরই লম্ব।
- **ঘ:** চক্র i → j → k → i ধরলে ধনাত্মক, উল্টো ক্রমে ঋণাত্মক।

> ক্রস গুণফলের চক্রাকার নিয়ম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.8.t002', pg_temp.tid('phy1', 2, 8), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HP1.2.8.t002","topic":8,"level":3,"vars":{"a":{"int":[1,3]},"b":{"int":[1,3]},"c":{"int":[1,3]}},"variants":[{"stems":["$\\vec{A} = {a}\\hat{i}$ ও $\\vec{B} = {b}\\hat{j} + {c}\\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?"],"answer_text":"${a}\\sqrt{{=b*b+c*c}}$ বর্গ একক","distractors":[{"text":"${=a*(b+c)}$ বর্গ একক","why":"|A⃗ × B⃗| = |−{a}{c} ĵ + {a}{b} k̂| — বর্গমূল নাও।"},{"text":"$\\dfrac{1}{2}\\cdot {a}\\sqrt{{=b*b+c*c}}$ বর্গ একক","why":"½ শুধু ত্রিভুজে।"},{"text":"$0$","why":"A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।"}],"solution":["A⃗ × B⃗ = {a}î × ({b}ĵ + {c}k̂) = {=a*b}k̂ − {=a*c}ĵ।","|A⃗ × B⃗| = {a}√{=b*b+c*c}।"]}],"concept":["সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\dfrac{1}{2}\\cdot 1\\sqrt{10}$ বর্গ একক"},{"key":"b","text":"$0$"},{"key":"c","text":"$4$ বর্গ একক"},{"key":"d","text":"$1\\sqrt{10}$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A⃗ × B⃗ = 1î × (3ĵ + 1k̂) = 3k̂ − 1ĵ।
|A⃗ × B⃗| = 1√10।

অন্যগুলো কেন নয়:
- **ক:** ½ শুধু ত্রিভুজে।
- **খ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।
- **গ:** |A⃗ × B⃗| = |−1{c} ĵ + 1{b} k̂| — বর্গমূল নাও।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 3\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$1\\sqrt{13}$ বর্গ একক"},{"key":"b","text":"$\\dfrac{1}{2}\\cdot 1\\sqrt{13}$ বর্গ একক"},{"key":"c","text":"$0$"},{"key":"d","text":"$5$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 3\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗ × B⃗ = 1î × (3ĵ + 2k̂) = 3k̂ − 2ĵ।
|A⃗ × B⃗| = 1√13।

অন্যগুলো কেন নয়:
- **খ:** ½ শুধু ত্রিভুজে।
- **গ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।
- **ঘ:** |A⃗ × B⃗| = |−1{c} ĵ + 1{b} k̂| — বর্গমূল নাও।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$2\\sqrt{10}$ বর্গ একক"},{"key":"b","text":"$8$ বর্গ একক"},{"key":"c","text":"$\\dfrac{1}{2}\\cdot 2\\sqrt{10}$ বর্গ একক"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗ × B⃗ = 2î × (3ĵ + 1k̂) = 6k̂ − 2ĵ।
|A⃗ × B⃗| = 2√10।

অন্যগুলো কেন নয়:
- **খ:** |A⃗ × B⃗| = |−2{c} ĵ + 2{b} k̂| — বর্গমূল নাও।
- **গ:** ½ শুধু ত্রিভুজে।
- **ঘ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\dfrac{1}{2}\\cdot 1\\sqrt{5}$ বর্গ একক"},{"key":"c","text":"$1\\sqrt{5}$ বর্গ একক"},{"key":"d","text":"$3$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A⃗ × B⃗ = 1î × (1ĵ + 2k̂) = 1k̂ − 2ĵ।
|A⃗ × B⃗| = 1√5।

অন্যগুলো কেন নয়:
- **ক:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।
- **খ:** ½ শুধু ত্রিভুজে।
- **ঘ:** |A⃗ × B⃗| = |−1{c} ĵ + 1{b} k̂| — বর্গমূল নাও।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 2\hat{j} + 3\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$3\\sqrt{13}$ বর্গ একক"},{"key":"b","text":"$\\dfrac{1}{2}\\cdot 3\\sqrt{13}$ বর্গ একক"},{"key":"c","text":"$15$ বর্গ একক"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 2\hat{j} + 3\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗ × B⃗ = 3î × (2ĵ + 3k̂) = 6k̂ − 9ĵ।
|A⃗ × B⃗| = 3√13।

অন্যগুলো কেন নয়:
- **খ:** ½ শুধু ত্রিভুজে।
- **গ:** |A⃗ × B⃗| = |−3{c} ĵ + 3{b} k̂| — বর্গমূল নাও।
- **ঘ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\dfrac{1}{2}\\cdot 1\\sqrt{5}$ বর্গ একক"},{"key":"b","text":"$3$ বর্গ একক"},{"key":"c","text":"$1\\sqrt{5}$ বর্গ একক"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$A⃗ × B⃗ = 1î × (1ĵ + 2k̂) = 1k̂ − 2ĵ।
|A⃗ × B⃗| = 1√5।

অন্যগুলো কেন নয়:
- **ক:** ½ শুধু ত্রিভুজে।
- **খ:** |A⃗ × B⃗| = |−1{c} ĵ + 1{b} k̂| — বর্গমূল নাও।
- **ঘ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 1\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$0$"},{"key":"b","text":"$\\dfrac{1}{2}\\cdot 2\\sqrt{2}$ বর্গ একক"},{"key":"c","text":"$4$ বর্গ একক"},{"key":"d","text":"$2\\sqrt{2}$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 1\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A⃗ × B⃗ = 2î × (1ĵ + 1k̂) = 2k̂ − 2ĵ।
|A⃗ × B⃗| = 2√2।

অন্যগুলো কেন নয়:
- **ক:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।
- **খ:** ½ শুধু ত্রিভুজে।
- **গ:** |A⃗ × B⃗| = |−2{c} ĵ + 2{b} k̂| — বর্গমূল নাও।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 2\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$3\\sqrt{8}$ বর্গ একক"},{"key":"b","text":"$\\dfrac{1}{2}\\cdot 3\\sqrt{8}$ বর্গ একক"},{"key":"c","text":"$12$ বর্গ একক"},{"key":"d","text":"$0$"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 2\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗ × B⃗ = 3î × (2ĵ + 2k̂) = 6k̂ − 6ĵ।
|A⃗ × B⃗| = 3√8।

অন্যগুলো কেন নয়:
- **খ:** ½ শুধু ত্রিভুজে।
- **গ:** |A⃗ × B⃗| = |−3{c} ĵ + 3{b} k̂| — বর্গমূল নাও।
- **ঘ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$\\dfrac{1}{2}\\cdot 3\\sqrt{5}$ বর্গ একক"},{"key":"b","text":"$9$ বর্গ একক"},{"key":"c","text":"$0$"},{"key":"d","text":"$3\\sqrt{5}$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i}$ ও $\vec{B} = 1\hat{j} + 2\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A⃗ × B⃗ = 3î × (1ĵ + 2k̂) = 3k̂ − 6ĵ।
|A⃗ × B⃗| = 3√5।

অন্যগুলো কেন নয়:
- **ক:** ½ শুধু ত্রিভুজে।
- **খ:** |A⃗ × B⃗| = |−3{c} ĵ + 3{b} k̂| — বর্গমূল নাও।
- **গ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"$2\\sqrt{10}$ বর্গ একক"},{"key":"b","text":"$0$"},{"key":"c","text":"$\\dfrac{1}{2}\\cdot 2\\sqrt{10}$ বর্গ একক"},{"key":"d","text":"$8$ বর্গ একক"}]$j$::jsonb, 'engine:HP1.2.8.t002', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 8) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i}$ ও $\vec{B} = 3\hat{j} + 1\hat{k}$ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত?$j$ and x.source_note = 'engine:HP1.2.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$A⃗ × B⃗ = 2î × (3ĵ + 1k̂) = 6k̂ − 2ĵ।
|A⃗ × B⃗| = 2√10।

অন্যগুলো কেন নয়:
- **খ:** A⃗ ও B⃗ লম্ব, তাই ক্ষেত্রফল সর্বোচ্চ।
- **গ:** ½ শুধু ত্রিভুজে।
- **ঘ:** |A⃗ × B⃗| = |−2{c} ĵ + 2{b} k̂| — বর্গমূল নাও।

> সামান্তরিক = |A⃗ × B⃗|, ত্রিভুজ = ½|A⃗ × B⃗|।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.9.t001', pg_temp.tid('phy1', 2, 9), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.9.t001","topic":9,"level":2,"vars":{"a":{"int":[1,4]},"c":{"int":[-3,3]},"p":{"int":[1,3]},"q":{"int":[-3,3]},"r":{"int":[1,4]}},"constraints":["q != 0","c != 0"],"variants":[{"stems":["$\\vec{A} = {a}\\hat{i} + m\\hat{j} + ({c})\\hat{k}$ ও $\\vec{B} = {p}\\hat{i} + ({q})\\hat{j} + {r}\\hat{k}$ পরস্পর লম্ব হলে m = ?"],"answer":"-(a*p+c*r)/q","format":"frac","distractors":[{"expr":"(a*p+c*r)/q","why":"{=a*p} + {q}m + {=c*r} = 0 — চিহ্ন খেয়াল করো।"},{"expr":"a*q/p","why":"সেটা সমান্তরালের শর্ত।"},{"expr":"-(a*p)/q","why":"z উপাংশের গুণফলও যোগ করো।"}],"solution":["লম্ব ⇒ A⃗·B⃗ = 0: {=a*p} + {q}m + ({=c*r}) = 0।","m = {=-(a*p+c*r)/q|frac}।"]},{"stems":["$\\vec{A} = {a}\\hat{i} + m\\hat{j} + ({c})\\hat{k}$ ও $\\vec{B} = {p}\\hat{i} + ({q})\\hat{j} + n\\hat{k}$ পরস্পর সমান্তরাল হলে m = ?"],"answer":"a*q/p","format":"frac","distractors":[{"expr":"p*q/a","why":"a/p = m/q ⇒ m = aq/p।"},{"expr":"-a*q/p","why":"অনুপাত সমান, চিহ্ন বদলায় না।"},{"expr":"-(a*p+c*r)/q","why":"সেটা লম্বের শর্ত।"}],"solution":["সমান্তরাল ⇒ {a}/{p} = m/({q}) = ({c})/n।","m = {=a*q/p|frac}।"]}],"concept":["লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"9"},{"key":"c","text":"−3"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তরাল ⇒ 1/3 = m/(3) = (2)/n।
m = 1।

অন্যগুলো কেন নয়:
- **খ:** a/p = m/q ⇒ m = aq/p।
- **গ:** সেটা লম্বের শর্ত।
- **ঘ:** অনুপাত সমান, চিহ্ন বদলায় না।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"14"},{"key":"c","text":"$-\\frac{2}{3}$"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তরাল ⇒ 2/3 = m/(−1) = (2)/n।
m = $-\frac{2}{3}$।

অন্যগুলো কেন নয়:
- **ক:** a/p = m/q ⇒ m = aq/p।
- **খ:** সেটা লম্বের শর্ত।
- **ঘ:** অনুপাত সমান, চিহ্ন বদলায় না।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (1)\hat{j} + 3\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−4"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (1)\hat{j} + 3\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 4 + 1m + (−3) = 0।
m = −1।

অন্যগুলো কেন নয়:
- **ক:** 4 + 1m + −3 = 0 — চিহ্ন খেয়াল করো।
- **খ:** z উপাংশের গুণফলও যোগ করো।
- **গ:** সেটা সমান্তরালের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{3}{2}$"},{"key":"b","text":"$\\frac{2}{3}$"},{"key":"c","text":"−4"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তরাল ⇒ 3/2 = m/(1) = (−2)/n।
m = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত সমান, চিহ্ন বদলায় না।
- **খ:** a/p = m/q ⇒ m = aq/p।
- **গ:** সেটা লম্বের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + 3\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"−5"},{"key":"c","text":"2"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + 3\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 4 + −2m + (6) = 0।
m = 5।

অন্যগুলো কেন নয়:
- **খ:** 4 + −2m + 6 = 0 — চিহ্ন খেয়াল করো।
- **গ:** z উপাংশের গুণফলও যোগ করো।
- **ঘ:** সেটা সমান্তরালের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 1\hat{i} + (1)\hat{j} + 1\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"7"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 1\hat{i} + (1)\hat{j} + 1\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 4 + 1m + (3) = 0।
m = −7।

অন্যগুলো কেন নয়:
- **ক:** সেটা সমান্তরালের শর্ত।
- **খ:** z উপাংশের গুণফলও যোগ করো।
- **গ:** 4 + 1m + 3 = 0 — চিহ্ন খেয়াল করো।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (3)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{5}{3}$"},{"key":"b","text":"9"},{"key":"c","text":"−1"},{"key":"d","text":"$\\frac{5}{3}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (3)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 3 + 3m + (2) = 0।
m = $-\frac{5}{3}$।

অন্যগুলো কেন নয়:
- **খ:** সেটা সমান্তরালের শর্ত।
- **গ:** z উপাংশের গুণফলও যোগ করো।
- **ঘ:** 3 + 3m + 2 = 0 — চিহ্ন খেয়াল করো।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$\\frac{1}{3}$"},{"key":"b","text":"$-\\frac{1}{3}$"},{"key":"c","text":"−7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তরাল ⇒ 1/3 = m/(1) = (2)/n।
m = $\frac{1}{3}$।

অন্যগুলো কেন নয়:
- **খ:** অনুপাত সমান, চিহ্ন বদলায় না।
- **গ:** সেটা লম্বের শর্ত।
- **ঘ:** a/p = m/q ⇒ m = aq/p।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"$\\frac{4}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"$-\\frac{4}{3}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 3\hat{i} + (2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান্তরাল ⇒ 2/3 = m/(2) = (−2)/n।
m = $\frac{4}{3}$।

অন্যগুলো কেন নয়:
- **ক:** সেটা লম্বের শর্ত।
- **গ:** a/p = m/q ⇒ m = aq/p।
- **ঘ:** অনুপাত সমান, চিহ্ন বদলায় না।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{8}{3}$"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তরাল ⇒ 2/2 = m/(3) = (1)/n।
m = 3।

অন্যগুলো কেন নয়:
- **ক:** সেটা লম্বের শর্ত।
- **খ:** অনুপাত সমান, চিহ্ন বদলায় না।
- **ঘ:** A common slip value — recheck each step.

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{2}{3}$"},{"key":"b","text":"$-\\frac{3}{2}$"},{"key":"c","text":"3"},{"key":"d","text":"$\\frac{3}{2}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-1)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান্তরাল ⇒ 3/2 = m/(−1) = (−1)/n।
m = $-\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** a/p = m/q ⇒ m = aq/p।
- **গ:** সেটা লম্বের শর্ত।
- **ঘ:** অনুপাত সমান, চিহ্ন বদলায় না।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{9}{4}$"},{"key":"c","text":"−4"},{"key":"d","text":"−6"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (3)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমান্তরাল ⇒ 4/3 = m/(3) = (3)/n।
m = 4।

অন্যগুলো কেন নয়:
- **খ:** a/p = m/q ⇒ m = aq/p।
- **গ:** অনুপাত সমান, চিহ্ন বদলায় না।
- **ঘ:** সেটা লম্বের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−2"},{"key":"c","text":"2"},{"key":"d","text":"$\\frac{7}{2}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + m\hat{j} + (2)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সমান্তরাল ⇒ 1/1 = m/(−2) = (2)/n।
m = −2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** অনুপাত সমান, চিহ্ন বদলায় না।
- **ঘ:** সেটা লম্বের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-1)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{2}$"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-1)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 1 + −1m + (−2) = 0।
m = −1।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** 1 + −1m + −2 = 0 — চিহ্ন খেয়াল করো।
- **গ:** A common slip value — recheck each step.

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-2)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"$-\\frac{4}{3}$"},{"key":"c","text":"3"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-2)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 6 + −2m + (2) = 0।
m = 4।

অন্যগুলো কেন নয়:
- **খ:** সেটা সমান্তরালের শর্ত।
- **গ:** z উপাংশের গুণফলও যোগ করো।
- **ঘ:** 6 + −2m + 2 = 0 — চিহ্ন খেয়াল করো।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (1)\hat{j} + 1\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−6"},{"key":"b","text":"−9"},{"key":"c","text":"9"},{"key":"d","text":"$\\frac{2}{3}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (1)\hat{j} + 1\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 6 + 1m + (3) = 0।
m = −9।

অন্যগুলো কেন নয়:
- **ক:** z উপাংশের গুণফলও যোগ করো।
- **গ:** 6 + 1m + 3 = 0 — চিহ্ন খেয়াল করো।
- **ঘ:** সেটা সমান্তরালের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 3\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−4"},{"key":"c","text":"−2"},{"key":"d","text":"$\\frac{15}{2}$"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 3\hat{i} + m\hat{j} + (3)\hat{k}$ ও $\vec{B} = 3\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সমান্তরাল ⇒ 3/3 = m/(−2) = (3)/n।
m = −2।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত সমান, চিহ্ন বদলায় না।
- **খ:** A common slip value — recheck each step.
- **ঘ:** সেটা লম্বের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 2\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-1)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 2\hat{i} + m\hat{j} + (-1)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-1)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 4 + −1m + (−2) = 0।
m = 2।

অন্যগুলো কেন নয়:
- **খ:** 4 + −1m + −2 = 0 — চিহ্ন খেয়াল করো।
- **গ:** z উপাংশের গুণফলও যোগ করো।
- **ঘ:** সেটা সমান্তরালের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 4\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"$-\\frac{1}{2}$"},{"key":"c","text":"$\\frac{7}{2}$"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 4\hat{i} + m\hat{j} + (1)\hat{k}$ ও $\vec{B} = 1\hat{i} + (-2)\hat{j} + n\hat{k}$ পরস্পর সমান্তরাল হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সমান্তরাল ⇒ 4/1 = m/(−2) = (1)/n।
m = −8।

অন্যগুলো কেন নয়:
- **ক:** অনুপাত সমান, চিহ্ন বদলায় না।
- **খ:** a/p = m/q ⇒ m = aq/p।
- **গ:** সেটা লম্বের শর্ত।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{A} = 1\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-2)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HP1.2.9.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 9) and not exists (select 1 from questions x where x.body = $j$$\vec{A} = 1\hat{i} + m\hat{j} + (-2)\hat{k}$ ও $\vec{B} = 2\hat{i} + (-2)\hat{j} + 2\hat{k}$ পরস্পর লম্ব হলে m = ?$j$ and x.source_note = 'engine:HP1.2.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$লম্ব ⇒ A⃗·B⃗ = 0: 2 + −2m + (−4) = 0।
m = −1।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** 2 + −2m + −4 = 0 — চিহ্ন খেয়াল করো।

> লম্ব: A⃗·B⃗ = 0; সমান্তরাল: উপাংশের অনুপাত সমান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.10.t001', pg_temp.tid('phy1', 2, 10), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HP1.2.10.t001","topic":10,"level":2,"vars":{"a":{"int":[1,4]},"b":{"int":[1,4]},"c":{"int":[1,4]},"x":{"int":[1,3]},"y":{"int":[1,3]},"z":{"int":[1,3]}},"variants":[{"stems":["$\\phi = {a}x^2y + {b}yz^2$ হলে $({x}, {y}, {z})$ বিন্দুতে $\\nabla\\phi$ এর x-উপাংশ কত?"],"answer":"2*a*x*y","format":"int","distractors":[{"expr":"a*x*x","why":"∂φ/∂x = 2{a}xy।"},{"expr":"2*a*x*y+b*z*z","why":"yz² এর x-অবকলজ শূন্য।"},{"expr":"a*x*x+2*b*y*z","why":"সেটা y/z উপাংশ মেশানো।"}],"solution":["∂φ/∂x = {=2*a}xy।","বিন্দুতে = {=2*a*x*y}।"]},{"stems":["$\\vec{V} = {a}x^2\\hat{i} + {b}y^2\\hat{j} + {c}z^2\\hat{k}$ হলে $({x}, {y}, {z})$ বিন্দুতে $\\nabla\\cdot\\vec{V}$ = ?"],"answer":"2*(a*x+b*y+c*z)","format":"int","distractors":[{"expr":"a*x*x+b*y*y+c*z*z","why":"ডাইভারজেন্স = অবকলজের যোগফল।"},{"expr":"a*x+b*y+c*z","why":"d(x²)/dx = 2x।"},{"expr":"2*(a+b+c)","why":"x, y, z এর মান বসাও।"}],"solution":["∇·V⃗ = {=2*a}x + {=2*b}y + {=2*c}z।","= {=2*(a*x+b*y+c*z)}।"]}],"concept":["∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"32"},{"key":"c","text":"44"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇·V⃗ = 6x + 2y + 4z।
= 32।

অন্যগুলো কেন নয়:
- **ক:** d(x²)/dx = 2x।
- **গ:** ডাইভারজেন্স = অবকলজের যোগফল।
- **ঘ:** x, y, z এর মান বসাও।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 2x^2y + 2yz^2$ হলে $(3, 2, 3)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"42"},{"key":"b","text":"24"},{"key":"c","text":"18"},{"key":"d","text":"48"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 2x^2y + 2yz^2$ হলে $(3, 2, 3)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∂φ/∂x = 4xy।
বিন্দুতে = 24।

অন্যগুলো কেন নয়:
- **ক:** yz² এর x-অবকলজ শূন্য।
- **গ:** ∂φ/∂x = 22xy।
- **ঘ:** A common slip value — recheck each step.

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 1x^2y + 1yz^2$ হলে $(1, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"9"},{"key":"c","text":"1"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 1x^2y + 1yz^2$ হলে $(1, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∂φ/∂x = 2xy।
বিন্দুতে = 4।

অন্যগুলো কেন নয়:
- **খ:** সেটা y/z উপাংশ মেশানো।
- **গ:** ∂φ/∂x = 21xy।
- **ঘ:** yz² এর x-অবকলজ শূন্য।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 1x^2\hat{i} + 4y^2\hat{j} + 4z^2\hat{k}$ হলে $(2, 1, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"12"},{"key":"c","text":"18"},{"key":"d","text":"20"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 1x^2\hat{i} + 4y^2\hat{j} + 4z^2\hat{k}$ হলে $(2, 1, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇·V⃗ = 2x + 8y + 8z।
= 20।

অন্যগুলো কেন নয়:
- **ক:** d(x²)/dx = 2x।
- **খ:** ডাইভারজেন্স = অবকলজের যোগফল।
- **গ:** x, y, z এর মান বসাও।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(1, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"40"},{"key":"c","text":"10"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(1, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇·V⃗ = 6x + 2y + 4z।
= 20।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** d(x²)/dx = 2x।
- **ঘ:** x, y, z এর মান বসাও।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 4x^2y + 2yz^2$ হলে $(2, 2, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"32"},{"key":"b","text":"24"},{"key":"c","text":"16"},{"key":"d","text":"34"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 4x^2y + 2yz^2$ হলে $(2, 2, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∂φ/∂x = 8xy।
বিন্দুতে = 32।

অন্যগুলো কেন নয়:
- **খ:** সেটা y/z উপাংশ মেশানো।
- **গ:** ∂φ/∂x = 24xy।
- **ঘ:** yz² এর x-অবকলজ শূন্য।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 2x^2\hat{i} + 2y^2\hat{j} + 2z^2\hat{k}$ হলে $(2, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"10"},{"key":"c","text":"18"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 2x^2\hat{i} + 2y^2\hat{j} + 2z^2\hat{k}$ হলে $(2, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∇·V⃗ = 4x + 4y + 4z।
= 20।

অন্যগুলো কেন নয়:
- **খ:** d(x²)/dx = 2x।
- **গ:** ডাইভারজেন্স = অবকলজের যোগফল।
- **ঘ:** x, y, z এর মান বসাও।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 4x^2\hat{i} + 4y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 1, 3)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"20"},{"key":"b","text":"44"},{"key":"c","text":"58"},{"key":"d","text":"22"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 4x^2\hat{i} + 4y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 1, 3)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∇·V⃗ = 8x + 8y + 4z।
= 44।

অন্যগুলো কেন নয়:
- **ক:** x, y, z এর মান বসাও।
- **গ:** ডাইভারজেন্স = অবকলজের যোগফল।
- **ঘ:** d(x²)/dx = 2x।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 1x^2y + 3yz^2$ হলে $(3, 1, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"12"},{"key":"c","text":"9"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 1x^2y + 3yz^2$ হলে $(3, 1, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∂φ/∂x = 2xy।
বিন্দুতে = 6।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** ∂φ/∂x = 21xy।
- **ঘ:** সেটা y/z উপাংশ মেশানো।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 3x^2y + 1yz^2$ হলে $(2, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"28"},{"key":"b","text":"20"},{"key":"c","text":"24"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 3x^2y + 1yz^2$ হলে $(2, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∂φ/∂x = 6xy।
বিন্দুতে = 24।

অন্যগুলো কেন নয়:
- **ক:** yz² এর x-অবকলজ শূন্য।
- **খ:** সেটা y/z উপাংশ মেশানো।
- **ঘ:** ∂φ/∂x = 23xy।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 1x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"8"},{"key":"c","text":"14"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 1x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·V⃗ = 2x + 2y + 4z।
= 14।

অন্যগুলো কেন নয়:
- **ক:** d(x²)/dx = 2x।
- **খ:** x, y, z এর মান বসাও।
- **ঘ:** ডাইভারজেন্স = অবকলজের যোগফল।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 1x^2\hat{i} + 3y^2\hat{j} + 3z^2\hat{k}$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"48"},{"key":"c","text":"12"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 1x^2\hat{i} + 3y^2\hat{j} + 3z^2\hat{k}$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇·V⃗ = 2x + 6y + 6z।
= 24।

অন্যগুলো কেন নয়:
- **ক:** x, y, z এর মান বসাও।
- **খ:** A common slip value — recheck each step.
- **গ:** d(x²)/dx = 2x।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 1x^2y + 2yz^2$ হলে $(3, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"9"},{"key":"b","text":"25"},{"key":"c","text":"20"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 1x^2y + 2yz^2$ হলে $(3, 2, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∂φ/∂x = 2xy।
বিন্দুতে = 12।

অন্যগুলো কেন নয়:
- **ক:** ∂φ/∂x = 21xy।
- **খ:** সেটা y/z উপাংশ মেশানো।
- **গ:** yz² এর x-অবকলজ শূন্য।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 3x^2y + 1yz^2$ হলে $(1, 1, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"7"},{"key":"c","text":"3"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 3x^2y + 1yz^2$ হলে $(1, 1, 2)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∂φ/∂x = 6xy।
বিন্দুতে = 6।

অন্যগুলো কেন নয়:
- **ক:** yz² এর x-অবকলজ শূন্য।
- **খ:** সেটা y/z উপাংশ মেশানো।
- **গ:** ∂φ/∂x = 23xy।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 1x^2y + 3yz^2$ হলে $(2, 3, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"4"},{"key":"c","text":"22"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 1x^2y + 3yz^2$ হলে $(2, 3, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∂φ/∂x = 2xy।
বিন্দুতে = 12।

অন্যগুলো কেন নয়:
- **খ:** ∂φ/∂x = 21xy।
- **গ:** সেটা y/z উপাংশ মেশানো।
- **ঘ:** yz² এর x-অবকলজ শূন্য।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 1z^2\hat{k}$ হলে $(3, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"14"},{"key":"c","text":"28"},{"key":"d","text":"40"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 3x^2\hat{i} + 1y^2\hat{j} + 1z^2\hat{k}$ হলে $(3, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·V⃗ = 6x + 2y + 2z।
= 28।

অন্যগুলো কেন নয়:
- **ক:** x, y, z এর মান বসাও।
- **খ:** d(x²)/dx = 2x।
- **ঘ:** ডাইভারজেন্স = অবকলজের যোগফল।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 2x^2\hat{i} + 4y^2\hat{j} + 1z^2\hat{k}$ হলে $(2, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"48"},{"key":"b","text":"18"},{"key":"c","text":"36"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 2x^2\hat{i} + 4y^2\hat{j} + 1z^2\hat{k}$ হলে $(2, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$∇·V⃗ = 4x + 8y + 2z।
= 36।

অন্যগুলো কেন নয়:
- **ক:** ডাইভারজেন্স = অবকলজের যোগফল।
- **খ:** d(x²)/dx = 2x।
- **ঘ:** x, y, z এর মান বসাও।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 3x^2y + 3yz^2$ হলে $(3, 3, 3)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"108"},{"key":"b","text":"54"},{"key":"c","text":"81"},{"key":"d","text":"27"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 3x^2y + 3yz^2$ হলে $(3, 3, 3)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$∂φ/∂x = 6xy।
বিন্দুতে = 54।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** yz² এর x-অবকলজ শূন্য।
- **ঘ:** ∂φ/∂x = 23xy।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\phi = 3x^2y + 3yz^2$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"27"},{"key":"c","text":"72"},{"key":"d","text":"39"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\phi = 3x^2y + 3yz^2$ হলে $(3, 2, 1)$ বিন্দুতে $\nabla\phi$ এর x-উপাংশ কত?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$∂φ/∂x = 6xy।
বিন্দুতে = 36।

অন্যগুলো কেন নয়:
- **খ:** ∂φ/∂x = 23xy।
- **গ:** A common slip value — recheck each step.
- **ঘ:** yz² এর x-অবকলজ শূন্য।

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\vec{V} = 1x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(1, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"18"},{"key":"c","text":"32"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HP1.2.10.t001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$$\vec{V} = 1x^2\hat{i} + 1y^2\hat{j} + 2z^2\hat{k}$ হলে $(1, 3, 2)$ বিন্দুতে $\nabla\cdot\vec{V}$ = ?$j$ and x.source_note = 'engine:HP1.2.10.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$∇·V⃗ = 2x + 2y + 4z।
= 16।

অন্যগুলো কেন নয়:
- **ক:** d(x²)/dx = 2x।
- **খ:** ডাইভারজেন্স = অবকলজের যোগফল।
- **গ:** A common slip value — recheck each step.

> ∇φ ভেক্টর; ∇·V⃗ স্কেলার; ∇×V⃗ ভেক্টর; ∇·(∇×V⃗) = 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HP1.2.10.p001', pg_temp.tid('phy1', 2, 10), 'statement_pool', 2, 'board', 'bn', $j${"kind":"statement_pool","id":"HP1.2.10.p001","topic":10,"level":2,"stems":{"pick_true":["ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?"],"pick_false":["ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?"]},"true":[{"text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।","why":"∇φ।"},{"text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।","why":"উৎস বা শোষক নেই।"},{"text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।","why":"∇×V⃗ = 0।"},{"text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।","why":"∇·(∇×V⃗) = 0।"},{"text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।","why":"∇×(∇φ) = 0।"}],"false":[{"text":"ডাইভারজেন্স একটি ভেক্টর রাশি।","why":"স্কেলার।"},{"text":"কার্ল একটি স্কেলার রাশি।","why":"ভেক্টর।"},{"text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।","why":"গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।"},{"text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।","why":"সেটা ডাইভারজেন্স শূন্য হলে।"}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"b","text":"কার্ল একটি স্কেলার রাশি।"},{"key":"c","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"d","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ∇φ।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **খ:** False: ভেক্টর।
- **গ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"d","text":"কার্ল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ∇×V⃗ = 0।

অন্যগুলো কেন নয়:
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **গ:** False: স্কেলার।
- **ঘ:** False: ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"b","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"c","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"},{"key":"d","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ∇×V⃗ = 0।

অন্যগুলো কেন নয়:
- **ক:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।
- **খ:** False: স্কেলার।
- **ঘ:** False: সেটা ডাইভারজেন্স শূন্য হলে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"b","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"c","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"},{"key":"d","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।

অন্যগুলো কেন নয়:
- **ক:** True: ∇·(∇×V⃗) = 0।
- **গ:** True: ∇φ।
- **ঘ:** True: ∇×(∇φ) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"},{"key":"b","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"c","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"d","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ∇×V⃗ = 0।

অন্যগুলো কেন নয়:
- **খ:** False: স্কেলার।
- **গ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **ঘ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্ল একটি স্কেলার রাশি।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"d","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: উৎস বা শোষক নেই।

অন্যগুলো কেন নয়:
- **ক:** False: ভেক্টর।
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **গ:** False: স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"},{"key":"d","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: ∇φ।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **ঘ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"b","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"},{"key":"c","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"d","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: সেটা ডাইভারজেন্স শূন্য হলে।

অন্যগুলো কেন নয়:
- **ক:** True: ∇·(∇×V⃗) = 0।
- **খ:** True: ∇×(∇φ) = 0।
- **ঘ:** True: উৎস বা শোষক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"কার্ল একটি স্কেলার রাশি।"},{"key":"d","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: উৎস বা শোষক নেই।

অন্যগুলো কেন নয়:
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **গ:** False: ভেক্টর।
- **ঘ:** False: স্কেলার।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"d","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: সেটা ডাইভারজেন্স শূন্য হলে।

অন্যগুলো কেন নয়:
- **ক:** True: উৎস বা শোষক নেই।
- **গ:** True: ∇·(∇×V⃗) = 0।
- **ঘ:** True: ∇×(∇φ) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"b","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"c","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"d","text":"কার্ল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: উৎস বা শোষক নেই।

অন্যগুলো কেন নয়:
- **খ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।
- **গ:** False: স্কেলার।
- **ঘ:** False: ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"},{"key":"c","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"d","text":"কার্ল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: ∇×V⃗ = 0।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **গ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।
- **ঘ:** False: ভেক্টর।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"b","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"},{"key":"c","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"},{"key":"d","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সেটা ডাইভারজেন্স শূন্য হলে।

অন্যগুলো কেন নয়:
- **ক:** True: ∇·(∇×V⃗) = 0।
- **খ:** True: ∇φ।
- **গ:** True: ∇×(∇φ) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"b","text":"কার্ল একটি স্কেলার রাশি।"},{"key":"c","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"d","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ∇×V⃗ = 0।

অন্যগুলো কেন নয়:
- **ক:** False: স্কেলার।
- **খ:** False: ভেক্টর।
- **গ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্ল একটি স্কেলার রাশি।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"d","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: ∇×(∇φ) = 0।

অন্যগুলো কেন নয়:
- **ক:** False: ভেক্টর।
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **গ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"},{"key":"b","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"c","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"d","text":"কার্ল একটি স্কেলার রাশি।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: ভেক্টর।

অন্যগুলো কেন নয়:
- **ক:** True: ∇φ।
- **খ:** True: ∇·(∇×V⃗) = 0।
- **গ:** True: উৎস বা শোষক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"স্কেলার ক্ষেত্রের গ্রেডিয়েন্ট একটি ভেক্টর।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"ডাইভারজেন্স একটি ভেক্টর রাশি।"},{"key":"d","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: ∇φ।

অন্যগুলো কেন নয়:
- **খ:** False: সেটা ডাইভারজেন্স শূন্য হলে।
- **গ:** False: স্কেলার।
- **ঘ:** False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"b","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"c","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"},{"key":"d","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: সেটা ডাইভারজেন্স শূন্য হলে।

অন্যগুলো কেন নয়:
- **খ:** True: ∇·(∇×V⃗) = 0।
- **গ:** True: ∇×(∇φ) = 0।
- **ঘ:** True: উৎস বা শোষক নেই।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"b","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"},{"key":"c","text":"যেকোনো স্কেলারের গ্রেডিয়েন্টের কার্ল শূন্য।"},{"key":"d","text":"কার্ল শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: সেটা ডাইভারজেন্স শূন্য হলে।

অন্যগুলো কেন নয়:
- **ক:** True: ∇·(∇×V⃗) = 0।
- **খ:** True: ∇×V⃗ = 0।
- **গ:** True: ∇×(∇φ) = 0।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"ভেক্টরের গ্রেডিয়েন্ট নেওয়া হয়।"},{"key":"b","text":"ডাইভারজেন্স শূন্য হলে ক্ষেত্রটি সলিনয়ডাল।"},{"key":"c","text":"যেকোনো ভেক্টরের কার্লের ডাইভারজেন্স শূন্য।"},{"key":"d","text":"কার্ল শূন্য হলে ক্ষেত্রটি অঘূর্ণনশীল (irrotational)।"}]$j$::jsonb, 'engine:HP1.2.10.p001', 'approved' from topics t where t.id = pg_temp.tid('phy1', 2, 10) and not exists (select 1 from questions x where x.body = $j$ভেক্টর ক্যালকুলাস সম্পর্কে কোনটি সঠিক নয়?$j$ and x.source_note = 'engine:HP1.2.10.p001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: গ্রেডিয়েন্ট নেওয়া হয় স্কেলারের।

অন্যগুলো কেন নয়:
- **খ:** True: উৎস বা শোষক নেই।
- **গ:** True: ∇·(∇×V⃗) = 0।
- **ঘ:** True: ∇×V⃗ = 0।$j$ from q;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 2); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি বিন্দুতে 6 N ও 8 N মানের দুটি বল ক্রিয়া করছে। বল দুটির মধ্যবর্তী কোণ পরিবর্তন করা যায়।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি বিন্দুতে 6 N ও 8 N মানের দুটি বল ক্রিয়া করছে। বল দুটির মধ্যবর্তী কোণ পরিবর্তন করা যায়।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$একক ভেক্টর কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে ভেক্টরের মান এক একক, তাকে একক ভেক্টর বলে; Â = A⃗/A।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$দুটি অসমান ভেক্টরের লব্ধি কখনো শূন্য হয় না কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$শূন্য হতে হলে মান সমান ও দিক বিপরীত হতে হয়; অসমান হলে R ≥ |P − Q| > 0।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$বল দুটি 60° কোণে ক্রিয়া করলে লব্ধির মান ও দিক নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$R = √(6² + 8² + 2·6·8·½) = √148 = 12.17 N; 6 N বলের সাথে কোণ α: tanα = 8sin60°/(6 + 8cos60°) = 0.693 → α ≈ 34.7°।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 2);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$কোণ কত হলে লব্ধির মান 10 N হবে, এবং তখন লব্ধি কোন বলের দিকে বেশি হেলে থাকবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$100 = 36 + 64 + 96cosθ → cosθ = 0 → θ = 90°; tanα = 8/6 → α ≈ 53.1° (6 N বলের সাথে), অর্থাৎ বড় বল 8 N এর দিকে বেশি হেলে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি 10 kg ভরের বাতি দুটি দড়ির সাহায্যে ঝুলানো। দড়ি দুটি অনুভূমিকের সাথে যথাক্রমে 30° ও 60° কোণ উৎপন্ন করে। (g = 9.8 m/s²)$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি 10 kg ভরের বাতি দুটি দড়ির সাহায্যে ঝুলানো। দড়ি দুটি অনুভূমিকের সাথে যথাক্রমে 30° ও 60° কোণ উৎপন্ন করে। (g = 9.8 m/s²)$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ভেক্টরের বিভাজন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি ভেক্টরকে দুই বা ততোধিক ভেক্টরে ভাগ করা, যাদের লব্ধি মূল ভেক্টরের সমান।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$কোনো ভেক্টরের লম্ব উপাংশ দুটি সর্বদা মূল ভেক্টরের চেয়ে ছোট কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$Acosθ ও Asinθ, যেখানে |cosθ|, |sinθ| ≤ 1; শূন্য বা 90° ছাড়া দুটোই A এর চেয়ে ছোট।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দড়ি দুটির টান নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$অনুভূমিক: T₁cos30° = T₂cos60°; উল্লম্ব: T₁sin30° + T₂sin60° = 98। সমাধানে T₁ = 49 N, T₂ = 49√3 ≈ 84.87 N।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 3);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$দড়ি দুটি একই কোণে (45°) রাখলে কোন দড়ির টান বাড়বে আর কোনটির কমবে — গাণিতিকভাবে দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$45° এ T₁ = T₂ = 98/(2 sin45°) = 49√2 ≈ 69.3 N; প্রথম দড়ির টান 49 থেকে বাড়ে, দ্বিতীয়টির 84.87 থেকে কমে।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 4); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$একটি নদীর প্রস্থ 400 m এবং স্রোতের বেগ 3 m/s। স্থির পানিতে একটি নৌকার বেগ 5 m/s।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$একটি নদীর প্রস্থ 400 m এবং স্রোতের বেগ 3 m/s। স্থির পানিতে একটি নৌকার বেগ 5 m/s।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$আপেক্ষিক বেগ কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$একটি বস্তুর সাপেক্ষে অন্য বস্তুর বেগ; v⃗_AB = v⃗_A − v⃗_B।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$নৌকার মুখ সোজা ওপারে রাখলে কম সময়ে পার হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$পার হওয়ার সময় শুধু আড়াআড়ি উপাংশ v sinθ এর ওপর নির্ভর করে; θ = 90° তে সেটি সর্বোচ্চ।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$সবচেয়ে কম সময়ে পার হলে নৌকা কোথায় পৌঁছাবে?$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$t = 400/5 = 80 s; ভাটিতে সরণ = 3×80 = 240 m।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 4);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$ঠিক বিপরীত ঘাটে পৌঁছাতে কোন দিকে নৌকা চালাতে হবে এবং এতে কত সময় বেশি লাগবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$cosθ = −u/v = −0.6 → θ ≈ 126.87° (স্রোতের সাথে), অর্থাৎ উজানে 36.87° হেলিয়ে; আড়াআড়ি বেগ √(25 − 9) = 4 m/s; t = 400/4 = 100 s, অর্থাৎ 20 s বেশি।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 5); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$বৃষ্টির ফোঁটা 12 m/s বেগে খাড়া নিচে পড়ছে। একজন সাইকেল আরোহী সোজা রাস্তায় 5 m/s বেগে চলছেন।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$বৃষ্টির ফোঁটা 12 m/s বেগে খাড়া নিচে পড়ছে। একজন সাইকেল আরোহী সোজা রাস্তায় 5 m/s বেগে চলছেন।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 1);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$স্কেলার রাশি কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$যে রাশির শুধু মান আছে, দিক নেই।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$চলন্ত গাড়ির জানালার কাচে বৃষ্টির দাগ তির্যক হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$গাড়ির সাপেক্ষে বৃষ্টির আপেক্ষিক বেগ খাড়া বেগ ও গাড়ির উল্টো বেগের লব্ধি, তাই তির্যক।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$আরোহীর সাপেক্ষে বৃষ্টির বেগ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$v = √(12² + 5²) = 13 m/s।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 5);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$বৃষ্টি থেকে বাঁচতে ছাতা কোন দিকে কত কোণে ধরতে হবে? আরোহী বেগ দ্বিগুণ করলে কোণের কী পরিবর্তন হবে — বিশ্লেষণ করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$tanθ = 5/12 → θ ≈ 22.6° উল্লম্বের সাথে সামনের দিকে; বেগ 10 m/s হলে tanθ = 10/12 → θ ≈ 39.8° — কোণ বাড়বে (দ্বিগুণ নয়)।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 7); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$A⃗ = 2î + 3ĵ − k̂, B⃗ = î − ĵ + 2k̂ এবং C⃗ = 3î + mĵ + k̂।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$A⃗ = 2î + 3ĵ − k̂, B⃗ = î − ĵ + 2k̂ এবং C⃗ = 3î + mĵ + k̂।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$ডট গুণন কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$দুটি ভেক্টরের মান ও মধ্যবর্তী কোণের cos এর গুণফল: A⃗·B⃗ = AB cosθ — ফল স্কেলার।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 8);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$î·î = 1 কিন্তু î×î = 0 কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$θ = 0°: cos0° = 1 আর sin0° = 0।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 7);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$A⃗ ও B⃗ এর মধ্যবর্তী কোণ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A⃗·B⃗ = 2 − 3 − 2 = −3; |A| = √14, |B| = √6; cosθ = −3/√84 → θ ≈ 109.1°।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 9);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$m এর কোন মানে C⃗, A⃗ এর ওপর লম্ব হবে এবং তখন A⃗ ও B⃗ দ্বারা গঠিত সামান্তরিকের ক্ষেত্রফল কত — নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$A⃗·C⃗ = 6 + 3m − 1 = 0 → m = −5/3; A⃗×B⃗ = 5î − 5ĵ − 5k̂ → ক্ষেত্রফল = 5√3 ≈ 8.66 বর্গ একক।$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('phy1', 2, 10); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$φ = 2x²y − 3yz² একটি স্কেলার ক্ষেত্র এবং V⃗ = x²î + y²ĵ + z²k̂ একটি ভেক্টর ক্ষেত্র।$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$φ = 2x²y − 3yz² একটি স্কেলার ক্ষেত্র এবং V⃗ = x²î + y²ĵ + z²k̂ একটি ভেক্টর ক্ষেত্র।$s$, cid, 'bn') returning id into sid;
  tid := pg_temp.tid('phy1', 2, 10);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$গ্রেডিয়েন্ট কাকে বলে?$s$, 1, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$স্কেলার ক্ষেত্রের সর্বোচ্চ বৃদ্ধির হার ও দিক নির্দেশক ভেক্টর: ∇φ।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 10);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$ডাইভারজেন্স শূন্য হলে ক্ষেত্রকে সলিনয়ডাল বলা হয় কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$কোনো বিন্দুতে উৎস বা শোষক নেই — যত প্রবেশ করে তত বের হয়।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 10);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$(1, 1, 1) বিন্দুতে ∇φ নির্ণয় করো।$s$, 3, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$∇φ = 4xy î + (2x² − 3z²) ĵ − 6yz k̂ → (1,1,1) এ 4î − ĵ − 6k̂।$s$::text), null);
  tid := pg_temp.tid('phy1', 2, 10);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$V⃗ ক্ষেত্রটি অঘূর্ণনশীল কিন্তু সলিনয়ডাল নয় — গাণিতিকভাবে যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hp1-ch2') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$∇×V⃗ = 0 (প্রতিটি উপাংশ শুধু নিজের চলকের ফাংশন) → অঘূর্ণনশীল; ∇·V⃗ = 2x + 2y + 2z ≠ 0 → সলিনয়ডাল নয়।$s$::text), null);
end $do$;
