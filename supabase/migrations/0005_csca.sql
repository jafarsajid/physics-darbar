-- CSCA (China Scholastic Competency Assessment) — Mathematics & Physics.
-- Structure follows the official 2025 syllabus outline (48 single-answer MCQs, 60 min, 100 marks each).
alter table subjects add column exam text not null default 'hsc';   -- hsc | csca | …
update subjects set exam = 'hsc';

insert into subjects (code, name_bn, name_en, position, discipline, discipline_bn, exam) values
  ('csca_math', 'CSCA গণিত', 'CSCA Mathematics', 10, 'math', 'গণিত', 'csca'),
  ('csca_phy',  'CSCA পদার্থবিজ্ঞান', 'CSCA Physics', 11, 'physics', 'পদার্থবিজ্ঞান', 'csca');

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, c.number, c.name_bn, c.name_en
from (values
  ('csca_math', 1, 'সেট ও অসমতা', 'Sets and Inequalities'),
  ('csca_math', 2, 'ফাংশন', 'Functions'),
  ('csca_math', 3, 'জ্যামিতি ও বীজগণিত', 'Geometry and Algebra'),
  ('csca_math', 4, 'সম্ভাবনা ও পরিসংখ্যান', 'Probability and Statistics'),
  ('csca_phy', 1, 'বলবিদ্যা', 'Mechanics'),
  ('csca_phy', 2, 'তড়িৎচুম্বকত্ব', 'Electromagnetism'),
  ('csca_phy', 3, 'তাপগতিবিদ্যা', 'Thermodynamics'),
  ('csca_phy', 4, 'আলোকবিজ্ঞান', 'Optics'),
  ('csca_phy', 5, 'আধুনিক পদার্থবিজ্ঞান', 'Modern Physics')
) as c(code, number, name_bn, name_en)
join subjects s on s.code = c.code;

insert into topics (chapter_id, position, name_bn, name_en)
select ch.id, t.pos, t.name_bn, t.name_en
from (values
  ('csca_math',1,1,'সেট: সংজ্ঞা, প্রক্রিয়া ও প্রকাশ','Sets: definition, operations and representation'),
  ('csca_math',1,2,'অসমতা: ধর্ম ও সমাধান (দ্বিঘাত অসমতাসহ)','Inequalities: properties and solving (incl. quadratic)'),
  ('csca_math',2,1,'ফাংশনের ধারণা ও ধর্ম (ডোমেন, রেঞ্জ, একঘাতিতা, জোড়-বিজোড়)','Function concepts and properties (domain, range, monotonicity, parity)'),
  ('csca_math',2,2,'মৌলিক ফাংশন: ঘাত, সূচক, লগারিদম, ত্রিকোণমিতিক','Elementary functions: power, exponential, logarithmic, trigonometric'),
  ('csca_math',2,3,'ধারা: সমান্তর ও গুণোত্তর ধারার পদ ও সমষ্টি','Sequences: arithmetic and geometric terms and sums'),
  ('csca_math',2,4,'অন্তরজ ও ক্যালকুলাসের মূল ধারণা','Derivatives and calculus basics'),
  ('csca_math',3,1,'সমতলীয় স্থানাঙ্ক জ্যামিতি (রেখা, বৃত্ত, কনিক)','Plane analytic geometry (lines, circles, conics)'),
  ('csca_math',3,2,'ভেক্টর ও জটিল সংখ্যা','Vectors and complex numbers'),
  ('csca_math',3,3,'ঘন জ্যামিতি','Solid geometry'),
  ('csca_math',4,1,'চিরায়ত সম্ভাবনা','Classical probability'),
  ('csca_math',4,2,'উপাত্তের সংখ্যাগত বৈশিষ্ট্য (গড়, ভেদাঙ্ক)','Numerical characteristics of data (mean, variance)'),
  ('csca_math',4,3,'পরিমিত বিন্যাসের মূল ধারণা','Normal distribution basics'),
  ('csca_phy',1,1,'গতিবিদ্যা','Kinematics'),
  ('csca_phy',1,2,'নিউটনের গতিসূত্র ও প্রয়োগ','Newton''s laws and applications'),
  ('csca_phy',1,3,'ভরবেগ, বলের ঘাত ও ভরবেগের সংরক্ষণ','Momentum, impulse and conservation of momentum'),
  ('csca_phy',1,4,'কাজ, শক্তি ও যান্ত্রিক শক্তির সংরক্ষণ','Work, energy and conservation of mechanical energy'),
  ('csca_phy',1,5,'বৃত্তাকার গতি ও মহাকর্ষ','Circular motion and universal gravitation'),
  ('csca_phy',1,6,'সরল ছন্দিত স্পন্দন ও যান্ত্রিক তরঙ্গ','Simple harmonic motion and mechanical waves'),
  ('csca_phy',2,1,'স্থির তড়িৎ','Electrostatics'),
  ('csca_phy',2,2,'একমুখী প্রবাহের বর্তনী','Direct current circuits'),
  ('csca_phy',2,3,'চৌম্বক ক্ষেত্র','Magnetic field'),
  ('csca_phy',2,4,'তড়িৎচুম্বকীয় আবেশ','Electromagnetic induction'),
  ('csca_phy',3,1,'গ্যাসের গতিতত্ত্ব','Kinetic theory of gases'),
  ('csca_phy',3,2,'আদর্শ গ্যাসের অবস্থার সমীকরণ','Ideal gas equation of state'),
  ('csca_phy',3,3,'তাপগতিবিদ্যার প্রথম সূত্র','First law of thermodynamics'),
  ('csca_phy',4,1,'জ্যামিতিক আলোকবিজ্ঞান','Geometrical optics'),
  ('csca_phy',4,2,'ভৌত আলোকবিজ্ঞান','Physical optics'),
  ('csca_phy',5,1,'ফটোতড়িৎ ক্রিয়া','Photoelectric effect'),
  ('csca_phy',5,2,'পরমাণুর গঠন','Atomic structure'),
  ('csca_phy',5,3,'নিউক্লিয়ার পদার্থবিজ্ঞানের মূল ধারণা','Fundamentals of nuclear physics')
) as t(code, ch_no, pos, name_bn, name_en)
join subjects s on s.code = t.code
join chapters ch on ch.subject_id = s.id and ch.number = t.ch_no;
