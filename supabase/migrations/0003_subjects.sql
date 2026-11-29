-- Subjects are data, not code: adding Chemistry later = inserting rows here.
alter table subjects add column discipline text not null default 'physics';  -- physics | math | ict | chemistry | …
alter table subjects add column discipline_bn text;
alter table subjects add column is_active boolean not null default true;
update subjects set discipline = 'physics', discipline_bn = 'পদার্থবিজ্ঞান';

-- A batch can cover one or more subjects (e.g. Physics 1st + 2nd paper)
create table batch_subjects (
  batch_id   uuid not null references batches(id) on delete cascade,
  subject_id uuid not null references subjects(id) on delete cascade,
  primary key (batch_id, subject_id)
);
alter table batch_subjects enable row level security;
create policy teacher_all on batch_subjects for all using (is_teacher()) with check (is_teacher());
create policy my_batch_subjects on batch_subjects for select using (batch_id in (select my_batch_ids()));

insert into subjects (code, name_bn, name_en, position, discipline, discipline_bn) values
  ('hmath1', 'উচ্চতর গণিত ১ম পত্র', 'Higher Mathematics 1st Paper', 3, 'math', 'উচ্চতর গণিত'),
  ('hmath2', 'উচ্চতর গণিত ২য় পত্র', 'Higher Mathematics 2nd Paper', 4, 'math', 'উচ্চতর গণিত'),
  ('ict',    'তথ্য ও যোগাযোগ প্রযুক্তি', 'Information and Communication Technology', 5, 'ict', 'ICT');

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, c.number, c.name_bn, c.name_en
from (values
  ('hmath1', 1,  'ম্যাট্রিক্স ও নির্ণায়ক', 'Matrices and Determinants'),
  ('hmath1', 2,  'ভেক্টর', 'Vectors'),
  ('hmath1', 3,  'সরলরেখা', 'Straight Lines'),
  ('hmath1', 4,  'বৃত্ত', 'Circles'),
  ('hmath1', 5,  'বিন্যাস ও সমাবেশ', 'Permutations and Combinations'),
  ('hmath1', 6,  'ত্রিকোণমিতিক অনুপাত', 'Trigonometric Ratios'),
  ('hmath1', 7,  'সংযুক্ত কোণের ত্রিকোণমিতিক অনুপাত', 'Trigonometric Ratios of Associated Angles'),
  ('hmath1', 8,  'ফাংশন ও ফাংশনের লেখচিত্র', 'Functions and Their Graphs'),
  ('hmath1', 9,  'অন্তরীকরণ', 'Differentiation'),
  ('hmath1', 10, 'যোগজীকরণ', 'Integration'),
  ('hmath2', 1,  'বাস্তব সংখ্যা ও অসমতা', 'Real Numbers and Inequalities'),
  ('hmath2', 2,  'যোগাশ্রয়ী প্রোগ্রাম', 'Linear Programming'),
  ('hmath2', 3,  'জটিল সংখ্যা', 'Complex Numbers'),
  ('hmath2', 4,  'বহুপদী ও বহুপদী সমীকরণ', 'Polynomials and Polynomial Equations'),
  ('hmath2', 5,  'দ্বিপদী বিস্তৃতি', 'Binomial Expansion'),
  ('hmath2', 6,  'কনিক', 'Conics'),
  ('hmath2', 7,  'বিপরীত ত্রিকোণমিতিক ফাংশন ও ত্রিকোণমিতিক সমীকরণ', 'Inverse Trigonometric Functions and Trigonometric Equations'),
  ('hmath2', 8,  'স্থিতিবিদ্যা', 'Statics'),
  ('hmath2', 9,  'সমতলে বস্তুকণার গতি', 'Motion of a Particle in a Plane'),
  ('hmath2', 10, 'বিস্তার পরিমাপ ও সম্ভাবনা', 'Measures of Dispersion and Probability'),
  ('ict', 1, 'তথ্য ও যোগাযোগ প্রযুক্তি: বিশ্ব ও বাংলাদেশ প্রেক্ষিত', 'ICT: World and Bangladesh Perspective'),
  ('ict', 2, 'কমিউনিকেশন সিস্টেমস ও নেটওয়ার্কিং', 'Communication Systems and Networking'),
  ('ict', 3, 'সংখ্যা পদ্ধতি ও ডিজিটাল ডিভাইস', 'Number Systems and Digital Devices'),
  ('ict', 4, 'ওয়েব ডিজাইন পরিচিতি ও HTML', 'Introduction to Web Design and HTML'),
  ('ict', 5, 'প্রোগ্রামিং ভাষা', 'Programming Languages'),
  ('ict', 6, 'ডেটাবেজ ম্যানেজমেন্ট সিস্টেম', 'Database Management Systems')
) as c(code, number, name_bn, name_en)
join subjects s on s.code = c.code;
