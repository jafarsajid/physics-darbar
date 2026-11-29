-- HSC Physics syllabus map — DRAFT (chapters + main topics, bn/en)
-- Teacher reviews and edits from the panel. Formulas and question types are
-- added per topic later (AI draft → teacher approval).

insert into subjects (code, name_bn, name_en, position) values
  ('phy1', 'পদার্থবিজ্ঞান ১ম পত্র', 'Physics 1st Paper', 1),
  ('phy2', 'পদার্থবিজ্ঞান ২য় পত্র', 'Physics 2nd Paper', 2);

insert into chapters (subject_id, number, name_bn, name_en)
select s.id, c.number, c.name_bn, c.name_en
from (values
  ('phy1', 1,  'ভৌতজগৎ ও পরিমাপ',                    'Physical World and Measurement'),
  ('phy1', 2,  'ভেক্টর',                              'Vectors'),
  ('phy1', 3,  'গতিবিদ্যা',                           'Kinematics'),
  ('phy1', 4,  'নিউটনিয়ান বলবিদ্যা',                  'Newtonian Mechanics'),
  ('phy1', 5,  'কাজ, শক্তি ও ক্ষমতা',                  'Work, Energy and Power'),
  ('phy1', 6,  'মহাকর্ষ ও অভিকর্ষ',                    'Gravitation and Gravity'),
  ('phy1', 7,  'পদার্থের গাঠনিক ধর্ম',                 'Structural Properties of Matter'),
  ('phy1', 8,  'পর্যাবৃত্ত গতি',                       'Periodic Motion'),
  ('phy1', 9,  'তরঙ্গ',                               'Waves'),
  ('phy1', 10, 'আদর্শ গ্যাস ও গ্যাসের গতিতত্ত্ব',       'Ideal Gas and Kinetic Theory of Gases'),
  ('phy2', 1,  'তাপগতিবিদ্যা',                        'Thermodynamics'),
  ('phy2', 2,  'স্থির তড়িৎ',                          'Static Electricity'),
  ('phy2', 3,  'চল তড়িৎ',                            'Current Electricity'),
  ('phy2', 4,  'তড়িৎ প্রবাহের চৌম্বক ক্রিয়া ও চুম্বকত্ব', 'Magnetic Effects of Current and Magnetism'),
  ('phy2', 5,  'তড়িৎচুম্বকীয় আবেশ ও পরিবর্তী প্রবাহ',   'Electromagnetic Induction and Alternating Current'),
  ('phy2', 6,  'জ্যামিতিক আলোকবিজ্ঞান',                'Geometrical Optics'),
  ('phy2', 7,  'ভৌত আলোকবিজ্ঞান',                     'Physical Optics'),
  ('phy2', 8,  'আধুনিক পদার্থবিজ্ঞানের সূচনা',           'Introduction to Modern Physics'),
  ('phy2', 9,  'পরমাণুর মডেল ও নিউক্লিয়ার পদার্থবিজ্ঞান', 'Atomic Models and Nuclear Physics'),
  ('phy2', 10, 'সেমিকন্ডাক্টর ও ইলেকট্রনিক্স',           'Semiconductors and Electronics'),
  ('phy2', 11, 'জ্যোতির্বিজ্ঞান',                       'Astronomy')
) as c(code, number, name_bn, name_en)
join subjects s on s.code = c.code;

insert into topics (chapter_id, position, name_bn, name_en)
select ch.id, t.pos, t.name_bn, t.name_en
from (values
  -- ১ম পত্র ১: ভৌতজগৎ ও পরিমাপ
  ('phy1',1,1,'পদার্থবিজ্ঞানের পরিসর ও ক্রমবিকাশ','Scope and development of physics'),
  ('phy1',1,2,'মৌলিক ও লব্ধ রাশি, এককের পদ্ধতি','Fundamental and derived quantities, unit systems'),
  ('phy1',1,3,'মাত্রা ও মাত্রা সমীকরণ','Dimensions and dimensional analysis'),
  ('phy1',1,4,'ভার্নিয়ার স্কেল ও স্ক্রু গজ','Vernier scale and screw gauge'),
  ('phy1',1,5,'পরিমাপের ত্রুটি ও তাৎপর্যপূর্ণ অঙ্ক','Errors in measurement and significant figures'),
  -- ১ম পত্র ২: ভেক্টর
  ('phy1',2,1,'স্কেলার ও ভেক্টর রাশি','Scalar and vector quantities'),
  ('phy1',2,2,'ভেক্টরের যোগ ও বিয়োগ, লব্ধি','Vector addition, subtraction and resultant'),
  ('phy1',2,3,'ভেক্টরের বিভাজন ও আয়ত একক ভেক্টর','Resolution of vectors and unit vectors'),
  ('phy1',2,4,'ডট গুণন ও ক্রস গুণন','Dot and cross products'),
  ('phy1',2,5,'নদী-নৌকা ও আপেক্ষিক বেগ','River–boat problems and relative velocity'),
  ('phy1',2,6,'ভেক্টর ক্যালকুলাস: গ্রেডিয়েন্ট, ডাইভারজেন্স, কার্ল','Vector calculus: gradient, divergence, curl'),
  -- ১ম পত্র ৩: গতিবিদ্যা
  ('phy1',3,1,'অবস্থান, সরণ, বেগ ও ত্বরণ','Position, displacement, velocity and acceleration'),
  ('phy1',3,2,'সমত্বরণে গতির সমীকরণ','Equations of uniformly accelerated motion'),
  ('phy1',3,3,'পড়ন্ত বস্তু','Free fall'),
  ('phy1',3,4,'গতির লেখচিত্র (x–t, v–t)','Motion graphs (x–t, v–t)'),
  ('phy1',3,5,'প্রক্ষেপণ (প্রাসের গতি)','Projectile motion'),
  ('phy1',3,6,'বৃত্তাকার গতি ও কেন্দ্রমুখী ত্বরণ','Circular motion and centripetal acceleration'),
  -- ১ম পত্র ৪: নিউটনিয়ান বলবিদ্যা
  ('phy1',4,1,'নিউটনের গতিসূত্র','Newton''s laws of motion'),
  ('phy1',4,2,'ভরবেগ, বলের ঘাত ও ভরবেগের সংরক্ষণ','Momentum, impulse and conservation of momentum'),
  ('phy1',4,3,'সংঘর্ষ','Collisions'),
  ('phy1',4,4,'ঘর্ষণ','Friction'),
  ('phy1',4,5,'লিফট, পুলি ও যুক্ত বস্তুর গতি','Lifts, pulleys and connected bodies'),
  ('phy1',4,6,'কেন্দ্রমুখী বল ও বাঁকা পথ (ব্যাংকিং)','Centripetal force and banking of roads'),
  ('phy1',4,7,'টর্ক, জড়তার ভ্রামক ও কৌণিক ভরবেগ','Torque, moment of inertia and angular momentum'),
  ('phy1',4,8,'ঘূর্ণন গতিশক্তি','Rotational kinetic energy'),
  -- ১ম পত্র ৫: কাজ, শক্তি ও ক্ষমতা
  ('phy1',5,1,'কাজ: ধ্রুব ও পরিবর্তনশীল বল','Work by constant and variable forces'),
  ('phy1',5,2,'কাজ-শক্তি উপপাদ্য','Work–energy theorem'),
  ('phy1',5,3,'বিভব শক্তি ও স্প্রিং','Potential energy and springs'),
  ('phy1',5,4,'শক্তির সংরক্ষণ, সংরক্ষণশীল ও অসংরক্ষণশীল বল','Conservation of energy; conservative and non-conservative forces'),
  ('phy1',5,5,'ক্ষমতা ও কর্মদক্ষতা','Power and efficiency'),
  -- ১ম পত্র ৬: মহাকর্ষ ও অভিকর্ষ
  ('phy1',6,1,'নিউটনের মহাকর্ষ সূত্র','Newton''s law of gravitation'),
  ('phy1',6,2,'অভিকর্ষজ ত্বরণ ও এর পরিবর্তন','Acceleration due to gravity and its variation'),
  ('phy1',6,3,'মহাকর্ষীয় ক্ষেত্র ও বিভব','Gravitational field and potential'),
  ('phy1',6,4,'মুক্তিবেগ','Escape velocity'),
  ('phy1',6,5,'কৃত্রিম উপগ্রহ ও ভূ-স্থির উপগ্রহ','Artificial and geostationary satellites'),
  ('phy1',6,6,'কেপলারের সূত্র','Kepler''s laws'),
  -- ১ম পত্র ৭: পদার্থের গাঠনিক ধর্ম
  ('phy1',7,1,'স্থিতিস্থাপকতা, পীড়ন ও বিকৃতি','Elasticity, stress and strain'),
  ('phy1',7,2,'ইয়ং, আয়তন ও দৃঢ়তার গুণাঙ্ক, পয়সনের অনুপাত','Young''s, bulk and rigidity moduli; Poisson''s ratio'),
  ('phy1',7,3,'স্থিতিস্থাপক বিভব শক্তি','Elastic potential energy'),
  ('phy1',7,4,'সান্দ্রতা, স্টোকসের সূত্র ও প্রান্তিক বেগ','Viscosity, Stokes'' law and terminal velocity'),
  ('phy1',7,5,'পৃষ্ঠটান ও কৈশিকতা','Surface tension and capillarity'),
  -- ১ম পত্র ৮: পর্যাবৃত্ত গতি
  ('phy1',8,1,'সরল ছন্দিত স্পন্দন ও এর সমীকরণ','Simple harmonic motion and its equations'),
  ('phy1',8,2,'সরল দোলক','Simple pendulum'),
  ('phy1',8,3,'স্প্রিংয়ের দোলন','Oscillation of a spring'),
  ('phy1',8,4,'সরল ছন্দিত স্পন্দনে শক্তি','Energy in SHM'),
  -- ১ম পত্র ৯: তরঙ্গ
  ('phy1',9,1,'অগ্রগামী তরঙ্গ ও তরঙ্গ সমীকরণ','Progressive waves and the wave equation'),
  ('phy1',9,2,'উপরিপাতন ও ব্যতিচার','Superposition and interference'),
  ('phy1',9,3,'স্থির তরঙ্গ','Stationary waves'),
  ('phy1',9,4,'বীট','Beats'),
  ('phy1',9,5,'টানা তারে তরঙ্গ ও অনুনাদ','Waves on a stretched string and resonance'),
  ('phy1',9,6,'শব্দের তীব্রতা ও তীব্রতা লেভেল','Intensity and intensity level of sound'),
  -- ১ম পত্র ১০: আদর্শ গ্যাস
  ('phy1',10,1,'গ্যাসের সূত্র ও আদর্শ গ্যাস সমীকরণ','Gas laws and the ideal gas equation'),
  ('phy1',10,2,'গতিতত্ত্ব ও গ্যাসের চাপ','Kinetic theory and gas pressure'),
  ('phy1',10,3,'গড় বর্গবেগের মূল (rms বেগ)','Root-mean-square speed'),
  ('phy1',10,4,'স্বাধীনতার মাত্রা ও শক্তির সমবিভাজন','Degrees of freedom and equipartition of energy'),
  ('phy1',10,5,'গড় মুক্ত পথ','Mean free path'),
  ('phy1',10,6,'আর্দ্রতা ও শিশিরাঙ্ক','Humidity and dew point'),
  -- ২য় পত্র ১: তাপগতিবিদ্যা
  ('phy2',1,1,'তাপগতিবিদ্যার শূন্য ও প্রথম সূত্র','Zeroth and first laws of thermodynamics'),
  ('phy2',1,2,'সমোষ্ণ ও রুদ্ধতাপীয় প্রক্রিয়া','Isothermal and adiabatic processes'),
  ('phy2',1,3,'গ্যাসের আপেক্ষিক তাপ (Cp, Cv)','Specific heats of gases (Cp, Cv)'),
  ('phy2',1,4,'দ্বিতীয় সূত্র ও তাপ ইঞ্জিন','Second law and heat engines'),
  ('phy2',1,5,'কার্নো চক্র ও দক্ষতা, রেফ্রিজারেটর','Carnot cycle, efficiency and refrigerators'),
  ('phy2',1,6,'এনট্রপি','Entropy'),
  -- ২য় পত্র ২: স্থির তড়িৎ
  ('phy2',2,1,'কুলম্বের সূত্র','Coulomb''s law'),
  ('phy2',2,2,'তড়িৎ ক্ষেত্র ও প্রাবল্য','Electric field and field intensity'),
  ('phy2',2,3,'তড়িৎ বিভব','Electric potential'),
  ('phy2',2,4,'তড়িৎ ফ্লাক্স ও গাউসের সূত্র','Electric flux and Gauss''s law'),
  ('phy2',2,5,'ধারক ও ধারকত্ব','Capacitors and capacitance'),
  ('phy2',2,6,'ধারকের সংযোগ ও সঞ্চিত শক্তি','Combination of capacitors and stored energy'),
  ('phy2',2,7,'তড়িৎ দ্বিমেরু','Electric dipole'),
  -- ২য় পত্র ৩: চল তড়িৎ
  ('phy2',3,1,'তড়িৎ প্রবাহ, ওহমের সূত্র, রোধ ও রোধকত্ব','Current, Ohm''s law, resistance and resistivity'),
  ('phy2',3,2,'রোধের সংযোগ','Combination of resistors'),
  ('phy2',3,3,'তড়িৎ কোষ, তড়িচ্চালক শক্তি ও অভ্যন্তরীণ রোধ','Cells, EMF and internal resistance'),
  ('phy2',3,4,'কির্শফের সূত্র','Kirchhoff''s laws'),
  ('phy2',3,5,'হুইটস্টোন ব্রিজ, মিটার ব্রিজ ও পোটেনশিওমিটার','Wheatstone bridge, meter bridge and potentiometer'),
  ('phy2',3,6,'তড়িৎ ক্ষমতা ও জুলের সূত্র','Electric power and Joule''s law'),
  -- ২য় পত্র ৪: চৌম্বক ক্রিয়া
  ('phy2',4,1,'বায়োট-স্যাভার্ট সূত্র','Biot–Savart law'),
  ('phy2',4,2,'অ্যাম্পিয়ারের সূত্র','Ampère''s law'),
  ('phy2',4,3,'চলমান আধানে চৌম্বক বল (লরেঞ্জ বল)','Magnetic force on a moving charge (Lorentz force)'),
  ('phy2',4,4,'প্রবাহবাহী তারে বল, সমান্তরাল তারের মধ্যে বল','Force on current-carrying wires; force between parallel wires'),
  ('phy2',4,5,'গ্যালভানোমিটার, অ্যামিটার ও ভোল্টমিটার','Galvanometer, ammeter and voltmeter'),
  ('phy2',4,6,'চুম্বকত্ব ও ভূচুম্বকত্ব','Magnetism and terrestrial magnetism'),
  -- ২য় পত্র ৫: আবেশ ও পরিবর্তী প্রবাহ
  ('phy2',5,1,'ফ্যারাডের সূত্র ও লেঞ্জের সূত্র','Faraday''s and Lenz''s laws'),
  ('phy2',5,2,'স্বকীয় ও পারস্পরিক আবেশ','Self and mutual induction'),
  ('phy2',5,3,'জেনারেটর ও মোটর','Generators and motors'),
  ('phy2',5,4,'পরিবর্তী প্রবাহ: গড় ও rms মান','Alternating current: mean and rms values'),
  ('phy2',5,5,'ট্রান্সফরমার','Transformers'),
  -- ২য় পত্র ৬: জ্যামিতিক আলোকবিজ্ঞান
  ('phy2',6,1,'প্রতিফলন ও গোলীয় দর্পণ','Reflection and spherical mirrors'),
  ('phy2',6,2,'প্রতিসরণ ও স্নেলের সূত্র','Refraction and Snell''s law'),
  ('phy2',6,3,'পূর্ণ অভ্যন্তরীণ প্রতিফলন ও সংকট কোণ','Total internal reflection and critical angle'),
  ('phy2',6,4,'প্রিজমে প্রতিসরণ ও বিচ্ছুরণ','Refraction through a prism and dispersion'),
  ('phy2',6,5,'লেন্স ও লেন্সের ক্ষমতা','Lenses and lens power'),
  ('phy2',6,6,'আলোকযন্ত্র: অণুবীক্ষণ ও দূরবীক্ষণ','Optical instruments: microscope and telescope'),
  -- ২য় পত্র ৭: ভৌত আলোকবিজ্ঞান
  ('phy2',7,1,'তরঙ্গমুখ ও হাইগেনসের নীতি','Wavefronts and Huygens'' principle'),
  ('phy2',7,2,'ইয়ং-এর দ্বিচিড় পরীক্ষা ও ব্যতিচার','Young''s double-slit experiment and interference'),
  ('phy2',7,3,'অপবর্তন ও গ্রেটিং','Diffraction and gratings'),
  ('phy2',7,4,'সমবর্তন','Polarization'),
  -- ২য় পত্র ৮: আধুনিক পদার্থবিজ্ঞান
  ('phy2',8,1,'প্রসঙ্গ কাঠামো ও আপেক্ষিকতার মূলনীতি','Frames of reference and postulates of relativity'),
  ('phy2',8,2,'দৈর্ঘ্য সংকোচন, কাল দীর্ঘায়ন ও ভরের আপেক্ষিকতা','Length contraction, time dilation and relativistic mass'),
  ('phy2',8,3,'ভর-শক্তি সম্পর্ক','Mass–energy equivalence'),
  ('phy2',8,4,'কৃষ্ণবস্তুর বিকিরণ ও প্ল্যাঙ্কের তত্ত্ব','Black-body radiation and Planck''s theory'),
  ('phy2',8,5,'ফটোতড়িৎ ক্রিয়া','Photoelectric effect'),
  ('phy2',8,6,'কম্পটন ক্রিয়া ও দ্য ব্রগলি তরঙ্গ','Compton effect and de Broglie waves'),
  ('phy2',8,7,'হাইজেনবার্গের অনিশ্চয়তা নীতি','Heisenberg''s uncertainty principle'),
  -- ২য় পত্র ৯: পরমাণু ও নিউক্লিয়ার
  ('phy2',9,1,'রাদারফোর্ড ও বোর পরমাণু মডেল','Rutherford and Bohr atomic models'),
  ('phy2',9,2,'হাইড্রোজেন বর্ণালী','Hydrogen spectrum'),
  ('phy2',9,3,'এক্স-রে','X-rays'),
  ('phy2',9,4,'তেজস্ক্রিয়তা ও অর্ধায়ু','Radioactivity and half-life'),
  ('phy2',9,5,'বন্ধন শক্তি ও ভর ত্রুটি','Binding energy and mass defect'),
  ('phy2',9,6,'নিউক্লিয়ার ফিশন ও ফিউশন','Nuclear fission and fusion'),
  -- ২য় পত্র ১০: সেমিকন্ডাক্টর
  ('phy2',10,1,'শক্তিস্তর: পরিবাহী, অন্তরক ও অর্ধপরিবাহী','Energy bands: conductors, insulators and semiconductors'),
  ('phy2',10,2,'p-টাইপ ও n-টাইপ অর্ধপরিবাহী','p-type and n-type semiconductors'),
  ('phy2',10,3,'p-n জাংশন ডায়োড ও রেক্টিফায়ার','p-n junction diode and rectifiers'),
  ('phy2',10,4,'ট্রানজিস্টর ও বিবর্ধক','Transistors and amplifiers'),
  ('phy2',10,5,'সংখ্যা পদ্ধতি','Number systems'),
  ('phy2',10,6,'লজিক গেট ও বুলিয়ান বীজগণিত','Logic gates and Boolean algebra'),
  -- ২য় পত্র ১১: জ্যোতির্বিজ্ঞান
  ('phy2',11,1,'মহাবিশ্বের উৎপত্তি ও বিগ ব্যাং','Origin of the universe and the Big Bang'),
  ('phy2',11,2,'সৌরজগৎ ও ছায়াপথ','Solar system and galaxies'),
  ('phy2',11,3,'নক্ষত্রের জীবনচক্র','Life cycle of stars'),
  ('phy2',11,4,'কৃষ্ণগহ্বর','Black holes')
) as t(code, ch_no, pos, name_bn, name_en)
join subjects s on s.code = t.code
join chapters ch on ch.subject_id = s.id and ch.number = t.ch_no;
