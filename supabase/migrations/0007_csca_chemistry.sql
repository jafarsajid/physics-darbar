-- CSCA Chemistry (official 2025 syllabus outline; 48 single-answer MCQs, 60 min, 100 marks)
insert into subjects (code, name_bn, name_en, position, discipline, discipline_bn, exam) values
  ('csca_chem', 'CSCA রসায়ন', 'CSCA Chemistry', 12, 'chemistry', 'রসায়ন', 'csca');

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, c.number, c.name_bn, c.name_en
from (values
  ('csca_chem', 1, 'রসায়নের মৌলিক ধারণা ও গণনা', 'Basic Chemical Concepts and Calculations'),
  ('csca_chem', 2, 'পদার্থের ধর্ম ও বিক্রিয়া', 'Properties and Reactions of Substances'),
  ('csca_chem', 3, 'রাসায়নিক তত্ত্ব ও সূত্র', 'Chemical Theories and Laws'),
  ('csca_chem', 4, 'রাসায়নিক পরীক্ষা ও প্রয়োগ', 'Chemical Experiments and Applications')
) as c(code, number, name_bn, name_en)
join subjects s on s.code = c.code;

insert into topics (chapter_id, position, name_bn, name_en)
select ch.id, t.pos, t.name_bn, t.name_en
from (values
  ('csca_chem',1,1,'পদার্থের শ্রেণিবিভাগ ও অবস্থার পরিবর্তন','Classification and state changes of matter'),
  ('csca_chem',1,2,'রাসায়নিক সংকেত ও সমীকরণ লেখা','Chemical notation and writing equations'),
  ('csca_chem',1,3,'দ্রবণের ঘনমাত্রা ও pH গণনা','Solution concentration and pH calculations'),
  ('csca_chem',1,4,'পদার্থের পরিমাণ (মোল) সংক্রান্ত গণনা','Calculations with amount of substance (mole)'),
  ('csca_chem',1,5,'আদর্শ গ্যাস সূত্রের প্রয়োগ','Applying the ideal gas law'),
  ('csca_chem',2,1,'সাধারণ অজৈব পদার্থের ধর্ম','Properties of common inorganic substances'),
  ('csca_chem',2,2,'মৌলিক জৈব যৌগ','Basic organic compounds'),
  ('csca_chem',2,3,'জারণ-বিজারণ বিক্রিয়া শনাক্তকরণ','Identifying redox reactions'),
  ('csca_chem',2,4,'আয়নিক বিক্রিয়া ও আয়ন শনাক্তকরণ','Ionic reactions and ion tests'),
  ('csca_chem',3,1,'পরমাণুর গঠন ও পর্যায় সূত্র','Atomic structure and the periodic law'),
  ('csca_chem',3,2,'রাসায়নিক বন্ধন ও আন্তঃআণবিক বল','Chemical bonds and intermolecular forces'),
  ('csca_chem',3,3,'বিক্রিয়ার হার ও রাসায়নিক সাম্যাবস্থা','Reaction rate and chemical equilibrium'),
  ('csca_chem',3,4,'তড়িৎবিশ্লেষ্য দ্রবণের তত্ত্ব','Theories of electrolyte solutions'),
  ('csca_chem',4,1,'ল্যাবরেটরির নিরাপত্তা ও যন্ত্রপাতির ব্যবহার','Laboratory safety and apparatus'),
  ('csca_chem',4,2,'সাধারণ গ্যাস প্রস্তুতি ও শনাক্তকরণ','Preparing and identifying common gases'),
  ('csca_chem',4,3,'পৃথকীকরণ ও বিশোধন পদ্ধতি','Separation and purification methods'),
  ('csca_chem',4,4,'শিল্প রাসায়নিক প্রক্রিয়ার বিশ্লেষণ','Analysis of industrial chemical processes')
) as t(code, ch_no, pos, name_bn, name_en)
join subjects s on s.code = t.code
join chapters ch on ch.subject_id = s.id and ch.number = t.ch_no;
