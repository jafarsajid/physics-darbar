-- HSC Higher Math 1st paper, ch.1 Matrices & determinants: topics, revision notes (bn), engine items + bank MCQs, chapter-end CQs.
-- All worked numbers checked by code (sympy / the question engine).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
create function pg_temp.note(p_subject text, p_ch int, p_pos int, p_lang medium, p_body text) returns void language plpgsql as $f$
declare tid uuid;
begin
  tid := pg_temp.tid(p_subject, p_ch, p_pos);
  if tid is null then raise exception 'topic %/%/% not found', p_subject, p_ch, p_pos; end if;
  insert into topic_notes (topic_id, lang, body) values (tid, p_lang, p_body)
  on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
end $f$;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$ম্যাট্রিক্সের ধারণা ও প্রকারভেদ$q$, $q$ম্যাট্রিক্সের ধারণা ও প্রকারভেদ$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 1);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$ম্যাট্রিক্সের সমতা, যোগ-বিয়োগ ও স্কেলার গুণন$q$, $q$ম্যাট্রিক্সের সমতা, যোগ-বিয়োগ ও স্কেলার গুণন$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 2);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$ম্যাট্রিক্সের গুণন$q$, $q$ম্যাট্রিক্সের গুণন$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 3);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$ট্রান্সপোজ, প্রতিসম ও বিপ্রতিসম ম্যাট্রিক্স$q$, $q$ট্রান্সপোজ, প্রতিসম ও বিপ্রতিসম ম্যাট্রিক্স$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 4);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$নির্ণায়কের মান নির্ণয়$q$, $q$নির্ণায়কের মান নির্ণয়$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 5);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$অনুরাশি ও সহগুণক$q$, $q$অনুরাশি ও সহগুণক$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 6);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$নির্ণায়কের ধর্মাবলি ও প্রয়োগ$q$, $q$নির্ণায়কের ধর্মাবলি ও প্রয়োগ$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 7);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 8, $q$অ্যাডজয়েন্ট ও বিপরীত ম্যাট্রিক্স$q$, $q$অ্যাডজয়েন্ট ও বিপরীত ম্যাট্রিক্স$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 8);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 9, $q$সমীকরণ জোট: ক্রেমার ও বিপরীত ম্যাট্রিক্স পদ্ধতি$q$, $q$সমীকরণ জোট: ক্রেমার ও বিপরীত ম্যাট্রিক্স পদ্ধতি$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 9);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 10, $q$অধ্যায়-শেষ অনুশীলন$q$, $q$অধ্যায়-শেষ অনুশীলন$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'hmath1' and c.number = 1 and not exists (select 1 from topics x where x.chapter_id = c.id and x.position = 10);
select pg_temp.note('hmath1', 1, 1, 'bn', $note$## এক নজরে
সংখ্যাগুলোকে সারি (row) আর কলাম (column) ধরে আয়তাকারে সাজালে **ম্যাট্রিক্স**। $m$ টা সারি আর $n$ টা কলাম থাকলে ক্রম $m \times n$, মোট ভুক্তি $mn$ টা।

$$A = \begin{pmatrix} 2 & -1 & 0 \\ 3 & 5 & 7 \end{pmatrix}_{2\times 3}, \qquad a_{23} = 7$$

$a_{ij}$ মানে $i$-তম সারি, $j$-তম কলামের ভুক্তি — **আগে সারি, পরে কলাম**।

## প্রকারভেদ
- **সারি ম্যাট্রিক্স:** একটাই সারি ($1\times n$)। **কলাম ম্যাট্রিক্স:** একটাই কলাম ($m\times 1$)।
- **বর্গ ম্যাট্রিক্স:** $m = n$। মুখ্য কর্ণ = $a_{11}, a_{22}, \dots$ ; কর্ণের ভুক্তিগুলোর যোগফল = **ট্রেস**।
- **শূন্য ম্যাট্রিক্স $O$:** সব ভুক্তি 0।
- **কর্ণ ম্যাট্রিক্স:** বর্গ, মুখ্য কর্ণের বাইরে সব 0।
- **স্কেলার ম্যাট্রিক্স:** কর্ণ ম্যাট্রিক্স, আর কর্ণের সব ভুক্তি সমান ($kI$)।
- **একক ম্যাট্রিক্স $I$:** কর্ণে সব 1, বাকি 0।
- **ঊর্ধ্ব / নিম্ন ত্রিভুজাকার:** কর্ণের নিচে / উপরে সব 0।
- **ব্যতিক্রমী (singular):** $|A| = 0$। **অব্যতিক্রমী:** $|A| \ne 0$ — শুধু এদেরই বিপরীত আছে।
- **সমঘাতি (idempotent):** $A^2 = A$। **শূন্যঘাতি (nilpotent):** কোনো $k$-তে $A^k = O$। **অভেদঘাতি (involutory):** $A^2 = I$।

:::tip টোটকা
- $I$ একই সাথে কর্ণ, স্কেলার, ত্রিভুজাকার, সমঘাতি ও অভেদঘাতি।
- $12$ টা ভুক্তির ম্যাট্রিক্সের ক্রম কয়ভাবে? $12$-এর উৎপাদক জোড়া: $1\times12, 2\times6, 3\times4, 4\times3, 6\times2, 12\times1$ → **6 টা**।
- সমঘাতি হলে $A^n = A$; অভেদঘাতি হলে $A^{\text{জোড়}} = I$, $A^{\text{বিজোড়}} = A$।
:::

:::mistake ফাঁদ
- $a_{32}$ আর $a_{23}$ গুলিয়ে ফেলা — আগে সারি।
- স্কেলার ম্যাট্রিক্স মাত্রই একক না ($3I$ স্কেলার, কিন্তু একক না)।
- শূন্যঘাতি ম্যাট্রিক্সের নির্ণায়ক সবসময় 0 (তাই এর বিপরীত নেই)।
:::

:::example $P = \begin{pmatrix} 2 & -2 & -4 \\ -1 & 3 & 4 \\ 1 & -2 & -3 \end{pmatrix}$ সমঘাতি কি না দেখাও।
---
$P^2$ গুণ করলে আবার $\begin{pmatrix} 2 & -2 & -4 \\ -1 & 3 & 4 \\ 1 & -2 & -3 \end{pmatrix}$ আসে, অর্থাৎ $P^2 = P$। তাই $P$ সমঘাতি।
:::

:::check $\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ কোন ধরনের?
- [ ] সমঘাতি
- [x] অভেদঘাতি
- [ ] শূন্যঘাতি
> বর্গ করলে $I$ পাওয়া যায়: $A^2 = I$।
:::$note$);
select pg_temp.note('hmath1', 1, 2, 'bn', $note$## এক নজরে
- **সমতা:** একই ক্রম + প্রতিটা অনুরূপ ভুক্তি সমান। তাই $A = B$ থেকে যতগুলো ভুক্তি, ততগুলো সমীকরণ।
- **যোগ/বিয়োগ:** শুধু একই ক্রমের ম্যাট্রিক্সে। অনুরূপ ভুক্তি যোগ/বিয়োগ।
- **স্কেলার গুণন:** $kA$ মানে প্রতিটা ভুক্তি $k$ দিয়ে গুণ।

## ধর্ম
$A + B = B + A$, $(A+B)+C = A+(B+C)$, $A + O = A$, $k(A+B) = kA + kB$।

:::example যদি $\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} 7 & 2 \\ 5 & 1 \end{pmatrix}$ হয়, তবে $x, y$ = ?
---
$x + y = 7$, $x - y = 1$ → যোগ করে $2x = 8$, $x = 4$; তাহলে $y = 3$।
:::

:::example $A = \begin{pmatrix} 1 & 2 \\ 0 & -1 \end{pmatrix}$, $B = \begin{pmatrix} 3 & -1 \\ 2 & 4 \end{pmatrix}$ হলে $2A - B$ = ?
---
$2A = \begin{pmatrix} 2 & 4 \\ 0 & -2 \end{pmatrix}$, তাই $2A - B = \begin{pmatrix} -1 & 5 \\ -2 & -6 \end{pmatrix}$।
:::

:::tip টোটকা
$X$ বের করতে বলা হলে (যেমন $2X + A = B$) সাধারণ সমীকরণের মতো সাজাও: $X = \frac{1}{2}(B - A)$, তারপর ভুক্তি ধরে হিসাব।
:::

:::mistake ফাঁদ
$2\times 3$ আর $3\times 2$ ম্যাট্রিক্স যোগ করা যায় না — ভুক্তির সংখ্যা সমান হলেও ক্রম আলাদা।
:::$note$);
select pg_temp.note('hmath1', 1, 3, 'bn', $note$## এক নজরে
$A_{m\times n} \cdot B_{n\times p} = (AB)_{m\times p}$ — **ভেতরের দুটো সংখ্যা মিলতে হবে**, বাইরের দুটো উত্তরের ক্রম।

$(AB)_{ij}$ = $A$-এর $i$-তম সারি **·** $B$-এর $j$-তম কলাম (অনুরূপ ভুক্তি গুণ করে যোগ)।

:::example $A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$, $B = \begin{pmatrix} 1 & -1 \\ 2 & 0 \end{pmatrix}$ হলে $AB$ ও $BA$ নির্ণয় করো।
---
$AB = \begin{pmatrix} 2\cdot1+1\cdot2 & 2(-1)+1\cdot0 \\ 3\cdot1+4\cdot2 & 3(-1)+4\cdot0 \end{pmatrix} = \begin{pmatrix} 4 & -2 \\ 11 & -3 \end{pmatrix}$

$BA = \begin{pmatrix} -1 & -3 \\ 4 & 2 \end{pmatrix}$ → দেখো, $AB \ne BA$।
:::

## ধর্ম
- সাধারণত $AB \ne BA$ (বিনিময় বিধি খাটে না)।
- $(AB)C = A(BC)$, $A(B+C) = AB + AC$, $AI = IA = A$।
- $AB = O$ হলেও $A$ বা $B$ শূন্য নাও হতে পারে।
- $(A+B)^2 = A^2 + AB + BA + B^2$ — **$2AB$ নয়!**

:::example $A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$ হলে দেখাও যে $A^2 - 6A + 5I = O$।
---
$A^2 = \begin{pmatrix} 7 & 6 \\ 18 & 19 \end{pmatrix}$, $6A = \begin{pmatrix} 12 & 6 \\ 18 & 24 \end{pmatrix}$, $5I = \begin{pmatrix} 5 & 0 \\ 0 & 5 \end{pmatrix}$

$A^2 - 6A + 5I = \begin{pmatrix} 7-12+5 & 6-6+0 \\ 18-18+0 & 19-24+5 \end{pmatrix} = O$ ✓
:::

:::tip টোটকা (২×২ শর্টকাট)
$A = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$ হলে সবসময় $A^2 - (a+d)A + (ad - bc)I = O$। অর্থাৎ $A^2 - (\text{ট্রেস})A + |A|\,I = O$ — MCQ-তে $A^2$ গুণ না করেই উত্তর।
:::

:::mistake ফাঁদ
- $(2\times3)(2\times3)$ গুণ সম্ভব না; $(2\times3)(3\times2)$ সম্ভব, উত্তর $2\times2$।
- $f(A)$-তে ধ্রুবক পদ $5$ লিখতে হয় $5I$ হিসেবে।
:::$note$);
select pg_temp.note('hmath1', 1, 4, 'bn', $note$## এক নজরে
**ট্রান্সপোজ $A^T$ (বা $A'$):** সারিকে কলাম বানাও। $m\times n$ → $n\times m$।

- $(A^T)^T = A$, $(A+B)^T = A^T + B^T$, $(kA)^T = kA^T$
- $(AB)^T = B^T A^T$ — **ক্রম উল্টে যায়**।

## প্রতিসম ও বিপ্রতিসম
- **প্রতিসম (symmetric):** $A^T = A$, অর্থাৎ $a_{ij} = a_{ji}$ (কর্ণের দুপাশে আয়নার মতো)।
- **বিপ্রতিসম (skew-symmetric):** $A^T = -A$, অর্থাৎ $a_{ij} = -a_{ji}$ → **কর্ণের সব ভুক্তি 0**।
- যেকোনো বর্গ ম্যাট্রিক্স = প্রতিসম + বিপ্রতিসম: $A = \frac12(A + A^T) + \frac12(A - A^T)$।

:::example $\begin{pmatrix} 2 & x+1 & 4 \\ 5 & 3 & y \\ 4 & -1 & 0 \end{pmatrix}$ প্রতিসম হলে $x, y$ = ?
---
$a_{12} = a_{21}$: $x + 1 = 5$ → $x = 4$। $a_{23} = a_{32}$: $y = -1$।
:::

:::tip টোটকা
- $A + A^T$ সবসময় প্রতিসম, $A - A^T$ সবসময় বিপ্রতিসম, $AA^T$ সবসময় প্রতিসম।
- বিজোড় ক্রমের বিপ্রতিসম ম্যাট্রিক্সের নির্ণায়ক = 0।
:::

:::mistake ফাঁদ
$(AB)^T = A^T B^T$ লেখা — ভুল; ঠিক হলো $B^T A^T$।
:::$note$);
select pg_temp.note('hmath1', 1, 5, 'bn', $note$## এক নজরে
নির্ণায়ক শুধু **বর্গ ম্যাট্রিক্সের**, আর এটা একটা **সংখ্যা**।

$$\begin{vmatrix} a & b \\ c & d \end{vmatrix} = ad - bc$$

## ৩×৩: প্রথম সারি ধরে বিস্তার
$$\begin{vmatrix} a_1 & b_1 & c_1 \\ a_2 & b_2 & c_2 \\ a_3 & b_3 & c_3 \end{vmatrix} = a_1(b_2c_3 - b_3c_2) - b_1(a_2c_3 - a_3c_2) + c_1(a_2b_3 - a_3b_2)$$

চিহ্নের ছক: $\begin{pmatrix} + & - & + \\ - & + & - \\ + & - & + \end{pmatrix}$ — যে সারি/কলামে বেশি **0**, সেটা ধরে বিস্তার করো।

:::example $\begin{vmatrix} 2 & -1 & 3 \\ 1 & 0 & 2 \\ 4 & 1 & 5 \end{vmatrix}$ এর মান নির্ণয় করো।
---
দ্বিতীয় সারিতে একটা 0 আছে, তাই সারি ২ ধরে (চিহ্ন $-,+,-$):

$= -1\begin{vmatrix} -1 & 3 \\ 1 & 5 \end{vmatrix} + 0 - 2\begin{vmatrix} 2 & -1 \\ 4 & 1 \end{vmatrix} = -1(-5-3) - 2(2+4) = 8 - 12 = -4$
:::

:::tip টোটকা (সারাস)
৩×৩-এ প্রথম দুই কলাম ডানে আবার লেখো: ডান দিকে নামা তিন কর্ণের গুণফল যোগ − বাম দিকে নামা তিন কর্ণের গুণফল যোগ। **শুধু ৩×৩-এ খাটে।**
:::

:::example $\begin{vmatrix} 3 & 2 \\ 6 & k \end{vmatrix}$ ব্যতিক্রমী হলে $k$ = ?
---
$3k - 12 = 0$ → $k = 4$।
:::

:::mistake ফাঁদ
- মাঝের পদের $-$ চিহ্ন বাদ দেওয়া।
- $ad - bc$ এর জায়গায় $ad + bc$ বা $ab - cd$।
:::$note$);
select pg_temp.note('hmath1', 1, 6, 'bn', $note$## এক নজরে
- **অনুরাশি $M_{ij}$:** $i$-তম সারি আর $j$-তম কলাম মুছে যে নির্ণায়ক থাকে।
- **সহগুণক $A_{ij}$:** $A_{ij} = (-1)^{i+j} M_{ij}$ — চিহ্নের ছক থেকে $+$ বা $-$।

:::example $\begin{vmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & 0 \end{vmatrix}$ এ $a_{12}$ এর অনুরাশি ও সহগুণক নির্ণয় করো।
---
সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} 0 & 4 \\ 5 & 0 \end{vmatrix} = 0 - 20 = -20$।

$A_{12} = (-1)^{1+2}(-20) = 20$।
:::

## কাজের সূত্র
- যেকোনো সারির ভুক্তি × **নিজেদের** সহগুণক, যোগ = $|A|$।
- এক সারির ভুক্তি × **অন্য** সারির সহগুণক, যোগ = **0**।

:::tip টোটকা
$i + j$ জোড় → চিহ্ন একই ($A_{ij} = M_{ij}$); বিজোড় → চিহ্ন উল্টো।
:::

:::mistake ফাঁদ
অনুরাশি চাইলে সহগুণক লেখা (বা উল্টো) — দুটোর পার্থক্য শুধু চিহ্নে, কিন্তু MCQ-তে দুটোই অপশনে থাকে।
:::$note$);
select pg_temp.note('hmath1', 1, 7, 'bn', $note$## ধর্মগুলো (প্রমাণে আর শর্টকাটে কাজে লাগে)
1. $|A^T| = |A|$ — সারি আর কলাম অদলবদলে মান বদলায় না।
2. দুটো সারি (বা কলাম) অদলবদল → চিহ্ন বদলায়।
3. দুটো সারি (বা কলাম) **সমান বা সমানুপাতিক** → মান **0**।
4. কোনো সারির সব ভুক্তিতে সাধারণ উৎপাদক $k$ থাকলে বাইরে আনা যায়।
5. এক সারির $k$ গুণ অন্য সারিতে যোগ/বিয়োগ করলে মান বদলায় না ($R_1 \to R_1 - R_2$ ধরনের ধাপ)।
6. কোনো সারির সব ভুক্তি 0 → মান 0।
7. $|kA| = k^n |A|$ ($n\times n$ এর জন্য), $|AB| = |A||B|$, $|A^{-1}| = \frac{1}{|A|}$।
8. ত্রিভুজাকার/কর্ণ ম্যাট্রিক্সের নির্ণায়ক = কর্ণের ভুক্তিগুলোর গুণফল।

:::example প্রমাণ করো: $\begin{vmatrix} 1 & a & a^2 \\ 1 & b & b^2 \\ 1 & c & c^2 \end{vmatrix} = (a-b)(b-c)(c-a)$
---
$R_1 \to R_1 - R_2$, $R_2 \to R_2 - R_3$:

$= \begin{vmatrix} 0 & a-b & a^2-b^2 \\ 0 & b-c & b^2-c^2 \\ 1 & c & c^2 \end{vmatrix} = (a-b)(b-c)\begin{vmatrix} 0 & 1 & a+b \\ 0 & 1 & b+c \\ 1 & c & c^2 \end{vmatrix}$

কলাম ১ ধরে বিস্তার: $(a-b)(b-c)\,[(b+c) - (a+b)] = (a-b)(b-c)(c-a)$ ✓
:::

:::example সমাধান করো: $\begin{vmatrix} x & 2 & 3 \\ 2 & x & 3 \\ 2 & 3 & x \end{vmatrix} = 0$
---
$C_1 \to C_1 + C_2 + C_3$ করলে প্রথম কলামে সব $x + 5$ → $(x+5)$ বাইরে আনো। তারপর সারি বিয়োগ করে সরল করলে $(x+5)(x-2)(x-3) = 0$।

$x = -5, 2, 3$।
:::

:::tip টোটকা
- সব সারি (বা কলাম) যোগ করলে একই রাশি এলে সেটা আগে বাইরে আনো।
- উত্তর $(a-b)(b-c)(c-a)$ ধরনের হলে: $a = b$ বসালে দুটো সারি সমান → মান 0, তাই $(a-b)$ উৎপাদক — উত্তর যাচাইয়ের দ্রুত পথ।
- $|3A|$ যেখানে $A$ হলো $3\times3$: $3^3|A| = 27|A|$।
:::

:::mistake ফাঁদ
- $|kA| = k|A|$ লেখা — ভুল, $k^n$।
- সারি অদলবদলের পর চিহ্ন বদলাতে ভুলে যাওয়া।
:::$note$);
select pg_temp.note('hmath1', 1, 8, 'bn', $note$## এক নজরে
- **অ্যাডজয়েন্ট:** $\text{adj}\,A$ = সহগুণকের ম্যাট্রিক্সের **ট্রান্সপোজ**।
- **বিপরীত:** $A^{-1} = \dfrac{1}{|A|}\,\text{adj}\,A$, শর্ত $|A| \ne 0$।
- $AA^{-1} = A^{-1}A = I$।

## ২×২ শর্টকাট
$$A = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \Rightarrow A^{-1} = \frac{1}{ad - bc}\begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$$
**কর্ণ অদলবদল, অন্য দুটোর চিহ্ন উল্টাও, $|A|$ দিয়ে ভাগ।**

:::example $A = \begin{pmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & 0 \end{pmatrix}$ এর বিপরীত ম্যাট্রিক্স নির্ণয় করো।
---
$|A| = 1(0 - 24) - 2(0 - 20) + 3(0 - 5) = -24 + 40 - 15 = 1$।

সহগুণকগুলো বের করে ট্রান্সপোজ করলে $\text{adj}\,A = \begin{pmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{pmatrix}$।

$|A| = 1$, তাই $A^{-1} = \begin{pmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{pmatrix}$। যাচাই: $AA^{-1} = I$ ✓
:::

## ধর্ম
$(AB)^{-1} = B^{-1}A^{-1}$, $(A^T)^{-1} = (A^{-1})^T$, $|\text{adj}\,A| = |A|^{n-1}$, $A(\text{adj}\,A) = |A|\,I$।

:::tip টোটকা
- $A^2 - 6A + 5I = O$ জানা থাকলে $A^{-1}$ এর জন্য $A^{-1}$ দিয়ে গুণ করো: $A - 6I + 5A^{-1} = O$ → $A^{-1} = \frac15(6I - A)$।
- উত্তর যাচাই: $A \times$ (তোমার উত্তর) $= I$ কি না — এক সারিতেই বোঝা যায়।
:::

:::mistake ফাঁদ
- সহগুণকের ম্যাট্রিক্স ট্রান্সপোজ না করে সরাসরি লেখা।
- $|A| = 0$ হলে বিপরীত নেই — আগে নির্ণায়ক দেখো।
:::$note$);
select pg_temp.note('hmath1', 1, 9, 'bn', $note$## ক্রেমারের নিয়ম
$a_1x + b_1y + c_1z = d_1$ ইত্যাদি তিন সমীকরণে:

$$D = \begin{vmatrix} a_1 & b_1 & c_1 \\ a_2 & b_2 & c_2 \\ a_3 & b_3 & c_3 \end{vmatrix},\quad x = \frac{D_x}{D},\; y = \frac{D_y}{D},\; z = \frac{D_z}{D}$$

$D_x$ = $D$-এর **$x$-এর কলামের জায়গায় ধ্রুবক কলাম** $(d_1, d_2, d_3)$ বসিয়ে।

:::example ক্রেমারের নিয়মে সমাধান করো: $x + y + z = 6,\; 2x - y + 3z = 9,\; x + 2y - z = 2$
---
$D = \begin{vmatrix} 1 & 1 & 1 \\ 2 & -1 & 3 \\ 1 & 2 & -1 \end{vmatrix} = 5$

$D_x = 5,\; D_y = 10,\; D_z = 15$

$x = 1,\; y = 2,\; z = 3$। (যাচাই: $1 + 2 + 3 = 6$ ✓)
:::

## বিপরীত ম্যাট্রিক্স পদ্ধতি
$AX = B$ → $X = A^{-1}B$। ওপরের জোটে $A^{-1} = \frac15\begin{pmatrix} -5 & 3 & 4 \\ 5 & -2 & -1 \\ 5 & -1 & -3 \end{pmatrix}$, $B = \begin{pmatrix} 6 \\ 9 \\ 2 \end{pmatrix}$ → $X = \begin{pmatrix} 1 \\ 2 \\ 3 \end{pmatrix}$।

:::tip টোটকা
- $D \ne 0$ → একটাই সমাধান। $D = 0$ → হয় সমাধান নেই, নয় অসংখ্য।
- "কোন $k$ মানের জন্য অনন্য সমাধান নেই?" → $D = 0$ বসিয়ে $k$ বের করো।
- উত্তর পেয়ে একটা সমীকরণে বসিয়ে যাচাই — ১০ সেকেন্ড।
:::

:::mistake ফাঁদ
- $D_y$ বানাতে গিয়ে ভুল কলাম বদলানো।
- $X = BA^{-1}$ লেখা — ক্রম $A^{-1}B$।
:::$note$);
select pg_temp.note('hmath1', 1, 10, 'bn', $note$## সৃজনশীল অনুশীলন (বোর্ড-ধাঁচ)
প্রতিটা উদ্দীপকে বোর্ডে যত ধরনের প্রশ্ন আসে, সব এক জায়গায়। 👁 চাপলে সংক্ষিপ্ত উত্তর।

:::cq উদ্দীপক ১
$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$, $B = \begin{pmatrix} 1 & -1 \\ 2 & 0 \end{pmatrix}$
ক) $|A|$ নির্ণয় করো।
=> $8 - 3 = 5$
খ) $AB$ ও $BA$ নির্ণয় করে দেখাও $AB \ne BA$।
=> $AB = \begin{pmatrix} 4 & -2 \\ 11 & -3 \end{pmatrix}$, $BA = \begin{pmatrix} -1 & -3 \\ 4 & 2 \end{pmatrix}$
গ) দেখাও যে $A^2 - 6A + 5I = O$।
=> $A^2 = \begin{pmatrix} 7 & 6 \\ 18 & 19 \end{pmatrix}$; $7 - 12 + 5 = 0$, $6 - 6 = 0$, $18 - 18 = 0$, $19 - 24 + 5 = 0$
ঘ) গ-এর ফল ব্যবহার করে $A^{-1}$ নির্ণয় করো।
=> $A^{-1} = \frac15(6I - A) = \frac15\begin{pmatrix} 4 & -1 \\ -3 & 2 \end{pmatrix}$
ঙ) $(AB)^T = B^TA^T$ যাচাই করো।
=> $(AB)^T = \begin{pmatrix} 4 & 11 \\ -2 & -3 \end{pmatrix}$, $B^TA^T$ গুণ করেও একই
চ) $|AB| = |A||B|$ যাচাই করো।
=> $|AB| = -12 + 22 = 10$; $|A||B| = 5 \times 2 = 10$ ✓
ছ) $2X + A = B$ হলে $X$ নির্ণয় করো।
=> $X = \frac12(B - A) = \frac12\begin{pmatrix} -1 & -2 \\ -1 & -4 \end{pmatrix}$
:::

:::cq উদ্দীপক ২
$P = \begin{pmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & 0 \end{pmatrix}$
ক) $a_{23}$ এর অনুরাশি ও সহগুণক নির্ণয় করো।
=> $M_{23} = \begin{vmatrix} 1 & 2 \\ 5 & 6 \end{vmatrix} = -4$; $A_{23} = (-1)^5(-4) = 4$
খ) $|P|$ নির্ণয় করো।
=> $1(-24) - 2(-20) + 3(-5) = 1$
গ) $P$ ব্যতিক্রমী কি না বলো, কারণসহ।
=> $|P| = 1 \ne 0$, তাই অব্যতিক্রমী; বিপরীত আছে
ঘ) $\text{adj}\,P$ নির্ণয় করো।
=> $\begin{pmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{pmatrix}$
ঙ) $P^{-1}$ নির্ণয় করো এবং $PP^{-1} = I$ যাচাই করো।
=> $|P| = 1$, তাই $P^{-1} = \text{adj}\,P$; প্রথম সারি × প্রথম কলাম: $-24 + 40 - 15 = 1$ ✓
চ) $|3P|$ ও $|P^T|$ এর মান লেখো।
=> $|3P| = 27 \times 1 = 27$; $|P^T| = |P| = 1$
ছ) $P + P^T$ প্রতিসম কি না দেখাও।
=> $(P + P^T)^T = P^T + P$ — একই, তাই প্রতিসম
:::

:::cq উদ্দীপক ৩
সমীকরণ জোট: $x + y + z = 6$, $2x - y + 3z = 9$, $x + 2y - z = 2$
ক) সহগ ম্যাট্রিক্স $A$ আর ধ্রুবক ম্যাট্রিক্স $B$ লেখো।
=> $A = \begin{pmatrix} 1 & 1 & 1 \\ 2 & -1 & 3 \\ 1 & 2 & -1 \end{pmatrix}$, $B = \begin{pmatrix} 6 \\ 9 \\ 2 \end{pmatrix}$
খ) $D$ নির্ণয় করো এবং অনন্য সমাধান আছে কি না বলো।
=> $D = 5 \ne 0$ → অনন্য সমাধান আছে
গ) ক্রেমারের নিয়মে সমাধান করো।
=> $D_x = 5, D_y = 10, D_z = 15$ → $x = 1, y = 2, z = 3$
ঘ) $A^{-1}$ নির্ণয় করো।
=> $\frac15\begin{pmatrix} -5 & 3 & 4 \\ 5 & -2 & -1 \\ 5 & -1 & -3 \end{pmatrix}$
ঙ) বিপরীত ম্যাট্রিক্স পদ্ধতিতে সমাধান করো।
=> $X = A^{-1}B = \begin{pmatrix} 1 \\ 2 \\ 3 \end{pmatrix}$
চ) তৃতীয় সমীকরণে $z$-এর সহগ $k$ হলে, কোন $k$-এর জন্য অনন্য সমাধান থাকবে না?
=> $D = \begin{vmatrix} 1 & 1 & 1 \\ 2 & -1 & 3 \\ 1 & 2 & k \end{vmatrix} = -3k + 2 = 0$ → $k = \frac23$
:::

:::cq উদ্দীপক ৪
$\Delta = \begin{vmatrix} 1 & a & a^2 \\ 1 & b & b^2 \\ 1 & c & c^2 \end{vmatrix}$, $\quad f(x) = \begin{vmatrix} x & 2 & 3 \\ 2 & x & 3 \\ 2 & 3 & x \end{vmatrix}$
ক) $a = b$ হলে $\Delta$ এর মান কত, কেন?
=> 0, কারণ দুটো সারি সমান
খ) প্রমাণ করো $\Delta = (a-b)(b-c)(c-a)$।
=> $R_1 - R_2$, $R_2 - R_3$ করে $(a-b)(b-c)$ বাইরে আনো, তারপর কলাম ১ ধরে বিস্তার
গ) $a = 1, b = 2, c = 3$ হলে $\Delta$ এর মান কত?
=> $(1-2)(2-3)(3-1) = 2$
ঘ) $f(x)$ এর প্রথম কলামে কোন উৎপাদক আসে, দেখাও।
=> $C_1 \to C_1 + C_2 + C_3$ → সব ভুক্তি $x + 5$
ঙ) $f(x) = 0$ সমাধান করো।
=> $(x+5)(x-2)(x-3) = 0$ → $x = -5, 2, 3$
চ) $f(0)$ এর মান নির্ণয় করো।
=> $0 - 2(0 - 6) + 3(6 - 0) = 30$ (যাচাই: $5 \times (-2)(-3) = 30$ ✓)
:::

## ভর্তি-ধাঁচ (পুরো অধ্যায় মিলিয়ে)
:::example $A$ একটা $3\times3$ ম্যাট্রিক্স, $|A| = 2$। তাহলে $|\text{adj}(2A)|$ = ?
---
$|2A| = 2^3 \times 2 = 16$। $|\text{adj}\,M| = |M|^{n-1}$, তাই $|\text{adj}(2A)| = 16^2 = 256$।
:::$note$);
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 1, 3); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$, $B = \begin{pmatrix} 1 & -1 \\ 2 & 0 \end{pmatrix}$$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$A = \begin{pmatrix} 2 & 1 \\ 3 & 4 \end{pmatrix}$, $B = \begin{pmatrix} 1 & -1 \\ 2 & 0 \end{pmatrix}$$s$, cid, 'bn') returning id into sid;
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$|A|$ নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$8 - 3 = 5$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$AB$ ও $BA$ নির্ণয় করে দেখাও $AB \ne BA$।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$AB = \begin{pmatrix} 4 & -2 \\ 11 & -3 \end{pmatrix}$, $BA = \begin{pmatrix} -1 & -3 \\ 4 & 2 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$দেখাও যে $A^2 - 6A + 5I = O$।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$A^2 = \begin{pmatrix} 7 & 6 \\ 18 & 19 \end{pmatrix}$; $7 - 12 + 5 = 0$, $6 - 6 = 0$, $18 - 18 = 0$, $19 - 24 + 5 = 0$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$গ-এর ফল ব্যবহার করে $A^{-1}$ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$A^{-1} = \frac15(6I - A) = \frac15\begin{pmatrix} 4 & -1 \\ -3 & 2 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঙ', 'cq', $s$$(AB)^T = B^TA^T$ যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$(AB)^T = \begin{pmatrix} 4 & 11 \\ -2 & -3 \end{pmatrix}$, $B^TA^T$ গুণ করেও একই$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'চ', 'cq', $s$$|AB| = |A||B|$ যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$|AB| = -12 + 22 = 10$; $|A||B| = 5 \times 2 = 10$ ✓$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ছ', 'cq', $s$$2X + A = B$ হলে $X$ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$X = \frac12(B - A) = \frac12\begin{pmatrix} -1 & -2 \\ -1 & -4 \end{pmatrix}$$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 1, 8); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$P = \begin{pmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & 0 \end{pmatrix}$$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$P = \begin{pmatrix} 1 & 2 & 3 \\ 0 & 1 & 4 \\ 5 & 6 & 0 \end{pmatrix}$$s$, cid, 'bn') returning id into sid;
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$a_{23}$ এর অনুরাশি ও সহগুণক নির্ণয় করো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$M_{23} = \begin{vmatrix} 1 & 2 \\ 5 & 6 \end{vmatrix} = -4$; $A_{23} = (-1)^5(-4) = 4$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$|P|$ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$1(-24) - 2(-20) + 3(-5) = 1$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$P$ ব্যতিক্রমী কি না বলো, কারণসহ।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$|P| = 1 \ne 0$, তাই অব্যতিক্রমী; বিপরীত আছে$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$\text{adj}\,P$ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$\begin{pmatrix} -24 & 18 & 5 \\ 20 & -15 & -4 \\ -5 & 4 & 1 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঙ', 'cq', $s$$P^{-1}$ নির্ণয় করো এবং $PP^{-1} = I$ যাচাই করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$|P| = 1$, তাই $P^{-1} = \text{adj}\,P$; প্রথম সারি × প্রথম কলাম: $-24 + 40 - 15 = 1$ ✓$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'চ', 'cq', $s$$|3P|$ ও $|P^T|$ এর মান লেখো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$|3P| = 27 \times 1 = 27$; $|P^T| = |P| = 1$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ছ', 'cq', $s$$P + P^T$ প্রতিসম কি না দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$(P + P^T)^T = P^T + P$ — একই, তাই প্রতিসম$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 1, 9); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$সমীকরণ জোট: $x + y + z = 6$, $2x - y + 3z = 9$, $x + 2y - z = 2$$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$সমীকরণ জোট: $x + y + z = 6$, $2x - y + 3z = 9$, $x + 2y - z = 2$$s$, cid, 'bn') returning id into sid;
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$সহগ ম্যাট্রিক্স $A$ আর ধ্রুবক ম্যাট্রিক্স $B$ লেখো।$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$A = \begin{pmatrix} 1 & 1 & 1 \\ 2 & -1 & 3 \\ 1 & 2 & -1 \end{pmatrix}$, $B = \begin{pmatrix} 6 \\ 9 \\ 2 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$$D$ নির্ণয় করো এবং অনন্য সমাধান আছে কি না বলো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$D = 5 \ne 0$ → অনন্য সমাধান আছে$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$ক্রেমারের নিয়মে সমাধান করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$D_x = 5, D_y = 10, D_z = 15$ → $x = 1, y = 2, z = 3$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$A^{-1}$ নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$\frac15\begin{pmatrix} -5 & 3 & 4 \\ 5 & -2 & -1 \\ 5 & -1 & -3 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঙ', 'cq', $s$বিপরীত ম্যাট্রিক্স পদ্ধতিতে সমাধান করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$X = A^{-1}B = \begin{pmatrix} 1 \\ 2 \\ 3 \end{pmatrix}$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'চ', 'cq', $s$তৃতীয় সমীকরণে $z$-এর সহগ $k$ হলে, কোন $k$-এর জন্য অনন্য সমাধান থাকবে না?$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$D = \begin{vmatrix} 1 & 1 & 1 \\ 2 & -1 & 3 \\ 1 & 2 & k \end{vmatrix} = -3k + 2 = 0$ → $k = \frac23$$s$::text), null);
end $do$;
do $do$ declare sid uuid; cid uuid; tid uuid; qid uuid; begin
  tid := pg_temp.tid('hmath1', 1, 7); select chapter_id into cid from topics where id = tid;
  if exists (select 1 from stems where body = $s$$\Delta = \begin{vmatrix} 1 & a & a^2 \\ 1 & b & b^2 \\ 1 & c & c^2 \end{vmatrix}$, $\quad f(x) = \begin{vmatrix} x & 2 & 3 \\ 2 & x & 3 \\ 2 & 3 & x \end{vmatrix}$$s$) then return; end if;
  insert into stems (body, chapter_id, lang) values ($s$$\Delta = \begin{vmatrix} 1 & a & a^2 \\ 1 & b & b^2 \\ 1 & c & c^2 \end{vmatrix}$, $\quad f(x) = \begin{vmatrix} x & 2 & 3 \\ 2 & x & 3 \\ 2 & 3 & x \end{vmatrix}$$s$, cid, 'bn') returning id into sid;
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ক', 'cq', $s$$a = b$ হলে $\Delta$ এর মান কত, কেন?$s$, 2, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$0, কারণ দুটো সারি সমান$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'খ', 'cq', $s$প্রমাণ করো $\Delta = (a-b)(b-c)(c-a)$।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$R_1 - R_2$, $R_2 - R_3$ করে $(a-b)(b-c)$ বাইরে আনো, তারপর কলাম ১ ধরে বিস্তার$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'গ', 'cq', $s$$a = 1, b = 2, c = 3$ হলে $\Delta$ এর মান কত?$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$(1-2)(2-3)(3-1) = 2$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঘ', 'cq', $s$$f(x)$ এর প্রথম কলামে কোন উৎপাদক আসে, দেখাও।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$C_1 \to C_1 + C_2 + C_3$ → সব ভুক্তি $x + 5$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'ঙ', 'cq', $s$$f(x) = 0$ সমাধান করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$(x+5)(x-2)(x-3) = 0$ → $x = -5, 2, 3$$s$::text), null);
  insert into questions (stem_id, part, format, body, marks, chapter_id, topic_id, lang, standard, review_status, options, source_note) values (sid, 'চ', 'cq', $s$$f(0)$ এর মান নির্ণয় করো।$s$, 4, cid, tid, 'bn', 'board', 'approved', null, 'pd:hm1-ch1') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, to_jsonb($s$$0 - 2(0 - 6) + 3(6 - 0) = 30$ (যাচাই: $5 \times (-2)(-3) = 30$ ✓)$s$::text), null);
end $do$;

insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.t001', pg_temp.tid('hmath1', 1, 1), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.1.t001","topic":"1","level":1,"vars":{"m":{"int":[2,5]},"n":{"int":[2,5]}},"variants":[{"stems":["{m} × {n} ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?"],"answer":"m*n","format":"int","distractors":[{"expr":"m+n","why":"ভুক্তি = সারি × কলাম, যোগ নয়।"},{"expr":"m*n+1","why":"{m} × {n} = {=m*n}।"},{"expr":"2*(m+n)","why":"এটা আয়তের পরিসীমার মতো হিসাব।"}],"solution":["ভুক্তি = সারি × কলাম = {m} × {n} = {=m*n}।"]}],"constraints":["m != n"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 × 5 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"15"},{"key":"d","text":"30"}]$j$::jsonb, 'engine:HM1.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$3 × 5 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$ and x.source_note = 'engine:HM1.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভুক্তি = সারি × কলাম = 3 × 5 = 15।

অন্যগুলো কেন নয়:
- **ক:** 3 × 5 = 15।
- **খ:** ভুক্তি = সারি × কলাম, যোগ নয়।
- **ঘ:** A common slip value — recheck each step.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5 × 4 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"18"},{"key":"b","text":"21"},{"key":"c","text":"20"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$5 × 4 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$ and x.source_note = 'engine:HM1.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভুক্তি = সারি × কলাম = 5 × 4 = 20।

অন্যগুলো কেন নয়:
- **ক:** এটা আয়তের পরিসীমার মতো হিসাব।
- **খ:** 5 × 4 = 20।
- **ঘ:** ভুক্তি = সারি × কলাম, যোগ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$3 × 4 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"14"},{"key":"c","text":"12"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM1.1.1.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$3 × 4 ক্রমের একটি ম্যাট্রিক্সে মোট কয়টি ভুক্তি থাকে?$j$ and x.source_note = 'engine:HM1.1.1.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$ভুক্তি = সারি × কলাম = 3 × 4 = 12।

অন্যগুলো কেন নয়:
- **ক:** ভুক্তি = সারি × কলাম, যোগ নয়।
- **খ:** এটা আয়তের পরিসীমার মতো হিসাব।
- **ঘ:** 3 × 4 = 12।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.t002', pg_temp.tid('hmath1', 1, 1), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.1.t002","topic":"1","level":2,"vars":{"k":{"set":[6,8,10,12,16,18,20,24]}},"derived":{"cnt":"isInt(k/1)+isInt(k/2)+isInt(k/3)+isInt(k/4)+isInt(k/5)+isInt(k/6)+isInt(k/7)+isInt(k/8)+isInt(k/9)+isInt(k/10)+isInt(k/11)+isInt(k/12)+isInt(k/13)+isInt(k/14)+isInt(k/15)+isInt(k/16)+isInt(k/17)+isInt(k/18)+isInt(k/19)+isInt(k/20)+isInt(k/21)+isInt(k/22)+isInt(k/23)+isInt(k/24)"},"variants":[{"stems":["একটি ম্যাট্রিক্সে {k} টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?"],"answer":"cnt","format":"int","distractors":[{"expr":"cnt/2","why":"$2\\times3$ আর $3\\times2$ আলাদা ক্রম — দুটোই গুনতে হয়।"},{"expr":"cnt-2","why":"$1\\times {k}$ আর ${k}\\times1$ ও বৈধ ক্রম।"},{"expr":"k","why":"ক্রম = {k}-এর উৎপাদক জোড়া (ক্রমসহ)।"}],"solution":["প্রতিটা উৎপাদক $m$ থেকে একটা ক্রম $m \\times \\frac{{k}}{m}$।","{k}-এর উৎপাদক {cnt} টি → {cnt} টি ক্রম।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ম্যাট্রিক্সে 16 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"5"},{"key":"c","text":"16"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি ম্যাট্রিক্সে 16 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$ and x.source_note = 'engine:HM1.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$প্রতিটা উৎপাদক $m$ থেকে একটা ক্রম $m \times \frac{16}{m}$।
16-এর উৎপাদক 5 টি → 5 টি ক্রম।

অন্যগুলো কেন নয়:
- **ক:** $1\times 16$ আর $16\times1$ ও বৈধ ক্রম।
- **গ:** ক্রম = 16-এর উৎপাদক জোড়া (ক্রমসহ)।
- **ঘ:** A common slip value — recheck each step.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ম্যাট্রিক্সে 24 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"6"},{"key":"c","text":"4"},{"key":"d","text":"24"}]$j$::jsonb, 'engine:HM1.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি ম্যাট্রিক্সে 24 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$ and x.source_note = 'engine:HM1.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটা উৎপাদক $m$ থেকে একটা ক্রম $m \times \frac{24}{m}$।
24-এর উৎপাদক 8 টি → 8 টি ক্রম।

অন্যগুলো কেন নয়:
- **খ:** $1\times 24$ আর $24\times1$ ও বৈধ ক্রম।
- **গ:** $2\times3$ আর $3\times2$ আলাদা ক্রম — দুটোই গুনতে হয়।
- **ঘ:** ক্রম = 24-এর উৎপাদক জোড়া (ক্রমসহ)।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$একটি ম্যাট্রিক্সে 8 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.1.1.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$একটি ম্যাট্রিক্সে 8 টি ভুক্তি আছে। এর সম্ভাব্য ক্রম কয়টি?$j$ and x.source_note = 'engine:HM1.1.1.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিটা উৎপাদক $m$ থেকে একটা ক্রম $m \times \frac{8}{m}$।
8-এর উৎপাদক 4 টি → 4 টি ক্রম।

অন্যগুলো কেন নয়:
- **খ:** ক্রম = 8-এর উৎপাদক জোড়া (ক্রমসহ)।
- **গ:** $2\times3$ আর $3\times2$ আলাদা ক্রম — দুটোই গুনতে হয়।
- **ঘ:** A common slip value — recheck each step.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.q001', pg_temp.tid('hmath1', 1, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.1.q001","topic":"1","level":1,"stems":["নিচের কোনটি সমঘাতি (idempotent) ম্যাট্রিক্সের শর্ত?"],"options":["$A^2 = A$","$A^2 = I$","$A^2 = O$","$A^T = A$"],"answer":0,"why_wrong":{"1":"$A^2 = I$ হলো অভেদঘাতি।","2":"$A^k = O$ হলো শূন্যঘাতি।","3":"$A^T = A$ হলো প্রতিসম।"},"explanation":["সমঘাতি: বর্গ করলে নিজেই ফেরে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নিচের কোনটি সমঘাতি (idempotent) ম্যাট্রিক্সের শর্ত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$A^2 = A$"},{"key":"b","text":"$A^2 = I$"},{"key":"c","text":"$A^2 = O$"},{"key":"d","text":"$A^T = A$"}]$j$::jsonb, 'engine:HM1.1.1.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$নিচের কোনটি সমঘাতি (idempotent) ম্যাট্রিক্সের শর্ত?$j$ and x.source_note = 'engine:HM1.1.1.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সমঘাতি: বর্গ করলে নিজেই ফেরে।

অন্যগুলো কেন নয়:
- **খ:** $A^2 = I$ হলো অভেদঘাতি।
- **গ:** $A^k = O$ হলো শূন্যঘাতি।
- **ঘ:** $A^T = A$ হলো প্রতিসম।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.q002', pg_temp.tid('hmath1', 1, 1), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.1.q002","topic":"1","level":1,"stems":["$\\begin{pmatrix} 0 & 1 \\\\ 1 & 0 \\end{pmatrix}$ ম্যাট্রিক্সটি —"],"options":["অভেদঘাতি","সমঘাতি","শূন্যঘাতি","স্কেলার"],"answer":0,"why_wrong":{"1":"$A^2 = I \\ne A$।","2":"কোনো ঘাতেই $O$ হয় না।","3":"কর্ণের বাইরে অশূন্য ভুক্তি আছে।"},"explanation":["$A^2 = I$ → অভেদঘাতি।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ ম্যাট্রিক্সটি —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শূন্যঘাতি"},{"key":"b","text":"অভেদঘাতি"},{"key":"c","text":"স্কেলার"},{"key":"d","text":"সমঘাতি"}]$j$::jsonb, 'engine:HM1.1.1.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ ম্যাট্রিক্সটি —$j$ and x.source_note = 'engine:HM1.1.1.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$A^2 = I$ → অভেদঘাতি।

অন্যগুলো কেন নয়:
- **ক:** কোনো ঘাতেই $O$ হয় না।
- **গ:** কর্ণের বাইরে অশূন্য ভুক্তি আছে।
- **ঘ:** $A^2 = I \ne A$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.q003', pg_temp.tid('hmath1', 1, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.1.q003","topic":"1","level":2,"stems":["কোন উক্তিটি সঠিক?"],"options":["প্রত্যেক একক ম্যাট্রিক্স একটি স্কেলার ম্যাট্রিক্স","প্রত্যেক স্কেলার ম্যাট্রিক্স একটি একক ম্যাট্রিক্স","প্রত্যেক কর্ণ ম্যাট্রিক্স একটি স্কেলার ম্যাট্রিক্স","শূন্য ম্যাট্রিক্স বর্গ হতেই হবে"],"answer":0,"why_wrong":{"1":"$3I$ স্কেলার কিন্তু একক না।","2":"কর্ণের ভুক্তি সমান না হলে স্কেলার না।","3":"$2\\times3$ শূন্য ম্যাট্রিক্সও হয়।"},"explanation":["একক = কর্ণে সব 1, তাই স্কেলার ($k = 1$)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন উক্তিটি সঠিক?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"প্রত্যেক একক ম্যাট্রিক্স একটি স্কেলার ম্যাট্রিক্স"},{"key":"b","text":"প্রত্যেক স্কেলার ম্যাট্রিক্স একটি একক ম্যাট্রিক্স"},{"key":"c","text":"শূন্য ম্যাট্রিক্স বর্গ হতেই হবে"},{"key":"d","text":"প্রত্যেক কর্ণ ম্যাট্রিক্স একটি স্কেলার ম্যাট্রিক্স"}]$j$::jsonb, 'engine:HM1.1.1.q003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$কোন উক্তিটি সঠিক?$j$ and x.source_note = 'engine:HM1.1.1.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$একক = কর্ণে সব 1, তাই স্কেলার ($k = 1$)।

অন্যগুলো কেন নয়:
- **খ:** $3I$ স্কেলার কিন্তু একক না।
- **গ:** $2\times3$ শূন্য ম্যাট্রিক্সও হয়।
- **ঘ:** কর্ণের ভুক্তি সমান না হলে স্কেলার না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.1.q004', pg_temp.tid('hmath1', 1, 1), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.1.q004","topic":"1","level":2,"stems":["$A$ একটি শূন্যঘাতি ম্যাট্রিক্স হলে $|A|$ এর মান —"],"options":["0","1","−1","নির্ণয় করা যায় না"],"answer":0,"why_wrong":{"1":"$|A|^k = |A^k| = 0$, তাই $|A| = 0$।","2":"−1 হলে কোনো ঘাতেই 0 হতো না।","3":"নির্ণায়কের ধর্ম থেকেই বের হয়।"},"explanation":["$A^k = O$ → $|A|^k = 0$ → $|A| = 0$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি শূন্যঘাতি ম্যাট্রিক্স হলে $|A|$ এর মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"নির্ণয় করা যায় না"},{"key":"c","text":"0"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.1.1.q004', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 1) and not exists (select 1 from questions x where x.body = $j$$A$ একটি শূন্যঘাতি ম্যাট্রিক্স হলে $|A|$ এর মান —$j$ and x.source_note = 'engine:HM1.1.1.q004') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$A^k = O$ → $|A|^k = 0$ → $|A| = 0$।

অন্যগুলো কেন নয়:
- **ক:** −1 হলে কোনো ঘাতেই 0 হতো না।
- **খ:** নির্ণায়কের ধর্ম থেকেই বের হয়।
- **ঘ:** $|A|^k = |A^k| = 0$, তাই $|A| = 0$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.2.t001', pg_temp.tid('hmath1', 1, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.2.t001","topic":"2","level":1,"vars":{"x":{"int":[-3,8]},"y":{"int":[-3,8]}},"derived":{"p":"x+y","q":"x-y"},"constraints":["x != y","y != 0"],"variants":[{"stems":["$\\begin{pmatrix} x+y & 2 \\\\ 5 & x-y \\end{pmatrix} = \\begin{pmatrix} {p} & 2 \\\\ 5 & {q} \\end{pmatrix}$ হলে $x$ = ?"],"answer":"x","format":"int","distractors":[{"expr":"y","why":"এটা $y$ এর মান।"},{"expr":"p","why":"$x + y = {p}$, $x$ একা নয়।"},{"expr":"(p-q)/2","why":"দুটো সমীকরণ যোগ করলে $2x$ আসে, বিয়োগ করলে $2y$।"}],"solution":["অনুরূপ ভুক্তি সমান: $x + y = {p}$, $x - y = {q}$।","যোগ: $2x = {=p+q}$ → $x = {x}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} 3 & 2 \\ 5 & 9 \end{pmatrix}$ হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"−3"},{"key":"c","text":"6"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:HM1.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} 3 & 2 \\ 5 & 9 \end{pmatrix}$ হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$অনুরূপ ভুক্তি সমান: $x + y = 3$, $x - y = 9$।
যোগ: $2x = 12$ → $x = 6$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা $y$ এর মান।
- **ঘ:** $x + y = 3$, $x$ একা নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} 6 & 2 \\ 5 & 2 \end{pmatrix}$ হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"8"},{"key":"b","text":"2"},{"key":"c","text":"6"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} 6 & 2 \\ 5 & 2 \end{pmatrix}$ হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$অনুরূপ ভুক্তি সমান: $x + y = 6$, $x - y = 2$।
যোগ: $2x = 8$ → $x = 4$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** এটা $y$ এর মান।
- **গ:** $x + y = 6$, $x$ একা নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} -3 & 2 \\ 5 & 3 \end{pmatrix}$ হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"0"},{"key":"c","text":"1"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} x+y & 2 \\ 5 & x-y \end{pmatrix} = \begin{pmatrix} -3 & 2 \\ 5 & 3 \end{pmatrix}$ হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.2.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনুরূপ ভুক্তি সমান: $x + y = -3$, $x - y = 3$।
যোগ: $2x = 0$ → $x = 0$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা $y$ এর মান।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.2.t002', pg_temp.tid('hmath1', 1, 2), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.2.t002","topic":"2","level":1,"vars":{"a":{"int":[-4,6]},"b":{"int":[-4,6]},"c":{"int":[-4,6]},"d":{"int":[-4,6]},"k":{"set":[2,3,-2]},"e":{"int":[-3,4]}},"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$, $B = \\begin{pmatrix} {e} & 1 \\\\ 0 & 2 \\end{pmatrix}$ হলে ${k}A - B$ এর (১,১) তম ভুক্তি কত?"],"answer":"k*a-e","format":"int","distractors":[{"expr":"k*(a-e)","why":"শুধু $A$ কে {k} দিয়ে গুণ, $B$ কে নয়।"},{"expr":"k*a+e","why":"বিয়োগ: ${=k*a} - ({e})$।"},{"expr":"a-e","why":"স্কেলার {k} দিয়ে গুণ করতে হবে।"}],"solution":["(১,১) ভুক্তি = ${k} \\times {a} - ({e}) = {=k*a-e}$।"]}],"constraints":["k*a-e != k*(a-e)","e != 0"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 6 & -3 \\ 4 & 1 \end{pmatrix}$, $B = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $2A - B$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"11"},{"key":"c","text":"13"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 6 & -3 \\ 4 & 1 \end{pmatrix}$, $B = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $2A - B$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(১,১) ভুক্তি = $2 \times 6 - (1) = 11$।

অন্যগুলো কেন নয়:
- **ক:** স্কেলার 2 দিয়ে গুণ করতে হবে।
- **গ:** বিয়োগ: $12 - (1)$।
- **ঘ:** শুধু $A$ কে 2 দিয়ে গুণ, $B$ কে নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} -1 & 2 \\ 3 & -2 \end{pmatrix}$, $B = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $3A - B$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−8"},{"key":"c","text":"−6"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} -1 & 2 \\ 3 & -2 \end{pmatrix}$, $B = \begin{pmatrix} 1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $3A - B$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$(১,১) ভুক্তি = $3 \times -1 - (1) = -4$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** শুধু $A$ কে 3 দিয়ে গুণ, $B$ কে নয়।
- **ঘ:** বিয়োগ: $-3 - (1)$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$, $B = \begin{pmatrix} -1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $-2A - B$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−8"},{"key":"b","text":"−5"},{"key":"c","text":"4"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM1.1.2.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 0 \\ 4 & 5 \end{pmatrix}$, $B = \begin{pmatrix} -1 & 1 \\ 0 & 2 \end{pmatrix}$ হলে $-2A - B$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.2.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$(১,১) ভুক্তি = $-2 \times 3 - (-1) = -5$।

অন্যগুলো কেন নয়:
- **ক:** শুধু $A$ কে −2 দিয়ে গুণ, $B$ কে নয়।
- **গ:** স্কেলার −2 দিয়ে গুণ করতে হবে।
- **ঘ:** বিয়োগ: $-6 - (-1)$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.2.q001', pg_temp.tid('hmath1', 1, 2), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.2.q001","topic":"2","level":1,"stems":["কোন দুটি ম্যাট্রিক্স যোগ করা যায়?"],"options":["একই ক্রমের যেকোনো দুটি","সমান ভুক্তিসংখ্যার যেকোনো দুটি","যেকোনো দুটি বর্গ ম্যাট্রিক্স","প্রথমটির কলাম = দ্বিতীয়টির সারি হলে"],"answer":0,"why_wrong":{"1":"$2\\times3$ ও $3\\times2$ এর ভুক্তি সমান, তবু যোগ হয় না।","2":"$2\\times2$ আর $3\\times3$ যোগ হয় না।","3":"এটা গুণনের শর্ত।"},"explanation":["যোগ/বিয়োগে ক্রম হুবহু এক হতে হবে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোন দুটি ম্যাট্রিক্স যোগ করা যায়?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"সমান ভুক্তিসংখ্যার যেকোনো দুটি"},{"key":"b","text":"প্রথমটির কলাম = দ্বিতীয়টির সারি হলে"},{"key":"c","text":"একই ক্রমের যেকোনো দুটি"},{"key":"d","text":"যেকোনো দুটি বর্গ ম্যাট্রিক্স"}]$j$::jsonb, 'engine:HM1.1.2.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 2) and not exists (select 1 from questions x where x.body = $j$কোন দুটি ম্যাট্রিক্স যোগ করা যায়?$j$ and x.source_note = 'engine:HM1.1.2.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$যোগ/বিয়োগে ক্রম হুবহু এক হতে হবে।

অন্যগুলো কেন নয়:
- **ক:** $2\times3$ ও $3\times2$ এর ভুক্তি সমান, তবু যোগ হয় না।
- **খ:** এটা গুণনের শর্ত।
- **ঘ:** $2\times2$ আর $3\times3$ যোগ হয় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.3.t001', pg_temp.tid('hmath1', 1, 3), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.3.t001","topic":"3","level":1,"vars":{"m":{"int":[1,4]},"n":{"int":[1,4]},"p":{"int":[1,4]}},"constraints":["m != p"],"variants":[{"stems":["$A$ এর ক্রম ${m} \\times {n}$ এবং $B$ এর ক্রম ${n} \\times {p}$ হলে $AB$ এর ক্রম কত?"],"answer_text":"${m} \\times {p}$","distractors":[{"text":"${n} \\times {n}$","why":"ভেতরের সংখ্যা মিলে যায়, উত্তরের ক্রম বাইরের দুটো।"},{"text":"${p} \\times {m}$","why":"ক্রম: $A$-এর সারি × $B$-এর কলাম।"},{"text":"গুণ সম্ভব নয়","why":"$A$-এর কলাম ({n}) = $B$-এর সারি ({n}), তাই সম্ভব।"}],"solution":["$(m\\times n)(n\\times p) = m\\times p$।","উত্তর ${m} \\times {p}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ এর ক্রম $4 \times 1$ এবং $B$ এর ক্রম $1 \times 3$ হলে $AB$ এর ক্রম কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$1 \\times 1$"},{"key":"b","text":"$4 \\times 3$"},{"key":"c","text":"গুণ সম্ভব নয়"},{"key":"d","text":"$3 \\times 4$"}]$j$::jsonb, 'engine:HM1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A$ এর ক্রম $4 \times 1$ এবং $B$ এর ক্রম $1 \times 3$ হলে $AB$ এর ক্রম কত?$j$ and x.source_note = 'engine:HM1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$(m\times n)(n\times p) = m\times p$।
উত্তর $4 \times 3$।

অন্যগুলো কেন নয়:
- **ক:** ভেতরের সংখ্যা মিলে যায়, উত্তরের ক্রম বাইরের দুটো।
- **গ:** $A$-এর কলাম (1) = $B$-এর সারি (1), তাই সম্ভব।
- **ঘ:** ক্রম: $A$-এর সারি × $B$-এর কলাম।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ এর ক্রম $1 \times 1$ এবং $B$ এর ক্রম $1 \times 2$ হলে $AB$ এর ক্রম কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2 \\times 1$"},{"key":"b","text":"$1 \\times 1$"},{"key":"c","text":"গুণ সম্ভব নয়"},{"key":"d","text":"$1 \\times 2$"}]$j$::jsonb, 'engine:HM1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A$ এর ক্রম $1 \times 1$ এবং $B$ এর ক্রম $1 \times 2$ হলে $AB$ এর ক্রম কত?$j$ and x.source_note = 'engine:HM1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$(m\times n)(n\times p) = m\times p$।
উত্তর $1 \times 2$।

অন্যগুলো কেন নয়:
- **ক:** ক্রম: $A$-এর সারি × $B$-এর কলাম।
- **খ:** ভেতরের সংখ্যা মিলে যায়, উত্তরের ক্রম বাইরের দুটো।
- **গ:** $A$-এর কলাম (1) = $B$-এর সারি (1), তাই সম্ভব।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ এর ক্রম $4 \times 1$ এবং $B$ এর ক্রম $1 \times 2$ হলে $AB$ এর ক্রম কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$2 \\times 4$"},{"key":"b","text":"গুণ সম্ভব নয়"},{"key":"c","text":"$1 \\times 1$"},{"key":"d","text":"$4 \\times 2$"}]$j$::jsonb, 'engine:HM1.1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A$ এর ক্রম $4 \times 1$ এবং $B$ এর ক্রম $1 \times 2$ হলে $AB$ এর ক্রম কত?$j$ and x.source_note = 'engine:HM1.1.3.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$(m\times n)(n\times p) = m\times p$।
উত্তর $4 \times 2$।

অন্যগুলো কেন নয়:
- **ক:** ক্রম: $A$-এর সারি × $B$-এর কলাম।
- **খ:** $A$-এর কলাম (1) = $B$-এর সারি (1), তাই সম্ভব।
- **গ:** ভেতরের সংখ্যা মিলে যায়, উত্তরের ক্রম বাইরের দুটো।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.3.t002', pg_temp.tid('hmath1', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.3.t002","topic":"3","level":2,"vars":{"a":{"int":[-4,6]},"b":{"int":[-4,6]},"c":{"int":[-4,6]},"d":{"int":[-4,6]},"e":{"int":[-3,4]},"f":{"int":[-3,4]},"g":{"int":[-3,4]},"h":{"int":[-3,4]}},"derived":{"r11":"a*e+b*g","r12":"a*f+b*h","r21":"c*e+d*g"},"constraints":["r11 != r21","r11 != a*e+c*f","r11 != a*e*b*g"],"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ ও $B = \\begin{pmatrix} {e} & {f} \\\\ {g} & {h} \\end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?"],"answer":"r11","format":"int","distractors":[{"expr":"a*e+c*f","why":"$A$-এর ১ম **সারি** × $B$-এর ১ম **কলাম**: ${a}\\cdot{e} + {b}\\cdot{g}$।"},{"expr":"a*e","why":"সারি·কলামে দুটো গুণফলই যোগ করতে হয়।"},{"expr":"r21","why":"এটা (২,১) তম ভুক্তি।"}],"solution":["$(AB)_{11}$ = $A$-এর ১ম সারি · $B$-এর ১ম কলাম।","$= ({a})({e}) + ({b})({g}) = {r11}$।"]},{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ ও $B = \\begin{pmatrix} {e} & {f} \\\\ {g} & {h} \\end{pmatrix}$ হলে $AB$ এর (১,২) তম ভুক্তি কত?"],"answer":"r12","format":"int","distractors":[{"expr":"a*f+b*g","why":"$B$-এর ২য় কলাম হলো ${f}, {h}$।"},{"expr":"c*e+d*g","why":"এটা (২,১) তম ভুক্তি।"},{"expr":"b*f+a*h","why":"সারির ১ম ভুক্তি কলামের ১ম ভুক্তির সাথে গুণ হয়।"}],"solution":["$(AB)_{12}$ = $A$-এর ১ম সারি · $B$-এর ২য় কলাম।","$= ({a})({f}) + ({b})({h}) = {r12}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 2 & 5 \\ -4 & -3 \end{pmatrix}$ ও $B = \begin{pmatrix} -3 & 1 \\ -1 & 2 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−11"},{"key":"b","text":"−6"},{"key":"c","text":"15"},{"key":"d","text":"−10"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 2 & 5 \\ -4 & -3 \end{pmatrix}$ ও $B = \begin{pmatrix} -3 & 1 \\ -1 & 2 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$(AB)_{11}$ = $A$-এর ১ম সারি · $B$-এর ১ম কলাম।
$= (2)(-3) + (5)(-1) = -11$।

অন্যগুলো কেন নয়:
- **খ:** সারি·কলামে দুটো গুণফলই যোগ করতে হয়।
- **গ:** এটা (২,১) তম ভুক্তি।
- **ঘ:** $A$-এর ১ম **সারি** × $B$-এর ১ম **কলাম**: $2\cdot{e} + 5\cdot{g}$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 6 & -4 \\ 3 & 2 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & -2 \\ 2 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−14"},{"key":"c","text":"−6"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 6 & -4 \\ 3 & 2 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & -2 \\ 2 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$(AB)_{11}$ = $A$-এর ১ম সারি · $B$-এর ১ম কলাম।
$= (6)(-1) + (-4)(2) = -14$।

অন্যগুলো কেন নয়:
- **ক:** এটা (২,১) তম ভুক্তি।
- **গ:** সারি·কলামে দুটো গুণফলই যোগ করতে হয়।
- **ঘ:** $A$-এর ১ম **সারি** × $B$-এর ১ম **কলাম**: $6\cdot{e} + -4\cdot{g}$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 2 \\ 3 & 1 \end{pmatrix}$ ও $B = \begin{pmatrix} 4 & 3 \\ 1 & 0 \end{pmatrix}$ হলে $AB$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"11"},{"key":"b","text":"9"},{"key":"c","text":"13"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 2 \\ 3 & 1 \end{pmatrix}$ ও $B = \begin{pmatrix} 4 & 3 \\ 1 & 0 \end{pmatrix}$ হলে $AB$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$(AB)_{12}$ = $A$-এর ১ম সারি · $B$-এর ২য় কলাম।
$= (3)(3) + (2)(0) = 9$।

অন্যগুলো কেন নয়:
- **ক:** $B$-এর ২য় কলাম হলো $3, 0$।
- **গ:** এটা (২,১) তম ভুক্তি।
- **ঘ:** সারির ১ম ভুক্তি কলামের ১ম ভুক্তির সাথে গুণ হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 6 & 1 \\ 4 & 4 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−3"},{"key":"b","text":"−6"},{"key":"c","text":"−2"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 6 & 1 \\ 4 & 4 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & 1 \\ 3 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$(AB)_{11}$ = $A$-এর ১ম সারি · $B$-এর ১ম কলাম।
$= (6)(-1) + (1)(3) = -3$।

অন্যগুলো কেন নয়:
- **খ:** সারি·কলামে দুটো গুণফলই যোগ করতে হয়।
- **গ:** $A$-এর ১ম **সারি** × $B$-এর ১ম **কলাম**: $6\cdot{e} + 1\cdot{g}$।
- **ঘ:** এটা (২,১) তম ভুক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} -3 & -4 \\ 3 & 1 \end{pmatrix}$ ও $B = \begin{pmatrix} 2 & 3 \\ 2 & 3 \end{pmatrix}$ হলে $AB$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−21"},{"key":"b","text":"−42"},{"key":"c","text":"−17"},{"key":"d","text":"8"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} -3 & -4 \\ 3 & 1 \end{pmatrix}$ ও $B = \begin{pmatrix} 2 & 3 \\ 2 & 3 \end{pmatrix}$ হলে $AB$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$(AB)_{12}$ = $A$-এর ১ম সারি · $B$-এর ২য় কলাম।
$= (-3)(3) + (-4)(3) = -21$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** $B$-এর ২য় কলাম হলো $3, 3$।
- **ঘ:** এটা (২,১) তম ভুক্তি।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} -4 & 3 \\ -4 & 6 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & -3 \\ -3 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−14"},{"key":"b","text":"−5"},{"key":"c","text":"4"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.1.3.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} -4 & 3 \\ -4 & 6 \end{pmatrix}$ ও $B = \begin{pmatrix} -1 & -3 \\ -3 & 4 \end{pmatrix}$ হলে $AB$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.3.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$(AB)_{11}$ = $A$-এর ১ম সারি · $B$-এর ১ম কলাম।
$= (-4)(-1) + (3)(-3) = -5$।

অন্যগুলো কেন নয়:
- **ক:** এটা (২,১) তম ভুক্তি।
- **গ:** সারি·কলামে দুটো গুণফলই যোগ করতে হয়।
- **ঘ:** $A$-এর ১ম **সারি** × $B$-এর ১ম **কলাম**: $-4\cdot{e} + 3\cdot{g}$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.3.t003', pg_temp.tid('hmath1', 1, 3), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.3.t003","topic":"3","level":2,"vars":{"a":{"int":[-4,6]},"b":{"int":[-4,6]},"c":{"int":[-4,6]},"d":{"int":[-4,6]}},"derived":{"tr":"a+d","det":"a*d-b*c"},"constraints":["tr != det","tr != 0","b != 0"],"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?"],"answer":"tr","format":"int","distractors":[{"expr":"det","why":"$q = |A|$; $p$ হলো ট্রেস $a + d$।"},{"expr":"-tr","why":"$A^2 - (a+d)A + |A|I = O$ — চিহ্ন খেয়াল করো।"},{"expr":"b+c","why":"ট্রেস = মুখ্য কর্ণের যোগফল।"}],"solution":["২×২ এর জন্য $A^2 - (a+d)A + (ad-bc)I = O$।","$p = {a} + {d} = {tr}$ (আর $q = |A| = {det}$)।"]},{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?"],"answer":"det","format":"int","distractors":[{"expr":"tr","why":"ওটা $p$; $q = ad - bc$।"},{"expr":"a*d+b*c","why":"$|A| = ad - bc$।"},{"expr":"-det","why":"$q = +|A|$।"}],"solution":["$q = |A| = {a}\\times {d} - {b}\\times {c} = {det}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 0 & -3 \\ 1 & 5 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"−5"},{"key":"c","text":"−2"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 0 & -3 \\ 1 & 5 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$২×২ এর জন্য $A^2 - (a+d)A + (ad-bc)I = O$।
$p = 0 + 5 = 5$ (আর $q = |A| = 3$)।

অন্যগুলো কেন নয়:
- **ক:** $q = |A|$; $p$ হলো ট্রেস $a + d$।
- **খ:** $A^2 - (a+d)A + |A|I = O$ — চিহ্ন খেয়াল করো।
- **গ:** ট্রেস = মুখ্য কর্ণের যোগফল।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 1 & 1 \\ 0 & -3 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"−2"},{"key":"d","text":"−3"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 1 & 1 \\ 0 & -3 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$২×২ এর জন্য $A^2 - (a+d)A + (ad-bc)I = O$।
$p = 1 + -3 = -2$ (আর $q = |A| = -3$)।

অন্যগুলো কেন নয়:
- **ক:** $A^2 - (a+d)A + |A|I = O$ — চিহ্ন খেয়াল করো।
- **খ:** ট্রেস = মুখ্য কর্ণের যোগফল।
- **ঘ:** $q = |A|$; $p$ হলো ট্রেস $a + d$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 4 \\ -2 & 4 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−9"},{"key":"c","text":"9"},{"key":"d","text":"28"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 4 \\ -2 & 4 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $p$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$২×২ এর জন্য $A^2 - (a+d)A + (ad-bc)I = O$।
$p = 5 + 4 = 9$ (আর $q = |A| = 28$)।

অন্যগুলো কেন নয়:
- **ক:** ট্রেস = মুখ্য কর্ণের যোগফল।
- **খ:** $A^2 - (a+d)A + |A|I = O$ — চিহ্ন খেয়াল করো।
- **ঘ:** $q = |A|$; $p$ হলো ট্রেস $a + d$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 1 \\ -1 & -2 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−11"},{"key":"b","text":"3"},{"key":"c","text":"−9"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 1 \\ -1 & -2 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$q = |A| = 5\times -2 - 1\times -1 = -9$।

অন্যগুলো কেন নয়:
- **ক:** $|A| = ad - bc$।
- **খ:** ওটা $p$; $q = ad - bc$।
- **ঘ:** $q = +|A|$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 3 \\ -4 & 1 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"4"},{"key":"b","text":"−9"},{"key":"c","text":"−15"},{"key":"d","text":"15"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 3 \\ -4 & 1 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$q = |A| = 3\times 1 - 3\times -4 = 15$।

অন্যগুলো কেন নয়:
- **ক:** ওটা $p$; $q = ad - bc$।
- **খ:** $|A| = ad - bc$।
- **গ:** $q = +|A|$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 6 & 6 \\ 2 & -4 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−36"},{"key":"b","text":"2"},{"key":"c","text":"−12"},{"key":"d","text":"36"}]$j$::jsonb, 'engine:HM1.1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 6 & 6 \\ 2 & -4 \end{pmatrix}$ এবং $A^2 - pA + qI = O$ হলে $q$ = ?$j$ and x.source_note = 'engine:HM1.1.3.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$q = |A| = 6\times -4 - 6\times 2 = -36$।

অন্যগুলো কেন নয়:
- **খ:** ওটা $p$; $q = ad - bc$।
- **গ:** $|A| = ad - bc$।
- **ঘ:** $q = +|A|$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.3.q001', pg_temp.tid('hmath1', 1, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.3.q001","topic":"3","level":2,"stems":["$A$ ও $B$ একই ক্রমের বর্গ ম্যাট্রিক্স হলে $(A+B)^2$ = ?"],"options":["$A^2 + AB + BA + B^2$","$A^2 + 2AB + B^2$","$A^2 + B^2$","$A^2 + 2BA + B^2$"],"answer":0,"why_wrong":{"1":"$AB \\ne BA$ সাধারণত, তাই $2AB$ লেখা যায় না।","2":"মাঝের পদ বাদ দেওয়া যায় না।","3":"$AB$ আর $BA$ দুটোই থাকে।"},"explanation":["গুণে বিনিময় বিধি খাটে না।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ ও $B$ একই ক্রমের বর্গ ম্যাট্রিক্স হলে $(A+B)^2$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$A^2 + AB + BA + B^2$"},{"key":"b","text":"$A^2 + 2BA + B^2$"},{"key":"c","text":"$A^2 + B^2$"},{"key":"d","text":"$A^2 + 2AB + B^2$"}]$j$::jsonb, 'engine:HM1.1.3.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$A$ ও $B$ একই ক্রমের বর্গ ম্যাট্রিক্স হলে $(A+B)^2$ = ?$j$ and x.source_note = 'engine:HM1.1.3.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$গুণে বিনিময় বিধি খাটে না।

অন্যগুলো কেন নয়:
- **খ:** $AB$ আর $BA$ দুটোই থাকে।
- **গ:** মাঝের পদ বাদ দেওয়া যায় না।
- **ঘ:** $AB \ne BA$ সাধারণত, তাই $2AB$ লেখা যায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.3.q002', pg_temp.tid('hmath1', 1, 3), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.3.q002","topic":"3","level":2,"stems":["$AB = O$ হলে কোনটি অবশ্যই সত্য?"],"options":["$A$ ও $B$ এর কোনোটাই শূন্য না-ও হতে পারে","$A = O$","$B = O$","$A = O$ অথবা $B = O$"],"answer":0,"why_wrong":{"1":"যেমন $\\begin{pmatrix} 1 & 0 \\\\ 0 & 0 \\end{pmatrix}\\begin{pmatrix} 0 & 0 \\\\ 0 & 1 \\end{pmatrix} = O$।","2":"একই কারণে।","3":"সংখ্যার নিয়ম ম্যাট্রিক্সে খাটে না।"},"explanation":["দুটো অশূন্য ম্যাট্রিক্সের গুণফলও শূন্য হতে পারে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$AB = O$ হলে কোনটি অবশ্যই সত্য?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$A$ ও $B$ এর কোনোটাই শূন্য না-ও হতে পারে"},{"key":"b","text":"$A = O$"},{"key":"c","text":"$A = O$ অথবা $B = O$"},{"key":"d","text":"$B = O$"}]$j$::jsonb, 'engine:HM1.1.3.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 3) and not exists (select 1 from questions x where x.body = $j$$AB = O$ হলে কোনটি অবশ্যই সত্য?$j$ and x.source_note = 'engine:HM1.1.3.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$দুটো অশূন্য ম্যাট্রিক্সের গুণফলও শূন্য হতে পারে।

অন্যগুলো কেন নয়:
- **খ:** যেমন $\begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}\begin{pmatrix} 0 & 0 \\ 0 & 1 \end{pmatrix} = O$।
- **গ:** সংখ্যার নিয়ম ম্যাট্রিক্সে খাটে না।
- **ঘ:** একই কারণে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.4.t001', pg_temp.tid('hmath1', 1, 4), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.4.t001","topic":"4","level":1,"vars":{"p":{"int":[-4,6]},"q":{"int":[-4,6]},"s":{"int":[-3,3]}},"constraints":["p-s != 0","q != p","s != 0"],"variants":[{"stems":["$\\begin{pmatrix} 2 & x {signed(s)} \\\\ {p} & 7 \\end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?"],"answer":"p-s","format":"int","distractors":[{"expr":"p+s","why":"$x + ({s}) = {p}$ থেকে $x = {p} - ({s})$।"},{"expr":"-p-s","why":"প্রতিসম: $a_{12} = a_{21}$, বিপরীত চিহ্ন নয়।"},{"expr":"p","why":"$x$ এর সাথে {s} যোগ আছে।"}],"solution":["প্রতিসম: $a_{12} = a_{21}$।","$x {signed(s)} = {p}$ → $x = {=p-s}$।"]},{"stems":["$\\begin{pmatrix} 0 & x {signed(s)} \\\\ {p} & 0 \\end{pmatrix}$ বিপ্রতিসম ম্যাট্রিক্স হলে $x$ = ?"],"answer":"-p-s","format":"int","distractors":[{"expr":"p-s","why":"বিপ্রতিসম: $a_{12} = -a_{21}$।"},{"expr":"p+s","why":"$x + ({s}) = -({p})$।"},{"expr":"-p","why":"{s} সরাতে ভুলো না।"}],"solution":["বিপ্রতিসম: $a_{12} = -a_{21}$।","$x {signed(s)} = {=-p}$ → $x = {=-p-s}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 2 & x + 2 \\ 5 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"5"},{"key":"c","text":"3"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 2 & x + 2 \\ 5 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিসম: $a_{12} = a_{21}$।
$x + 2 = 5$ → $x = 3$।

অন্যগুলো কেন নয়:
- **ক:** $x + (2) = 5$ থেকে $x = 5 - (2)$।
- **খ:** $x$ এর সাথে 2 যোগ আছে।
- **ঘ:** প্রতিসম: $a_{12} = a_{21}$, বিপরীত চিহ্ন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 0 & x - 3 \\ -4 & 0 \end{pmatrix}$ বিপ্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"−1"},{"key":"c","text":"4"},{"key":"d","text":"−7"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 0 & x - 3 \\ -4 & 0 \end{pmatrix}$ বিপ্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপ্রতিসম: $a_{12} = -a_{21}$।
$x - 3 = 4$ → $x = 7$।

অন্যগুলো কেন নয়:
- **খ:** বিপ্রতিসম: $a_{12} = -a_{21}$।
- **গ:** −3 সরাতে ভুলো না।
- **ঘ:** $x + (-3) = -(-4)$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 2 & x + 1 \\ 4 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"4"},{"key":"c","text":"3"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 2 & x + 1 \\ 4 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রতিসম: $a_{12} = a_{21}$।
$x + 1 = 4$ → $x = 3$।

অন্যগুলো কেন নয়:
- **ক:** $x + (1) = 4$ থেকে $x = 4 - (1)$।
- **খ:** $x$ এর সাথে 1 যোগ আছে।
- **ঘ:** প্রতিসম: $a_{12} = a_{21}$, বিপরীত চিহ্ন নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 0 & x + 3 \\ -2 & 0 \end{pmatrix}$ বিপ্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 0 & x + 3 \\ -2 & 0 \end{pmatrix}$ বিপ্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$বিপ্রতিসম: $a_{12} = -a_{21}$।
$x + 3 = 2$ → $x = -1$।

অন্যগুলো কেন নয়:
- **খ:** $x + (3) = -(-2)$।
- **গ:** 3 সরাতে ভুলো না।
- **ঘ:** বিপ্রতিসম: $a_{12} = -a_{21}$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 2 & x + 3 \\ 1 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"1"},{"key":"c","text":"−4"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 2 & x + 3 \\ 1 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিসম: $a_{12} = a_{21}$।
$x + 3 = 1$ → $x = -2$।

অন্যগুলো কেন নয়:
- **খ:** $x$ এর সাথে 3 যোগ আছে।
- **গ:** প্রতিসম: $a_{12} = a_{21}$, বিপরীত চিহ্ন নয়।
- **ঘ:** $x + (3) = 1$ থেকে $x = 1 - (3)$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 2 & x + 2 \\ 0 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"−4"},{"key":"c","text":"0"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.1.4.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 2 & x + 2 \\ 0 & 7 \end{pmatrix}$ প্রতিসম ম্যাট্রিক্স হলে $x$ = ?$j$ and x.source_note = 'engine:HM1.1.4.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$প্রতিসম: $a_{12} = a_{21}$।
$x + 2 = 0$ → $x = -2$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** $x$ এর সাথে 2 যোগ আছে।
- **ঘ:** $x + (2) = 0$ থেকে $x = 0 - (2)$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.4.q001', pg_temp.tid('hmath1', 1, 4), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.4.q001","topic":"4","level":1,"stems":["$(AB)^T$ = ?"],"options":["$B^TA^T$","$A^TB^T$","$AB$","$BA$"],"answer":0,"why_wrong":{"1":"ক্রম উল্টে যায়।","2":"ট্রান্সপোজ নিতে হবে।","3":"ট্রান্সপোজ ছাড়া শুধু ক্রম উল্টানো নয়।"},"explanation":["$(AB)^T = B^TA^T$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(AB)^T$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$B^TA^T$"},{"key":"b","text":"$AB$"},{"key":"c","text":"$BA$"},{"key":"d","text":"$A^TB^T$"}]$j$::jsonb, 'engine:HM1.1.4.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$$(AB)^T$ = ?$j$ and x.source_note = 'engine:HM1.1.4.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$(AB)^T = B^TA^T$।

অন্যগুলো কেন নয়:
- **খ:** ট্রান্সপোজ নিতে হবে।
- **গ:** ট্রান্সপোজ ছাড়া শুধু ক্রম উল্টানো নয়।
- **ঘ:** ক্রম উল্টে যায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.4.q002', pg_temp.tid('hmath1', 1, 4), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.4.q002","topic":"4","level":1,"stems":["বিপ্রতিসম ম্যাট্রিক্সের মুখ্য কর্ণের ভুক্তিগুলো —"],"options":["সবগুলো 0","সবগুলো 1","সমান কিন্তু অশূন্য","যেকোনো মান"],"answer":0,"why_wrong":{"1":"$a_{ii} = -a_{ii}$ → $a_{ii} = 0$।","2":"একই কারণে 0।","3":"শর্তই 0 বাধ্য করে।"},"explanation":["$a_{ii} = -a_{ii}$ → $2a_{ii} = 0$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিপ্রতিসম ম্যাট্রিক্সের মুখ্য কর্ণের ভুক্তিগুলো —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"সবগুলো 1"},{"key":"b","text":"সবগুলো 0"},{"key":"c","text":"যেকোনো মান"},{"key":"d","text":"সমান কিন্তু অশূন্য"}]$j$::jsonb, 'engine:HM1.1.4.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$বিপ্রতিসম ম্যাট্রিক্সের মুখ্য কর্ণের ভুক্তিগুলো —$j$ and x.source_note = 'engine:HM1.1.4.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$a_{ii} = -a_{ii}$ → $2a_{ii} = 0$।

অন্যগুলো কেন নয়:
- **ক:** $a_{ii} = -a_{ii}$ → $a_{ii} = 0$।
- **গ:** শর্তই 0 বাধ্য করে।
- **ঘ:** একই কারণে 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.4.q003', pg_temp.tid('hmath1', 1, 4), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.4.q003","topic":"4","level":2,"stems":["যেকোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য কোনটি সবসময় প্রতিসম?"],"options":["$A + A^T$","$A - A^T$","$A^2$","$2A$"],"answer":0,"why_wrong":{"1":"$A - A^T$ বিপ্রতিসম।","2":"$A^2$ সাধারণত প্রতিসম নয়।","3":"$A$ প্রতিসম না হলে $2A$-ও না।"},"explanation":["$(A + A^T)^T = A^T + A$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$যেকোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য কোনটি সবসময় প্রতিসম?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$A^2$"},{"key":"b","text":"$A - A^T$"},{"key":"c","text":"$2A$"},{"key":"d","text":"$A + A^T$"}]$j$::jsonb, 'engine:HM1.1.4.q003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 4) and not exists (select 1 from questions x where x.body = $j$যেকোনো বর্গ ম্যাট্রিক্স $A$ এর জন্য কোনটি সবসময় প্রতিসম?$j$ and x.source_note = 'engine:HM1.1.4.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$(A + A^T)^T = A^T + A$।

অন্যগুলো কেন নয়:
- **ক:** $A^2$ সাধারণত প্রতিসম নয়।
- **খ:** $A - A^T$ বিপ্রতিসম।
- **গ:** $A$ প্রতিসম না হলে $2A$-ও না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.5.t001', pg_temp.tid('hmath1', 1, 5), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.5.t001","topic":"5","level":1,"vars":{"a":{"int":[-4,6]},"b":{"int":[-4,6]},"c":{"int":[-4,6]},"d":{"int":[-4,6]}},"derived":{"det":"a*d-b*c"},"constraints":["b*c != 0","det != a*d+b*c"],"variants":[{"stems":["$\\begin{vmatrix} {a} & {b} \\\\ {c} & {d} \\end{vmatrix}$ এর মান কত?"],"answer":"det","format":"int","distractors":[{"expr":"a*d+b*c","why":"মান = $ad - bc$, যোগ নয়।"},{"expr":"b*c-a*d","why":"আগে মুখ্য কর্ণ ($ad$), তারপর বিয়োগ $bc$।"},{"expr":"a*b-c*d","why":"কর্ণ বরাবর গুণ: $ad$ ও $bc$।"}],"solution":["$ad - bc = ({a})({d}) - ({b})({c}) = {det}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 5 & 1 \\ -4 & 2 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"6"},{"key":"b","text":"14"},{"key":"c","text":"13"},{"key":"d","text":"−14"}]$j$::jsonb, 'engine:HM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 5 & 1 \\ -4 & 2 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$ad - bc = (5)(2) - (1)(-4) = 14$।

অন্যগুলো কেন নয়:
- **ক:** মান = $ad - bc$, যোগ নয়।
- **গ:** কর্ণ বরাবর গুণ: $ad$ ও $bc$।
- **ঘ:** আগে মুখ্য কর্ণ ($ad$), তারপর বিয়োগ $bc$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} -4 & 5 \\ -4 & 6 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"−4"},{"key":"c","text":"−8"},{"key":"d","text":"−44"}]$j$::jsonb, 'engine:HM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} -4 & 5 \\ -4 & 6 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$ad - bc = (-4)(6) - (5)(-4) = -4$।

অন্যগুলো কেন নয়:
- **ক:** আগে মুখ্য কর্ণ ($ad$), তারপর বিয়োগ $bc$।
- **গ:** A common slip value — recheck each step.
- **ঘ:** মান = $ad - bc$, যোগ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 4 & 1 \\ -4 & 4 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"20"},{"key":"b","text":"40"},{"key":"c","text":"−20"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 4 & 1 \\ -4 & 4 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$ad - bc = (4)(4) - (1)(-4) = 20$।

অন্যগুলো কেন নয়:
- **খ:** A common slip value — recheck each step.
- **গ:** আগে মুখ্য কর্ণ ($ad$), তারপর বিয়োগ $bc$।
- **ঘ:** মান = $ad - bc$, যোগ নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.5.t002', pg_temp.tid('hmath1', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.5.t002","topic":"5","level":2,"vars":{"a":{"int":[1,6]},"b":{"int":[-6,6]},"c":{"int":[-6,6]}},"derived":{"k":"b*c/a"},"constraints":["isInt(k)","b*c != 0","k != c"],"variants":[{"stems":["$\\begin{pmatrix} {a} & {b} \\\\ {c} & k \\end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?"],"answer":"k","format":"int","distractors":[{"expr":"-k","why":"${a}k - ({b})({c}) = 0$ → $k = {=b*c}/{a}$।"},{"expr":"b*c","why":"$a$ দিয়ে ভাগ করতে ভুলো না।"},{"expr":"a*b*c","why":"ব্যতিক্রমী মানে $|A| = 0$।"}],"solution":["ব্যতিক্রমী → $|A| = 0$।","${a}k - ({=b*c}) = 0$ → $k = {k}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 3 & 2 \\ 3 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"18"},{"key":"c","text":"−2"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 3 & 2 \\ 3 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$ and x.source_note = 'engine:HM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ব্যতিক্রমী → $|A| = 0$।
$3k - (6) = 0$ → $k = 2$।

অন্যগুলো কেন নয়:
- **ক:** $a$ দিয়ে ভাগ করতে ভুলো না।
- **খ:** ব্যতিক্রমী মানে $|A| = 0$।
- **গ:** $3k - (2)(3) = 0$ → $k = 6/3$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 1 & 4 \\ -2 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−16"},{"key":"c","text":"8"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 1 & 4 \\ -2 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$ and x.source_note = 'engine:HM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ব্যতিক্রমী → $|A| = 0$।
$1k - (-8) = 0$ → $k = -8$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** $1k - (4)(-2) = 0$ → $k = -8/1$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{pmatrix} 1 & -4 \\ 1 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−8"},{"key":"b","text":"−2"},{"key":"c","text":"4"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM1.1.5.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{pmatrix} 1 & -4 \\ 1 & k \end{pmatrix}$ ব্যতিক্রমী ম্যাট্রিক্স হলে $k$ = ?$j$ and x.source_note = 'engine:HM1.1.5.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$ব্যতিক্রমী → $|A| = 0$।
$1k - (-4) = 0$ → $k = -4$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** $1k - (-4)(1) = 0$ → $k = -4/1$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.5.t003', pg_temp.tid('hmath1', 1, 5), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.5.t003","topic":"5","level":2,"vars":{"a":{"int":[-3,3]},"b":{"int":[-3,3]},"c":{"int":[-3,3]},"d":{"int":[-3,3]},"e":{"int":[-3,3]},"f":{"int":[-3,3]},"g":{"int":[-3,3]},"h":{"int":[-3,3]}},"derived":{"det":"1*(e*h*0+d*0+0)+a*0+(1*(d*h-e*g)) - a*(c*h-e*f*0-e*0+0) + 0","D":"1*(d*h-e*g)-a*(c*h-e*f)+b*(c*g-d*f)"},"constraints":["D != 0","a != 0","b != 0","D != 1*(d*h-e*g)+a*(c*h-e*f)+b*(c*g-d*f)"],"variants":[{"stems":["$\\begin{vmatrix} 1 & {a} & {b} \\\\ {c} & {d} & {e} \\\\ {f} & {g} & {h} \\end{vmatrix}$ এর মান কত?"],"answer":"D","format":"int","distractors":[{"expr":"1*(d*h-e*g)+a*(c*h-e*f)+b*(c*g-d*f)","why":"মাঝের পদের চিহ্ন $-$: $+\\,-\\,+$।"},{"expr":"-D","why":"প্রতিটা ছোট নির্ণায়কে আগে মুখ্য কর্ণ, পরে বিয়োগ।"},{"expr":"d*h-e*g","why":"শুধু প্রথম পদ নয়; তিনটা পদই যোগ করতে হবে।"}],"solution":["প্রথম সারি ধরে: $1(dh - eg) - a(ch - ef) + b(cg - df)$।","$= 1({=d*h-e*g}) - ({a})({=c*h-e*f}) + ({b})({=c*g-d*f}) = {D}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 1 & 3 & -2 \\ -3 & -1 & -1 \\ 2 & 2 & -2 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"12"},{"key":"b","text":"36"},{"key":"c","text":"4"},{"key":"d","text":"−12"}]$j$::jsonb, 'engine:HM1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 1 & 3 & -2 \\ -3 & -1 & -1 \\ 2 & 2 & -2 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথম সারি ধরে: $1(dh - eg) - a(ch - ef) + b(cg - df)$।
$= 1(4) - (3)(8) + (-2)(-4) = -12$।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটা ছোট নির্ণায়কে আগে মুখ্য কর্ণ, পরে বিয়োগ।
- **খ:** মাঝের পদের চিহ্ন $-$: $+\,-\,+$।
- **গ:** শুধু প্রথম পদ নয়; তিনটা পদই যোগ করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 1 & 2 & 1 \\ -3 & -1 & 3 \\ 2 & 0 & 3 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−31"},{"key":"b","text":"−3"},{"key":"c","text":"29"},{"key":"d","text":"−29"}]$j$::jsonb, 'engine:HM1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 1 & 2 & 1 \\ -3 & -1 & 3 \\ 2 & 0 & 3 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$প্রথম সারি ধরে: $1(dh - eg) - a(ch - ef) + b(cg - df)$।
$= 1(-3) - (2)(-15) + (1)(2) = 29$।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পদের চিহ্ন $-$: $+\,-\,+$।
- **খ:** শুধু প্রথম পদ নয়; তিনটা পদই যোগ করতে হবে।
- **ঘ:** প্রতিটা ছোট নির্ণায়কে আগে মুখ্য কর্ণ, পরে বিয়োগ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 1 & 1 & -1 \\ 3 & 1 & -1 \\ -2 & -1 & 2 \end{vmatrix}$ এর মান কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"1"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 1 & 1 & -1 \\ 3 & 1 & -1 \\ -2 & -1 & 2 \end{vmatrix}$ এর মান কত?$j$ and x.source_note = 'engine:HM1.1.5.t003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$প্রথম সারি ধরে: $1(dh - eg) - a(ch - ef) + b(cg - df)$।
$= 1(1) - (1)(4) + (-1)(-1) = -2$।

অন্যগুলো কেন নয়:
- **ক:** মাঝের পদের চিহ্ন $-$: $+\,-\,+$।
- **খ:** শুধু প্রথম পদ নয়; তিনটা পদই যোগ করতে হবে।
- **গ:** প্রতিটা ছোট নির্ণায়কে আগে মুখ্য কর্ণ, পরে বিয়োগ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.5.q001', pg_temp.tid('hmath1', 1, 5), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.5.q001","topic":"5","level":1,"stems":["নির্ণায়ক কোন ম্যাট্রিক্সের ক্ষেত্রে সংজ্ঞায়িত?"],"options":["শুধু বর্গ ম্যাট্রিক্স","যেকোনো ম্যাট্রিক্স","শুধু কর্ণ ম্যাট্রিক্স","শুধু প্রতিসম ম্যাট্রিক্স"],"answer":0,"why_wrong":{"1":"$2\\times3$ ম্যাট্রিক্সের নির্ণায়ক নেই।","2":"কর্ণ ছাড়া অন্য বর্গেরও আছে।","3":"যেকোনো বর্গ ম্যাট্রিক্সেরই আছে।"},"explanation":["নির্ণায়ক = বর্গ ম্যাট্রিক্সের সাথে যুক্ত একটি সংখ্যা।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$নির্ণায়ক কোন ম্যাট্রিক্সের ক্ষেত্রে সংজ্ঞায়িত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"শুধু কর্ণ ম্যাট্রিক্স"},{"key":"b","text":"শুধু প্রতিসম ম্যাট্রিক্স"},{"key":"c","text":"শুধু বর্গ ম্যাট্রিক্স"},{"key":"d","text":"যেকোনো ম্যাট্রিক্স"}]$j$::jsonb, 'engine:HM1.1.5.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 5) and not exists (select 1 from questions x where x.body = $j$নির্ণায়ক কোন ম্যাট্রিক্সের ক্ষেত্রে সংজ্ঞায়িত?$j$ and x.source_note = 'engine:HM1.1.5.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$নির্ণায়ক = বর্গ ম্যাট্রিক্সের সাথে যুক্ত একটি সংখ্যা।

অন্যগুলো কেন নয়:
- **ক:** কর্ণ ছাড়া অন্য বর্গেরও আছে।
- **খ:** যেকোনো বর্গ ম্যাট্রিক্সেরই আছে।
- **ঘ:** $2\times3$ ম্যাট্রিক্সের নির্ণায়ক নেই।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.6.t001', pg_temp.tid('hmath1', 1, 6), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.6.t001","topic":"6","level":2,"vars":{"a":{"int":[-3,4]},"b":{"int":[-3,4]},"c":{"int":[-3,4]},"d":{"int":[-3,4]},"e":{"int":[-3,4]},"f":{"int":[-3,4]}},"derived":{"M":"c*f-d*e"},"constraints":["M != 0","c*f+d*e != M","c*f+d*e != -M"],"variants":[{"stems":["$\\begin{vmatrix} {a} & 1 & {b} \\\\ {c} & 2 & {d} \\\\ {e} & 3 & {f} \\end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?"],"answer":"-M","format":"int","distractors":[{"expr":"M","why":"এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।"},{"expr":"c*f+d*e","why":"২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।"},{"expr":"-(c*f+d*e)","why":"$cf - de$, যোগ নয়।"}],"solution":["সারি ১, কলাম ২ মুছে: $M_{12} = \\begin{vmatrix} {c} & {d} \\\\ {e} & {f} \\end{vmatrix} = {M}$।","$A_{12} = (-1)^{1+2}M_{12} = {=-M}$।"]},{"stems":["$\\begin{vmatrix} {a} & 1 & {b} \\\\ {c} & 2 & {d} \\\\ {e} & 3 & {f} \\end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **অনুরাশি** কত?"],"answer":"M","format":"int","distractors":[{"expr":"-M","why":"এটা সহগুণক; অনুরাশিতে চিহ্ন বসে না।"},{"expr":"c*f+d*e","why":"২×২ নির্ণায়ক = $cf - de$।"},{"expr":"a*f-b*e","why":"সারি ১ আর কলাম ২ মুছতে হবে।"}],"solution":["সারি ১, কলাম ২ মুছে বাকি: $\\begin{vmatrix} {c} & {d} \\\\ {e} & {f} \\end{vmatrix} = {M}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 2 & 1 & 2 \\ 4 & 2 & 1 \\ -3 & 3 & -2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **অনুরাশি** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"−11"},{"key":"c","text":"5"},{"key":"d","text":"−5"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 2 & 1 & 2 \\ 4 & 2 & 1 \\ -3 & 3 & -2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **অনুরাশি** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সারি ১, কলাম ২ মুছে বাকি: $\begin{vmatrix} 4 & 1 \\ -3 & -2 \end{vmatrix} = -5$।

অন্যগুলো কেন নয়:
- **ক:** সারি ১ আর কলাম ২ মুছতে হবে।
- **খ:** ২×২ নির্ণায়ক = $cf - de$।
- **গ:** এটা সহগুণক; অনুরাশিতে চিহ্ন বসে না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 2 & 1 & 1 \\ -1 & 2 & 3 \\ -3 & 3 & 3 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−12"},{"key":"b","text":"−6"},{"key":"c","text":"6"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 2 & 1 & 1 \\ -1 & 2 & 3 \\ -3 & 3 & 3 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} -1 & 3 \\ -3 & 3 \end{vmatrix} = 6$।
$A_{12} = (-1)^{1+2}M_{12} = -6$।

অন্যগুলো কেন নয়:
- **ক:** ২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।
- **গ:** এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।
- **ঘ:** $cf - de$, যোগ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 1 & 1 & 3 \\ 1 & 2 & 4 \\ 3 & 3 & -1 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−11"},{"key":"b","text":"11"},{"key":"c","text":"−13"},{"key":"d","text":"13"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 1 & 1 & 3 \\ 1 & 2 & 4 \\ 3 & 3 & -1 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} 1 & 4 \\ 3 & -1 \end{vmatrix} = -13$।
$A_{12} = (-1)^{1+2}M_{12} = 13$।

অন্যগুলো কেন নয়:
- **ক:** $cf - de$, যোগ নয়।
- **খ:** ২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।
- **গ:** এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 3 & 1 & 4 \\ -3 & 2 & -2 \\ -1 & 3 & -1 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"5"},{"key":"b","text":"1"},{"key":"c","text":"−5"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 3 & 1 & 4 \\ -3 & 2 & -2 \\ -1 & 3 & -1 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} -3 & -2 \\ -1 & -1 \end{vmatrix} = 1$।
$A_{12} = (-1)^{1+2}M_{12} = -1$।

অন্যগুলো কেন নয়:
- **ক:** ২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।
- **খ:** এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।
- **গ:** $cf - de$, যোগ নয়।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 3 & 1 & -2 \\ 4 & 2 & 3 \\ 3 & 3 & -2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−17"},{"key":"b","text":"−1"},{"key":"c","text":"17"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 3 & 1 & -2 \\ 4 & 2 & 3 \\ 3 & 3 & -2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} 4 & 3 \\ 3 & -2 \end{vmatrix} = -17$।
$A_{12} = (-1)^{1+2}M_{12} = 17$।

অন্যগুলো কেন নয়:
- **ক:** এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।
- **খ:** $cf - de$, যোগ নয়।
- **ঘ:** ২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} -2 & 1 & -3 \\ 1 & 2 & 3 \\ 4 & 3 & 2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"−10"},{"key":"c","text":"−14"},{"key":"d","text":"14"}]$j$::jsonb, 'engine:HM1.1.6.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} -2 & 1 & -3 \\ 1 & 2 & 3 \\ 4 & 3 & 2 \end{vmatrix}$ নির্ণায়কে ভুক্তি 1 এর (অবস্থান (১,২)) **সহগুণক** কত?$j$ and x.source_note = 'engine:HM1.1.6.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সারি ১, কলাম ২ মুছে: $M_{12} = \begin{vmatrix} 1 & 3 \\ 4 & 2 \end{vmatrix} = -10$।
$A_{12} = (-1)^{1+2}M_{12} = 10$।

অন্যগুলো কেন নয়:
- **খ:** এটা অনুরাশি; (১,২) অবস্থানে $(-1)^{3} = -1$ গুণ করতে হয়।
- **গ:** $cf - de$, যোগ নয়।
- **ঘ:** ২×২ নির্ণায়ক = মুখ্য কর্ণ − অপর কর্ণ।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.6.q001', pg_temp.tid('hmath1', 1, 6), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.6.q001","topic":"6","level":1,"stems":["$a_{23}$ এর সহগুণক $A_{23}$ ও অনুরাশি $M_{23}$ এর সম্পর্ক —"],"options":["$A_{23} = -M_{23}$","$A_{23} = M_{23}$","$A_{23} = 2M_{23}$","$A_{23} = M_{23}^2$"],"answer":0,"why_wrong":{"1":"$2 + 3 = 5$ বিজোড়, তাই চিহ্ন উল্টায়।","2":"সম্পর্ক শুধু চিহ্নে।","3":"সম্পর্ক শুধু চিহ্নে।"},"explanation":["$A_{ij} = (-1)^{i+j}M_{ij}$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$a_{23}$ এর সহগুণক $A_{23}$ ও অনুরাশি $M_{23}$ এর সম্পর্ক —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$A_{23} = M_{23}^2$"},{"key":"b","text":"$A_{23} = 2M_{23}$"},{"key":"c","text":"$A_{23} = M_{23}$"},{"key":"d","text":"$A_{23} = -M_{23}$"}]$j$::jsonb, 'engine:HM1.1.6.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 6) and not exists (select 1 from questions x where x.body = $j$$a_{23}$ এর সহগুণক $A_{23}$ ও অনুরাশি $M_{23}$ এর সম্পর্ক —$j$ and x.source_note = 'engine:HM1.1.6.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$A_{ij} = (-1)^{i+j}M_{ij}$।

অন্যগুলো কেন নয়:
- **ক:** সম্পর্ক শুধু চিহ্নে।
- **খ:** সম্পর্ক শুধু চিহ্নে।
- **গ:** $2 + 3 = 5$ বিজোড়, তাই চিহ্ন উল্টায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.7.t001', pg_temp.tid('hmath1', 1, 7), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.7.t001","topic":"7","level":2,"vars":{"k":{"set":[2,3,-2]},"n":{"set":[2,3]},"D":{"int":[-5,6]}},"constraints":["D != 0","D != 1"],"variants":[{"stems":["$A$ একটি ${n}\\times {n}$ ম্যাট্রিক্স এবং $|A| = {D}$। $|{k}A|$ = ?"],"answer":"k^n*D","format":"int","distractors":[{"expr":"k*D","why":"প্রতিটা সারি থেকে {k} বের হয়: $k^n$।"},{"expr":"k^2*D*(n==3)+k^3*D*(n==2)","why":"ঘাত = ক্রম $n = {n}$।"},{"expr":"k+D","why":"$|kA| = k^n|A|$।"}],"solution":["$|kA| = k^n|A|$।","$= ({k})^{{n}} \\times ({D}) = {=k^n*D}$।"]},{"stems":["$A$ একটি ${n}\\times {n}$ ম্যাট্রিক্স এবং $|A| = {D}$। $|\\text{adj}\\,A|$ = ?"],"answer":"D^(n-1)","format":"int","distractors":[{"expr":"D","why":"$|\\text{adj}\\,A| = |A|^{n-1}$।"},{"expr":"D^n","why":"ঘাত $n - 1 = {=n-1}$।"},{"expr":"1/D*(n==2)+D^2*(n==3)*0+D*2","why":"$|A|^{n-1}$ সূত্রটা ব্যবহার করো।"}],"solution":["$|\\text{adj}\\,A| = |A|^{n-1} = ({D})^{{=n-1}}$ = {=D^(n-1)}।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 2$। $|\text{adj}\,A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 2$। $|\text{adj}\,A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$|\text{adj}\,A| = |A|^{n-1} = (2)^{1}$ = 2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** A common slip value — recheck each step.
- **গ:** ঘাত $n - 1 = 1$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = -4$। $|-2A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"8"},{"key":"b","text":"−6"},{"key":"c","text":"−16"},{"key":"d","text":"32"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = -4$। $|-2A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|kA| = k^n|A|$।
$= (-2)^{2} \times (-4) = -16$।

অন্যগুলো কেন নয়:
- **ক:** প্রতিটা সারি থেকে −2 বের হয়: $k^n$।
- **খ:** $|kA| = k^n|A|$।
- **ঘ:** ঘাত = ক্রম $n = 2$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 6$। $|\text{adj}\,A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"36"},{"key":"b","text":"3"},{"key":"c","text":"12"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 6$। $|\text{adj}\,A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$|\text{adj}\,A| = |A|^{n-1} = (6)^{1}$ = 6।

অন্যগুলো কেন নয়:
- **ক:** ঘাত $n - 1 = 1$।
- **খ:** A common slip value — recheck each step.
- **গ:** A common slip value — recheck each step.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 5$। $|2A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"7"},{"key":"b","text":"40"},{"key":"c","text":"20"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = 5$। $|2A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|kA| = k^n|A|$।
$= (2)^{2} \times (5) = 20$।

অন্যগুলো কেন নয়:
- **ক:** $|kA| = k^n|A|$।
- **খ:** ঘাত = ক্রম $n = 2$।
- **ঘ:** প্রতিটা সারি থেকে 2 বের হয়: $k^n$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = -5$। $|3A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−45"},{"key":"b","text":"−2"},{"key":"c","text":"−135"},{"key":"d","text":"−15"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $2\times 2$ ম্যাট্রিক্স এবং $|A| = -5$। $|3A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|kA| = k^n|A|$।
$= (3)^{2} \times (-5) = -45$।

অন্যগুলো কেন নয়:
- **খ:** $|kA| = k^n|A|$।
- **গ:** ঘাত = ক্রম $n = 2$।
- **ঘ:** প্রতিটা সারি থেকে 3 বের হয়: $k^n$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A$ একটি $3\times 3$ ম্যাট্রিক্স এবং $|A| = 4$। $|-2A|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−32"},{"key":"b","text":"16"},{"key":"c","text":"−8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.1.7.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$A$ একটি $3\times 3$ ম্যাট্রিক্স এবং $|A| = 4$। $|-2A|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|kA| = k^n|A|$।
$= (-2)^{3} \times (4) = -32$।

অন্যগুলো কেন নয়:
- **খ:** ঘাত = ক্রম $n = 3$।
- **গ:** প্রতিটা সারি থেকে −2 বের হয়: $k^n$।
- **ঘ:** $|kA| = k^n|A|$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.7.q001', pg_temp.tid('hmath1', 1, 7), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.7.q001","topic":"7","level":1,"stems":["কোনো নির্ণায়কের দুটি সারি অদলবদল করলে এর মান —"],"options":["চিহ্ন বদলায়, পরম মান একই থাকে","অপরিবর্তিত থাকে","শূন্য হয়ে যায়","দ্বিগুণ হয়"],"answer":0,"why_wrong":{"1":"অদলবদলে চিহ্ন বদলায়।","2":"দুটো সারি সমান হলে 0 হয়, অদলবদলে নয়।","3":"গুণ হয় না।"},"explanation":["সারি অদলবদল → মান × (−1)।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$কোনো নির্ণায়কের দুটি সারি অদলবদল করলে এর মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"চিহ্ন বদলায়, পরম মান একই থাকে"},{"key":"b","text":"দ্বিগুণ হয়"},{"key":"c","text":"শূন্য হয়ে যায়"},{"key":"d","text":"অপরিবর্তিত থাকে"}]$j$::jsonb, 'engine:HM1.1.7.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$কোনো নির্ণায়কের দুটি সারি অদলবদল করলে এর মান —$j$ and x.source_note = 'engine:HM1.1.7.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$সারি অদলবদল → মান × (−1)।

অন্যগুলো কেন নয়:
- **খ:** গুণ হয় না।
- **গ:** দুটো সারি সমান হলে 0 হয়, অদলবদলে নয়।
- **ঘ:** অদলবদলে চিহ্ন বদলায়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.7.q002', pg_temp.tid('hmath1', 1, 7), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.7.q002","topic":"7","level":2,"stems":["বিজোড় ক্রমের বিপ্রতিসম ম্যাট্রিক্সের নির্ণায়কের মান —"],"options":["0","1","−1","যেকোনো বাস্তব সংখ্যা"],"answer":0,"why_wrong":{"1":"$|A| = |A^T| = |-A| = (-1)^n|A| = -|A|$।","2":"একই কারণে 0।","3":"শর্তটাই 0 বাধ্য করে।"},"explanation":["$|A| = -|A|$ → $|A| = 0$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$বিজোড় ক্রমের বিপ্রতিসম ম্যাট্রিক্সের নির্ণায়কের মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"যেকোনো বাস্তব সংখ্যা"},{"key":"b","text":"1"},{"key":"c","text":"0"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.1.7.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$বিজোড় ক্রমের বিপ্রতিসম ম্যাট্রিক্সের নির্ণায়কের মান —$j$ and x.source_note = 'engine:HM1.1.7.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$|A| = -|A|$ → $|A| = 0$।

অন্যগুলো কেন নয়:
- **ক:** শর্তটাই 0 বাধ্য করে।
- **খ:** $|A| = |A^T| = |-A| = (-1)^n|A| = -|A|$।
- **ঘ:** একই কারণে 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.7.q003', pg_temp.tid('hmath1', 1, 7), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.7.q003","topic":"7","level":2,"stems":["$\\begin{vmatrix} 1 & a & b+c \\\\ 1 & b & c+a \\\\ 1 & c & a+b \\end{vmatrix}$ এর মান —"],"options":["0","$a+b+c$","$abc$","$(a-b)(b-c)(c-a)$"],"answer":0,"why_wrong":{"1":"$C_2 + C_3$ করলে সব $a+b+c$ → $C_1$ এর সমানুপাতিক → 0।","2":"একই কারণে 0।","3":"সমানুপাতিক কলাম থাকলে মান 0।"},"explanation":["$C_3 \\to C_3 + C_2$: কলাম ৩ = $(a+b+c)\\times C_1$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$\begin{vmatrix} 1 & a & b+c \\ 1 & b & c+a \\ 1 & c & a+b \end{vmatrix}$ এর মান —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$a+b+c$"},{"key":"b","text":"$(a-b)(b-c)(c-a)$"},{"key":"c","text":"0"},{"key":"d","text":"$abc$"}]$j$::jsonb, 'engine:HM1.1.7.q003', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$\begin{vmatrix} 1 & a & b+c \\ 1 & b & c+a \\ 1 & c & a+b \end{vmatrix}$ এর মান —$j$ and x.source_note = 'engine:HM1.1.7.q003') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$C_3 \to C_3 + C_2$: কলাম ৩ = $(a+b+c)\times C_1$।

অন্যগুলো কেন নয়:
- **ক:** $C_2 + C_3$ করলে সব $a+b+c$ → $C_1$ এর সমানুপাতিক → 0।
- **খ:** সমানুপাতিক কলাম থাকলে মান 0।
- **ঘ:** একই কারণে 0।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.7.t002', pg_temp.tid('hmath1', 1, 7), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.7.t002","topic":"7","level":2,"vars":{"p":{"int":[-4,5]},"q":{"int":[-4,5]}},"constraints":["p != 0","q != 0","p != q"],"variants":[{"stems":["$|A| = {p}$ ও $|B| = {q}$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?"],"answer":"p*q","format":"int","distractors":[{"expr":"p+q","why":"$|AB| = |A||B|$, যোগ নয়।"},{"expr":"-p*q","why":"চিহ্ন বদলায় না।"},{"expr":"p^2*q","why":"$|AB| = |A|\\cdot|B|$।"}],"solution":["$|AB| = |A||B| = ({p})({q}) = {=p*q}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = -2$ ও $|B| = -4$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−16"},{"key":"b","text":"8"},{"key":"c","text":"−6"},{"key":"d","text":"−8"}]$j$::jsonb, 'engine:HM1.1.7.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$|A| = -2$ ও $|B| = -4$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|AB| = |A||B| = (-2)(-4) = 8$।

অন্যগুলো কেন নয়:
- **ক:** $|AB| = |A|\cdot|B|$।
- **গ:** $|AB| = |A||B|$, যোগ নয়।
- **ঘ:** চিহ্ন বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = 4$ ও $|B| = -1$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−16"},{"key":"b","text":"3"},{"key":"c","text":"4"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:HM1.1.7.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$|A| = 4$ ও $|B| = -1$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$|AB| = |A||B| = (4)(-1) = -4$।

অন্যগুলো কেন নয়:
- **ক:** $|AB| = |A|\cdot|B|$।
- **খ:** $|AB| = |A||B|$, যোগ নয়।
- **গ:** চিহ্ন বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = 4$ ও $|B| = -3$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−48"},{"key":"b","text":"−12"},{"key":"c","text":"12"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.1.7.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 7) and not exists (select 1 from questions x where x.body = $j$$|A| = 4$ ও $|B| = -3$ ($A, B$ একই ক্রমের বর্গ ম্যাট্রিক্স) হলে $|AB|$ = ?$j$ and x.source_note = 'engine:HM1.1.7.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|AB| = |A||B| = (4)(-3) = -12$।

অন্যগুলো কেন নয়:
- **ক:** $|AB| = |A|\cdot|B|$।
- **গ:** চিহ্ন বদলায় না।
- **ঘ:** $|AB| = |A||B|$, যোগ নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.8.t001', pg_temp.tid('hmath1', 1, 8), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.8.t001","topic":"8","level":2,"vars":{"a":{"int":[-4,6]},"b":{"int":[-4,6]},"c":{"int":[-4,6]},"d":{"int":[-4,6]}},"derived":{"det":"a*d-b*c"},"constraints":["det == 1 || det == -1 || det == 2 || det == -2","b != 0","c != 0","a != d"],"variants":[{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ হলে $A^{-1}$ এর (১,১) তম ভুক্তি কত?"],"answer":"d/det","format":"frac","distractors":[{"expr":"a/det","why":"বিপরীতে কর্ণের ভুক্তি অদলবদল হয়: (১,১)-এ আসে $d$।"},{"expr":"d","why":"$|A| = {det}$ দিয়ে ভাগ করতে হবে।"},{"expr":"-d/det","why":"কর্ণের ভুক্তির চিহ্ন বদলায় না।"}],"solution":["$A^{-1} = \\frac{1}{ad-bc}\\begin{pmatrix} d & -b \\\\ -c & a \\end{pmatrix}$, $|A| = {det}$।","(১,১) ভুক্তি = ${d}/{det}$ = {=d/det|frac}।"]},{"stems":["$A = \\begin{pmatrix} {a} & {b} \\\\ {c} & {d} \\end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?"],"answer":"-b/det","format":"frac","distractors":[{"expr":"b/det","why":"অন্য দুটো ভুক্তির চিহ্ন উল্টাতে হয়: $-b$।"},{"expr":"-c/det","why":"(১,২)-এ $-b$, (২,১)-এ $-c$।"},{"expr":"-b","why":"$|A|$ দিয়ে ভাগ করো।"}],"solution":["$A^{-1} = \\frac{1}{{det}}\\begin{pmatrix} {d} & {=-b} \\\\ {=-c} & {a} \\end{pmatrix}$।","(১,২) = {=-b/det|frac}।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 1 & 1 \\ -3 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$-\\frac{1}{4}$"},{"key":"b","text":"−1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 1 & 1 \\ -3 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$A^{-1} = \frac{1}{ad-bc}\begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$, $|A| = 2$।
(১,১) ভুক্তি = $-1/2$ = $-\frac{1}{2}$।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** $|A| = 2$ দিয়ে ভাগ করতে হবে।
- **ঘ:** বিপরীতে কর্ণের ভুক্তি অদলবদল হয়: (১,১)-এ আসে $d$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 5 & 2 \\ -3 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 5 & 2 \\ -3 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$A^{-1} = \frac{1}{1}\begin{pmatrix} -1 & -2 \\ 3 & 5 \end{pmatrix}$।
(১,২) = −2।

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **খ:** (১,২)-এ $-b$, (২,১)-এ $-c$।
- **গ:** অন্য দুটো ভুক্তির চিহ্ন উল্টাতে হয়: $-b$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} -1 & -2 \\ -2 & -2 \end{pmatrix}$ হলে $A^{-1}$ এর (১,১) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"−1"},{"key":"c","text":"$\\frac{1}{2}$"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} -1 & -2 \\ -2 & -2 \end{pmatrix}$ হলে $A^{-1}$ এর (১,১) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$A^{-1} = \frac{1}{ad-bc}\begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$, $|A| = -2$।
(১,১) ভুক্তি = $-2/-2$ = 1।

অন্যগুলো কেন নয়:
- **খ:** কর্ণের ভুক্তির চিহ্ন বদলায় না।
- **গ:** বিপরীতে কর্ণের ভুক্তি অদলবদল হয়: (১,১)-এ আসে $d$।
- **ঘ:** $|A| = -2$ দিয়ে ভাগ করতে হবে।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 0 & -2 \\ 1 & 3 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 0 & -2 \\ 1 & 3 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$A^{-1} = \frac{1}{2}\begin{pmatrix} 3 & 2 \\ -1 & 0 \end{pmatrix}$।
(১,২) = 1।

অন্যগুলো কেন নয়:
- **ক:** $|A|$ দিয়ে ভাগ করো।
- **গ:** (১,২)-এ $-b$, (২,১)-এ $-c$।
- **ঘ:** অন্য দুটো ভুক্তির চিহ্ন উল্টাতে হয়: $-b$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 3 & 1 \\ 5 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−1"},{"key":"b","text":"−5"},{"key":"c","text":"−2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 3 & 1 \\ 5 & 2 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$A^{-1} = \frac{1}{1}\begin{pmatrix} 2 & -1 \\ -5 & 3 \end{pmatrix}$।
(১,২) = −1।

অন্যগুলো কেন নয়:
- **খ:** (১,২)-এ $-b$, (২,১)-এ $-c$।
- **গ:** A common slip value — recheck each step.
- **ঘ:** অন্য দুটো ভুক্তির চিহ্ন উল্টাতে হয়: $-b$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A = \begin{pmatrix} 4 & -3 \\ 2 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"3"},{"key":"b","text":"$\\frac{3}{2}$"},{"key":"c","text":"$-\\frac{3}{2}$"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.1.8.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A = \begin{pmatrix} 4 & -3 \\ 2 & -1 \end{pmatrix}$ হলে $A^{-1}$ এর (১,২) তম ভুক্তি কত?$j$ and x.source_note = 'engine:HM1.1.8.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$A^{-1} = \frac{1}{2}\begin{pmatrix} -1 & 3 \\ -2 & 4 \end{pmatrix}$।
(১,২) = $\frac{3}{2}$।

অন্যগুলো কেন নয়:
- **ক:** $|A|$ দিয়ে ভাগ করো।
- **গ:** অন্য দুটো ভুক্তির চিহ্ন উল্টাতে হয়: $-b$।
- **ঘ:** (১,২)-এ $-b$, (২,১)-এ $-c$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.8.t002', pg_temp.tid('hmath1', 1, 8), 'template', 1, 'board', 'bn', $j${"kind":"template","id":"HM1.1.8.t002","topic":"8","level":1,"vars":{"D":{"set":[2,3,4,5,-2,-3,6]}},"variants":[{"stems":["$|A| = {D}$ হলে $|A^{-1}|$ = ?"],"answer":"1/D","format":"frac","distractors":[{"expr":"-D","why":"$|A^{-1}| = 1/|A|$, ঋণাত্মক নয়।"},{"expr":"D","why":"$AA^{-1} = I$ → $|A||A^{-1}| = 1$।"},{"expr":"-1/D","why":"চিহ্ন বদলায় না।"}],"solution":["$|A||A^{-1}| = |I| = 1$ → $|A^{-1}| = 1/{D}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = 6$ হলে $|A^{-1}|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$\\frac{1}{6}$"},{"key":"b","text":"$-\\frac{1}{6}$"},{"key":"c","text":"−6"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.1.8.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$|A| = 6$ হলে $|A^{-1}|$ = ?$j$ and x.source_note = 'engine:HM1.1.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$|A||A^{-1}| = |I| = 1$ → $|A^{-1}| = 1/6$।

অন্যগুলো কেন নয়:
- **খ:** চিহ্ন বদলায় না।
- **গ:** $|A^{-1}| = 1/|A|$, ঋণাত্মক নয়।
- **ঘ:** $AA^{-1} = I$ → $|A||A^{-1}| = 1$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = 4$ হলে $|A^{-1}|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"4"},{"key":"b","text":"$\\frac{1}{4}$"},{"key":"c","text":"−4"},{"key":"d","text":"$-\\frac{1}{4}$"}]$j$::jsonb, 'engine:HM1.1.8.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$|A| = 4$ হলে $|A^{-1}|$ = ?$j$ and x.source_note = 'engine:HM1.1.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$|A||A^{-1}| = |I| = 1$ → $|A^{-1}| = 1/4$।

অন্যগুলো কেন নয়:
- **ক:** $AA^{-1} = I$ → $|A||A^{-1}| = 1$।
- **গ:** $|A^{-1}| = 1/|A|$, ঋণাত্মক নয়।
- **ঘ:** চিহ্ন বদলায় না।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$|A| = 2$ হলে $|A^{-1}|$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"−2"},{"key":"b","text":"2"},{"key":"c","text":"$-\\frac{1}{2}$"},{"key":"d","text":"$\\frac{1}{2}$"}]$j$::jsonb, 'engine:HM1.1.8.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$|A| = 2$ হলে $|A^{-1}|$ = ?$j$ and x.source_note = 'engine:HM1.1.8.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$|A||A^{-1}| = |I| = 1$ → $|A^{-1}| = 1/2$।

অন্যগুলো কেন নয়:
- **ক:** $|A^{-1}| = 1/|A|$, ঋণাত্মক নয়।
- **খ:** $AA^{-1} = I$ → $|A||A^{-1}| = 1$।
- **গ:** চিহ্ন বদলায় না।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.8.q001', pg_temp.tid('hmath1', 1, 8), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.8.q001","topic":"8","level":1,"stems":["$A^{-1}$ এর অস্তিত্বের শর্ত —"],"options":["$|A| \\ne 0$","$|A| = 0$","$A$ প্রতিসম","$A$ কর্ণ ম্যাট্রিক্স"],"answer":0,"why_wrong":{"1":"$|A| = 0$ হলে ভাগ করা যায় না — বিপরীত নেই।","2":"প্রতিসম হওয়া লাগে না।","3":"যেকোনো অব্যতিক্রমী বর্গ ম্যাট্রিক্সের আছে।"},"explanation":["$A^{-1} = \\frac{1}{|A|}\\text{adj}\\,A$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$A^{-1}$ এর অস্তিত্বের শর্ত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$|A| \\ne 0$"},{"key":"b","text":"$A$ কর্ণ ম্যাট্রিক্স"},{"key":"c","text":"$A$ প্রতিসম"},{"key":"d","text":"$|A| = 0$"}]$j$::jsonb, 'engine:HM1.1.8.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$A^{-1}$ এর অস্তিত্বের শর্ত —$j$ and x.source_note = 'engine:HM1.1.8.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$A^{-1} = \frac{1}{|A|}\text{adj}\,A$।

অন্যগুলো কেন নয়:
- **খ:** যেকোনো অব্যতিক্রমী বর্গ ম্যাট্রিক্সের আছে।
- **গ:** প্রতিসম হওয়া লাগে না।
- **ঘ:** $|A| = 0$ হলে ভাগ করা যায় না — বিপরীত নেই।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.8.q002', pg_temp.tid('hmath1', 1, 8), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.8.q002","topic":"8","level":2,"stems":["$(AB)^{-1}$ = ?"],"options":["$B^{-1}A^{-1}$","$A^{-1}B^{-1}$","$BA$","$\\frac{1}{AB}$"],"answer":0,"why_wrong":{"1":"ক্রম উল্টায়।","2":"বিপরীত নিতে হয়।","3":"ম্যাট্রিক্স দিয়ে ভাগ সংজ্ঞায়িত নয়।"},"explanation":["$(AB)(B^{-1}A^{-1}) = I$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$(AB)^{-1}$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$B^{-1}A^{-1}$"},{"key":"b","text":"$A^{-1}B^{-1}$"},{"key":"c","text":"$\\frac{1}{AB}$"},{"key":"d","text":"$BA$"}]$j$::jsonb, 'engine:HM1.1.8.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 8) and not exists (select 1 from questions x where x.body = $j$$(AB)^{-1}$ = ?$j$ and x.source_note = 'engine:HM1.1.8.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$(AB)(B^{-1}A^{-1}) = I$।

অন্যগুলো কেন নয়:
- **খ:** ক্রম উল্টায়।
- **গ:** ম্যাট্রিক্স দিয়ে ভাগ সংজ্ঞায়িত নয়।
- **ঘ:** বিপরীত নিতে হয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.9.t001', pg_temp.tid('hmath1', 1, 9), 'template', 2, 'board', 'bn', $j${"kind":"template","id":"HM1.1.9.t001","topic":"9","level":2,"vars":{"x":{"int":[-4,5]},"y":{"int":[-4,5]},"a":{"int":[2,5]},"b":{"set":[-3,-2,2,3,4]},"c":{"int":[2,5]},"d":{"set":[-3,-2,2,3,5]}},"derived":{"e":"a*x+b*y","f":"c*x+d*y","D":"a*d-b*c","Dx":"e*d-b*f","Dy":"a*f-e*c"},"constraints":["D != 0","b != 0","d != 0","x != y","Dx != Dy"],"variants":[{"stems":["${a}x {signed(b)}y = {e}$, ${c}x {signed(d)}y = {f}$ জোটে ক্রেমারের নিয়মে $D_x$ = ?"],"answer":"Dx","format":"int","distractors":[{"expr":"Dy","why":"এটা $D_y$; $D_x$-এ $x$-এর কলামের জায়গায় ধ্রুবক বসে।"},{"expr":"D","why":"এটা $D$।"},{"expr":"-Dx","why":"$\\begin{vmatrix} {e} & {b} \\\\ {f} & {d} \\end{vmatrix} = {e}\\cdot{d} - {b}\\cdot{f}$।"}],"solution":["$D_x = \\begin{vmatrix} {e} & {b} \\\\ {f} & {d} \\end{vmatrix} = {Dx}$।","($D = {D}$, তাই $x = {Dx}/{D} = {x}$।)"]},{"stems":["${a}x {signed(b)}y = {e}$, ${c}x {signed(d)}y = {f}$ হলে $y$ = ?"],"answer":"y","format":"int","distractors":[{"expr":"x","why":"এটা $x$ এর মান।"},{"expr":"Dy","why":"$y = D_y/D$; $D = {D}$ দিয়ে ভাগ করো।"},{"expr":"-y","why":"$D_y$-তে কলাম বসাতে চিহ্ন ভুল হয়েছে।"}],"solution":["$D = {D}$, $D_y = \\begin{vmatrix} {a} & {e} \\\\ {c} & {f} \\end{vmatrix} = {Dy}$।","$y = D_y/D = {y}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 4y = 1$, $5x + 5y = 0$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−5"},{"key":"b","text":"10"},{"key":"c","text":"5"},{"key":"d","text":"6"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$3x + 4y = 1$, $5x + 5y = 0$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$D_x = \begin{vmatrix} 1 & 4 \\ 0 & 5 \end{vmatrix} = 5$।
($D = -5$, তাই $x = 5/-5 = -1$।)

অন্যগুলো কেন নয়:
- **ক:** এটা $D_y$; $D_x$-এ $x$-এর কলামের জায়গায় ধ্রুবক বসে।
- **খ:** A common slip value — recheck each step.
- **ঘ:** A common slip value — recheck each step.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x - 2y = 20$, $4x - 2y = 24$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"16"},{"key":"b","text":"8"},{"key":"c","text":"−8"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$3x - 2y = 20$, $4x - 2y = 24$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$$D_x = \begin{vmatrix} 20 & -2 \\ 24 & -2 \end{vmatrix} = 8$।
($D = 2$, তাই $x = 8/2 = 4$।)

অন্যগুলো কেন নয়:
- **ক:** A common slip value — recheck each step.
- **গ:** এটা $D_y$; $D_x$-এ $x$-এর কলামের জায়গায় ধ্রুবক বসে।
- **ঘ:** এটা $D$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$4x - 3y = 9$, $2x - 3y = 9$ হলে $y$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"18"},{"key":"b","text":"3"},{"key":"c","text":"−3"},{"key":"d","text":"0"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$4x - 3y = 9$, $2x - 3y = 9$ হলে $y$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$D = -6$, $D_y = \begin{vmatrix} 4 & 9 \\ 2 & 9 \end{vmatrix} = 18$।
$y = D_y/D = -3$।

অন্যগুলো কেন নয়:
- **ক:** $y = D_y/D$; $D = -6$ দিয়ে ভাগ করো।
- **খ:** $D_y$-তে কলাম বসাতে চিহ্ন ভুল হয়েছে।
- **ঘ:** এটা $x$ এর মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$2x + 2y = -2$, $3x - 3y = 3$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"0"},{"key":"b","text":"−12"},{"key":"c","text":"12"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$2x + 2y = -2$, $3x - 3y = 3$ জোটে ক্রেমারের নিয়মে $D_x$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$D_x = \begin{vmatrix} -2 & 2 \\ 3 & -3 \end{vmatrix} = 0$।
($D = -12$, তাই $x = 0/-12 = 0$।)

অন্যগুলো কেন নয়:
- **খ:** এটা $D$।
- **গ:** এটা $D_y$; $D_x$-এ $x$-এর কলামের জায়গায় ধ্রুবক বসে।
- **ঘ:** A common slip value — recheck each step.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$5x - 2y = -7$, $3x + 2y = -1$ হলে $y$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"1"},{"key":"b","text":"16"},{"key":"c","text":"2"},{"key":"d","text":"−1"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$5x - 2y = -7$, $3x + 2y = -1$ হলে $y$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$D = 16$, $D_y = \begin{vmatrix} 5 & -7 \\ 3 & -1 \end{vmatrix} = 16$।
$y = D_y/D = 1$।

অন্যগুলো কেন নয়:
- **খ:** $y = D_y/D$; $D = 16$ দিয়ে ভাগ করো।
- **গ:** A common slip value — recheck each step.
- **ঘ:** এটা $x$ এর মান।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$3x + 3y = 3$, $2x - 2y = -18$ হলে $y$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"−4"},{"key":"b","text":"−60"},{"key":"c","text":"−5"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.1.9.t001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$3x + 3y = 3$, $2x - 2y = -18$ হলে $y$ = ?$j$ and x.source_note = 'engine:HM1.1.9.t001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$$D = -12$, $D_y = \begin{vmatrix} 3 & 3 \\ 2 & -18 \end{vmatrix} = -60$।
$y = D_y/D = 5$।

অন্যগুলো কেন নয়:
- **ক:** এটা $x$ এর মান।
- **খ:** $y = D_y/D$; $D = -12$ দিয়ে ভাগ করো।
- **গ:** $D_y$-তে কলাম বসাতে চিহ্ন ভুল হয়েছে।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.9.t002', pg_temp.tid('hmath1', 1, 9), 'template', 3, 'board', 'bn', $j${"kind":"template","id":"HM1.1.9.t002","topic":"9","level":3,"vars":{"a":{"int":[2,4]},"b":{"int":[1,6]},"c":{"int":[2,5]}},"derived":{"k":"b*c/a"},"constraints":["isInt(k)","k != b"],"variants":[{"stems":["$k$ এর কোন মানের জন্য ${a}x + {b}y = 5$, ${c}x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?"],"answer":"k","format":"int","distractors":[{"expr":"-k","why":"$D = {a}k - {=b*c} = 0$।"},{"expr":"b*c","why":"$a = {a}$ দিয়ে ভাগ করো।"},{"expr":"k+1","why":"শর্ত $D = 0$।"}],"solution":["অনন্য সমাধান নেই ⇔ $D = 0$।","$D = {a}k - {b}\\times {c} = 0$ → $k = {k}$।"]}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$k$ এর কোন মানের জন্য $2x + 6y = 5$, $5x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"30"},{"key":"b","text":"15"},{"key":"c","text":"−15"},{"key":"d","text":"16"}]$j$::jsonb, 'engine:HM1.1.9.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$k$ এর কোন মানের জন্য $2x + 6y = 5$, $5x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$ and x.source_note = 'engine:HM1.1.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$অনন্য সমাধান নেই ⇔ $D = 0$।
$D = 2k - 6\times 5 = 0$ → $k = 15$।

অন্যগুলো কেন নয়:
- **ক:** $a = 2$ দিয়ে ভাগ করো।
- **গ:** $D = 2k - 30 = 0$।
- **ঘ:** শর্ত $D = 0$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$k$ এর কোন মানের জন্য $2x + 2y = 5$, $4x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"4"},{"key":"b","text":"8"},{"key":"c","text":"−4"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:HM1.1.9.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$k$ এর কোন মানের জন্য $2x + 2y = 5$, $4x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$ and x.source_note = 'engine:HM1.1.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনন্য সমাধান নেই ⇔ $D = 0$।
$D = 2k - 2\times 4 = 0$ → $k = 4$।

অন্যগুলো কেন নয়:
- **খ:** $a = 2$ দিয়ে ভাগ করো।
- **গ:** $D = 2k - 8 = 0$।
- **ঘ:** শর্ত $D = 0$।$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$k$ এর কোন মানের জন্য $2x + 2y = 5$, $3x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 4, $j$[{"key":"a","text":"3"},{"key":"b","text":"6"},{"key":"c","text":"−3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:HM1.1.9.t002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$k$ এর কোন মানের জন্য $2x + 2y = 5$, $3x + ky = 7$ জোটের অনন্য সমাধান থাকবে না?$j$ and x.source_note = 'engine:HM1.1.9.t002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$অনন্য সমাধান নেই ⇔ $D = 0$।
$D = 2k - 2\times 3 = 0$ → $k = 3$।

অন্যগুলো কেন নয়:
- **খ:** $a = 2$ দিয়ে ভাগ করো।
- **গ:** $D = 2k - 6 = 0$।
- **ঘ:** শর্ত $D = 0$।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.9.q001', pg_temp.tid('hmath1', 1, 9), 'theory', 1, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.9.q001","topic":"9","level":1,"stems":["ক্রেমারের নিয়মে অনন্য সমাধানের শর্ত —"],"options":["$D \\ne 0$","$D = 0$","$D_x = 0$","$D_x = D_y = D_z$"],"answer":0,"why_wrong":{"1":"$D = 0$ হলে ভাগ করা যায় না।","2":"$D_x = 0$ হলে শুধু $x = 0$।","3":"এটা কোনো শর্ত নয়।"},"explanation":["$x = D_x/D$ — $D \\ne 0$ লাগবে।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$ক্রেমারের নিয়মে অনন্য সমাধানের শর্ত —$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 2, $j$[{"key":"a","text":"$D_x = 0$"},{"key":"b","text":"$D = 0$"},{"key":"c","text":"$D \\ne 0$"},{"key":"d","text":"$D_x = D_y = D_z$"}]$j$::jsonb, 'engine:HM1.1.9.q001', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$ক্রেমারের নিয়মে অনন্য সমাধানের শর্ত —$j$ and x.source_note = 'engine:HM1.1.9.q001') returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$$x = D_x/D$ — $D \ne 0$ লাগবে।

অন্যগুলো কেন নয়:
- **ক:** $D_x = 0$ হলে শুধু $x = 0$।
- **খ:** $D = 0$ হলে ভাগ করা যায় না।
- **ঘ:** এটা কোনো শর্ত নয়।$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('HM1.1.9.q002', pg_temp.tid('hmath1', 1, 9), 'theory', 2, 'board', 'bn', $j${"kind":"theory","id":"HM1.1.9.q002","topic":"9","level":2,"stems":["$AX = B$ সমীকরণে $X$ = ?"],"options":["$A^{-1}B$","$BA^{-1}$","$\\frac{B}{A}$","$AB^{-1}$"],"answer":0,"why_wrong":{"1":"বাম দিক থেকে $A^{-1}$ দিয়ে গুণ করতে হয়।","2":"ম্যাট্রিক্স দিয়ে ভাগ নেই।","3":"বিপরীত $A$-এর, $B$-এর নয়।"},"explanation":["$A^{-1}AX = A^{-1}B$ → $X = A^{-1}B$।"]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$$AX = B$ সমীকরণে $X$ = ?$j$, 'mcq', 'bn', t.chapter_id, t.id, 'board', 3, $j$[{"key":"a","text":"$A^{-1}B$"},{"key":"b","text":"$\\frac{B}{A}$"},{"key":"c","text":"$AB^{-1}$"},{"key":"d","text":"$BA^{-1}$"}]$j$::jsonb, 'engine:HM1.1.9.q002', 'approved' from topics t where t.id = pg_temp.tid('hmath1', 1, 9) and not exists (select 1 from questions x where x.body = $j$$AX = B$ সমীকরণে $X$ = ?$j$ and x.source_note = 'engine:HM1.1.9.q002') returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$$A^{-1}AX = A^{-1}B$ → $X = A^{-1}B$।

অন্যগুলো কেন নয়:
- **খ:** ম্যাট্রিক্স দিয়ে ভাগ নেই।
- **গ:** বিপরীত $A$-এর, $B$-এর নয়।
- **ঘ:** বাম দিক থেকে $A^{-1}$ দিয়ে গুণ করতে হয়।$j$ from q;
