-- SSC (class 9–10) subjects the mentor teaches: Physics and Higher Mathematics (NCTB, 14 chapters each).
-- Topics come with the notes, chapter by chapter.

insert into subjects (code, exam, name_bn, name_en, position, discipline, discipline_bn) values
  ('ssc_phy',   'ssc', 'পদার্থবিজ্ঞান', 'Physics', 20, 'physics', 'পদার্থবিজ্ঞান'),
  ('ssc_hmath', 'ssc', 'উচ্চতর গণিত', 'Higher Mathematics', 21, 'math', 'উচ্চতর গণিত')
on conflict (code) do nothing;

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, x.n, x.bn, x.en from subjects s, (values
  (1, 'ভৌত রাশি ও পরিমাপ', 'Physical quantities and measurement'),
  (2, 'গতি', 'Motion'),
  (3, 'বল', 'Force'),
  (4, 'কাজ, ক্ষমতা ও শক্তি', 'Work, power and energy'),
  (5, 'পদার্থের অবস্থা ও চাপ', 'States of matter and pressure'),
  (6, 'বস্তুর উপর তাপের প্রভাব', 'Effect of heat on matter'),
  (7, 'তরঙ্গ ও শব্দ', 'Waves and sound'),
  (8, 'আলোর প্রতিফলন', 'Reflection of light'),
  (9, 'আলোর প্রতিসরণ', 'Refraction of light'),
  (10, 'স্থির তড়িৎ', 'Static electricity'),
  (11, 'চল তড়িৎ', 'Current electricity'),
  (12, 'বিদ্যুতের চৌম্বক ক্রিয়া', 'Magnetic effect of current'),
  (13, 'আধুনিক পদার্থবিজ্ঞান ও ইলেকট্রনিক্স', 'Modern physics and electronics'),
  (14, 'জীবন বাঁচাতে পদার্থবিজ্ঞান', 'Physics to save life')
) as x(n, bn, en)
where s.code = 'ssc_phy' and not exists (select 1 from chapters c where c.subject_id = s.id);

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, x.n, x.bn, x.en from subjects s, (values
  (1, 'সেট ও ফাংশন', 'Sets and functions'),
  (2, 'বীজগাণিতিক রাশি', 'Algebraic expressions'),
  (3, 'জ্যামিতি', 'Geometry'),
  (4, 'জ্যামিতিক অঙ্কন', 'Geometric constructions'),
  (5, 'সমীকরণ', 'Equations'),
  (6, 'অসমতা', 'Inequalities'),
  (7, 'অসীম ধারা', 'Infinite series'),
  (8, 'ত্রিকোণমিতি', 'Trigonometry'),
  (9, 'সূচকীয় ও লগারিদমীয় ফাংশন', 'Exponential and logarithmic functions'),
  (10, 'দ্বিপদী বিস্তৃতি', 'Binomial expansion'),
  (11, 'স্থানাঙ্ক জ্যামিতি', 'Coordinate geometry'),
  (12, 'সমতলীয় ভেক্টর', 'Plane vectors'),
  (13, 'ঘন জ্যামিতি', 'Solid geometry'),
  (14, 'সম্ভাবনা', 'Probability')
) as x(n, bn, en)
where s.code = 'ssc_hmath' and not exists (select 1 from chapters c where c.subject_id = s.id);
