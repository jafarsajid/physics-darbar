-- SSC: Chemistry, General Mathematics, Biology (NCTB class 9–10 chapters). Editable from the syllabus page.

insert into subjects (code, exam, name_bn, name_en, position, discipline, discipline_bn) values
  ('ssc_chem',  'ssc', 'রসায়ন', 'Chemistry', 22, 'chemistry', 'রসায়ন'),
  ('ssc_gmath', 'ssc', 'সাধারণ গণিত', 'General Mathematics', 23, 'math', 'গণিত'),
  ('ssc_bio',   'ssc', 'জীববিজ্ঞান', 'Biology', 24, 'biology', 'জীববিজ্ঞান')
on conflict (code) do nothing;

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, x.n, x.bn, x.en from subjects s, (values
  (1, 'রসায়নের ধারণা', 'Concepts of chemistry'),
  (2, 'পদার্থের অবস্থা', 'States of matter'),
  (3, 'পদার্থের গঠন', 'Structure of matter'),
  (4, 'পর্যায় সারণি', 'Periodic table'),
  (5, 'রাসায়নিক বন্ধন', 'Chemical bonding'),
  (6, 'মোলের ধারণা ও রাসায়নিক গণনা', 'Mole concept and chemical calculations'),
  (7, 'রাসায়নিক বিক্রিয়া', 'Chemical reactions'),
  (8, 'রসায়ন ও শক্তি', 'Chemistry and energy'),
  (9, 'এসিড-ক্ষারক সমতা', 'Acid-base equilibrium'),
  (10, 'খনিজ সম্পদ: ধাতু-অধাতু', 'Mineral resources: metals and non-metals'),
  (11, 'খনিজ সম্পদ: জীবাশ্ম', 'Mineral resources: fossils'),
  (12, 'আমাদের জীবনে রসায়ন', 'Chemistry in our lives')
) as x(n, bn, en)
where s.code = 'ssc_chem' and not exists (select 1 from chapters c where c.subject_id = s.id);

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, x.n, x.bn, x.en from subjects s, (values
  (1, 'বাস্তব সংখ্যা', 'Real numbers'),
  (2, 'সেট ও ফাংশন', 'Sets and functions'),
  (3, 'বীজগাণিতিক রাশি', 'Algebraic expressions'),
  (4, 'সূচক ও লগারিদম', 'Indices and logarithms'),
  (5, 'এক চলকবিশিষ্ট সমীকরণ', 'Equations in one variable'),
  (6, 'রেখা, কোণ ও ত্রিভুজ', 'Lines, angles and triangles'),
  (7, 'ব্যবহারিক জ্যামিতি', 'Practical geometry'),
  (8, 'বৃত্ত', 'Circle'),
  (9, 'ত্রিকোণমিতিক অনুপাত', 'Trigonometric ratios'),
  (10, 'দূরত্ব ও উচ্চতা', 'Distance and height'),
  (11, 'বীজগাণিতিক অনুপাত ও সমানুপাত', 'Algebraic ratio and proportion'),
  (12, 'দুই চলকবিশিষ্ট সরল সহসমীকরণ', 'Simultaneous linear equations in two variables'),
  (13, 'সসীম ধারা', 'Finite series'),
  (14, 'অনুপাত, সদৃশতা ও প্রতিসমতা', 'Ratio, similarity and symmetry'),
  (15, 'ক্ষেত্রফল সম্পর্কিত উপপাদ্য ও সম্পাদ্য', 'Theorems and constructions on area'),
  (16, 'পরিমিতি', 'Mensuration'),
  (17, 'পরিসংখ্যান', 'Statistics')
) as x(n, bn, en)
where s.code = 'ssc_gmath' and not exists (select 1 from chapters c where c.subject_id = s.id);

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, x.n, x.bn, x.en from subjects s, (values
  (1, 'জীবন পাঠ', 'Lessons on life'),
  (2, 'জীবকোষ ও টিস্যু', 'Cells and tissues'),
  (3, 'কোষ বিভাজন', 'Cell division'),
  (4, 'জীবনীশক্তি', 'Bioenergetics'),
  (5, 'খাদ্য, পুষ্টি এবং পরিপাক', 'Food, nutrition and digestion'),
  (6, 'জীবে পরিবহন', 'Transport in organisms'),
  (7, 'গ্যাসীয় বিনিময়', 'Gas exchange'),
  (8, 'রেচন প্রক্রিয়া', 'Excretion'),
  (9, 'দৃঢ়তা প্রদান ও চলন', 'Support and movement'),
  (10, 'সমন্বয়', 'Coordination'),
  (11, 'জীবের প্রজনন', 'Reproduction'),
  (12, 'জীবের বংশগতি ও বিবর্তন', 'Heredity and evolution'),
  (13, 'জীবের পরিবেশ', 'Environment'),
  (14, 'জীবপ্রযুক্তি', 'Biotechnology')
) as x(n, bn, en)
where s.code = 'ssc_bio' and not exists (select 1 from chapters c where c.subject_id = s.id);
