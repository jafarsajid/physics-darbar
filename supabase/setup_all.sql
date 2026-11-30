-- Physics Darbar: whole database in one file (all migrations in order). Generated 2026-12-01.

-- ═════ 0001_schema.sql
-- Physics Darbar: core schema
-- Run once in Supabase SQL editor (or `supabase db push`).
-- Principle: students never read question keys directly. Quizzes are served
-- and graded on the server; RLS is the last line of defence.

create extension if not exists "pgcrypto";
create extension if not exists vector with schema extensions;

-- ─────────────────────────────────────────────────────────────
-- Enums
-- ─────────────────────────────────────────────────────────────
create type user_role       as enum ('teacher', 'student');
create type medium          as enum ('bn', 'en');
create type track           as enum ('hsc', 'admission', 'csca');
create type q_format        as enum ('mcq', 'cq');
create type q_standard      as enum ('board', 'admission', 'csca');
create type q_novelty       as enum ('standard', 'twisted', 'novel');
create type review_status   as enum ('draft', 'approved', 'rejected');
create type quiz_kind       as enum ('quiz', 'exam', 'practice');
create type assignment_kind as enum ('quiz', 'note', 'simulation');
create type event_kind      as enum ('lecture', 'exam', 'deadline', 'other');

-- ─────────────────────────────────────────────────────────────
-- People
-- ─────────────────────────────────────────────────────────────
create table profiles (
  id                    uuid primary key references auth.users(id) on delete cascade,
  role                  user_role not null default 'student',
  username              text not null unique check (username ~ '^[a-z0-9_.-]{3,32}$'),
  full_name             text not null,
  medium                medium not null default 'bn',
  phone                 text,
  institution           text,
  is_active             boolean not null default true,
  must_change_password  boolean not null default true,
  ui_theme              text not null default 'dark' check (ui_theme in ('dark','light')),
  created_at            timestamptz not null default now()
);

create table batches (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  track       track not null default 'hsc',
  medium      medium not null default 'bn',
  is_private  boolean not null default false,   -- one-to-one tuition = private batch of one
  schedule    text,                             -- e.g. "শনি, মঙ্গল · সন্ধ্যা ৭টা"
  is_active   boolean not null default true,
  created_at  timestamptz not null default now()
);

create table batch_members (
  batch_id    uuid not null references batches(id) on delete cascade,
  student_id  uuid not null references profiles(id) on delete cascade,
  joined_at   timestamptz not null default now(),
  primary key (batch_id, student_id)
);

-- ─────────────────────────────────────────────────────────────
-- Syllabus map (the backbone)
-- subject → chapter → topic → formulas / question types
-- ─────────────────────────────────────────────────────────────
create table subjects (
  id       uuid primary key default gen_random_uuid(),
  code     text not null unique,            -- 'phy1', 'phy2'
  name_bn  text not null,
  name_en  text not null,
  position int  not null default 0
);

create table chapters (
  id          uuid primary key default gen_random_uuid(),
  subject_id  uuid not null references subjects(id) on delete cascade,
  number      int  not null,
  name_bn     text not null,
  name_en     text not null,
  unique (subject_id, number)
);

create table topics (
  id          uuid primary key default gen_random_uuid(),
  chapter_id  uuid not null references chapters(id) on delete cascade,
  position    int  not null default 0,
  name_bn     text not null,
  name_en     text not null
);

create table formulas (
  id          uuid primary key default gen_random_uuid(),
  topic_id    uuid not null references topics(id) on delete cascade,
  position    int  not null default 0,
  latex       text not null,
  label_bn    text,
  label_en    text,
  derivation  text,            -- markdown + KaTeX, step by step
  is_core     boolean not null default true   -- core formula vs case/type-specific
);

create table question_types (
  id              uuid primary key default gen_random_uuid(),
  topic_id        uuid not null references topics(id) on delete cascade,
  position        int  not null default 0,
  name_bn         text not null,
  name_en         text not null,
  description_bn  text,
  description_en  text
);

-- Teacher's private notes on any topic (e.g. which analogy to use)
create table teacher_notes (
  id          uuid primary key default gen_random_uuid(),
  topic_id    uuid not null references topics(id) on delete cascade,
  body        text not null,
  updated_at  timestamptz not null default now()
);

-- What has been taught, to whom
create table coverage (
  id          uuid primary key default gen_random_uuid(),
  topic_id    uuid references topics(id) on delete cascade,
  type_id     uuid references question_types(id) on delete cascade,
  batch_id    uuid references batches(id) on delete cascade,
  student_id  uuid references profiles(id) on delete cascade,
  taught_on   date not null default current_date,
  note        text,
  check ((topic_id is not null) <> (type_id is not null)),
  check ((batch_id is not null) <> (student_id is not null))
);

-- Students absent when a batch-level coverage was recorded (they get a catch-up list)
create table coverage_absent (
  coverage_id uuid not null references coverage(id) on delete cascade,
  student_id  uuid not null references profiles(id) on delete cascade,
  primary key (coverage_id, student_id)
);

-- ─────────────────────────────────────────────────────────────
-- Question bank
-- ─────────────────────────────────────────────────────────────
create table stems (                              -- উদ্দীপক
  id          uuid primary key default gen_random_uuid(),
  body        text not null,                      -- markdown + KaTeX
  image_path  text,
  lang        medium not null default 'bn',
  chapter_id  uuid references chapters(id) on delete set null,
  created_at  timestamptz not null default now()
);

create table questions (
  id                 uuid primary key default gen_random_uuid(),
  stem_id            uuid references stems(id) on delete cascade,
  part               text,                        -- 'ক','খ','গ','ঘ' for CQ
  format             q_format not null default 'mcq',
  body               text not null,
  image_path         text,
  options            jsonb,                       -- [{"key":"a","text":"..."}]
  lang               medium not null default 'bn',
  translation_group  uuid,                        -- same question in bn & en share this
  chapter_id         uuid references chapters(id) on delete set null,
  topic_id           uuid references topics(id) on delete set null,
  type_id            uuid references question_types(id) on delete set null,
  standard           q_standard not null default 'board',
  novelty            q_novelty  not null default 'standard',
  difficulty         smallint   not null default 3 check (difficulty between 1 and 5),
  marks              numeric    not null default 1,
  source_exam        text,                        -- 'HSC', 'BUET', 'DU-A', 'CSCA'…
  source_board       text,
  source_year        int,
  source_note        text,                        -- URLs / references used by AI
  ai_generated       boolean not null default false,
  ai_flags           jsonb,                       -- warnings from automatic checks
  review_status      review_status not null default 'approved',
  embedding          vector(1536),
  created_at         timestamptz not null default now()
);
create index on questions (chapter_id);
create index on questions (type_id);
create index on questions (translation_group);

-- Answers live in a separate table so a mistaken select can never leak them
create table question_keys (
  question_id   uuid primary key references questions(id) on delete cascade,
  correct       jsonb not null,                   -- MCQ: ["b"]; CQ: model answer text
  explanation   text,                             -- markdown + KaTeX
  simulation_id uuid                              -- optional link to a simulation
);

-- ─────────────────────────────────────────────────────────────
-- Quizzes, assignments, attempts
-- ─────────────────────────────────────────────────────────────
create table quizzes (
  id              uuid primary key default gen_random_uuid(),
  title           text not null,
  kind            quiz_kind not null default 'quiz',
  time_limit_sec  int,                            -- null = untimed
  shuffle         boolean not null default true,
  show_review     boolean not null default true,  -- show explanations after submit
  recipe          jsonb,                          -- how it was built, e.g. {"board":7,"admission":3}
  created_at      timestamptz not null default now()
);

create table quiz_questions (
  quiz_id      uuid not null references quizzes(id) on delete cascade,
  question_id  uuid not null references questions(id) on delete cascade,
  position     int  not null default 0,
  primary key (quiz_id, question_id)
);

create table notes (                              -- note sheets / PDFs
  id          uuid primary key default gen_random_uuid(),
  title       text not null,
  chapter_id  uuid references chapters(id) on delete set null,
  lang        medium not null default 'bn',
  body        text,                               -- markdown source
  file_path   text,                               -- generated PDF in storage
  created_at  timestamptz not null default now()
);

create table simulations (
  id          uuid primary key default gen_random_uuid(),
  slug        text not null unique,               -- 'projectile', 'shm'…
  title_bn    text not null,
  title_en    text not null,
  topic_id    uuid references topics(id) on delete set null,
  is_verified boolean not null default false,
  config      jsonb
);

create table assignments (
  id                 uuid primary key default gen_random_uuid(),
  kind               assignment_kind not null default 'quiz',
  quiz_id            uuid references quizzes(id) on delete cascade,
  note_id            uuid references notes(id) on delete cascade,
  simulation_id      uuid references simulations(id) on delete cascade,
  title              text not null,
  instructions       text,
  target_batch_id    uuid references batches(id) on delete cascade,
  target_student_id  uuid references profiles(id) on delete cascade,
  opens_at           timestamptz not null default now(),
  due_at             timestamptz,
  max_attempts       int not null default 1,
  created_at         timestamptz not null default now(),
  check ((target_batch_id is not null) <> (target_student_id is not null))
);

create table attempts (
  id             uuid primary key default gen_random_uuid(),
  quiz_id        uuid not null references quizzes(id) on delete cascade,
  assignment_id  uuid references assignments(id) on delete set null,  -- null = self-study
  student_id     uuid not null references profiles(id) on delete cascade,
  started_at     timestamptz not null default now(),
  submitted_at   timestamptz,
  score          numeric,
  max_score      numeric
);
create index on attempts (student_id);

create table answers (
  attempt_id   uuid not null references attempts(id) on delete cascade,
  question_id  uuid not null references questions(id) on delete cascade,
  chosen       jsonb,
  is_correct   boolean,
  time_ms      int,                               -- careless vs conceptual
  answered_at  timestamptz not null default now(),
  primary key (attempt_id, question_id)
);

-- ─────────────────────────────────────────────────────────────
-- Communication & calendar
-- ─────────────────────────────────────────────────────────────
create table announcements (
  id                 uuid primary key default gen_random_uuid(),
  title              text not null,
  body               text,
  target_batch_id    uuid references batches(id) on delete cascade,
  target_student_id  uuid references profiles(id) on delete cascade,  -- both null = everyone
  pinned             boolean not null default false,
  created_at         timestamptz not null default now()
);

create table events (
  id             uuid primary key default gen_random_uuid(),
  title          text not null,
  kind           event_kind not null default 'lecture',
  starts_at      timestamptz not null,
  ends_at        timestamptz,
  batch_id       uuid references batches(id) on delete cascade,
  student_id     uuid references profiles(id) on delete cascade,      -- both null = everyone
  assignment_id  uuid references assignments(id) on delete cascade,
  recurrence     jsonb,                           -- {"weekly":[6,2],"until":"2027-03-01"}
  created_at     timestamptz not null default now()
);

-- ─────────────────────────────────────────────────────────────
-- AI settings & usage (teacher only)
-- ─────────────────────────────────────────────────────────────
create table ai_settings (
  id                  boolean primary key default true check (id),   -- single row
  task_models         jsonb not null default '{
    "notes":        {"provider":"anthropic","model":"claude-haiku-4-5"},
    "mcq_simple":   {"provider":"anthropic","model":"claude-haiku-4-5"},
    "mcq_hard":     {"provider":"anthropic","model":"claude-sonnet-4-6"},
    "cq":           {"provider":"anthropic","model":"claude-sonnet-4-6"},
    "explain":      {"provider":"anthropic","model":"claude-sonnet-4-6"},
    "extract":      {"provider":"anthropic","model":"claude-sonnet-4-6"},
    "translate":    {"provider":"anthropic","model":"claude-haiku-4-5"}
  }'::jsonb,
  monthly_budget_usd  numeric not null default 10,
  review_required     boolean not null default true,
  web_search          boolean not null default true
);
insert into ai_settings default values;

create table ai_usage (
  id             uuid primary key default gen_random_uuid(),
  task           text not null,
  provider       text not null,
  model          text not null,
  input_tokens   int  not null default 0,
  output_tokens  int  not null default 0,
  cost_usd       numeric not null default 0,
  created_at     timestamptz not null default now()
);

-- ─────────────────────────────────────────────────────────────
-- Helpers
-- ─────────────────────────────────────────────────────────────
create or replace function is_teacher() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role = 'teacher' and is_active);
$$;

create or replace function my_batch_ids() returns setof uuid
language sql stable security definer set search_path = public as $$
  select batch_id from batch_members where student_id = auth.uid();
$$;

-- Per-student, per-question-type performance (feeds weakness reports & roadmap)
create or replace view student_type_stats with (security_invoker = true) as
select
  at.student_id,
  q.type_id,
  q.topic_id,
  q.chapter_id,
  count(*)                                         as answered,
  count(*) filter (where an.is_correct)            as correct,
  round(100.0 * count(*) filter (where an.is_correct) / nullif(count(*),0), 1) as pct,
  round(avg(an.time_ms))                           as avg_time_ms,
  count(*) filter (where q.novelty = 'novel')      as novel_answered,
  count(*) filter (where q.novelty = 'novel' and an.is_correct) as novel_correct,
  max(an.answered_at)                              as last_answered_at
from answers an
join attempts at on at.id = an.attempt_id
join questions q on q.id = an.question_id
where at.submitted_at is not null
group by at.student_id, q.type_id, q.topic_id, q.chapter_id;

-- ─────────────────────────────────────────────────────────────
-- Row Level Security
-- ─────────────────────────────────────────────────────────────
alter table profiles        enable row level security;
alter table batches         enable row level security;
alter table batch_members   enable row level security;
alter table subjects        enable row level security;
alter table chapters        enable row level security;
alter table topics          enable row level security;
alter table formulas        enable row level security;
alter table question_types  enable row level security;
alter table teacher_notes   enable row level security;
alter table coverage        enable row level security;
alter table coverage_absent enable row level security;
alter table stems           enable row level security;
alter table questions       enable row level security;
alter table question_keys   enable row level security;
alter table quizzes         enable row level security;
alter table quiz_questions  enable row level security;
alter table notes           enable row level security;
alter table simulations     enable row level security;
alter table assignments     enable row level security;
alter table attempts        enable row level security;
alter table answers         enable row level security;
alter table announcements   enable row level security;
alter table events          enable row level security;
alter table ai_settings     enable row level security;
alter table ai_usage        enable row level security;

-- Teacher can do everything everywhere
do $$
declare t text;
begin
  foreach t in array array[
    'profiles','batches','batch_members','subjects','chapters','topics','formulas',
    'question_types','teacher_notes','coverage','coverage_absent','stems','questions',
    'question_keys','quizzes','quiz_questions','notes','simulations','assignments',
    'attempts','answers','announcements','events','ai_settings','ai_usage'
  ] loop
    execute format('create policy teacher_all on %I for all using (is_teacher()) with check (is_teacher())', t);
  end loop;
end $$;

-- Students: read-only, and only their own world.
create policy own_profile on profiles for select using (id = auth.uid());

create policy my_batches on batches for select using (id in (select my_batch_ids()));
create policy my_memberships on batch_members for select using (student_id = auth.uid());

-- Syllabus map, formulas, types, simulations: readable by every signed-in user
create policy read_subjects  on subjects       for select using (auth.uid() is not null);
create policy read_chapters  on chapters       for select using (auth.uid() is not null);
create policy read_topics    on topics         for select using (auth.uid() is not null);
create policy read_formulas  on formulas       for select using (auth.uid() is not null);
create policy read_types     on question_types for select using (auth.uid() is not null);
create policy read_sims      on simulations    for select using (auth.uid() is not null);

create policy my_coverage on coverage for select
  using (student_id = auth.uid() or batch_id in (select my_batch_ids()));
create policy my_absences on coverage_absent for select using (student_id = auth.uid());

create policy my_assignments on assignments for select
  using (target_student_id = auth.uid() or target_batch_id in (select my_batch_ids()));

create policy my_notes on notes for select using (
  exists (select 1 from assignments a
          where a.note_id = notes.id
            and (a.target_student_id = auth.uid() or a.target_batch_id in (select my_batch_ids())))
);

create policy my_attempts on attempts for select using (student_id = auth.uid());
create policy my_answers on answers for select
  using (exists (select 1 from attempts a where a.id = answers.attempt_id
                 and a.student_id = auth.uid() and a.submitted_at is not null));

create policy my_announcements on announcements for select using (
  (target_batch_id is null and target_student_id is null)
  or target_student_id = auth.uid()
  or target_batch_id in (select my_batch_ids())
);

create policy my_events on events for select using (
  (batch_id is null and student_id is null)
  or student_id = auth.uid()
  or batch_id in (select my_batch_ids())
);


-- NOTE: questions, question_keys, quizzes, quiz_questions, stems, teacher_notes,
-- ai_settings and ai_usage have NO student policies on purpose. Students receive
-- questions (without keys) from the server while an attempt is open, and
-- explanations only after submitting.

-- ═════ 0002_seed_syllabus.sql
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

-- ═════ 0003_subjects.sql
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

-- ═════ 0004_private_helpers.sql
-- Keep RLS helper functions out of the public API (not callable via /rest/v1/rpc)
create schema if not exists private;
alter function public.is_teacher() set schema private;
alter function public.my_batch_ids() set schema private;
revoke all on function private.is_teacher() from public, anon;
revoke all on function private.my_batch_ids() from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.is_teacher() to authenticated;
grant execute on function private.my_batch_ids() to authenticated;

-- ═════ 0005_csca.sql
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

-- ═════ 0006_starter_questions.sql
-- Starter MCQs for testing the quiz flow. Written by Claude (AI), numeric answers checked by code.
-- They are marked ai_generated + draft: they appear in the bank as "needs review" and are NOT
-- used in quizzes until the mentor approves them. They are not past board questions.

create function pg_temp.add_mcq(
  p_subject text, p_chapter int, p_lang medium, p_standard q_standard, p_novelty q_novelty, p_diff int,
  p_body text, p_a text, p_b text, p_c text, p_d text, p_correct text, p_expl text
) returns void language plpgsql as $$
declare qid uuid; cid uuid;
begin
  select ch.id into cid from chapters ch join subjects s on s.id = ch.subject_id
   where s.code = p_subject and ch.number = p_chapter;
  insert into questions (chapter_id, format, body, options, lang, standard, novelty, difficulty, ai_generated, review_status)
  values (cid, 'mcq', p_body,
    jsonb_build_array(jsonb_build_object('key','a','text',p_a), jsonb_build_object('key','b','text',p_b),
                      jsonb_build_object('key','c','text',p_c), jsonb_build_object('key','d','text',p_d)),
    p_lang, p_standard, p_novelty, p_diff, true, 'draft')
  returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, jsonb_build_array(p_correct), p_expl);
end $$;

-- ───── HSC Physics 1st paper (Bangla) ─────
select pg_temp.add_mcq('phy1',1,'bn','board','standard',1,'বলের মাত্রা কোনটি?','$[MLT^{-2}]$','$[ML^2T^{-2}]$','$[MLT^{-1}]$','$[ML^{-1}T^{-2}]$','a','$F = ma$, তাই মাত্রা $[M][LT^{-2}] = [MLT^{-2}]$।');
select pg_temp.add_mcq('phy1',1,'bn','board','standard',2,'একটি স্ক্রু গজের পিচ $1\,\text{mm}$ এবং বৃত্তাকার স্কেলে $100$ ভাগ থাকলে লঘিষ্ঠ গণন কত?','$0.1\,\text{mm}$','$0.01\,\text{mm}$','$0.001\,\text{mm}$','$1\,\text{mm}$','b','লঘিষ্ঠ গণন $= \dfrac{\text{পিচ}}{\text{বৃত্তাকার স্কেলের ভাগ}} = \dfrac{1}{100} = 0.01\,\text{mm}$।');
select pg_temp.add_mcq('phy1',2,'bn','board','standard',2,'$\vec A = 2\hat i + 3\hat j$ এবং $\vec B = 4\hat i - \hat j$ হলে $\vec A \cdot \vec B$ এর মান কত?','$5$','$11$','$8$','$-3$','a','$\vec A\cdot\vec B = (2)(4) + (3)(-1) = 8 - 3 = 5$।');
select pg_temp.add_mcq('phy1',2,'bn','admission','twisted',3,'দুটি সমান মানের ভেক্টরের লব্ধির মান যেকোনো একটি ভেক্টরের মানের সমান হলে তাদের মধ্যবর্তী কোণ কত?','$60^\circ$','$90^\circ$','$120^\circ$','$180^\circ$','c','$R^2 = P^2 + P^2 + 2P^2\cos\theta = P^2 \Rightarrow \cos\theta = -\tfrac12 \Rightarrow \theta = 120^\circ$।');
select pg_temp.add_mcq('phy1',3,'bn','board','standard',1,'একটি বস্তুকে $20\,\text{m s}^{-1}$ বেগে খাড়া উপরের দিকে নিক্ষেপ করা হলো। সর্বোচ্চ উচ্চতা কত? ($g = 10\,\text{m s}^{-2}$)','$10\,\text{m}$','$20\,\text{m}$','$40\,\text{m}$','$2\,\text{m}$','b','সর্বোচ্চ উচ্চতায় $v = 0$: $h = \dfrac{u^2}{2g} = \dfrac{400}{20} = 20\,\text{m}$।');
select pg_temp.add_mcq('phy1',3,'bn','board','twisted',3,'একই বেগে $30^\circ$ ও $60^\circ$ কোণে নিক্ষিপ্ত দুটি প্রাসের অনুভূমিক পাল্লার অনুপাত কত?','$1:1$','$1:\sqrt3$','$\sqrt3:1$','$1:2$','a','$R = \dfrac{u^2\sin2\theta}{g}$; $\sin60^\circ = \sin120^\circ$, তাই $\theta$ ও $(90^\circ-\theta)$ কোণে পাল্লা সমান।');
select pg_temp.add_mcq('phy1',4,'bn','board','standard',1,'$2\,\text{kg}$ ভরের একটি বস্তুর উপর $10\,\text{N}$ বল $3\,\text{s}$ ধরে ক্রিয়া করলে ভরবেগের পরিবর্তন কত?','$15\,\text{kg m s}^{-1}$','$30\,\text{kg m s}^{-1}$','$60\,\text{kg m s}^{-1}$','$5\,\text{kg m s}^{-1}$','b','ভরবেগের পরিবর্তন = বলের ঘাত $= Ft = 10 \times 3 = 30\,\text{kg m s}^{-1}$। ভর এখানে লাগে না।');
select pg_temp.add_mcq('phy1',4,'bn','board','standard',2,'$5\,\text{kg}$ ভরের একটি বস্তু অনুভূমিক তলে চলছে। গতীয় ঘর্ষণ সহগ $0.4$ হলে ঘর্ষণ বল কত? ($g = 9.8\,\text{m s}^{-2}$)','$19.6\,\text{N}$','$2\,\text{N}$','$12.25\,\text{N}$','$49\,\text{N}$','a','$f = \mu mg = 0.4 \times 5 \times 9.8 = 19.6\,\text{N}$।');
select pg_temp.add_mcq('phy1',5,'bn','board','standard',2,'$2\,\text{kg}$ ভরের একটি বস্তুর বেগ $3\,\text{m s}^{-1}$ থেকে $5\,\text{m s}^{-1}$ করতে কত কাজ করতে হবে?','$4\,\text{J}$','$16\,\text{J}$','$34\,\text{J}$','$8\,\text{J}$','b','কাজ-শক্তি উপপাদ্য: $W = \tfrac12 m(v^2-u^2) = \tfrac12 \times 2 \times (25-9) = 16\,\text{J}$।');
select pg_temp.add_mcq('phy1',5,'bn','board','standard',2,'একটি পাম্প $10\,\text{s}$ এ $100\,\text{kg}$ পানি $5\,\text{m}$ উপরে তোলে। পাম্পের ক্ষমতা কত? ($g = 9.8\,\text{m s}^{-2}$)','$490\,\text{W}$','$4900\,\text{W}$','$49\,\text{W}$','$50\,\text{W}$','a','$P = \dfrac{mgh}{t} = \dfrac{100 \times 9.8 \times 5}{10} = 490\,\text{W}$।');
select pg_temp.add_mcq('phy1',6,'bn','board','standard',2,'পৃথিবীর ব্যাসার্ধ $R$। ভূপৃষ্ঠ থেকে $R$ উচ্চতায় অভিকর্ষজ ত্বরণ কত?','$g/2$','$g/4$','$2g$','$g$','b','$g'' = g\left(\dfrac{R}{R+h}\right)^2 = g\left(\dfrac{R}{2R}\right)^2 = \dfrac g4$।');
select pg_temp.add_mcq('phy1',6,'bn','board','standard',1,'ভূপৃষ্ঠে মুক্তিবেগের মান প্রায় কত?','$7.9\,\text{km s}^{-1}$','$11.2\,\text{km s}^{-1}$','$9.8\,\text{km s}^{-1}$','$3.1\,\text{km s}^{-1}$','b','$v_e = \sqrt{2gR} \approx 11.2\,\text{km s}^{-1}$। $7.9\,\text{km s}^{-1}$ হলো ভূপৃষ্ঠের কাছে কক্ষীয় বেগ।');
select pg_temp.add_mcq('phy1',7,'bn','board','standard',1,'ইয়ং-এর গুণাঙ্কের SI একক কোনটি?','$\text{N m}$','$\text{N m}^{-2}$','$\text{N}$','$\text{N m}^{-1}$','b','$Y = \dfrac{\text{পীড়ন}}{\text{বিকৃতি}}$; বিকৃতি এককহীন, তাই একক পীড়নের মতো: $\text{N m}^{-2}$ (Pa)।');
select pg_temp.add_mcq('phy1',7,'bn','board','standard',1,'$2\,\text{m}$ দীর্ঘ একটি তারের দৈর্ঘ্য $1\,\text{mm}$ বৃদ্ধি পেলে দৈর্ঘ্য বিকৃতি কত?','$5\times10^{-4}$','$2\times10^{-3}$','$5\times10^{-3}$','$0.5$','a','বিকৃতি $= \dfrac{\Delta L}{L} = \dfrac{0.001}{2} = 5\times10^{-4}$।');
select pg_temp.add_mcq('phy1',8,'bn','board','standard',1,'সরল দোলকের কার্যকর দৈর্ঘ্য $4$ গুণ করলে দোলনকাল কত গুণ হবে?','$2$ গুণ','$4$ গুণ','অর্ধেক','অপরিবর্তিত','a','$T = 2\pi\sqrt{l/g}$, তাই $T \propto \sqrt l$; $\sqrt4 = 2$।');
select pg_temp.add_mcq('phy1',8,'bn','board','standard',1,'সরল ছন্দিত স্পন্দনে কোন অবস্থানে কণার বেগ সর্বোচ্চ?','সাম্যাবস্থানে','সর্বোচ্চ সরণের অবস্থানে','বিস্তারের অর্ধেক দূরত্বে','সব অবস্থানে সমান','a','$v = \omega\sqrt{A^2 - x^2}$; $x = 0$ (সাম্যাবস্থান) হলে $v$ সর্বোচ্চ $= \omega A$।');
select pg_temp.add_mcq('phy1',9,'bn','board','standard',1,'একটি তরঙ্গের কম্পাঙ্ক $500\,\text{Hz}$ ও তরঙ্গদৈর্ঘ্য $0.68\,\text{m}$ হলে তরঙ্গবেগ কত?','$340\,\text{m s}^{-1}$','$735\,\text{m s}^{-1}$','$0.00136\,\text{m s}^{-1}$','$500.68\,\text{m s}^{-1}$','a','$v = f\lambda = 500 \times 0.68 = 340\,\text{m s}^{-1}$।');
select pg_temp.add_mcq('phy1',9,'bn','board','standard',1,'$256\,\text{Hz}$ ও $260\,\text{Hz}$ কম্পাঙ্কের দুটি সুরশলাকা একসাথে বাজালে প্রতি সেকেন্ডে কয়টি বীট শোনা যাবে?','$2$','$4$','$516$','$258$','b','বীট সংখ্যা = কম্পাঙ্কের পার্থক্য $= 260 - 256 = 4$।');
select pg_temp.add_mcq('phy1',10,'bn','board','standard',2,'আদর্শ গ্যাসের পরম তাপমাত্রা $4$ গুণ করলে গড় বর্গবেগের মূল (rms বেগ) কত গুণ হবে?','$2$ গুণ','$4$ গুণ','$16$ গুণ','$\sqrt2$ গুণ','a','$v_{rms} = \sqrt{3RT/M}$, তাই $v_{rms} \propto \sqrt T$; $\sqrt4 = 2$।');
select pg_temp.add_mcq('phy1',10,'bn','board','standard',1,'প্রমাণ তাপমাত্রা ও চাপে (STP) $1\,\text{mol}$ আদর্শ গ্যাসের আয়তন প্রায় কত?','$22.4\,\text{L}$','$2.24\,\text{L}$','$224\,\text{L}$','$11.2\,\text{L}$','a','$0^\circ\text{C}$ ও $1\,\text{atm}$ চাপে $V = \dfrac{nRT}{P} \approx 22.4\,\text{L}$।');

-- ───── HSC Physics 2nd paper (Bangla) ─────
select pg_temp.add_mcq('phy2',1,'bn','board','standard',2,'একটি কার্নো ইঞ্জিন $500\,\text{K}$ ও $300\,\text{K}$ তাপমাত্রার মধ্যে কাজ করে। এর দক্ষতা কত?','$40\%$','$60\%$','$30\%$','$67\%$','a','$\eta = 1 - \dfrac{T_2}{T_1} = 1 - \dfrac{300}{500} = 0.4 = 40\%$।');
select pg_temp.add_mcq('phy2',1,'bn','board','standard',1,'সমোষ্ণ প্রক্রিয়ায় আদর্শ গ্যাসের অন্তঃস্থ শক্তির পরিবর্তন কত?','শূন্য','বৃদ্ধি পায়','হ্রাস পায়','দ্বিগুণ হয়','a','আদর্শ গ্যাসের অন্তঃস্থ শক্তি শুধু তাপমাত্রার উপর নির্ভর করে; সমোষ্ণে $\Delta T = 0$, তাই $\Delta U = 0$।');
select pg_temp.add_mcq('phy2',2,'bn','board','standard',1,'দুটি বিন্দু আধানের মধ্যবর্তী দূরত্ব দ্বিগুণ করলে তাদের মধ্যকার বল কত হবে?','$F/2$','$F/4$','$2F$','$4F$','b','কুলম্বের সূত্র: $F \propto \dfrac{1}{r^2}$; দূরত্ব দ্বিগুণ হলে বল $\tfrac14$ গুণ।');
select pg_temp.add_mcq('phy2',2,'bn','board','standard',2,'$10\,\mu\text{F}$ ধারকত্বের একটি ধারককে $100\,\text{V}$ বিভবে চার্জিত করলে সঞ্চিত শক্তি কত?','$0.05\,\text{J}$','$0.5\,\text{J}$','$5\times10^{-4}\,\text{J}$','$1\,\text{J}$','a','$U = \tfrac12 CV^2 = \tfrac12 \times 10^{-5} \times 10^4 = 0.05\,\text{J}$।');
select pg_temp.add_mcq('phy2',3,'bn','board','standard',1,'$4\,\Omega$ ও $12\,\Omega$ রোধ সমান্তরালে যুক্ত করলে তুল্য রোধ কত?','$16\,\Omega$','$3\,\Omega$','$8\,\Omega$','$0.33\,\Omega$','b','$R_p = \dfrac{R_1R_2}{R_1+R_2} = \dfrac{48}{16} = 3\,\Omega$।');
select pg_temp.add_mcq('phy2',3,'bn','board','standard',2,'একটি কোষের তড়িচ্চালক শক্তি $12\,\text{V}$ ও অভ্যন্তরীণ রোধ $1\,\Omega$। বহিঃরোধ $5\,\Omega$ হলে বর্তনীর প্রবাহ কত?','$2\,\text{A}$','$2.4\,\text{A}$','$12\,\text{A}$','$1.5\,\text{A}$','a','$I = \dfrac{E}{R + r} = \dfrac{12}{5 + 1} = 2\,\text{A}$। অভ্যন্তরীণ রোধ বাদ দিলে ভুল উত্তর $2.4\,\text{A}$ আসে।');
select pg_temp.add_mcq('phy2',4,'bn','board','twisted',2,'একটি আধান চৌম্বক ক্ষেত্রের সমান্তরালে চললে তার উপর চৌম্বক বল কত?','$qvB$','শূন্য','$qv/B$','$qB/v$','b','$F = qvB\sin\theta$; সমান্তরালে $\theta = 0$, তাই $F = 0$।');
select pg_temp.add_mcq('phy2',4,'bn','board','standard',1,'দুটি সমান্তরাল তারে একই দিকে প্রবাহ চললে তারা পরস্পরকে কী করে?','আকর্ষণ করে','বিকর্ষণ করে','কোনো বল নেই','ঘুরতে থাকে','a','একই দিকের প্রবাহ আকর্ষণ করে, বিপরীত দিকের প্রবাহ বিকর্ষণ করে।');
select pg_temp.add_mcq('phy2',5,'bn','board','standard',1,'পরিবর্তী প্রবাহের শীর্ষ ভোল্টেজ $311\,\text{V}$ হলে rms মান প্রায় কত?','$220\,\text{V}$','$311\,\text{V}$','$440\,\text{V}$','$156\,\text{V}$','a','$V_{rms} = \dfrac{V_0}{\sqrt2} = \dfrac{311}{1.414} \approx 220\,\text{V}$।');
select pg_temp.add_mcq('phy2',5,'bn','board','standard',1,'একটি ট্রান্সফরমারের মুখ্য কুণ্ডলীতে $200$ পাক ও গৌণ কুণ্ডলীতে $1000$ পাক। মুখ্যে $220\,\text{V}$ দিলে গৌণে ভোল্টেজ কত?','$44\,\text{V}$','$1100\,\text{V}$','$220\,\text{V}$','$1000\,\text{V}$','b','$\dfrac{V_s}{V_p} = \dfrac{N_s}{N_p} \Rightarrow V_s = 220 \times \dfrac{1000}{200} = 1100\,\text{V}$।');
select pg_temp.add_mcq('phy2',6,'bn','board','standard',1,'একটি উত্তল লেন্সের ফোকাস দূরত্ব $20\,\text{cm}$ হলে তার ক্ষমতা কত?','$+5\,\text{D}$','$-5\,\text{D}$','$+0.05\,\text{D}$','$+20\,\text{D}$','a','$P = \dfrac{1}{f\,(\text{m})} = \dfrac{1}{0.2} = +5\,\text{D}$; উত্তল লেন্সের ক্ষমতা ধনাত্মক।');
select pg_temp.add_mcq('phy2',6,'bn','board','standard',1,'কাচের প্রতিসরাঙ্ক $1.5$ হলে কাচে আলোর বেগ কত?','$2\times10^8\,\text{m s}^{-1}$','$4.5\times10^8\,\text{m s}^{-1}$','$3\times10^8\,\text{m s}^{-1}$','$1.5\times10^8\,\text{m s}^{-1}$','a','$v = \dfrac{c}{n} = \dfrac{3\times10^8}{1.5} = 2\times10^8\,\text{m s}^{-1}$।');
select pg_temp.add_mcq('phy2',7,'bn','board','standard',2,'ইয়ং-এর দ্বিচিড় পরীক্ষায় $\lambda = 600\,\text{nm}$, পর্দার দূরত্ব $1\,\text{m}$ এবং চিড়দ্বয়ের দূরত্ব $0.5\,\text{mm}$ হলে ডোরার প্রস্থ কত?','$1.2\,\text{mm}$','$0.3\,\text{mm}$','$12\,\text{mm}$','$0.12\,\text{mm}$','a','$\beta = \dfrac{\lambda D}{d} = \dfrac{600\times10^{-9} \times 1}{0.5\times10^{-3}} = 1.2\times10^{-3}\,\text{m}$।');
select pg_temp.add_mcq('phy2',7,'bn','board','standard',1,'আলোর সমবর্তন প্রমাণ করে যে আলো —','অনুপ্রস্থ তরঙ্গ','অনুদৈর্ঘ্য তরঙ্গ','কণা প্রবাহ','স্থির তরঙ্গ','a','শুধু অনুপ্রস্থ তরঙ্গের কম্পনকে একটি তলে সীমাবদ্ধ করা যায়, তাই সমবর্তন অনুপ্রস্থ প্রকৃতির প্রমাণ।');
select pg_temp.add_mcq('phy2',8,'bn','board','standard',2,'$5\times10^{14}\,\text{Hz}$ কম্পাঙ্কের একটি ফোটনের শক্তি কত? ($h = 6.63\times10^{-34}\,\text{J s}$)','$3.32\times10^{-19}\,\text{J}$','$1.33\times10^{-48}\,\text{J}$','$6.63\times10^{-19}\,\text{J}$','$3.32\times10^{-20}\,\text{J}$','a','$E = hf = 6.63\times10^{-34} \times 5\times10^{14} \approx 3.32\times10^{-19}\,\text{J}$।');
select pg_temp.add_mcq('phy2',8,'bn','admission','standard',3,'কোনো বস্তু $0.6c$ বেগে চললে কাল দীর্ঘায়নের গুণক $\gamma$ কত?','$1.25$','$0.8$','$1.6$','$0.6$','a','$\gamma = \dfrac{1}{\sqrt{1 - v^2/c^2}} = \dfrac{1}{\sqrt{1 - 0.36}} = \dfrac{1}{0.8} = 1.25$।');
select pg_temp.add_mcq('phy2',9,'bn','board','standard',2,'একটি তেজস্ক্রিয় পদার্থের অর্ধায়ু $5$ দিন। $20$ দিন পর মূল পদার্থের কত অংশ অবশিষ্ট থাকবে?','$1/4$','$1/8$','$1/16$','$1/32$','c','$20$ দিন $= 4$টি অর্ধায়ু; অবশিষ্ট $= (1/2)^4 = 1/16$।');
select pg_temp.add_mcq('phy2',9,'bn','board','standard',1,'হাইড্রোজেন পরমাণুর প্রথম বোর কক্ষপথে ইলেকট্রনের শক্তি কত?','$-13.6\,\text{eV}$','$-3.4\,\text{eV}$','$+13.6\,\text{eV}$','$-1.51\,\text{eV}$','a','$E_n = -\dfrac{13.6}{n^2}\,\text{eV}$; $n = 1$ হলে $-13.6\,\text{eV}$।');
select pg_temp.add_mcq('phy2',10,'bn','board','standard',1,'p-টাইপ অর্ধপরিবাহী তৈরিতে কোন ভেজাল মেশানো হয়?','বোরন','ফসফরাস','আর্সেনিক','অ্যান্টিমনি','a','p-টাইপের জন্য ত্রিযোজী (গ্রাহক) পরমাণু লাগে, যেমন বোরন। বাকিগুলো পঞ্চযোজী, n-টাইপ বানায়।');
select pg_temp.add_mcq('phy2',10,'bn','board','standard',1,'$(1011)_2$ এর দশমিক মান কত?','$11$','$13$','$9$','$1011$','a','$1\cdot2^3 + 0\cdot2^2 + 1\cdot2^1 + 1\cdot2^0 = 8 + 0 + 2 + 1 = 11$।');
select pg_temp.add_mcq('phy2',11,'bn','board','standard',1,'আলোকবর্ষ কিসের একক?','দূরত্বের','সময়ের','বেগের','শক্তির','a','আলো এক বছরে যত দূরত্ব অতিক্রম করে, তা এক আলোকবর্ষ (প্রায় $9.46\times10^{15}\,\text{m}$)।');
select pg_temp.add_mcq('phy2',11,'bn','board','standard',2,'চন্দ্রশেখর সীমা প্রায় কত সৌর ভরের সমান?','$1.4$','$3$','$0.5$','$10$','a','এর চেয়ে বেশি ভরের শ্বেত বামন নিজের মহাকর্ষে টিকে থাকতে পারে না; সীমাটি প্রায় $1.4$ সৌর ভর।');

-- ───── CSCA Mathematics (English) ─────
select pg_temp.add_mcq('csca_math',1,'en','csca','standard',1,'If $A = \{1, 2, 3\}$ and $B = \{2, 3, 4\}$, then $A \cap B =$','$\{2, 3\}$','$\{1, 2, 3, 4\}$','$\{1\}$','$\{4\}$','a','The intersection contains the elements common to both sets: $2$ and $3$.');
select pg_temp.add_mcq('csca_math',1,'en','csca','standard',2,'The solution set of $x^2 - 5x + 6 < 0$ is','$2 < x < 3$','$x < 2$ or $x > 3$','$-3 < x < -2$','$x > 3$','a','$x^2 - 5x + 6 = (x-2)(x-3) < 0$ holds between the roots: $2 < x < 3$.');
select pg_temp.add_mcq('csca_math',2,'en','csca','standard',1,'The domain of $f(x) = \log_2(x - 1)$ is','$x > 1$','$x \ge 1$','$x > 0$','all real numbers','a','A logarithm needs a positive argument: $x - 1 > 0 \Rightarrow x > 1$.');
select pg_temp.add_mcq('csca_math',2,'en','csca','standard',1,'In an arithmetic sequence, $a_1 = 3$ and $d = 4$. Find $a_{10}$.','$39$','$43$','$40$','$35$','a','$a_n = a_1 + (n-1)d = 3 + 9 \times 4 = 39$.');
select pg_temp.add_mcq('csca_math',2,'en','csca','standard',2,'If $f(x) = x^3$, then $f''(2) =$','$12$','$8$','$6$','$4$','a','$f''(x) = 3x^2$, so $f''(2) = 3 \times 4 = 12$.');
select pg_temp.add_mcq('csca_math',3,'en','csca','standard',2,'The distance from the origin to the line $3x + 4y - 10 = 0$ is','$2$','$10$','$5$','$2.5$','a','$d = \dfrac{|3\cdot0 + 4\cdot0 - 10|}{\sqrt{3^2 + 4^2}} = \dfrac{10}{5} = 2$.');
select pg_temp.add_mcq('csca_math',3,'en','csca','standard',1,'The modulus of the complex number $z = 3 + 4i$ is','$5$','$7$','$25$','$1$','a','$|z| = \sqrt{3^2 + 4^2} = \sqrt{25} = 5$.');
select pg_temp.add_mcq('csca_math',4,'en','csca','standard',1,'Two fair coins are tossed. The probability of getting two heads is','$\tfrac14$','$\tfrac12$','$\tfrac34$','$\tfrac13$','a','Outcomes: HH, HT, TH, TT — only one of four is HH.');
select pg_temp.add_mcq('csca_math',4,'en','csca','standard',1,'The mean of the data $2, 4, 6, 8$ is','$5$','$4$','$6$','$20$','a','Mean $= \dfrac{2 + 4 + 6 + 8}{4} = \dfrac{20}{4} = 5$.');

-- ───── CSCA Physics (English) ─────
select pg_temp.add_mcq('csca_phy',1,'en','csca','standard',1,'A car starts from rest with acceleration $2\,\text{m/s}^2$. How far does it travel in $5\,\text{s}$?','$25\,\text{m}$','$10\,\text{m}$','$50\,\text{m}$','$12.5\,\text{m}$','a','$s = \tfrac12 at^2 = \tfrac12 \times 2 \times 25 = 25\,\text{m}$.');
select pg_temp.add_mcq('csca_phy',1,'en','csca','standard',1,'A $6\,\text{N}$ horizontal force acts on a $2\,\text{kg}$ block on a frictionless surface. Its acceleration is','$3\,\text{m/s}^2$','$12\,\text{m/s}^2$','$0.33\,\text{m/s}^2$','$4\,\text{m/s}^2$','a','$a = F/m = 6/2 = 3\,\text{m/s}^2$.');
select pg_temp.add_mcq('csca_phy',1,'en','csca','standard',2,'The period of a simple pendulum of length $1\,\text{m}$ ($g = 9.8\,\text{m/s}^2$) is about','$2.0\,\text{s}$','$1.0\,\text{s}$','$6.3\,\text{s}$','$0.5\,\text{s}$','a','$T = 2\pi\sqrt{l/g} = 2\pi\sqrt{1/9.8} \approx 2.0\,\text{s}$.');
select pg_temp.add_mcq('csca_phy',2,'en','csca','standard',1,'Two $6\,\Omega$ resistors are connected in series to a $12\,\text{V}$ battery (no internal resistance). The current is','$1\,\text{A}$','$2\,\text{A}$','$4\,\text{A}$','$0.5\,\text{A}$','a','$R = 6 + 6 = 12\,\Omega$, so $I = V/R = 12/12 = 1\,\text{A}$.');
select pg_temp.add_mcq('csca_phy',2,'en','csca','standard',2,'A straight wire of length $0.3\,\text{m}$ carries $2\,\text{A}$ perpendicular to a $0.5\,\text{T}$ field. The magnetic force on it is','$0.3\,\text{N}$','$3\,\text{N}$','$0.15\,\text{N}$','$1.2\,\text{N}$','a','$F = BIL = 0.5 \times 2 \times 0.3 = 0.3\,\text{N}$.');
select pg_temp.add_mcq('csca_phy',3,'en','csca','standard',2,'A gas expands by $0.002\,\text{m}^3$ at a constant pressure of $1.0\times10^5\,\text{Pa}$. The work done by the gas is','$200\,\text{J}$','$2000\,\text{J}$','$20\,\text{J}$','$50\,\text{J}$','a','$W = P\Delta V = 1.0\times10^5 \times 0.002 = 200\,\text{J}$.');
select pg_temp.add_mcq('csca_phy',3,'en','csca','standard',1,'At constant pressure, the absolute temperature of an ideal gas is doubled. Its volume','doubles','halves','stays the same','becomes four times','a','$PV = nRT$ with $P$ constant gives $V \propto T$.');
select pg_temp.add_mcq('csca_phy',4,'en','csca','standard',2,'The critical angle for light going from glass ($n = 1.5$) to air is about','$41.8^\circ$','$48.2^\circ$','$30^\circ$','$60^\circ$','a','$\sin C = 1/n = 1/1.5 = 0.667$, so $C \approx 41.8^\circ$.');
select pg_temp.add_mcq('csca_phy',5,'en','csca','standard',1,'In the photoelectric effect, if the light frequency is below the threshold frequency, then','no electrons are emitted, however bright the light','fewer electrons are emitted','electrons are emitted with lower speed','emission starts after a delay','a','Each photon has energy $hf$; below threshold $hf$ is less than the work function, so no electron escapes regardless of intensity.');
select pg_temp.add_mcq('csca_phy',5,'en','csca','standard',1,'After three half-lives, what fraction of a radioactive sample remains?','$1/8$','$1/3$','$1/6$','$1/9$','a','$(1/2)^3 = 1/8$.');

-- ═════ 0007_csca_chemistry.sql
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

-- ═════ 0008_csca_chem_starters.sql
-- A few starter CSCA Chemistry MCQs (AI-written, drafts awaiting mentor review)
create function pg_temp.add_mcq(
  p_subject text, p_chapter int, p_lang medium, p_standard q_standard, p_novelty q_novelty, p_diff int,
  p_body text, p_a text, p_b text, p_c text, p_d text, p_correct text, p_expl text
) returns void language plpgsql as $$
declare qid uuid; cid uuid;
begin
  select ch.id into cid from chapters ch join subjects s on s.id = ch.subject_id
   where s.code = p_subject and ch.number = p_chapter;
  insert into questions (chapter_id, format, body, options, lang, standard, novelty, difficulty, ai_generated, review_status)
  values (cid, 'mcq', p_body,
    jsonb_build_array(jsonb_build_object('key','a','text',p_a), jsonb_build_object('key','b','text',p_b),
                      jsonb_build_object('key','c','text',p_c), jsonb_build_object('key','d','text',p_d)),
    p_lang, p_standard, p_novelty, p_diff, true, 'draft')
  returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, jsonb_build_array(p_correct), p_expl);
end $$;

select pg_temp.add_mcq('csca_chem',1,'en','csca','standard',1,'What is the pH of a $0.01\,\text{mol/L}$ HCl solution?','$2$','$1$','$12$','$0.01$','a','HCl is a strong acid, so $[\text{H}^+] = 10^{-2}\,\text{mol/L}$ and $\text{pH} = -\log_{10}(10^{-2}) = 2$.');
select pg_temp.add_mcq('csca_chem',1,'en','csca','standard',1,'How many moles are in $36\,\text{g}$ of water ($M = 18\,\text{g/mol}$)?','$2\,\text{mol}$','$0.5\,\text{mol}$','$18\,\text{mol}$','$36\,\text{mol}$','a','$n = m/M = 36/18 = 2\,\text{mol}$.');
select pg_temp.add_mcq('csca_chem',2,'en','csca','standard',2,'Which of these is a redox reaction?','$\text{Zn} + \text{CuSO}_4 \rightarrow \text{ZnSO}_4 + \text{Cu}$','$\text{NaCl} + \text{AgNO}_3 \rightarrow \text{AgCl} + \text{NaNO}_3$','$\text{HCl} + \text{NaOH} \rightarrow \text{NaCl} + \text{H}_2\text{O}$','$\text{CaCO}_3 \rightarrow \text{CaO} + \text{CO}_2$','a','Zn goes from oxidation state $0$ to $+2$ (oxidised) and Cu from $+2$ to $0$ (reduced). The others keep every oxidation state unchanged.');
select pg_temp.add_mcq('csca_chem',3,'en','csca','standard',2,'For $\text{N}_2(g) + 3\text{H}_2(g) \rightleftharpoons 2\text{NH}_3(g)$, increasing the pressure shifts the equilibrium','to the right','to the left','nowhere','first left, then right','a','Le Chatelier: higher pressure favours the side with fewer gas moles — $2$ on the right versus $4$ on the left.');
select pg_temp.add_mcq('csca_chem',4,'en','csca','standard',1,'Which gas turns limewater milky?','$\text{CO}_2$','$\text{O}_2$','$\text{H}_2$','$\text{N}_2$','a','$\text{CO}_2 + \text{Ca(OH)}_2 \rightarrow \text{CaCO}_3\!\downarrow + \text{H}_2\text{O}$; the insoluble $\text{CaCO}_3$ makes it milky.');

-- ═════ 0009_programs.sql
-- Programs: the context everything hangs off.
-- category → exam → session (exam year) → version (medium) → subjects
create type program_category as enum ('academic', 'admission', 'scholarship');

-- Catalogue of exams. New exams (e.g. another scholarship test) = one new row.
create table exams (
  code               text primary key,                 -- ssc | hsc | engineering | varsity | csca
  category           program_category not null,
  name_bn            text not null,
  name_en            text not null,
  syllabus_exam      text not null,                    -- which subjects.exam to draw chapters from
  question_standard  q_standard not null,              -- default question level for this exam
  position           int not null default 0,
  is_active          boolean not null default true
);

insert into exams (code, category, name_bn, name_en, syllabus_exam, question_standard, position) values
  ('ssc',         'academic',    'এসএসসি',                    'SSC',                      'ssc',  'board',     1),
  ('hsc',         'academic',    'এইচএসসি',                   'HSC',                      'hsc',  'board',     2),
  ('engineering', 'admission',   'ইঞ্জিনিয়ারিং ভর্তি',          'Engineering admission',    'hsc',  'admission', 3),
  ('varsity',     'admission',   'ভার্সিটি ভর্তি (ক-ইউনিট)',     'University admission (Ka unit)', 'hsc', 'admission', 4),
  ('csca',        'scholarship', 'CSCA',                       'CSCA',                     'csca', 'csca',      5);

-- A program = exam + session year + version, e.g. "HSC-28 · বাংলা"
create table programs (
  id            uuid primary key default gen_random_uuid(),
  exam_code     text not null references exams(code),
  session_year  int  not null check (session_year between 2020 and 2100),
  medium        medium not null,
  is_archived   boolean not null default false,
  created_at    timestamptz not null default now(),
  unique (exam_code, session_year, medium)
);

alter table batches add column program_id uuid references programs(id) on delete set null;

-- Which program(s) a student is in, and which subjects they take with you in each
create table enrollments (
  student_id  uuid not null references profiles(id) on delete cascade,
  program_id  uuid not null references programs(id) on delete cascade,
  subject_id  uuid not null references subjects(id) on delete cascade,
  created_at  timestamptz not null default now(),
  primary key (student_id, program_id, subject_id)
);
create index on enrollments (program_id);

alter table exams       enable row level security;
alter table programs    enable row level security;
alter table enrollments enable row level security;

create policy teacher_all on exams       for all using (private.is_teacher()) with check (private.is_teacher());
create policy teacher_all on programs    for all using (private.is_teacher()) with check (private.is_teacher());
create policy teacher_all on enrollments for all using (private.is_teacher()) with check (private.is_teacher());

create policy read_exams on exams for select using (auth.uid() is not null);
create policy my_programs on programs for select using (
  id in (select program_id from enrollments where student_id = auth.uid())
  or id in (select b.program_id from batches b where b.id in (select private.my_batch_ids()))
);
create policy my_enrollments on enrollments for select using (student_id = auth.uid());

-- ═════ 0010_topic_notes.sql
-- Topic notes: the "smart elder brother" explanation for each topic, per language.
-- Body is markdown with $math$ and simulation shortcodes like  ::sim[projectile]
create table topic_notes (
  id          uuid primary key default gen_random_uuid(),
  topic_id    uuid not null references topics(id) on delete cascade,
  lang        medium not null,
  body        text not null,
  is_published boolean not null default true,
  ai_generated boolean not null default false,
  updated_at  timestamptz not null default now(),
  unique (topic_id, lang)
);

-- Subjects a student studies: from enrollments and from their batches
create or replace function private.my_subject_ids() returns setof uuid
language sql stable security definer set search_path = public as $$
  select subject_id from enrollments where student_id = auth.uid()
  union
  select bs.subject_id from batch_subjects bs where bs.batch_id in (select private.my_batch_ids());
$$;
revoke all on function private.my_subject_ids() from public, anon;
grant execute on function private.my_subject_ids() to authenticated;

alter table topic_notes enable row level security;
create policy teacher_all on topic_notes for all using (private.is_teacher()) with check (private.is_teacher());
create policy my_notes on topic_notes for select using (
  is_published and exists (
    select 1 from topics t join chapters c on c.id = t.chapter_id
    where t.id = topic_notes.topic_id and c.subject_id in (select private.my_subject_ids())
  )
);

-- Announcements can target a whole program (e.g. everyone in HSC-28 · Bangla)
alter table announcements add column target_program_id uuid references programs(id) on delete cascade;
drop policy if exists my_announcements on announcements;
create policy my_announcements on announcements for select using (
  (target_batch_id is null and target_student_id is null and target_program_id is null)
  or target_student_id = auth.uid()
  or target_batch_id in (select private.my_batch_ids())
  or target_program_id in (select program_id from enrollments where student_id = auth.uid())
);

-- Events can target a program too
alter table events add column program_id uuid references programs(id) on delete cascade;
drop policy if exists my_events on events;
create policy my_events on events for select using (
  (batch_id is null and student_id is null and program_id is null)
  or student_id = auth.uid()
  or batch_id in (select private.my_batch_ids())
  or program_id in (select program_id from enrollments where student_id = auth.uid())
);

-- ═════ 0011_content_kinematics.sql
-- Content: HSC Physics 1st paper, Chapter 3 (Kinematics) in Bangla + CSCA Kinematics in English.
-- Written by Claude in the mentor's style: real-life example → concept → formulas → question types → traps.
-- Numbers in worked examples were checked by code.

create function pg_temp.note(p_subject text, p_ch int, p_pos int, p_lang medium, p_body text) returns void
language plpgsql as $f$
declare tid uuid;
begin
  select t.id into tid from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
   where s.code = p_subject and c.number = p_ch and t.position = p_pos;
  if tid is null then raise exception 'topic not found % % %', p_subject, p_ch, p_pos; end if;
  insert into topic_notes (topic_id, lang, body, ai_generated) values (tid, p_lang, p_body, true)
  on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
end $f$;

-- ───────────── ৩.১ অবস্থান, সরণ, বেগ ও ত্বরণ
select pg_temp.note('phy1', 3, 1, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
তুমি বাসা থেকে রিকশায় করে কলেজে গেলে। রিকশা গলি ঘুরে ঘুরে মোট **৩ কিমি** চালাল, কিন্তু ম্যাপে বাসা থেকে কলেজ সোজা লাইনে মাত্র **২ কিমি**। প্রথমটা **দূরত্ব**, দ্বিতীয়টা **সরণ**।

আবার কলেজ শেষে একই পথে বাসায় ফিরলে দূরত্ব হলো ৬ কিমি, কিন্তু সরণ **শূন্য**। কারণ তুমি যেখান থেকে শুরু করেছিলে, সেখানেই ফিরে এসেছ।

## ধারণা
- **অবস্থান** ($\vec r$): একটা নির্দিষ্ট বিন্দু (মূলবিন্দু) থেকে বস্তু কোথায় আছে।
- **সরণ** ($\Delta\vec r$): শুরু থেকে শেষ বিন্দু পর্যন্ত সোজা তীর। ভেক্টর, পথের উপর নির্ভর করে না।
- **দূরত্ব**: আসলে কতটা পথ গেছ। স্কেলার, কখনো ঋণাত্মক হয় না।
- **বেগ** = সরণের হার; **দ্রুতি** = দূরত্বের হার।
- **ত্বরণ** = বেগের পরিবর্তনের হার। ব্রেক কষলে ত্বরণ গতির উল্টো দিকে, তাকে **মন্দন** বলি।

> মনে রাখার কৌশল: যা **কোথায় গেলে** বলে তা সরণ; যা **কতটা হাঁটলে** বলে তা দূরত্ব।

## মূল সূত্র
$$\bar v = \frac{\Delta \vec r}{\Delta t}, \qquad \vec v = \frac{d\vec r}{dt}, \qquad \vec a = \frac{d\vec v}{dt} = \frac{d^2\vec r}{dt^2}$$

গড় দ্রুতি $= \dfrac{\text{মোট দূরত্ব}}{\text{মোট সময়}}$, গড় বেগ $= \dfrac{\text{মোট সরণ}}{\text{মোট সময়}}$। দুটো সমান হয় শুধু তখন, যখন বস্তু সোজা এক দিকে চলে।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **অবস্থান ফাংশন থেকে বেগ-ত্বরণ:** $x = 3t^2 + 2t$ দেওয়া থাকলে অন্তরীকরণ করো: $v = 6t + 2$, $a = 6$।
2. **গড় দ্রুতি বনাম গড় বেগ:** বৃত্তের অর্ধেক বা পুরো এক চক্কর ঘোরার প্রশ্ন। পুরো চক্করে সরণ শূন্য, তাই গড় বেগও শূন্য।
3. **যাওয়া-আসার গড় দ্রুতি:** $v_1$ বেগে গিয়ে $v_2$ বেগে ফিরলে গড় দ্রুতি $\dfrac{2v_1v_2}{v_1+v_2}$, সাধারণ গড় $\dfrac{v_1+v_2}{2}$ না।

## সাধারণ ভুল
- গড় দ্রুতি বের করতে দুই দ্রুতির সাধারণ গড় নেওয়া।
- "ত্বরণ ঋণাত্মক মানে বস্তু থেমে যাচ্ছে" ভাবা। ঋণাত্মক ত্বরণ শুধু দিক বোঝায়। বেগও ঋণাত্মক হলে বস্তু আসলে আরও জোরে চলছে।

## নিজে যাচাই করো
৬০ km/h বেগে গিয়ে ৪০ km/h বেগে একই পথে ফিরলে গড় দ্রুতি কত? **উত্তর:** $\dfrac{2 \times 60 \times 40}{100} = 48$ km/h (৫০ না!)।
$note$);

-- ───────────── ৩.২ সমত্বরণে গতির সমীকরণ
select pg_temp.note('phy1', 3, 2, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
বাস স্টপ থেকে একটা বাস স্থির অবস্থা থেকে ছাড়ল, প্রতি সেকেন্ডে বেগ $2\,\text{m s}^{-1}$ করে বাড়ছে। ১০ সেকেন্ড পরে বেগ কত, আর কতটা পথ গেল? এই প্রশ্নের উত্তর দেয় সমত্বরণের তিন সমীকরণ।

উত্তর: $v = 0 + 2 \times 10 = 20\,\text{m s}^{-1}$ (প্রায় 72 km/h), আর $s = \tfrac12 \times 2 \times 10^2 = 100\,\text{m}$।

## ধারণা
ত্বরণ **ধ্রুব** থাকলে (সমান সময়ে বেগ সমান পরিমাণ বাড়ে বা কমে) গতিকে পাঁচটা রাশি দিয়ে পুরো বর্ণনা করা যায়: $u, v, a, s, t$। যেকোনো তিনটা জানলে বাকি দুইটা বের হয়।

## মূল সূত্র ও উৎপত্তি
$v$–$t$ লেখচিত্র একটা সরলরেখা, যার ঢাল $a$:
$$v = u + at$$
লেখচিত্রের নিচের ক্ষেত্রফল = সরণ (একটা ট্রাপিজিয়াম):
$$s = \frac{u+v}{2}\,t = ut + \tfrac12 at^2$$
প্রথম দুই সমীকরণ থেকে $t$ বাদ দিলে:
$$v^2 = u^2 + 2as$$
$n$-তম সেকেন্ডে অতিক্রান্ত দূরত্ব:
$$s_n = u + \frac{a}{2}(2n-1)$$

## কোন সূত্র কখন? (টাইপ বাছাইয়ের কৌশল)
- প্রশ্নে **সময় নেই** → $v^2 = u^2 + 2as$
- **শেষ বেগ নেই** → $s = ut + \tfrac12 at^2$
- **সরণ নেই** → $v = u + at$
- "**অমুক তম সেকেন্ডে**" → $s_n$ সূত্র

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **ব্রেক কষার প্রশ্ন:** $20\,\text{m s}^{-1}$ বেগের গাড়ি $5\,\text{m s}^{-2}$ মন্দনে থামলে কতদূর যাবে? $0 = 20^2 - 2(5)s \Rightarrow s = 40\,\text{m}$।
2. **$n$-তম সেকেন্ড:** স্থির থেকে $2\,\text{m s}^{-2}$ ত্বরণে ৫ম সেকেন্ডে দূরত্ব $= 0 + 1 \times 9 = 9\,\text{m}$।
3. **দুই গাড়ির দৌড় বা ধরাধরি:** দুইজনের $s$ সমান বসিয়ে $t$ বের করা।
4. **গ ও ঘ-তে "যুক্তিসহ মতামত":** যেমন চালক কি সময়মতো থামতে পারবে? থামার দূরত্ব আর সামনের বাধার দূরত্ব তুলনা করো।

## সাধারণ ভুল
- মন্দনকে ঋণাত্মক না ধরা। ব্রেক মানে $a$ ঋণাত্মক।
- একক না মেলানো: km/h থেকে m/s করতে $\times \dfrac{5}{18}$।
- সমীকরণগুলো শুধু **ধ্রুব ত্বরণে** খাটে।

## নিজে যাচাই করো
72 km/h বেগের মোটরসাইকেল ৪ সেকেন্ডে থামল। মন্দন কত? **উত্তর:** $72 \times \tfrac{5}{18} = 20\,\text{m s}^{-1}$, $a = \dfrac{0-20}{4} = -5\,\text{m s}^{-2}$।
$note$);

-- ───────────── ৩.৩ পড়ন্ত বস্তু
select pg_temp.note('phy1', 3, 3, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ছাদ থেকে হাত ফসকে একটা মোবাইল পড়ে গেল। ৩ সেকেন্ড পরে মাটিতে পড়ল। ছাদ কত উঁচু, আর মাটিতে পড়ার মুহূর্তে বেগ কত?

$h = \tfrac12 g t^2 = \tfrac12 \times 9.8 \times 9 = 44.1\,\text{m}$ (প্রায় ১৪–১৫ তলা!), $v = gt = 29.4\,\text{m s}^{-1}$।

## ধারণা
বাতাসের বাধা উপেক্ষা করলে সব বস্তু, ভারী বা হালকা, একই ত্বরণে পড়ে: $g \approx 9.8\,\text{m s}^{-2}$। গ্যালিলিও এটাই দেখিয়েছিলেন। পালক আস্তে পড়ে শুধু বাতাসের বাধার জন্য। চাঁদে পালক আর হাতুড়ি একসাথে পড়ে।

পড়ন্ত বস্তু আসলে সমত্বরণে গতিরই একটা বিশেষ রূপ, যেখানে $a = g$।

## মূল সূত্র (স্থির অবস্থা থেকে ছেড়ে দিলে, $u = 0$)
$$v = gt, \qquad h = \tfrac12 g t^2, \qquad v^2 = 2gh$$
$n$-তম সেকেন্ডে পতন:
$$h_n = \frac{g}{2}(2n-1)$$

**খাড়া উপরে ছুড়লে** ($u$ বেগে): সর্বোচ্চ উচ্চতা $H = \dfrac{u^2}{2g}$, উঠতে সময় $t = \dfrac{u}{g}$, আর হাতে ফিরতে মোট $\dfrac{2u}{g}$।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **উচ্চতা থেকে সময় বা বেগ:** উপরের উদাহরণের মতো।
2. **শেষ সেকেন্ডে কত পড়ল:** ৪ সেকেন্ডে পড়লে শেষ সেকেন্ডে $\dfrac{9.8}{2}(2 \times 4 - 1) = 34.3\,\text{m}$। মোট উচ্চতার অর্ধেকের বেশি পথ শুধু শেষ সেকেন্ডেই!
3. **একটা উপরে, একটা নিচে:** একই সময়ে একটা বল উপরে ছোড়া আর আরেকটা ছেড়ে দেওয়া হলো, কখন দেখা হবে।
4. **বেলুন বা লিফট থেকে পড়া:** বেলুন উপরে উঠছে এমন অবস্থায় পাথর ছেড়ে দিলে পাথরের আদিবেগ বেলুনের বেগের সমান, শূন্য না। এটা টুইস্টেড প্রশ্নের প্রিয় ফাঁদ।

## সাধারণ ভুল
- উপরে ছোড়ার সময় $g$-এর চিহ্ন গুলিয়ে ফেলা। উপরের দিক ধনাত্মক ধরলে $a = -g$।
- "সর্বোচ্চ উচ্চতায় ত্বরণ শূন্য" ভাবা। ভুল! সেখানে বেগ শূন্য, কিন্তু ত্বরণ তখনও $g$, নিচের দিকে।

## নিজে যাচাই করো
$19.6\,\text{m s}^{-1}$ বেগে খাড়া উপরে ছোড়া বল কত সেকেন্ড পরে হাতে ফিরবে? **উত্তর:** $\dfrac{2 \times 19.6}{9.8} = 4\,\text{s}$।
$note$);

-- ───────────── ৩.৪ গতির লেখচিত্র
select pg_temp.note('phy1', 3, 4, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
গুগল ম্যাপে তোমার যাত্রার "সময় বনাম দূরত্ব" দেখলে জ্যামে আটকে থাকার সময়টা একটা **সমান্তরাল দাগ**, আর ফাঁকা রাস্তায় **খাড়া দাগ**। লেখচিত্র এক নজরে পুরো যাত্রার গল্প বলে দেয়।

## ধারণা: তিনটা প্রশ্ন সব লেখচিত্রের চাবি
1. **ঢাল কী বোঝায়?**
2. **নিচের ক্ষেত্রফল কী বোঝায়?**
3. **আকৃতি কেমন** (সরল না বাঁকা)?

- **$x$–$t$:** ঢাল = বেগ। সরলরেখা হলে বেগ ধ্রুব, বাঁকা (পরাবৃত্ত) হলে ত্বরণ আছে।
- **$v$–$t$:** ঢাল = ত্বরণ, নিচের ক্ষেত্রফল = সরণ।
- **$a$–$t$:** নিচের ক্ষেত্রফল = বেগের পরিবর্তন।

::sim[motion-graph]

> স্লাইডারে $a = 0$ করে দেখো: $x$–$t$ সরলরেখা হয়ে যায়, আর $v$–$t$ অনুভূমিক। এবার $u$ ঋণাত্মক আর $a$ ধনাত্মক দাও: বস্তু প্রথমে পেছনে যায়, থামে, তারপর সামনে আসে।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **$v$–$t$ লেখচিত্র দেখে মোট সরণ:** ক্ষেত্রফলকে ত্রিভুজ, আয়ত আর ট্রাপিজিয়ামে ভাগ করে যোগ করো।
2. **কোন অংশে ত্বরণ, কোন অংশে মন্দন:** ঢালের চিহ্ন দেখো।
3. **লেখচিত্র মেলানো (MCQ):** যেমন খাড়া উপরে ছোড়া বলের $v$–$t$ হবে নিচের দিকে নামা সরলরেখা, যেটা সময় অক্ষ কেটে যায়।
4. **গ/ঘ:** দুই গাড়ির $v$–$t$ লেখচিত্র দিয়ে কে আগে পৌঁছাবে, তা ক্ষেত্রফল তুলনা করে বের করা।

## সাধারণ ভুল
- $x$–$t$ লেখচিত্রের নিচের ক্ষেত্রফলকে কিছু একটা ভাবা। এর কোনো ভৌত অর্থ নেই।
- $v$–$t$-তে সময় অক্ষের নিচের ক্ষেত্রফল ঋণাত্মক সরণ। **মোট দূরত্ব** চাইলে সেটাকে ধনাত্মক ধরে যোগ করতে হয়।
$note$);

-- ───────────── ৩.৫ প্রক্ষেপণ
select pg_temp.note('phy1', 3, 5, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ক্রিকেটে ব্যাটসম্যান ছক্কা মারার সময় বল একটা সুন্দর বাঁকা পথে যায়। ফিল্ডার কোথায় দাঁড়ালে ক্যাচ ধরতে পারবে? বা ফুটবলে ফ্রি-কিকে বল কোন কোণে মারলে সবচেয়ে দূরে যাবে? সবই প্রক্ষেপণের প্রশ্ন।

## ধারণা: একটা গতিকে দুইটা আলাদা গতিতে ভাঙা
আসল চাবি একটাই: **অনুভূমিক আর উল্লম্ব গতি একে অপরের উপর নির্ভর করে না।**
- **অনুভূমিক দিকে** কোনো বল নেই (বাতাস উপেক্ষা করলে), তাই বেগ ধ্রুব: $u\cos\theta$।
- **উল্লম্ব দিকে** শুধু অভিকর্ষ, তাই এটা পড়ন্ত বস্তুর মতোই: আদিবেগ $u\sin\theta$, ত্বরণ $-g$।

এই দুইটা মিলেই পথটা হয় পরাবৃত্ত।

::sim[projectile]

> সিমুলেশনে কোণ ৩০° দিয়ে "তুলনা" চালু রাখো: হলুদ পথ (৬০°) অনেক উঁচুতে ওঠে, কিন্তু ঠিক একই জায়গায় নামে! এবার কোণ ৪৫° করো, পাল্লা সবচেয়ে বেশি।

## মূল সূত্র ও উৎপত্তি
উল্লম্ব দিকে, সর্বোচ্চ বিন্দুতে উল্লম্ব বেগ শূন্য:
$$t_{\text{শীর্ষ}} = \frac{u\sin\theta}{g}, \qquad T = \frac{2u\sin\theta}{g}$$
$$H = \frac{u^2\sin^2\theta}{2g}$$
অনুভূমিক দিকে, পুরো সময় $T$ ধরে ধ্রুব বেগে চলে:
$$R = u\cos\theta \times T = \frac{u^2 \sin 2\theta}{g}$$
সর্বোচ্চ পাল্লা $\theta = 45^\circ$-এ: $R_{\max} = \dfrac{u^2}{g}$।

**অনুভূমিকভাবে নিক্ষেপ** ($h$ উচ্চতা থেকে, $u$ বেগে):
$$t = \sqrt{\frac{2h}{g}}, \qquad x = u\sqrt{\frac{2h}{g}}$$

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **$u$ আর $\theta$ দিয়ে $T, H, R$:** $u = 20\,\text{m s}^{-1}$, $\theta = 30^\circ$ হলে $T \approx 2.04\,\text{s}$, $H \approx 5.10\,\text{m}$, $R \approx 35.35\,\text{m}$।
2. **$\theta$ আর $90^\circ - \theta$ (টুইস্টেড প্রিয়):** পাল্লা সমান, কারণ $\sin 2\theta = \sin(180^\circ - 2\theta)$।
3. **উঁচু থেকে অনুভূমিক নিক্ষেপ:** 20 m উঁচু ছাদ থেকে $10\,\text{m s}^{-1}$ বেগে ছুড়লে বল প্রায় $2.02\,\text{s}$ পরে, প্রায় $20.2\,\text{m}$ দূরে পড়বে।
4. **$H = R$ হলে কোণ কত:** $\tan\theta = 4$, অর্থাৎ $\theta \approx 76^\circ$।
5. **শীর্ষবিন্দুতে বেগ:** শূন্য না! $u\cos\theta$, শুধু অনুভূমিক অংশ।
6. **গ/ঘ:** ফিল্ডার বা দেয়াল দেওয়া থাকে, বল দেয়াল পার হবে কিনা। দেয়ালের দূরত্ব $x$-এ কত সময়ে যাবে বের করো, তারপর সেই সময়ে উচ্চতা দেয়ালের চেয়ে বেশি কিনা দেখো।

## সাধারণ ভুল
- শীর্ষবিন্দুতে বেগ শূন্য ধরা।
- অনুভূমিক নিক্ষেপে উড্ডয়নকালের জন্য $\dfrac{2u\sin\theta}{g}$ সূত্র বসানো। সেখানে $\theta = 0$, সময় আসে শুধু উচ্চতা থেকে।
- ক্যালকুলেটর **ডিগ্রি মোডে** না রাখা।

## নিজে যাচাই করো
কোন দুই কোণে $40\,\text{m s}^{-1}$ বেগে ছুড়লে পাল্লা সমান হবে, যদি একটা কোণ $25^\circ$ হয়? **উত্তর:** $65^\circ$।
$note$);

-- ───────────── ৩.৬ বৃত্তাকার গতি
select pg_temp.note('phy1', 3, 6, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
সিলিং ফ্যান ঘুরছে। মাঝখানের কাছের অংশ আর ব্লেডের মাথা, দুটোই একই সময়ে এক চক্কর ঘোরে, অথচ মাথার অংশ অনেক বেশি পথ যায়। তাই "কত দ্রুত ঘুরছে" দুইভাবে বলা যায়: **কৌণিক বেগ** (সবার জন্য এক) আর **রৈখিক বেগ** (দূরে গেলে বেশি)।

আরেকটা: গাড়ি মোড় নেওয়ার সময় তোমার শরীর বাইরের দিকে হেলে যায়। আসলে গাড়ি তোমাকে ভেতরের দিকে টানছে। সেই ভেতরের দিকের ত্বরণই **কেন্দ্রমুখী ত্বরণ**।

## ধারণা
সুষম বৃত্তাকার গতিতে দ্রুতি একই থাকে, কিন্তু **দিক প্রতি মুহূর্তে বদলায়**। দিক বদলানো মানে বেগ বদলানো, আর বেগ বদলানো মানে ত্বরণ আছে। এই ত্বরণ সবসময় **কেন্দ্রের দিকে**।

## মূল সূত্র
$$\omega = \frac{2\pi}{T} = 2\pi f, \qquad v = \omega r$$
$$a_c = \frac{v^2}{r} = \omega^2 r$$
rpm থেকে কৌণিক বেগ: $\omega = \dfrac{2\pi N}{60}$। যেমন ৩০০ rpm ফ্যানের $\omega \approx 31.4\,\text{rad s}^{-1}$।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **rpm থেকে $\omega$, $v$:** ফ্যান, চাকা, ঘড়ির কাঁটা।
2. **ঘড়ির কাঁটা:** সেকেন্ডের কাঁটার $T = 60\,\text{s}$, মিনিটের কাঁটার $3600\,\text{s}$, ঘণ্টার কাঁটার $12 \times 3600\,\text{s}$। এখান থেকে কৌণিক বেগের অনুপাতের MCQ আসে।
3. **মোড় নেওয়া গাড়ি:** $r = 50\,\text{m}$, $v = 10\,\text{m s}^{-1}$ হলে $a_c = 2\,\text{m s}^{-2}$। বলের অংশটা পরের অধ্যায়ে (কেন্দ্রমুখী বল) আসবে।
4. **অনুপাত:** দ্রুতি দ্বিগুণ হলে $a_c$ চার গুণ। ব্যাসার্ধ দ্বিগুণ হলে (একই $v$-তে) $a_c$ অর্ধেক।

## সাধারণ ভুল
- "দ্রুতি ধ্রুব, তাই ত্বরণ শূন্য" ভাবা।
- কেন্দ্রবিমুখী বলকে আসল বল ভাবা। মাটি থেকে দেখলে বাইরের দিকে কোনো বল নেই, শুধু জড়তা।
- rpm-কে সরাসরি rad/s ধরে বসানো।
$note$);

-- ───────────── CSCA Physics · Mechanics · Kinematics (English)
select pg_temp.note('csca_phy', 1, 1, 'en', $note$
## Start with something real
You take a bus from home. It leaves the stop from rest and speeds up by $2\,\text{m/s}$ every second. After 10 s it moves at $20\,\text{m/s}$ (about 72 km/h) and has covered $100\,\text{m}$. Kinematics is simply the language for describing this: **where**, **how fast**, and **how quickly the speed changes**.

## The ideas (no heavy maths needed)
- **Distance** is how much ground you covered. **Displacement** is the straight arrow from start to finish. Walk around a block and come home: distance 1 km, displacement 0.
- **Velocity** is displacement per second; **speed** is distance per second.
- **Acceleration** is how fast velocity changes. Braking means acceleration points backwards.

> If an object goes up and comes back down, its acceleration is $g$ downward the **whole** time — even at the top, where its velocity is momentarily zero.

## The four formulas (constant acceleration)
$$v = u + at \qquad s = ut + \tfrac12 at^2 \qquad v^2 = u^2 + 2as \qquad s = \frac{u+v}{2}\,t$$
Pick the formula that **does not** contain the quantity you don't know and don't need.

**Free fall** (from rest): $v = gt$, $h = \tfrac12 gt^2$, $v^2 = 2gh$.

## Graphs in one line each
- $x$–$t$: slope = velocity.
- $v$–$t$: slope = acceleration; area under it = displacement.

::sim[motion-graph]

## Projectiles
Split the motion into two independent parts: horizontal at constant speed $u\cos\theta$, vertical like free fall with initial speed $u\sin\theta$.
$$T = \frac{2u\sin\theta}{g}, \qquad H = \frac{u^2\sin^2\theta}{2g}, \qquad R = \frac{u^2\sin2\theta}{g}$$
Maximum range at $45^\circ$; angles $\theta$ and $90^\circ-\theta$ give the same range.

::sim[projectile]

## How CSCA asks (single-answer MCQs, about 75 s each)
1. **Direct substitution:** "starts from rest, $a = 2\,\text{m/s}^2$, distance in 5 s?" → $s = \tfrac12 \times 2 \times 25 = 25\,\text{m}$.
2. **Ratio scaling (very common):** if the launch speed doubles, $H$ and $R$ become **4×**, but $T$ only **2×**. Look at the power of $u$ in each formula.
3. **Reading a graph:** area under $v$–$t$, or the sign of the slope.
4. **Concept traps:** velocity at the top of a projectile is $u\cos\theta$, not zero; acceleration at the top is $g$, not zero.

## Common traps
- Mixing km/h and m/s: multiply km/h by $\tfrac{5}{18}$.
- Using the "same time" for both bodies when one starts later.
- Calculator in radian mode for angle questions.

## Quick self-check
A stone is dropped from rest and lands after 3 s ($g = 9.8\,\text{m/s}^2$). How high was it? **Answer:** $\tfrac12 \times 9.8 \times 9 = 44.1\,\text{m}$.
$note$);

-- ═════ 0013_announcements_push.sql
-- Announcements v2: who has seen what, phone push subscriptions, server-only secrets.

-- Who has read which announcement (for "seen 12/18" and the 🔔 unread badge)
create table if not exists announcement_reads (
  announcement_id uuid not null references announcements(id) on delete cascade,
  student_id      uuid not null references profiles(id) on delete cascade,
  read_at         timestamptz not null default now(),
  primary key (announcement_id, student_id)
);
create index if not exists announcement_reads_student on announcement_reads (student_id);
alter table announcement_reads enable row level security;
create policy teacher_all on announcement_reads for all using (private.is_teacher()) with check (private.is_teacher());
create policy own_reads_select on announcement_reads for select using (student_id = auth.uid());
create policy own_reads_insert on announcement_reads for insert with check (
  student_id = auth.uid()
  and announcement_id in (select id from announcements)   -- only ones the student can see (RLS on announcements)
);

-- How many phones got the push, for the mentor's list
alter table announcements add column if not exists push_sent int not null default 0;

-- Web Push subscriptions (one row per phone/browser). Written by the server (service role) only.
create table if not exists push_subscriptions (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references profiles(id) on delete cascade,
  endpoint    text not null unique,
  p256dh      text not null,
  auth        text not null,
  user_agent  text,
  created_at  timestamptz not null default now()
);
create index if not exists push_subscriptions_user on push_subscriptions (user_id);
alter table push_subscriptions enable row level security;
create policy own_subs_select on push_subscriptions for select using (user_id = auth.uid());
create policy teacher_read on push_subscriptions for select using (private.is_teacher());

-- Server-only secrets (VAPID keys are generated by the app on first use).
-- RLS on, no policies: only the service role can read or write.
create table if not exists app_secrets (
  key    text primary key,
  value  text not null
);
alter table app_secrets enable row level security;
revoke all on app_secrets from anon, authenticated;

-- ═════ 0014_notes_phy1_ch1_ch2.sql
-- Content: HSC Physics 1st paper, Chapter 1 (Physical world & measurement) and Chapter 2 (Vectors), Bangla.
-- Same shape as the kinematics notes: real example → concept → formulas → how the board asks → traps → self-check.
-- Worked numbers checked by code.

create function pg_temp.note(p_subject text, p_ch int, p_pos int, p_lang medium, p_body text) returns void
language plpgsql as $f$
declare tid uuid;
begin
  select t.id into tid from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
   where s.code = p_subject and c.number = p_ch and t.position = p_pos;
  if tid is null then raise exception 'topic %/%/% not found', p_subject, p_ch, p_pos; end if;
  insert into topic_notes (topic_id, lang, body) values (tid, p_lang, p_body)
  on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
end $f$;

-- ───────────── Chapter 1 · ভৌতজগৎ ও পরিমাপ

select pg_temp.note('phy1', 1, 1, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
মোবাইলের GPS তোমার অবস্থান কয়েক মিটারের মধ্যে বলে দেয়। এর পেছনে আছে নিউটনের বলবিদ্যা (উপগ্রহের কক্ষপথ), ম্যাক্সওয়েলের তড়িৎচুম্বক তরঙ্গ (সংকেত) আর আইনস্টাইনের আপেক্ষিকতা (উপগ্রহের ঘড়ি সংশোধন)। একটা যন্ত্রেই পদার্থবিজ্ঞানের তিন যুগ।

## ধারণা
পদার্থবিজ্ঞান হলো পদার্থ আর শক্তি এবং এদের পারস্পরিক ক্রিয়া নিয়ে বিজ্ঞান। বড় শাখাগুলো: বলবিদ্যা, তাপ, শব্দ, আলো, তড়িৎ ও চুম্বকত্ব, আধুনিক পদার্থবিজ্ঞান (পরমাণু, নিউক্লিয়াস, কোয়ান্টাম)।

**বিজ্ঞানের পদ্ধতি:** পর্যবেক্ষণ → প্রশ্ন → **অনুকল্প** (পরীক্ষা করা যায় এমন আন্দাজ) → পরীক্ষা → বারবার প্রমাণিত হলে **তত্ত্ব** → সংক্ষিপ্ত, সবসময় খাটে এমন সম্পর্ক হলে **সূত্র**।

## ক্রমবিকাশের মাইলফলক
- **আর্কিমিডিস:** প্লবতা, লিভারের নীতি
- **গ্যালিলিও:** পরীক্ষানির্ভর বিজ্ঞানের সূচনা, পড়ন্ত বস্তু
- **নিউটন (১৬৮৭):** গতিসূত্র ও মহাকর্ষ, চিরায়ত বলবিদ্যা
- **ম্যাক্সওয়েল:** তড়িৎ, চুম্বক আর আলো একই তরঙ্গ
- **প্ল্যাঙ্ক (১৯০০):** শক্তির কোয়ান্টাম, আধুনিক পদার্থবিজ্ঞানের শুরু
- **আইনস্টাইন (১৯০৫):** আপেক্ষিকতা, ফটোতড়িৎ ক্রিয়া
- **সত্যেন্দ্রনাথ বসু:** বোস-আইনস্টাইন পরিসংখ্যান, "বোসন" কণার নাম তাঁর নামে
- **জগদীশচন্দ্র বসু:** ক্ষুদ্র তড়িৎচুম্বক (মাইক্রোওয়েভ) তরঙ্গ নিয়ে অগ্রণী কাজ

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **জ্ঞানমূলক (ক):** "অনুকল্প কী?", "বোসন কণা কার নামে?"
2. **অনুধাবন (খ):** তত্ত্ব আর সূত্রের পার্থক্য, কেন নিউটনের বলবিদ্যা আলোর কাছাকাছি বেগে খাটে না।
3. MCQ-তে ব্যক্তি আর আবিষ্কার মেলানো।

## সাধারণ ভুল
- তত্ত্ব আর সূত্র গুলিয়ে ফেলা। সূত্র বলে "কী হয়", তত্ত্ব ব্যাখ্যা করে "কেন হয়"।
- নিউটনের বলবিদ্যাকে "ভুল" বলা। এটা সাধারণ বেগ আর আকারে নিখুঁত, শুধু খুব দ্রুত বা খুব ক্ষুদ্রে আপেক্ষিকতা বা কোয়ান্টাম লাগে।

## নিজে যাচাই করো
আধুনিক পদার্থবিজ্ঞানের সূচনা কোন আবিষ্কার দিয়ে? **উত্তর:** প্ল্যাঙ্কের কোয়ান্টাম তত্ত্ব (১৯০০)।
$note$);

select pg_temp.note('phy1', 1, 2, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
দোকানে "৫০০ গ্রাম চিনি" চাইলে সবাই একই পরিমাণ বোঝে, কারণ গ্রাম একটা সর্বজনীন একক। বিজ্ঞানেও তাই: সারা পৃথিবী একই **SI** পদ্ধতি ব্যবহার করে।

## ধারণা
**মৌলিক রাশি:** যা অন্য রাশির উপর নির্ভর করে না। SI-তে সাতটা:

| রাশি | একক | প্রতীক |
|---|---|---|
| দৈর্ঘ্য | মিটার | m |
| ভর | কিলোগ্রাম | kg |
| সময় | সেকেন্ড | s |
| তাপমাত্রা | কেলভিন | K |
| তড়িৎ প্রবাহ | অ্যাম্পিয়ার | A |
| দীপন তীব্রতা | ক্যান্ডেলা | cd |
| পদার্থের পরিমাণ | মোল | mol |

**লব্ধ রাশি:** মৌলিক রাশি থেকে তৈরি। যেমন বেগ ($\text{m s}^{-1}$), বল ($\text{N} = \text{kg m s}^{-2}$), চাপ ($\text{Pa} = \text{N m}^{-2}$)।

## এককের সংজ্ঞা (সংক্ষেপে)
- **মিটার:** আলো শূন্যস্থানে $\tfrac{1}{299\,792\,458}$ সেকেন্ডে যতটা যায়।
- **সেকেন্ড:** সিজিয়াম-133 পরমাণুর নির্দিষ্ট বিকিরণের $9\,192\,631\,770$টি স্পন্দনের সময়।
- **কিলোগ্রাম:** ২০১৯ থেকে প্ল্যাঙ্কের ধ্রুবক $h$-এর নির্দিষ্ট মান দিয়ে সংজ্ঞায়িত।

## উপসর্গ
$\text{G} = 10^{9},\ \text{M} = 10^{6},\ \text{k} = 10^{3},\ \text{c} = 10^{-2},\ \text{m} = 10^{-3},\ \mu = 10^{-6},\ \text{n} = 10^{-9},\ \text{p} = 10^{-12}$

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **একক রূপান্তর:** $72\,\text{km h}^{-1} = 72 \times \tfrac{1000}{3600} = 20\,\text{m s}^{-1}$।
2. **লব্ধ এককে মৌলিক একক:** জুল $= \text{N m} = \text{kg m}^2\text{s}^{-2}$, তাই এতে তিনটা মৌলিক একক।
3. **CGS ↔ SI:** $1\,\text{N} = 10^{5}\,\text{dyne}$, $1\,\text{J} = 10^{7}\,\text{erg}$।

## সাধারণ ভুল
- কিলোগ্রামকে "গ্রাম"-এর লব্ধ একক ভাবা। SI-তে মৌলিক একক **কিলোগ্রাম** নিজেই।
- তাপমাত্রার SI একক °C না, **কেলভিন**।
- একক লেখার সময় বড়-ছোট হাতের অক্ষর গুলিয়ে ফেলা: m (মিটার) আর M (মেগা) আলাদা।

## নিজে যাচাই করো
$1\,\text{g cm}^{-3}$ কত $\text{kg m}^{-3}$? **উত্তর:** $\dfrac{10^{-3}\,\text{kg}}{10^{-6}\,\text{m}^3} = 1000\,\text{kg m}^{-3}$।
$note$);

select pg_temp.note('phy1', 1, 3, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
কেউ লিখল "বেগ = দূরত্ব × সময়"। কোনো সংখ্যা না বসিয়েই বলা যায় সূত্রটা ভুল: বাম পাশে $LT^{-1}$, ডান পাশে $LT$। এটাই মাত্রার শক্তি।

## ধারণা
কোনো রাশিতে মৌলিক রাশিগুলো কোন ঘাতে আছে, সেটাই তার **মাত্রা**। বলবিদ্যায় ভর $[M]$, দৈর্ঘ্য $[L]$, সময় $[T]$।

| রাশি | মাত্রা |
|---|---|
| বেগ | $[LT^{-1}]$ |
| ত্বরণ | $[LT^{-2}]$ |
| বল | $[MLT^{-2}]$ |
| কাজ, শক্তি | $[ML^2T^{-2}]$ |
| ক্ষমতা | $[ML^2T^{-3}]$ |
| চাপ, পীড়ন | $[ML^{-1}T^{-2}]$ |
| মহাকর্ষ ধ্রুবক $G$ | $[M^{-1}L^3T^{-2}]$ |
| প্ল্যাঙ্কের ধ্রুবক $h$ | $[ML^2T^{-1}]$ |

**মাত্রাহীন:** কোণ, বিকৃতি, আপেক্ষিক গুরুত্ব, প্রতিসরাঙ্ক।

## তিনটা ব্যবহার
1. **সমীকরণ যাচাই** (সমমাত্রিকতার নীতি: প্রতিটা পদের মাত্রা সমান হতেই হবে)। $v^2 = u^2 + 2as$: তিন পদেই $[L^2T^{-2}]$ ✓
2. **একক রূপান্তর:** $1\,\text{N} = 1\,\text{kg m s}^{-2} = 10^3\,\text{g} \times 10^2\,\text{cm s}^{-2} = 10^5\,\text{dyne}$।
3. **সম্পর্ক বের করা:** সরল দোলকের পর্যায়কাল $T \propto m^a l^b g^c$ ধরলে
$$[T] = [M]^a[L]^b[LT^{-2}]^c \Rightarrow a = 0,\ b + c = 0,\ -2c = 1$$
$$\therefore c = -\tfrac12,\ b = \tfrac12 \Rightarrow T \propto \sqrt{l/g}$$

## সীমাবদ্ধতা
- মাত্রাহীন ধ্রুবক ($2\pi$, $\tfrac12$) বের করা যায় না।
- $\sin$, $\log$, $e^x$ যুক্ত সম্পর্ক বের করা যায় না।
- তিনটার বেশি অজানা রাশি থাকলে বলবিদ্যার তিন মাত্রায় সমাধান হয় না।

## বোর্ডে প্রশ্ন যেভাবে আসে
- "দুটো রাশির মাত্রা একই, এমন জোড়া কোনটা?" যেমন কাজ ও টর্ক $[ML^2T^{-2}]$।
- $F = a v + b v^2$ হলে $a$ ও $b$-এর মাত্রা: $[a] = [MT^{-1}]$, $[b] = [ML^{-1}]$।

## সাধারণ ভুল
- মাত্রা মিলে গেলেই সূত্র সঠিক ভাবা। মাত্রা মিললে সূত্র *হতে পারে* সঠিক, না মিললে নিশ্চিত ভুল।

## নিজে যাচাই করো
$\dfrac{1}{2}\rho v^2$-এর মাত্রা কী? **উত্তর:** $[ML^{-3}][L^2T^{-2}] = [ML^{-1}T^{-2}]$, চাপের সমান।
$note$);

select pg_temp.note('phy1', 1, 4, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
সাধারণ স্কেলে সবচেয়ে ছোট দাগ 1 mm, তাই একটা চুল বা তারের ব্যাস মাপা যায় না। ভার্নিয়ার স্কেল মাপে 0.1 mm পর্যন্ত, স্ক্রু গজ 0.01 mm পর্যন্ত।

## ভার্নিয়ার স্কেল
**ভার্নিয়ার ধ্রুবক** (VC) = প্রধান স্কেলের ক্ষুদ্রতম ভাগ $s$ ÷ ভার্নিয়ারের ভাগসংখ্যা $n$:
$$VC = \frac{s}{n}$$
**পাঠ** = প্রধান স্কেলের পাঠ (MSR) + মিলে যাওয়া ভার্নিয়ার দাগ (VSR) × VC

উদাহরণ: $s = 1\,\text{mm}$, $n = 20$ → $VC = 0.05\,\text{mm}$। MSR = 23 mm, VSR = 7 হলে পাঠ $= 23 + 7 \times 0.05 = 23.35\,\text{mm}$।

## স্ক্রু গজ
**পিচ** = বৃত্তাকার স্কেল একবার ঘুরলে রৈখিক স্কেলে যতটা সরে।
**লঘিষ্ঠ গণন** (LC):
$$LC = \frac{\text{পিচ}}{\text{বৃত্তাকার স্কেলের ভাগসংখ্যা}}$$
**পাঠ** = রৈখিক স্কেলের পাঠ (LSR) + বৃত্তাকার স্কেলের পাঠ (CSR) × LC

উদাহরণ: পিচ 0.5 mm, ভাগ 50 → $LC = 0.01\,\text{mm}$। LSR = 3 mm, CSR = 27 → পাঠ $= 3 + 0.27 = 3.27\,\text{mm}$।

## শূন্য ত্রুটি ও সংশোধন
দুই চোয়াল লাগানো অবস্থায় শূন্য না দেখালে শূন্য ত্রুটি আছে।
- **ধনাত্মক ত্রুটি** (শূন্যের পরে মেলে): পাঠ থেকে **বিয়োগ**।
- **ঋণাত্মক ত্রুটি** (শূন্যের আগে মেলে): পাঠে **যোগ**।

সংশোধিত পাঠ = পর্যবেক্ষিত পাঠ − (শূন্য ত্রুটি, চিহ্নসহ)। উপরের স্ক্রু গজে শূন্য ত্রুটি $+0.03\,\text{mm}$ হলে সঠিক ব্যাস $= 3.27 - 0.03 = 3.24\,\text{mm}$।

**পিছট ত্রুটি** (backlash): স্ক্রু উল্টো দিকে ঘোরালে কিছুটা ফাঁকা ঘোরে। তাই সবসময় এক দিকে ঘুরিয়ে মাপতে হয়।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. VC বা LC বের করা, তারপর পাঠ।
2. শূন্য ত্রুটি দিয়ে সংশোধিত পাঠ, তারপর ক্ষেত্রফল বা আয়তন (তারের প্রস্থচ্ছেদ $\pi d^2/4$)।
3. "কোনটা দিয়ে মাপা উচিত?" সূক্ষ্মতা তুলনা: যার LC ছোট, সে বেশি সূক্ষ্ম।

## সাধারণ ভুল
- একক মেশানো: mm আর cm একসাথে যোগ করা।
- শূন্য ত্রুটির চিহ্ন উল্টো ধরা।

## নিজে যাচাই করো
প্রধান স্কেলের 9 ভাগ ভার্নিয়ারের 10 ভাগের সমান, প্রধান স্কেলের ক্ষুদ্রতম ভাগ 1 mm। VC কত? **উত্তর:** $1 - \tfrac{9}{10} = 0.1\,\text{mm}$।
$note$);

select pg_temp.note('phy1', 1, 5, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
তিনজন একই টেবিলের দৈর্ঘ্য মাপল: 1.52 m, 1.54 m, 1.53 m। কেউ "ভুল" করেনি, কিন্তু মান আলাদা। প্রতিটা পরিমাপেই কিছু **ত্রুটি** থাকে, আর সেটা কতটা, বলতে পারাটাই ভালো পরিমাপ।

## ত্রুটির ধরন
- **যান্ত্রিক/নিয়মিত (systematic):** যন্ত্রের শূন্য ত্রুটি, ভুল ক্যালিব্রেশন। সবসময় একদিকে।
- **এলোমেলো (random):** হঠাৎ পরিবর্তন। বারবার মেপে গড় নিলে কমে।
- **ব্যক্তিগত:** দাগ পড়ার কৌণিক ভুল (parallax)।

## ত্রুটির হিসাব
- **পরম ত্রুটি:** $\Delta a = |a_\text{মাপা} - a_\text{প্রকৃত}|$
- **আপেক্ষিক ত্রুটি:** $\dfrac{\Delta a}{a}$, **শতকরা ত্রুটি:** $\dfrac{\Delta a}{a} \times 100\%$

## ত্রুটি কীভাবে ছড়ায় (সবচেয়ে গুরুত্বপূর্ণ)
- **যোগ বা বিয়োগ:** $x = a \pm b$ হলে $\Delta x = \Delta a + \Delta b$ (পরম ত্রুটি যোগ)
- **গুণ বা ভাগ:** $x = ab$ বা $a/b$ হলে $\dfrac{\Delta x}{x} = \dfrac{\Delta a}{a} + \dfrac{\Delta b}{b}$ (আপেক্ষিক ত্রুটি যোগ)
- **ঘাত:** $x = a^n$ হলে $\dfrac{\Delta x}{x} = n\dfrac{\Delta a}{a}$

সব মিলিয়ে: $x = \dfrac{a^2 b}{c^3}$ হলে শতকরা ত্রুটি $= 2(\%a) + (\%b) + 3(\%c)$। ভাগ থাকলেও ত্রুটি **যোগ** হয়।

## তাৎপর্যপূর্ণ অঙ্ক
- সব অশূন্য অঙ্ক তাৎপর্যপূর্ণ; দুই অশূন্যের মাঝের শূন্যও (2005 → ৪টা)।
- শুরুর শূন্য নয় (0.0042 → ২টা)।
- দশমিকের পরে শেষের শূন্য তাৎপর্যপূর্ণ (2.50 → ৩টা)।
- **গুণ/ভাগে:** ফলাফলে সবচেয়ে কম তাৎপর্যপূর্ণ অঙ্ক যার, ততগুলো। $2.5 \times 3.42 = 8.55 \to 8.6$
- **যোগ/বিয়োগে:** সবচেয়ে কম দশমিক স্থান যার, ততগুলো। $12.11 + 3.4 = 15.51 \to 15.5$

## বোর্ডে প্রশ্ন যেভাবে আসে
1. বর্গের বাহু $2.0 \pm 0.1\,\text{cm}$। ক্ষেত্রফলে শতকরা ত্রুটি? বাহুতে 5%, তাই ক্ষেত্রফলে $2 \times 5 = 10\%$।
2. গোলকের ব্যাসে 2% ত্রুটি হলে আয়তনে 6% ($V \propto d^3$)।
3. সরল দোলকে $g = 4\pi^2 l/T^2$: $\%g = \%l + 2(\%T)$।

## সাধারণ ভুল
- ভাগের ক্ষেত্রে ত্রুটি বিয়োগ করা। সবসময় **যোগ**।
- ঘাতের গুণক ভুলে যাওয়া, বিশেষ করে বর্গ আর ঘনে।

## নিজে যাচাই করো
$l = 100.0 \pm 0.1\,\text{cm}$, $T = 2.00 \pm 0.01\,\text{s}$। $g$-এ শতকরা ত্রুটি? **উত্তর:** $0.1\% + 2 \times 0.5\% = 1.1\%$।
$note$);

-- ───────────── Chapter 2 · ভেক্টর

select pg_temp.note('phy1', 2, 1, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
বন্ধুকে বললে "৫ কিলোমিটার হাঁটো", সে কোথায় পৌঁছাবে বোঝা যায় না। "উত্তরে ৫ কিলোমিটার" বললে ঠিক জায়গাটা বোঝা যায়। প্রথমটা **স্কেলার** (শুধু মান), দ্বিতীয়টা **ভেক্টর** (মান + দিক)।

## ধারণা
- **স্কেলার রাশি:** শুধু মান আছে, দিক নেই। ভর, সময়, দূরত্ব, দ্রুতি, কাজ, শক্তি, তাপমাত্রা, তড়িৎ প্রবাহ।
- **ভেক্টর রাশি:** মান ও দিক দুটোই আছে, আর ভেক্টর যোগের নিয়ম মানে। সরণ, বেগ, ত্বরণ, বল, ভরবেগ, টর্ক।

**তড়িৎ প্রবাহের দিক আছে, তবু স্কেলার।** কারণ দুটো প্রবাহ মিলিত হলে ভেক্টর যোগ না, সরল যোগ হয় (কির্শফের সূত্র)।

## বিভিন্ন ভেক্টর
- **একক ভেক্টর:** মান 1, শুধু দিক বোঝায়: $\hat{A} = \dfrac{\vec{A}}{|\vec{A}|}$
- **শূন্য ভেক্টর:** মান 0, দিক অনির্দিষ্ট (যেমন একটা পূর্ণ বৃত্ত ঘুরে আসলে সরণ)
- **সমান ভেক্টর:** মান ও দিক এক
- **বিপরীত ভেক্টর:** মান এক, দিক উল্টো
- **সমরেখ ভেক্টর:** একই বা সমান্তরাল রেখায়
- **সমতলীয় ভেক্টর:** একই তলে
- **অবস্থান ভেক্টর:** মূলবিন্দু থেকে কোনো বিন্দুর দিকে, $\vec{r} = x\hat{i} + y\hat{j} + z\hat{k}$
- **ক্ষেত্র ভেক্টর:** তলের ক্ষেত্রফল, দিক তলের লম্ব বরাবর

## বোর্ডে প্রশ্ন যেভাবে আসে
1. **জ্ঞানমূলক:** "একক ভেক্টর কী?", "শূন্য ভেক্টরের উদাহরণ দাও।"
2. **অনুধাবন:** "তড়িৎ প্রবাহের দিক থাকলেও এটা স্কেলার কেন?"
3. MCQ: কোনটা ভেক্টর? (চাপ স্কেলার, বল ভেক্টর।)

## সাধারণ ভুল
- দূরত্ব আর সরণ, দ্রুতি আর বেগ একই ভাবা।
- চাপকে ভেক্টর ধরা। চাপ স্কেলার, চাপজনিত **বল** ভেক্টর।

## নিজে যাচাই করো
একজন উত্তরে 3 m, তারপর দক্ষিণে 3 m হাঁটল। দূরত্ব আর সরণ কত? **উত্তর:** দূরত্ব 6 m, সরণ শূন্য ভেক্টর।
$note$);

select pg_temp.note('phy1', 2, 2, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
দুইজন একটা বাক্স দুই দিকে টানছে, একজন 3 N পূর্বে, আরেকজন 4 N উত্তরে। বাক্স 7 N টানে না, টানে 5 N, উত্তর-পূর্বের মাঝামাঝি দিকে। ভেক্টর যোগে দিকটাও হিসাবে ঢোকে।

## যোগের নিয়ম
- **ত্রিভুজ সূত্র:** প্রথম ভেক্টরের মাথায় দ্বিতীয়টার লেজ বসাও। প্রথমটার লেজ থেকে দ্বিতীয়টার মাথা = লব্ধি।
- **সামান্তরিক সূত্র:** দুই ভেক্টর এক বিন্দু থেকে আঁকো। সামান্তরিকের কর্ণ = লব্ধি।

## লব্ধির মান ও দিক
$\vec{P}$ ও $\vec{Q}$-এর মাঝের কোণ $\alpha$ হলে
$$R = \sqrt{P^2 + Q^2 + 2PQ\cos\alpha}$$
$\vec{P}$-এর সাথে লব্ধির কোণ $\theta$:
$$\tan\theta = \frac{Q\sin\alpha}{P + Q\cos\alpha}$$

**বিশেষ ক্ষেত্র:**
- $\alpha = 0^\circ$: $R_\text{max} = P + Q$
- $\alpha = 180^\circ$: $R_\text{min} = |P - Q|$
- $\alpha = 90^\circ$: $R = \sqrt{P^2 + Q^2}$
- দুটো সমান মান $P$: $R = 2P\cos\tfrac{\alpha}{2}$। আর $\alpha = 120^\circ$ হলে $R = P$।

## বিয়োগ
$\vec{P} - \vec{Q} = \vec{P} + (-\vec{Q})$। মান $\sqrt{P^2 + Q^2 - 2PQ\cos\alpha}$।

## বোর্ডে প্রশ্ন যেভাবে আসে
1. 3 N ও 4 N পরস্পর লম্ব: $R = 5\,\text{N}$, $\tan\theta = \tfrac43 \Rightarrow \theta = 53.13^\circ$।
2. 10 N করে দুটো বল $60^\circ$ কোণে: $R = 2 \times 10 \cos 30^\circ = 17.32\,\text{N}$।
3. "লব্ধি একটা বলের সমান হলে কোণ কত?" সমান বল হলে $120^\circ$।
4. লব্ধি কোন সীমার মধ্যে: $|P-Q| \le R \le P+Q$। 5 N ও 8 N-এর লব্ধি 2 N হতে পারে না।

## সাধারণ ভুল
- $\cos\alpha$-এর কোণ হিসেবে ভেক্টরের লেজ-মাথা মিলিয়ে নেওয়া কোণ ধরা। কোণ মাপতে হয় দুটোর **লেজ এক বিন্দুতে** রেখে।
- মান সরাসরি যোগ করে ফেলা।

## নিজে যাচাই করো
5 N ও 12 N পরস্পর লম্ব। লব্ধি? **উত্তর:** $\sqrt{25 + 144} = 13\,\text{N}$।
$note$);

select pg_temp.note('phy1', 2, 3, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
নৌকার দড়ি পাড় থেকে কোণ করে টানলে টানের একটা অংশ নৌকাকে সামনে নেয়, আরেক অংশ পাড়ের দিকে টানে। একটা ভেক্টরকে দুই লম্ব অংশে ভাঙাই **বিভাজন**।

## উপাংশ
$x$-অক্ষের সাথে $\theta$ কোণে $\vec{A}$ হলে
$$A_x = A\cos\theta,\qquad A_y = A\sin\theta$$
$$A = \sqrt{A_x^2 + A_y^2},\qquad \tan\theta = \frac{A_y}{A_x}$$

**আনত তল:** $\theta$ কোণের ঢালে $mg$-এর ঢাল বরাবর অংশ $mg\sin\theta$, লম্ব বরাবর $mg\cos\theta$।

## আয়ত একক ভেক্টর
$\hat{i}, \hat{j}, \hat{k}$: যথাক্রমে $x, y, z$ অক্ষ বরাবর একক ভেক্টর।
$$\vec{A} = A_x\hat{i} + A_y\hat{j} + A_z\hat{k},\qquad |\vec{A}| = \sqrt{A_x^2 + A_y^2 + A_z^2}$$
**একক ভেক্টর:** $\hat{A} = \dfrac{\vec{A}}{|\vec{A}|}$

**দিক কোসাইন:** $\cos\alpha = \dfrac{A_x}{A}$, $\cos\beta = \dfrac{A_y}{A}$, $\cos\gamma = \dfrac{A_z}{A}$, আর
$$\cos^2\alpha + \cos^2\beta + \cos^2\gamma = 1$$

**দুই বিন্দুর মধ্যে সরণ:** $P(x_1, y_1, z_1)$ থেকে $Q(x_2, y_2, z_2)$: $\vec{PQ} = (x_2-x_1)\hat{i} + (y_2-y_1)\hat{j} + (z_2-z_1)\hat{k}$

## বোর্ডে প্রশ্ন যেভাবে আসে
1. $\vec{A} = 3\hat{i} + 4\hat{j}$: মান 5, একক ভেক্টর $\tfrac{3\hat{i} + 4\hat{j}}{5}$, $x$-অক্ষের সাথে কোণ $53.13^\circ$।
2. $\vec{A} = 2\hat{i} - 2\hat{j} + \hat{k}$: মান $\sqrt{9} = 3$, $z$-অক্ষের সাথে কোণ $\cos^{-1}(1/3) = 70.53^\circ$।
3. 20 N বল অনুভূমিকের সাথে $30^\circ$: অনুভূমিক অংশ $17.32\,\text{N}$, উল্লম্ব $10\,\text{N}$।

## সাধারণ ভুল
- কোণ কোন অক্ষ থেকে মাপা, না দেখে $\sin$ আর $\cos$ উল্টো বসানো। যে অক্ষের সাথে কোণ, সেই অক্ষে $\cos$।

## নিজে যাচাই করো
$\vec{A} = \hat{i} + \hat{j} + \hat{k}$ প্রতিটা অক্ষের সাথে কত কোণ করে? **উত্তর:** $\cos^{-1}(1/\sqrt3) = 54.74^\circ$।
$note$);

select pg_temp.note('phy1', 2, 4, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ট্রলি দড়ি দিয়ে কোণ করে টানলে পুরো বল কাজে লাগে না, শুধু চলার দিকের অংশ কাজ করে: $W = Fs\cos\theta$। এটাই **ডট গুণন**। আর দরজা ঘোরাতে কব্জা থেকে যত দূরে আর যত লম্বভাবে ঠেলবে, তত সহজ: $\tau = rF\sin\theta$। এটা **ক্রস গুণন**।

## ডট (স্কেলার) গুণন
$$\vec{A}\cdot\vec{B} = AB\cos\theta = A_xB_x + A_yB_y + A_zB_z$$
- ফলাফল স্কেলার। $\hat{i}\cdot\hat{i} = 1$, $\hat{i}\cdot\hat{j} = 0$
- **লম্ব হওয়ার শর্ত:** $\vec{A}\cdot\vec{B} = 0$
- কোণ: $\cos\theta = \dfrac{\vec{A}\cdot\vec{B}}{AB}$
- $\vec{B}$-এর দিকে $\vec{A}$-এর অভিক্ষেপ: $\dfrac{\vec{A}\cdot\vec{B}}{B}$
- উদাহরণ: কাজ $W = \vec{F}\cdot\vec{s}$, ক্ষমতা $P = \vec{F}\cdot\vec{v}$

## ক্রস (ভেক্টর) গুণন
$$|\vec{A}\times\vec{B}| = AB\sin\theta,\quad \text{দিক: ডান হাতের নিয়ম}$$
$$\vec{A}\times\vec{B} = \begin{vmatrix}\hat{i} & \hat{j} & \hat{k}\\ A_x & A_y & A_z\\ B_x & B_y & B_z\end{vmatrix}$$
- $\hat{i}\times\hat{j} = \hat{k}$, $\hat{j}\times\hat{k} = \hat{i}$, $\hat{k}\times\hat{i} = \hat{j}$, আর $\hat{i}\times\hat{i} = 0$
- $\vec{A}\times\vec{B} = -\vec{B}\times\vec{A}$ (ক্রম বদলালে দিক উল্টো)
- **সমান্তরাল হওয়ার শর্ত:** $\vec{A}\times\vec{B} = 0$
- সামান্তরিকের ক্ষেত্রফল $= |\vec{A}\times\vec{B}|$, ত্রিভুজের $= \tfrac12|\vec{A}\times\vec{B}|$
- উদাহরণ: টর্ক $\vec{\tau} = \vec{r}\times\vec{F}$, কৌণিক ভরবেগ $\vec{L} = \vec{r}\times\vec{p}$

## বোর্ডে প্রশ্ন যেভাবে আসে
$\vec{A} = 2\hat{i} + 3\hat{j} - \hat{k}$, $\vec{B} = \hat{i} - \hat{j} + \hat{k}$:
1. $\vec{A}\cdot\vec{B} = 2 - 3 - 1 = -2$
2. $\vec{A}\times\vec{B} = 2\hat{i} - 3\hat{j} - 5\hat{k}$ (যাচাই: এটা $\vec{A}$ আর $\vec{B}$ দুটোর সাথেই লম্ব, ডট গুণফল শূন্য)
3. **$m$-এর মান:** $2\hat{i} + m\hat{j} + \hat{k}$ আর $\hat{i} - 2\hat{j} + 3\hat{k}$ লম্ব হলে $2 - 2m + 3 = 0 \Rightarrow m = 2.5$
4. দুই ভেক্টর দিয়ে গঠিত ত্রিভুজের ক্ষেত্রফল।

## সাধারণ ভুল
- নির্ণায়কে মাঝের $\hat{j}$ পদের ঋণাত্মক চিহ্ন ভুলে যাওয়া।
- ক্রস গুণনের ক্রম উল্টে দিক উল্টো পাওয়া।

## নিজে যাচাই করো
$\vec{A} = 3\hat{i} + 4\hat{j}$, $\vec{B} = 4\hat{i} - 3\hat{j}$। এদের মাঝের কোণ? **উত্তর:** $\vec{A}\cdot\vec{B} = 12 - 12 = 0$, তাই $90^\circ$।
$note$);

select pg_temp.note('phy1', 2, 5, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
বৃষ্টি সোজা নিচে পড়ছে, কিন্তু তুমি দৌড়ালে মনে হয় সামনে থেকে তেরছা আসছে। তাই ছাতা সামনে হেলাতে হয়। তোমার কাছে বৃষ্টির বেগ হলো **আপেক্ষিক বেগ**।

## আপেক্ষিক বেগ
$B$-এর সাপেক্ষে $A$-এর বেগ:
$$\vec{v}_{AB} = \vec{v}_A - \vec{v}_B$$
- একই দিকে চললে আপেক্ষিক দ্রুতি $v_A - v_B$, বিপরীত দিকে $v_A + v_B$।

**বৃষ্টি-ছাতা:** বৃষ্টি উল্লম্বভাবে $v_r$, মানুষ অনুভূমিকভাবে $v_m$ বেগে চললে মানুষের কাছে বৃষ্টি আসে উল্লম্বের সাথে $\tan\theta = \dfrac{v_m}{v_r}$ কোণে, সামনের দিক থেকে। ছাতা সামনে $\theta$ কোণে হেলাতে হবে।

## নদী-নৌকা
নদীর প্রস্থ $d$, স্রোতের বেগ $u$, স্থির পানিতে নৌকার বেগ $v$ ($v > u$)।

**১. সবচেয়ে কম সময়ে পার হতে:** নৌকা পাড়ের সাথে লম্ব করে চালাও।
$$t_\text{min} = \frac{d}{v},\qquad \text{ভাটিতে সরে যাবে } x = \frac{u\,d}{v}$$

**২. ঠিক বিপরীত বিন্দুতে (সবচেয়ে ছোট পথে) পৌঁছাতে:** নৌকা উজানের দিকে হেলিয়ে চালাও, যাতে স্রোতের প্রভাব কাটে।
$$\sin\alpha = \frac{u}{v}\ (\text{লম্ব থেকে উজানে}),\qquad t = \frac{d}{\sqrt{v^2 - u^2}}$$

## বোর্ডে প্রশ্ন যেভাবে আসে
নদী 200 m চওড়া, নৌকা $5\,\text{m s}^{-1}$, স্রোত $3\,\text{m s}^{-1}$:
1. সবচেয়ে কম সময়: $t = 200/5 = 40\,\text{s}$, ভাটিতে সরবে $3 \times 40 = 120\,\text{m}$।
2. সোজা পার হতে: $\sin\alpha = 3/5 \Rightarrow \alpha = 36.87^\circ$ (লম্ব থেকে উজানে, অর্থাৎ পাড়ের সাথে $53.13^\circ$), সময় $200/4 = 50\,\text{s}$।
3. বৃষ্টি $4\,\text{km h}^{-1}$ উল্লম্ব, মানুষ $3\,\text{km h}^{-1}$: আপেক্ষিক বেগ $5\,\text{km h}^{-1}$, ছাতা উল্লম্ব থেকে $36.87^\circ$ সামনে।
4. **গ/ঘ:** "নৌকা কি সময়মতো ঘাটে পৌঁছাতে পারবে?" দুই পদ্ধতির সময় আর সরণ তুলনা।

## সাধারণ ভুল
- সবচেয়ে কম সময় আর সবচেয়ে ছোট পথ একই ভাবা। দুটো আলাদা কৌশল।
- $v < u$ হলে সোজা পার হওয়া **অসম্ভব**, এটা খেয়াল না করা।

## নিজে যাচাই করো
দুই ট্রেন বিপরীত দিকে $54$ ও $36\,\text{km h}^{-1}$ বেগে চলছে। একটার সাপেক্ষে আরেকটার বেগ? **উত্তর:** $90\,\text{km h}^{-1} = 25\,\text{m s}^{-1}$।
$note$);

select pg_temp.note('phy1', 2, 6, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
পাহাড়ে দাঁড়িয়ে সবচেয়ে খাড়া উপরের দিকটা যেটা, সেটাই **গ্রেডিয়েন্ট**। পানির কল থেকে পানি বেরিয়ে চারদিকে ছড়ায়, সেটা **ডাইভারজেন্স**। বাথটাবের নিচে পানি ঘূর্ণি খেয়ে নামে, সেটা **কার্ল**।

## ডেল অপারেটর
$$\vec{\nabla} = \hat{i}\frac{\partial}{\partial x} + \hat{j}\frac{\partial}{\partial y} + \hat{k}\frac{\partial}{\partial z}$$

## গ্রেডিয়েন্ট (স্কেলার → ভেক্টর)
$$\vec{\nabla}\phi = \hat{i}\frac{\partial\phi}{\partial x} + \hat{j}\frac{\partial\phi}{\partial y} + \hat{k}\frac{\partial\phi}{\partial z}$$
দিক: $\phi$ যেদিকে সবচেয়ে দ্রুত বাড়ে। উদাহরণ: তড়িৎ ক্ষেত্র $\vec{E} = -\vec{\nabla}V$।

## ডাইভারজেন্স (ভেক্টর → স্কেলার)
$$\vec{\nabla}\cdot\vec{A} = \frac{\partial A_x}{\partial x} + \frac{\partial A_y}{\partial y} + \frac{\partial A_z}{\partial z}$$
ধনাত্মক = উৎস, ঋণাত্মক = শোষক। **শূন্য হলে ভেক্টর ক্ষেত্রটা সলিনয়েডাল।** (চৌম্বক ক্ষেত্র সবসময় সলিনয়েডাল: $\vec{\nabla}\cdot\vec{B} = 0$)

## কার্ল (ভেক্টর → ভেক্টর)
$$\vec{\nabla}\times\vec{A} = \begin{vmatrix}\hat{i} & \hat{j} & \hat{k}\\ \partial_x & \partial_y & \partial_z\\ A_x & A_y & A_z\end{vmatrix}$$
ঘূর্ণন মাপে। **শূন্য হলে ক্ষেত্রটা অঘূর্ণনশীল (irrotational), আর বলটা সংরক্ষণশীল।**

## বোর্ডে প্রশ্ন যেভাবে আসে
1. $\phi = x^2y + yz$ হলে $\vec{\nabla}\phi = 2xy\,\hat{i} + (x^2 + z)\,\hat{j} + y\,\hat{k}$। $(1, 1, 1)$ বিন্দুতে $2\hat{i} + 2\hat{j} + \hat{k}$, মান $3$।
2. $\vec{A} = x^2\hat{i} + y^2\hat{j} + z^2\hat{k}$: $\vec{\nabla}\cdot\vec{A} = 2x + 2y + 2z$, $(1,1,1)$-এ $6$।
3. **সলিনয়েডাল করার শর্ত:** $\vec{A} = (x + 3y)\hat{i} + (y - 2z)\hat{j} + (x + az)\hat{k}$। $\vec{\nabla}\cdot\vec{A} = 1 + 1 + a = 0 \Rightarrow a = -2$।
4. $\vec{A} = y\hat{i} - x\hat{j}$: $\vec{\nabla}\times\vec{A} = -2\hat{k}$, তাই অঘূর্ণনশীল না।

## সাধারণ ভুল
- গ্রেডিয়েন্ট নেওয়া হয় **স্কেলারের**, ডাইভারজেন্স আর কার্ল **ভেক্টরের**। স্কেলারের ডাইভারজেন্স অর্থহীন।
- আংশিক অন্তরীকরণে অন্য চলককে ধ্রুবক না ধরা।

## নিজে যাচাই করো
$\vec{A} = 3x\hat{i} - y\hat{j} + b z\hat{k}$ সলিনয়েডাল হলে $b$? **উত্তর:** $3 - 1 + b = 0 \Rightarrow b = -2$।
$note$);

-- ═════ 0015_notes_phy1_ch4.sql
-- Content: HSC Physics 1st paper, Chapter 4 (Newtonian mechanics), 8 topics, Bangla.
-- Same shape as earlier notes. Worked numbers checked by code (g = 9.8 m/s²).

create function pg_temp.note(p_subject text, p_ch int, p_pos int, p_lang medium, p_body text) returns void
language plpgsql as $f$
declare tid uuid;
begin
  select t.id into tid from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
   where s.code = p_subject and c.number = p_ch and t.position = p_pos;
  if tid is null then raise exception 'topic %/%/% not found', p_subject, p_ch, p_pos; end if;
  insert into topic_notes (topic_id, lang, body) values (tid, p_lang, p_body)
  on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
end $f$;

-- ───────────── Chapter 4 · নিউটনিয়ান বলবিদ্যা

select pg_temp.note('phy1', 4, 1, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
বাস হঠাৎ ব্রেক করলে তুমি সামনে ঝুঁকে পড়ো — শরীর আগের গতি ধরে রাখতে চায় (১ম সূত্র)। খালি ট্রলি ধাক্কা দিলে সহজে ছোটে, বোঝাই ট্রলি ছোটে না (২য় সূত্র)। নৌকা থেকে লাফ দিলে নৌকা পেছনে সরে (৩য় সূত্র)।

## ধারণা
- **১ম সূত্র (জড়তা):** বাইরের নিট বল না থাকলে স্থির বস্তু স্থির থাকে, গতিশীল বস্তু সমবেগে সরলপথে চলে। এটি বলের গুণগত সংজ্ঞা দেয়।
- **২য় সূত্র:** ভরবেগের পরিবর্তনের হার প্রযুক্ত নিট বলের সমানুপাতিক এবং বলের দিকে ঘটে। এটি বলের পরিমাপ দেয়।
- **৩য় সূত্র:** প্রত্যেক ক্রিয়ার সমান ও বিপরীত প্রতিক্রিয়া আছে — তবে তারা **ভিন্ন বস্তুর** উপর কাজ করে, তাই একে অপরকে বাতিল করে না।
- **জড় প্রসঙ্গ কাঠামো:** যে কাঠামোতে ১ম সূত্র খাটে (ত্বরণহীন)। ত্বরিত কাঠামোতে (ব্রেক করা বাস) কাল্পনিক/ছদ্ম বল লাগে।

## সূত্র
$$\vec{F} = \frac{d\vec{p}}{dt} = m\vec{a} \quad (\text{ভর ধ্রুব হলে})$$
একক: নিউটন, $1\,\text{N} = 1\,\text{kg·m/s}^2$। মাত্রা $[MLT^{-2}]$।

**উদাহরণ:** 2 kg বস্তুতে নিট 10 N বল, শুরুতে স্থির।
$a = 10/2 = 5$ m/s²; 3 s পরে $v = 0 + 5\times3 = 15$ m/s; সরণ $s = \tfrac12 \times 5 \times 3^2 = 22.5$ m।

## বোর্ডে প্রশ্ন যেভাবে আসে
- জ্ঞান: জড়তা কী? জড় কাঠামো কাকে বলে?
- অনুধাবন: "ঘোড়া গাড়ি টানে, গাড়িও ঘোড়াকে সমান বলে টানে — তবু গাড়ি চলে কেন?" (উত্তর: ঘোড়ার উপর মাটির ঘর্ষণ-প্রতিক্রিয়া)।
- প্রয়োগ: $F = ma$ বসিয়ে ত্বরণ, তারপর গতির সমীকরণ।
- উচ্চতর দক্ষতা: দুই অবস্থার তুলনা করে সিদ্ধান্ত।

## সাধারণ ভুল
- ক্রিয়া-প্রতিক্রিয়াকে একই বস্তুর উপর ধরে "বাতিল" করা।
- নিট বলের বদলে শুধু প্রযুক্ত বল দিয়ে $ma$ লেখা।
- "গতি চালিয়ে যেতে বল লাগে" — ভুল; বল লাগে গতি **বদলাতে**।

## নিজে যাচাই করো
5 kg বস্তু 20 N বলে 4 s ধাক্কা খেল (শুরুতে স্থির)। শেষ বেগ? **উত্তর:** $a = 4$ m/s², $v = 16$ m/s।
$note$);

select pg_temp.note('phy1', 4, 2, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ক্রিকেট বল ধরার সময় ফিল্ডার হাত পেছনে টেনে নেয়। কেন? সময় বাড়লে একই ভরবেগ থামাতে কম বল লাগে — হাতে কম লাগে। বন্দুক থেকে গুলি ছুটলে বন্দুক পেছনে ধাক্কা দেয় — ভরবেগের সংরক্ষণ।

## ধারণা
- **ভরবেগ:** $\vec{p} = m\vec{v}$, ভেক্টর, একক kg·m/s।
- **বলের ঘাত (impulse):** $\vec{J} = \vec{F}\,\Delta t = \Delta\vec{p}$। একক N·s (= kg·m/s)।
- বল-সময় লেখচিত্রের নিচের ক্ষেত্রফল = ঘাত।
- **ভরবেগের সংরক্ষণ:** বাহ্যিক নিট বল শূন্য হলে ব্যবস্থার মোট ভরবেগ ধ্রুব। এটি ৩য় সূত্র থেকেই আসে।

## সূত্র
$$\vec{F}\,\Delta t = m\vec{v} - m\vec{u}$$
$$m_1\vec{u}_1 + m_2\vec{u}_2 = m_1\vec{v}_1 + m_2\vec{v}_2$$
পশ্চাৎ বেগ (বন্দুক): $MV = mv \Rightarrow V = \dfrac{mv}{M}$

**উদাহরণ ১:** 0.16 kg বল 30 m/s বেগে এসে ব্যাটে লেগে 20 m/s বেগে উল্টো দিকে ফিরে গেল, সংস্পর্শ 0.01 s।
দিক বদলেছে, তাই $\Delta p = 0.16 \times (20 + 30) = 8$ kg·m/s; গড় বল $= 8/0.01 = 800$ N।

**উদাহরণ ২:** 4 kg বন্দুক থেকে 0.02 kg গুলি 400 m/s বেগে বেরোল। $V = 0.02\times400/4 = 2$ m/s (পেছনে)।

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: লাফ দেওয়ার সময় হাঁটু ভাঁজ করি কেন? গাড়িতে এয়ারব্যাগ কেন?
- প্রয়োগ: দিক বদলানো বলের ঘাত, পশ্চাৎ বেগ, রকেট।
- উচ্চতর: দুইটি গুলি/বন্দুক তুলনা করে কোনটির ধাক্কা বেশি।

## সাধারণ ভুল
- ফিরে আসা বলের $\Delta v$ বিয়োগ করে ফেলা ($20-30$) — দিক উল্টালে যোগ হয়।
- ঘাতের একক N/s লেখা — সঠিক N·s।
- সংরক্ষণ সূত্রে ভেক্টর চিহ্ন (±) না রাখা।

## নিজে যাচাই করো
0.5 kg বল 10 m/s বেগে দেয়ালে লম্বভাবে লেগে একই দ্রুতিতে ফিরল। ঘাত? **উত্তর:** $0.5\times20 = 10$ N·s।
$note$);

select pg_temp.note('phy1', 4, 3, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ক্যারম বোর্ডে স্ট্রাইকার সোজা একটা গুটিকে আঘাত করলে প্রায়ই স্ট্রাইকার থেমে যায় আর গুটি ছুটে যায় — প্রায় সমান ভরের স্থিতিস্থাপক সংঘর্ষ। কাদার দলা দেয়ালে লেগে আটকে যায় — সম্পূর্ণ অস্থিতিস্থাপক।

## ধারণা
- সব সংঘর্ষে (বাহ্যিক বল নেই) **ভরবেগ সংরক্ষিত**।
- **স্থিতিস্থাপক:** গতিশক্তিও সংরক্ষিত।
- **অস্থিতিস্থাপক:** গতিশক্তির কিছু অংশ তাপ, শব্দ, বিকৃতিতে যায়।
- **সম্পূর্ণ অস্থিতিস্থাপক:** সংঘর্ষের পর বস্তু দুটি একসাথে চলে — গতিশক্তির ক্ষয় সর্বোচ্চ।
- **প্রত্যাবস্থান গুণাঙ্ক:** $e = \dfrac{v_2 - v_1}{u_1 - u_2}$; স্থিতিস্থাপকে $e = 1$, সম্পূর্ণ অস্থিতিস্থাপকে $e = 0$।

## সূত্র (একমাত্রিক, $m_2$ শুরুতে স্থির)
$$v_1 = \frac{m_1 - m_2}{m_1 + m_2}u_1, \qquad v_2 = \frac{2m_1}{m_1 + m_2}u_1$$
সম্পূর্ণ অস্থিতিস্থাপক: $v = \dfrac{m_1u_1 + m_2u_2}{m_1 + m_2}$

**উদাহরণ:** 2 kg বস্তু 6 m/s বেগে স্থির 1 kg বস্তুকে আঘাত করল।
- স্থিতিস্থাপক হলে: $v_1 = \tfrac13 \times 6 = 2$ m/s, $v_2 = \tfrac43 \times 6 = 8$ m/s। যাচাই: ভরবেগ $4 + 8 = 12$ ✓, গতিশক্তি $4 + 32 = 36$ J ✓।
- আটকে গেলে: $v = 12/3 = 4$ m/s; গতিশক্তি $36 \to 24$ J, ক্ষয় 12 J।

**মনে রাখার কৌশল:** সমান ভর + স্থিতিস্থাপক → বেগ অদলবদল।

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: সংঘর্ষে ভরবেগ সংরক্ষিত হয় কিন্তু গতিশক্তি নাও হতে পারে কেন?
- প্রয়োগ: সংঘর্ষ-পরবর্তী বেগ, গতিশক্তির ক্ষয়।
- উচ্চতর: সংখ্যা দিয়ে যাচাই — সংঘর্ষটি স্থিতিস্থাপক কিনা।

## সাধারণ ভুল
- অস্থিতিস্থাপক সংঘর্ষে গতিশক্তি সংরক্ষণ ধরে নেওয়া।
- বিপরীতমুখী বেগে ঋণাত্মক চিহ্ন বাদ দেওয়া।

## নিজে যাচাই করো
3 kg বস্তু 4 m/s এ স্থির 1 kg বস্তুকে আঘাত করে আটকে গেল। শেষ বেগ? **উত্তর:** 3 m/s; ক্ষয় $24 - 18 = 6$ J।
$note$);

select pg_temp.note('phy1', 4, 4, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
ভারী আলমারি ঠেলতে শুরুতে অনেক জোর লাগে, একবার নড়লে অপেক্ষাকৃত সহজ হয়। বৃষ্টিভেজা রাস্তায় গাড়ি পিছলায়। ঘর্ষণ না থাকলে হাঁটাও যেত না।

## ধারণা
- **স্থিতি ঘর্ষণ:** বস্তু না নড়া পর্যন্ত প্রযুক্ত বলের সমান হয়ে বাড়ে; সর্বোচ্চ মান **সীমাস্থ ঘর্ষণ** $f_s = \mu_s R$।
- **গতীয় ঘর্ষণ:** নড়তে থাকা অবস্থায় $f_k = \mu_k R$, যেখানে $\mu_k < \mu_s$।
- **আবর্ত (ঘূর্ণন) ঘর্ষণ** সবচেয়ে কম — তাই চাকা, বল-বিয়ারিং।
- ঘর্ষণ মোটামুটি স্পর্শতলের ক্ষেত্রফলের উপর নির্ভর করে না, অভিলম্ব বল $R$-এর উপর নির্ভর করে।
- **নিশ্চল কোণ:** নত তলে বস্তু ঠিক পিছলাতে শুরু করার কোণ, $\tan\theta = \mu_s$।

## সূত্র
অনুভূমিক তল: $R = mg$, $a = \dfrac{F - \mu_k mg}{m}$

নত তলে নামছে: $a = g(\sin\theta - \mu_k\cos\theta)$

**উদাহরণ ১:** 10 kg বাক্স, $\mu_k = 0.3$, 50 N বলে টানা হচ্ছে।
$f = 0.3\times10\times9.8 = 29.4$ N; $a = (50 - 29.4)/10 = 2.06$ m/s²।

**উদাহরণ ২:** 30° নত তলে $\mu_k = 0.2$।
$a = 9.8(0.5 - 0.2\times0.866) \approx 3.20$ m/s²।

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: ঘর্ষণ "প্রয়োজনীয় উপদ্রব" কেন? টায়ারে খাঁজ কেন?
- প্রয়োগ: ত্বরণ, থামতে কত দূরত্ব লাগবে ($v^2 = 2\mu g s$)।
- উচ্চতর: টানা বনাম ঠেলা — কোণে বল দিলে $R$ বদলায়, কোনটি সহজ?

## সাধারণ ভুল
- কোণে টানলে $R = mg - F\sin\theta$ না লিখে $mg$ লেখা।
- স্থির বস্তুতে সবসময় $f = \mu_s R$ ধরা — আসলে এটি সর্বোচ্চ সীমা।

## নিজে যাচাই করো
20 m/s বেগের গাড়ি ব্রেক করল, $\mu_k = 0.5$। কত দূরে থামবে? **উত্তর:** $s = 400/(2\times0.5\times9.8) \approx 40.8$ m।
$note$);

select pg_temp.note('phy1', 4, 5, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
লিফট উপরে চলা শুরু করলে শরীর ভারী লাগে, থামার সময় হালকা লাগে। ওজন মাপার যন্ত্র লিফটে রাখলে পাঠ বদলায় — যন্ত্র আসলে মাপে অভিলম্ব প্রতিক্রিয়া $R$, ভর নয়।

## ধারণা
- **আপাত ওজন** = মেঝের প্রতিক্রিয়া $R$।
- যুক্ত বস্তু সমস্যায় প্রতিটি বস্তুর **মুক্ত বস্তু চিত্র** আঁকো, তারপর প্রতিটির জন্য $F_{\text{নিট}} = ma$ লেখো।
- হালকা অপ্রসার্য সুতা: পুরো সুতায় টান $T$ সমান, দুই বস্তুর ত্বরণের মান সমান।

## সূত্র
লিফট (উপরে ধনাত্মক):
- উপরে ত্বরণ $a$: $R = m(g + a)$
- নিচে ত্বরণ $a$: $R = m(g - a)$
- সমবেগ: $R = mg$; মুক্ত পতন: $R = 0$ (ভরহীনতা)

অ্যাটউড যন্ত্র ($m_1 > m_2$):
$$a = \frac{m_1 - m_2}{m_1 + m_2}g, \qquad T = \frac{2m_1m_2}{m_1 + m_2}g$$

**উদাহরণ ১:** 60 kg ছাত্র লিফটে, 2 m/s² ত্বরণ।
উপরে: $R = 60\times11.8 = 708$ N; নিচে: $R = 60\times7.8 = 468$ N।

**উদাহরণ ২:** পুলিতে 5 kg ও 3 kg।
$a = \tfrac28 \times 9.8 = 2.45$ m/s²; $T = \tfrac{30}{8}\times9.8 = 36.75$ N।
যাচাই: $T = m_2(g + a) = 3\times12.25 = 36.75$ ✓

## বোর্ডে প্রশ্ন যেভাবে আসে
- উদ্দীপকে লিফটের তিন অবস্থা দিয়ে ক্রমে প্রশ্ন: কোন অবস্থায় পাঠ বেশি?
- পুলি: ত্বরণ, টান, নির্দিষ্ট সময় পর বেগ/সরণ।
- উচ্চতর: লিফটের তার ছিঁড়ে গেলে কী হবে, যুক্তি দাও।

## সাধারণ ভুল
- "নিচে নামছে" আর "নিচে ত্বরণ" গুলিয়ে ফেলা — উপরে উঠতে থাকা লিফট থামার সময়ও ত্বরণ নিচের দিকে।
- অ্যাটউডে $T = m_1 g$ ধরে নেওয়া।

## নিজে যাচাই করো
50 kg মানুষ, লিফট 1.2 m/s² মন্দনে উপরে উঠছে। পাঠ? **উত্তর:** $R = 50(9.8 - 1.2) = 430$ N।
$note$);

select pg_temp.note('phy1', 4, 6, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
বাঁক নেওয়ার সময় বাস যাত্রীদের বাইরের দিকে ঠেলে দেয় মনে হয়। আসলে তোমার শরীর সরলপথে যেতে চায়, আর সিট/হাতল তোমাকে কেন্দ্রের দিকে টানে। মহাসড়কের বাঁকে রাস্তার বাইরের পাশ উঁচু রাখা হয় — ব্যাংকিং।

## ধারণা
- বৃত্তপথে সমদ্রুতিতে চললেও বেগের দিক বদলায়, তাই ত্বরণ আছে — কেন্দ্রমুখী ত্বরণ $v^2/r$।
- **কেন্দ্রমুখী বল** নতুন কোনো বল নয়; টান, ঘর্ষণ, অভিকর্ষ বা প্রতিক্রিয়ার উপাংশই এই ভূমিকা নেয়।
- **কেন্দ্রবিমুখী বল** ঘূর্ণায়মান (অজড়) কাঠামোতে কল্পিত বল।
- **ব্যাংকিং:** রাস্তা $\theta$ কোণে হেলানো থাকলে অভিলম্ব প্রতিক্রিয়ার অনুভূমিক উপাংশ কেন্দ্রমুখী বল দেয়, ঘর্ষণের উপর নির্ভরতা কমে।

## সূত্র
$$F = \frac{mv^2}{r} = m\omega^2 r$$
সমতল রাস্তায় নিরাপদ বাঁক: $\mu \ge \dfrac{v^2}{rg}$
ব্যাংকিং কোণ: $\tan\theta = \dfrac{v^2}{rg}$; রেললাইনে $\tan\theta \approx \dfrac{h}{l}$
উল্লম্ব বৃত্তের শীর্ষে ন্যূনতম দ্রুতি: $v = \sqrt{gr}$

**উদাহরণ ১:** 1000 kg গাড়ি 20 m/s বেগে 50 m ব্যাসার্ধে বাঁক নিচ্ছে।
$F = 1000\times400/50 = 8000$ N; দরকারি $\mu \ge 400/490 \approx 0.82$।

**উদাহরণ ২:** 100 m ব্যাসার্ধ, 20 m/s এর জন্য ব্যাংকিং কোণ।
$\tan\theta = 400/980 \approx 0.408 \Rightarrow \theta \approx 22.2°$

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: সাইকেল আরোহী বাঁকে হেলে পড়ে কেন? কাদায় বাঁক নেওয়া কঠিন কেন?
- প্রয়োগ: কেন্দ্রমুখী বল, ব্যাংকিং কোণ, সর্বোচ্চ নিরাপদ দ্রুতি।
- উচ্চতর: দুই রাস্তার তুলনা — কোনটিতে নির্দিষ্ট দ্রুতিতে বাঁক নেওয়া নিরাপদ।

## সাধারণ ভুল
- মুক্ত বস্তু চিত্রে আলাদা "কেন্দ্রমুখী বল" তীর আঁকা।
- দ্রুতি দ্বিগুণ হলে বল দ্বিগুণ ধরা — আসলে চারগুণ।

## নিজে যাচাই করো
2 m ব্যাসার্ধের উল্লম্ব বৃত্তে বালতি ঘোরাতে শীর্ষে ন্যূনতম দ্রুতি? **উত্তর:** $\sqrt{9.8\times2} \approx 4.43$ m/s।
$note$);

select pg_temp.note('phy1', 4, 7, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
দরজার কবজার কাছে ধাক্কা দিলে দরজা খোলে না, হাতলের কাছে দিলে সহজে খোলে — একই বল, ভিন্ন টর্ক। স্কেটার হাত গুটিয়ে নিলে দ্রুত ঘোরে — কৌণিক ভরবেগের সংরক্ষণ।

## ধারণা
- **টর্ক:** ঘোরানোর প্রবণতা, $\vec{\tau} = \vec{r}\times\vec{F}$, মান $rF\sin\theta$, একক N·m।
- **জড়তার ভ্রামক $I$:** ঘূর্ণনে জড়তা; ভর অক্ষ থেকে যত দূরে, $I$ তত বেশি। $I = \sum m r^2$।
- **চক্রগতির ব্যাসার্ধ $K$:** $I = MK^2$।
- **কৌণিক ভরবেগ:** $L = I\omega$। বাহ্যিক টর্ক শূন্য হলে $L$ ধ্রুব।
- রৈখিক ↔ ঘূর্ণন তুলনা: $m \leftrightarrow I$, $F \leftrightarrow \tau$, $p \leftrightarrow L$, $F = ma \leftrightarrow \tau = I\alpha$।

## সূত্র
| বস্তু (অক্ষ) | $I$ |
|---|---|
| বলয় (কেন্দ্র, তলের লম্ব) | $MR^2$ |
| চাকতি (কেন্দ্র, তলের লম্ব) | $\tfrac12 MR^2$ |
| দণ্ড (মধ্যবিন্দু, লম্ব) | $\tfrac{1}{12}ML^2$ |
| নিরেট গোলক (ব্যাস) | $\tfrac25 MR^2$ |

সমান্তরাল অক্ষ উপপাদ্য: $I = I_{cm} + Md^2$
লম্ব অক্ষ উপপাদ্য (সমতল বস্তু): $I_z = I_x + I_y$

**উদাহরণ ১:** 2 kg, 0.5 m ব্যাসার্ধের চাকতি, টর্ক 1 N·m।
$I = \tfrac12\times2\times0.25 = 0.25$ kg·m²; $\alpha = 1/0.25 = 4$ rad/s²।

**উদাহরণ ২:** স্কেটারের $I$ 4 থেকে 1.6 kg·m², শুরুতে $\omega = 2$ rad/s।
$\omega' = 4\times2/1.6 = 5$ rad/s।

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: দড়ির উপর হাঁটা লোক লম্বা লাঠি ধরে কেন? ডাইভার শরীর গুটায় কেন?
- প্রয়োগ: $I$ নির্ণয় (সমান্তরাল অক্ষ), $\tau = I\alpha$, $L$ সংরক্ষণ।
- উচ্চতর: একই ভরের বলয় ও চাকতি — কোনটি ঘোরাতে বেশি টর্ক লাগবে।

## সাধারণ ভুল
- $I$-কে বস্তুর স্থির ধর্ম ভাবা — অক্ষ বদলালে $I$ বদলায়।
- সমান্তরাল অক্ষে যেকোনো অক্ষ থেকে $Md^2$ যোগ — শুরু করতে হবে ভরকেন্দ্রের অক্ষ থেকে।

## নিজে যাচাই করো
1 m লম্বা 3 kg দণ্ডের এক প্রান্ত দিয়ে লম্ব অক্ষে $I$? **উত্তর:** $\tfrac{1}{12}\times3\times1 + 3\times0.25 = 1$ kg·m²।
$note$);

select pg_temp.note('phy1', 4, 8, 'bn', $note$
## বাস্তব উদাহরণ দিয়ে শুরু
একই ঢাল থেকে একটি রিং আর একটি নিরেট বল গড়িয়ে দাও — বল আগে নিচে পৌঁছায়। কারণ রিংয়ের শক্তির বড় অংশ ঘূর্ণনে চলে যায়, সামনে এগোনোর জন্য কম থাকে। ধানমাড়াইয়ের যন্ত্র বা ইঞ্জিনের ফ্লাইহুইল ঘূর্ণন শক্তি জমিয়ে রাখে।

## ধারণা
- ঘূর্ণায়মান বস্তুর গতিশক্তি: $E = \tfrac12 I\omega^2$ (রৈখিক $\tfrac12 mv^2$-এর অনুরূপ)।
- **পিছলানো ছাড়া গড়ানো:** $v = \omega R$; মোট গতিশক্তি = চলন + ঘূর্ণন।
- $K^2/R^2$ যত বড়, ঘূর্ণনে তত বেশি শক্তি, তাই চলন বেগ তত কম।

## সূত্র
$$E_{\text{মোট}} = \tfrac12 mv^2 + \tfrac12 I\omega^2 = \tfrac12 mv^2\left(1 + \frac{K^2}{R^2}\right)$$
$h$ উচ্চতার ঢাল থেকে গড়িয়ে নামলে:
$$v = \sqrt{\frac{2gh}{1 + K^2/R^2}}$$
| বস্তু | $K^2/R^2$ |
|---|---|
| বলয় | 1 |
| চাকতি/নিরেট সিলিন্ডার | 1/2 |
| নিরেট গোলক | 2/5 |

**উদাহরণ:** 2 m উঁচু ঢাল থেকে গড়িয়ে নামলে নিচে বেগ:
- নিরেট গোলক: $\sqrt{39.2/1.4} \approx 5.29$ m/s
- চাকতি: $\sqrt{39.2/1.5} \approx 5.11$ m/s
- বলয়: $\sqrt{39.2/2} \approx 4.43$ m/s

তাই ক্রম: গোলক → চাকতি → বলয়।

**ফ্লাইহুইল:** $I = 2$ kg·m², $\omega = 10$ rad/s হলে $E = \tfrac12\times2\times100 = 100$ J।

## বোর্ডে প্রশ্ন যেভাবে আসে
- অনুধাবন: গড়ানো বস্তু পিছলানো বস্তুর চেয়ে ধীরে নামে কেন?
- প্রয়োগ: ঘূর্ণন গতিশক্তি, মোট শক্তি, ঢালের নিচে বেগ।
- উচ্চতর: দুই/তিন বস্তুর দৌড় — কে আগে পৌঁছাবে, গাণিতিক যুক্তি।

## সাধারণ ভুল
- গড়ানো বস্তুর জন্য শুধু $mgh = \tfrac12 mv^2$ লেখা (ঘূর্ণন বাদ)।
- ভর বা ব্যাসার্ধ ফলাফলে আসবে ভাবা — শুধু আকৃতি ($K^2/R^2$) গুরুত্বপূর্ণ।

## নিজে যাচাই করো
গড়ানো চাকতির মোট গতিশক্তির কত অংশ ঘূর্ণন? **উত্তর:** $\dfrac{1/2}{1 + 1/2} = \tfrac13$।
$note$);

-- ═════ 0016_cq_exams.sql
-- CQ exams: one stem (উদ্দীপক) with any number of parts (ক, খ, গ …), answered on paper.
-- Students photograph their script and upload the pages; the mentor marks each part by hand.
-- Files live in private buckets and are only reached through the server (signed URLs),
-- so there are no storage policies on purpose.

alter table answers
  add column if not exists marks_awarded numeric,
  add column if not exists feedback text;

alter table attempts
  add column if not exists needs_grading boolean not null default false,
  add column if not exists graded_at timestamptz;

create index if not exists attempts_to_grade on attempts (needs_grading, graded_at) where needs_grading;

create table if not exists attempt_pages (
  id          uuid primary key default gen_random_uuid(),
  attempt_id  uuid not null references attempts(id) on delete cascade,
  path        text not null,
  position    int  not null default 0,
  created_at  timestamptz not null default now()
);
create index if not exists attempt_pages_attempt on attempt_pages (attempt_id, position);

alter table attempt_pages enable row level security;
create policy teacher_all on attempt_pages for all using (private.is_teacher()) with check (private.is_teacher());
create policy own_pages on attempt_pages for select using (
  exists (select 1 from attempts a where a.id = attempt_id and a.student_id = auth.uid())
);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values
  ('answer-scripts',  'answer-scripts',  false, 4194304, array['image/jpeg', 'image/png', 'image/webp']),
  ('question-images', 'question-images', false, 4194304, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

-- ═════ 0017_chapter_files.sql
-- Chapter study files (the mentor's own formula notes etc., usually PDF).
-- Students see them on the chapter in self-study; files are reached through signed URLs only.

create table if not exists chapter_files (
  id          uuid primary key default gen_random_uuid(),
  chapter_id  uuid not null references chapters(id) on delete cascade,
  title       text not null,
  path        text not null,
  size_bytes  bigint,
  position    int not null default 0,
  created_at  timestamptz not null default now()
);
create index if not exists chapter_files_chapter on chapter_files (chapter_id, position);

alter table chapter_files enable row level security;
create policy teacher_all on chapter_files for all using (private.is_teacher()) with check (private.is_teacher());
create policy signed_in_read on chapter_files for select using (auth.uid() is not null);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('study-files', 'study-files', false, 52428800, array['application/pdf', 'image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

-- ═════ 0018_notes_v2_vectors_sample.sql
-- Notes v2 (figures, simulations, types, board/admission samples): HSC Physics 1st paper,
-- Chapter 2 (Vectors) — topic 2 (resultant) and topic 5 (river-boat, relative velocity).
-- Every worked number checked by code.

create function pg_temp.note(p_subject text, p_ch int, p_pos int, p_lang medium, p_body text) returns void
language plpgsql as $f$
declare tid uuid;
begin
  select t.id into tid from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
   where s.code = p_subject and c.number = p_ch and t.position = p_pos;
  if tid is null then raise exception 'topic %/%/% not found', p_subject, p_ch, p_pos; end if;
  insert into topic_notes (topic_id, lang, body) values (tid, p_lang, p_body)
  on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
end $f$;

select pg_temp.note('phy1', 2, 2, 'bn', $note$
## বাস্তব উদাহরণ
নদীর ঘাটে দুইজন একটা নৌকাকে দুই দড়ি দিয়ে টানছে। একজন 3 একক বলে সামনে, আরেকজন 4 একক বলে তার সাথে 60° কোণে। নৌকা কোনো একজনের দিকে যায় না, যায় দুজনের মাঝামাঝি একটা দিকে, আর জোরটাও 3 + 4 = 7 নয়। এই "আসল ফল"-টাই **লব্ধি**।

::fig[vec-add]{A=3 B=4 theta=60} দুই দড়ির টান $\vec{A}$ ও $\vec{B}$, নৌকা চলে লব্ধি $\vec{R}$ বরাবর

::sim[vec-add]{A=3 B=4 theta=60} লব্ধি: A, B আর কোণ বদলে নিজে দেখো

## ধারণা ধাপে ধাপে
**১. ত্রিভুজ সূত্র (মাথা-লেজ পদ্ধতি):** প্রথম ভেক্টরের মাথায় দ্বিতীয়টির লেজ বসাও। প্রথমটির লেজ থেকে দ্বিতীয়টির মাথা পর্যন্ত টানা ভেক্টরই লব্ধি।

::fig[vec-add]{A=3 B=4 theta=60 mode=tri} ত্রিভুজ সূত্র: $\vec{R} = \vec{A} + \vec{B}$

**২. সামান্তরিক সূত্র:** দুটি ভেক্টর একই বিন্দু থেকে আঁকো, সামান্তরিক সম্পূর্ণ করো। ওই বিন্দু থেকে কর্ণই লব্ধি। দুই পদ্ধতিতে উত্তর একই, শুধু আঁকার ধরন আলাদা।

::fig[vec-add]{A=3 B=4 theta=60 mode=para} সামান্তরিক সূত্র: কর্ণ = লব্ধি

**৩. বিয়োগ মানে উল্টো ভেক্টর যোগ:** $\vec{A} - \vec{B} = \vec{A} + (-\vec{B})$। $-\vec{B}$ মানে একই মান, উল্টো দিক।

::fig[vec-add]{A=3 B=4 theta=60 mode=sub} $\vec{A} - \vec{B}$: $\vec{B}$-কে উল্টে যোগ

## সূত্র ও প্রতিপাদন
সামান্তরিকে $\vec{R}$-এর মাথা থেকে $\vec{A}$-এর বর্ধিত অংশে লম্ব টানলে দুটি উপাংশ পাই:
- $\vec{A}$ বরাবর: $A + B\cos\theta$
- লম্ব বরাবর: $B\sin\theta$

পিথাগোরাস থেকে:
$$R^2 = (A + B\cos\theta)^2 + (B\sin\theta)^2 = A^2 + B^2 + 2AB\cos\theta$$

:::formula লব্ধির মান ও দিক
$$R = \sqrt{A^2 + B^2 + 2AB\cos\theta}, \qquad \tan\alpha = \frac{B\sin\theta}{A + B\cos\theta}$$
$\alpha$ = $\vec{A}$-এর সাথে লব্ধির কোণ।
:::

**বিশেষ ক্ষেত্র:**
- $\theta = 0^\circ$: $R_{max} = A + B$
- $\theta = 90^\circ$: $R = \sqrt{A^2 + B^2}$
- $\theta = 180^\circ$: $R_{min} = |A - B|$
- বিয়োগে শুধু $\cos\theta$-এর চিহ্ন বদলায়: $|\vec{A} - \vec{B}| = \sqrt{A^2 + B^2 - 2AB\cos\theta}$

:::check
3 N ও 4 N মানের দুটি বলের লব্ধি কোনটি **হতে পারে না**?
- [ ] 1 N
- [ ] 5 N
- [ ] 7 N
- [x] 8 N
> লব্ধি থাকে $|A - B|$ থেকে $A + B$ পর্যন্ত, অর্থাৎ 1 N থেকে 7 N। 8 N সম্ভব না।
:::

## টাইপভিত্তিক সমাধান
:::type টাইপ ১: দুটি ভেক্টর ও মধ্যবর্তী কোণ দেওয়া, লব্ধি বের করো
সরাসরি সূত্রে বসাও। দিক চাইলে $\tan\alpha$ লাগবে।
:::example $A = 3$, $B = 4$, $\theta = 60^\circ$। লব্ধির মান ও দিক?
---
$R = \sqrt{9 + 16 + 2 \times 3 \times 4 \times 0.5} = \sqrt{37} \approx 6.08$

$\tan\alpha = \dfrac{4 \times 0.866}{3 + 4 \times 0.5} = \dfrac{3.464}{5} \Rightarrow \alpha \approx 34.7^\circ$ ($\vec{A}$-এর সাথে)
:::
:::

:::type টাইপ ২: লব্ধি দেওয়া, কোণ বের করো
$R^2$-এর সূত্র থেকে $\cos\theta$ আলাদা করো।
:::example দুটি সমান বল $F$-এর লব্ধিও $F$। মধ্যবর্তী কোণ কত?
---
$F^2 = F^2 + F^2 + 2F^2\cos\theta \Rightarrow \cos\theta = -\tfrac12 \Rightarrow \theta = 120^\circ$
:::
:::

:::type টাইপ ৩: লব্ধি একটি ভেক্টরের লম্ব
লব্ধি $\vec{A}$-এর লম্ব হলে $\vec{A}$ বরাবর উপাংশ শূন্য: $A + B\cos\theta = 0$। তখন $R = B\sin\theta$।
:::example $A = 5$, $B = 10$, লব্ধি $\vec{A}$-এর লম্ব। $\theta$ ও $R$?
---
$\cos\theta = -\tfrac{5}{10} = -\tfrac12 \Rightarrow \theta = 120^\circ$

$R = 10 \sin 120^\circ \approx 8.66$। যাচাই: $\sqrt{25 + 100 - 50} = \sqrt{75} \approx 8.66$ ✓
:::
মনে রাখো: লব্ধি **ছোট** ভেক্টরের লম্ব হতে পারে, **বড়**টির লম্ব কখনো না, কারণ তখন $\cos\theta$-এর মান 1-এর বেশি লাগে।
:::

:::type টাইপ ৪: সর্বোচ্চ ও সর্বনিম্ন লব্ধি দেওয়া
$A + B = R_{max}$, $A - B = R_{min}$, দুটো সমীকরণ সমাধান করো।
:::example সর্বোচ্চ লব্ধি 17, সর্বনিম্ন 7। ভেক্টর দুটি লম্বভাবে থাকলে লব্ধি?
---
$A = 12$, $B = 5$; লম্বভাবে $R = \sqrt{144 + 25} = 13$
:::
:::

## বোর্ডে যেভাবে আসে
:::cq বোর্ড-ধাঁচ সিকিউ
একটি বিন্দুতে 6 N ও 8 N মানের দুটি বল পরস্পর 60° কোণে ক্রিয়া করছে।
ক) লব্ধি কাকে বলে?
=> একাধিক ভেক্টর একসাথে যে ফল দেয়, সেই ফল একটিমাত্র ভেক্টর দিয়ে দিলে সেটিই লব্ধি।
খ) দুটি অসমান মানের ভেক্টরের লব্ধি কখনো শূন্য হয় না কেন?
=> লব্ধির সর্বনিম্ন মান $|A - B|$। $A \ne B$ হলে এটি শূন্যের বেশি, তাই লব্ধি শূন্য হতে পারে না।
গ) লব্ধির মান ও 6 N বলের সাথে এর কোণ নির্ণয় করো।
=> $R = \sqrt{36 + 64 + 2 \times 6 \times 8 \times 0.5} = \sqrt{148} \approx 12.17$ N
=> $\tan\alpha = \dfrac{8 \times 0.866}{6 + 8 \times 0.5} = 0.693 \Rightarrow \alpha \approx 34.7^\circ$
ঘ) বল দুটির মধ্যবর্তী কোণ বদলে লব্ধিকে 8 N বলের লম্ব করা সম্ভব কি? না হলে কোন বলের লম্ব করা সম্ভব? বিশ্লেষণ করো।
=> 8 N-এর লম্ব হতে হলে $8 + 6\cos\theta = 0 \Rightarrow \cos\theta = -\tfrac43$, যা অসম্ভব ($|\cos\theta| \le 1$)।
=> 6 N-এর লম্ব হতে হলে $6 + 8\cos\theta = 0 \Rightarrow \cos\theta = -0.75 \Rightarrow \theta \approx 138.6^\circ$; তখন $R = 8\sin\theta \approx 5.29$ N।
=> সিদ্ধান্ত: লব্ধি শুধু ছোট বলের (6 N) লম্ব হতে পারে।
:::

:::check
দুটি সমান মানের ভেক্টরের লব্ধি প্রতিটির সমান হলে মধ্যবর্তী কোণ—
- [ ] 60°
- [ ] 90°
- [x] 120°
- [ ] 180°
> $A^2 = 2A^2(1 + \cos\theta) \Rightarrow \cos\theta = -\tfrac12$
:::

## ভর্তি পরীক্ষায় যেভাবে আসে
ইঞ্জিনিয়ারিং ও ভার্সিটির প্রশ্নে সাধারণত সূত্র উল্টে কোণ বা অনুপাত বের করতে হয়, এক লাইনে।

:::example দুটি সমান মানের ভেক্টরের লব্ধি প্রতিটির $\sqrt{3}$ গুণ। মধ্যবর্তী কোণ?
---
$3A^2 = 2A^2(1 + \cos\theta) \Rightarrow \cos\theta = \tfrac12 \Rightarrow \theta = 60^\circ$
:::

:::check
$|\vec{A} + \vec{B}| = |\vec{A} - \vec{B}|$ হলে $\vec{A}$ ও $\vec{B}$-এর মধ্যবর্তী কোণ—
- [ ] 0°
- [ ] 45°
- [x] 90°
- [ ] 180°
> বর্গ করলে $2AB\cos\theta = -2AB\cos\theta \Rightarrow \cos\theta = 0$
:::

## সাধারণ ভুল
:::mistake
- মান সরাসরি যোগ করা: 3 + 4 = 7 শুধু $\theta = 0^\circ$ হলে।
- $\theta$ ভুল নেওয়া: সূত্রের $\theta$ হলো দুই ভেক্টরের **লেজ এক বিন্দুতে রেখে** মাঝের কোণ। ত্রিভুজে আঁকার ভেতরের কোণ নয়।
- বিয়োগে $-2AB\cos\theta$ না লিখে $+$ লেখা।
- দিক না বলা: লব্ধি চাইলে মান আর দিক দুটোই।
:::

## এক নজরে
:::formula
$R = \sqrt{A^2 + B^2 + 2AB\cos\theta}$ · $\tan\alpha = \dfrac{B\sin\theta}{A + B\cos\theta}$ · $|A - B| \le R \le A + B$ · $\vec{A} - \vec{B} = \vec{A} + (-\vec{B})$
:::
$note$);

select pg_temp.note('phy1', 2, 5, 'bn', $note$
## বাস্তব উদাহরণ
মেঘনায় খেয়া পার হওয়ার সময় মাঝি নৌকার মুখ সোজা ওপারে রাখলেও নৌকা ঘাট থেকে অনেকটা ভাটিতে গিয়ে ঠেকে। কারণ নৌকা পানির সাপেক্ষে সামনে যায়, আর পানি নিজেই স্রোতের দিকে সরে। মাটির সাপেক্ষে নৌকার আসল বেগ = এই দুইয়ের **লব্ধি**।

::fig[river]{u=3 v=5 theta=90 d=100} স্রোত $u$, স্থির পানিতে নৌকার বেগ $v$, ফলাফল $R$ বরাবর পথ

::sim[river]{u=3 v=5 theta=90 d=100} নৌকা পার হওয়া: চালিয়ে দেখো কোথায় ঠেকে

## ধারণা ধাপে ধাপে
**১. আপেক্ষিক বেগ:** $B$-এর সাপেক্ষে $A$-এর বেগ $\vec{v}_{AB} = \vec{v}_A - \vec{v}_B$। ট্রেনে বসে পাশের ট্রেনকে ধীর বা উল্টো দিকে যেতে দেখা এই কারণেই।

**২. নৌকার আসল বেগ:** $\vec{v}_{\text{মাটি}} = \vec{v} + \vec{u}$ ($\vec{v}$ = পানির সাপেক্ষে নৌকা, $\vec{u}$ = স্রোত)।

**৩. বেগ ভেঙে দেখো:** $\theta$ = স্রোতের দিকের সাথে নৌকার মুখের কোণ।
- আড়াআড়ি (পার হওয়ার দিকে): $v\sin\theta$। **সময় ঠিক করে শুধু এটিই।**
- স্রোত বরাবর: $u + v\cos\theta$। ভাটিতে কতটা সরবে, ঠিক করে এটি।

## সূত্র ও প্রতিপাদন
নদীর প্রস্থ $d$ হলে আড়াআড়ি দূরত্ব $d$ যেতে সময়:
$$t = \frac{d}{v\sin\theta}, \qquad x = (u + v\cos\theta)\,t$$

:::formula দুই বিশেষ ক্ষেত্র
**সবচেয়ে কম সময়ে পার:** $\theta = 90^\circ$ (মুখ সোজা ওপারে)
$$t_{min} = \frac{d}{v}, \qquad x = \frac{ud}{v}$$
**সবচেয়ে কম পথে (ঠিক বিপরীত ঘাটে):** $u + v\cos\theta = 0 \Rightarrow \cos\theta = -\dfrac{u}{v}$ (মুখ উজানের দিকে হেলানো)
$$t = \frac{d}{\sqrt{v^2 - u^2}}$$
:::

::fig[river]{u=3 v=5 theta=126.87 d=100} ঠিক বিপরীত ঘাটে যেতে মুখ উজানে: $\cos\theta = -\tfrac35$

> $v < u$ হলে ঠিক বিপরীত ঘাটে পৌঁছানো **অসম্ভব**, কারণ তখন $\cos\theta = -u/v$-এর মান $-1$-এর কম হয়ে যায়।

:::check
নৌকা সবচেয়ে কম সময়ে নদী পার হতে চাইলে মুখ রাখতে হবে—
- [ ] স্রোতের দিকে হেলিয়ে
- [x] তীরের লম্ব বরাবর
- [ ] উজানের দিকে হেলিয়ে
- [ ] স্রোতের বেগের উপর নির্ভর করে
> সময় $= d/(v\sin\theta)$, যা সবচেয়ে কম যখন $\sin\theta = 1$। স্রোত শুধু ভাটিতে সরায়, সময় বদলায় না।
:::

## টাইপভিত্তিক সমাধান
:::type টাইপ ১: সবচেয়ে কম সময়, ভাটিতে সরণ
:::example $d = 100$ m, $u = 3$ m/s, $v = 5$ m/s। সবচেয়ে কম সময় ও সরণ?
---
$t = 100/5 = 20$ s; $x = 3 \times 20 = 60$ m ভাটিতে।
:::
:::

:::type টাইপ ২: ঠিক বিপরীত ঘাটে পৌঁছানো
:::example একই নদী ও নৌকা। ঠিক বিপরীত ঘাটে যেতে মুখ কোন দিকে, সময় কত?
---
$\cos\theta = -3/5 \Rightarrow \theta \approx 126.9^\circ$ (স্রোতের সাথে), অর্থাৎ লম্ব থেকে উজানে $36.9^\circ$।

আড়াআড়ি বেগ $\sqrt{25 - 9} = 4$ m/s, তাই $t = 100/4 = 25$ s।
:::
:::

:::type টাইপ ৩: উজান ও ভাটি
ভাটিতে বেগ $v + u$, উজানে $v - u$।
:::example একটি নৌকা ভাটিতে 10 km যায় 1 ঘণ্টায়, উজানে একই পথ ফেরে 2 ঘণ্টায়। নৌকা ও স্রোতের বেগ?
---
$v + u = 10$, $v - u = 5$ km/h $\Rightarrow v = 7.5$ km/h, $u = 2.5$ km/h
:::
:::

:::type টাইপ ৪: বৃষ্টি ও ছাতা
হাঁটা মানুষের সাপেক্ষে বৃষ্টির বেগ $\vec{v}_{rm} = \vec{v}_r - \vec{v}_m$। ছাতা ধরতে হয় এর উল্টো দিকে, অর্থাৎ সামনে হেলিয়ে।

::fig[rain]{r=6 w=8} বৃষ্টি খাড়া 6 m/s, মানুষ 8 m/s → আপেক্ষিক বেগ সামনে থেকে তির্যক

:::example বৃষ্টি খাড়াভাবে 6 m/s বেগে পড়ছে, মানুষ 8 m/s বেগে দৌড়াচ্ছে। ছাতা কোন কোণে ধরবে?
---
আপেক্ষিক বেগ $\sqrt{36 + 64} = 10$ m/s

$\tan\alpha = 8/6 \Rightarrow \alpha \approx 53.1^\circ$। উল্লম্বের সাথে সামনের দিকে $53.1^\circ$ হেলিয়ে।
:::
:::

## বোর্ডে যেভাবে আসে
:::cq বোর্ড-ধাঁচ সিকিউ
120 m চওড়া একটি নদীতে স্রোতের বেগ 3 m/s। স্থির পানিতে একটি নৌকার বেগ 5 m/s।
ক) আপেক্ষিক বেগ কাকে বলে?
=> একটি বস্তুর সাপেক্ষে অন্য বস্তুর বেগ: $\vec{v}_{AB} = \vec{v}_A - \vec{v}_B$।
খ) মুখ সোজা ওপারে রাখলেও নৌকা ভাটিতে সরে যায় কেন?
=> পানি নিজেই স্রোতের দিকে চলে, তাই মাটির সাপেক্ষে নৌকার বেগে স্রোতের উপাংশ $u$ যোগ হয়।
গ) সবচেয়ে কম সময়ে পার হলে সময় ও ভাটিতে সরণ নির্ণয় করো।
=> $t = 120/5 = 24$ s; $x = 3 \times 24 = 72$ m
ঘ) মাঝি বলল, "ঠিক বিপরীত ঘাটেও উঠব, সময়ও সবচেয়ে কম লাগবে।" দুটি একসাথে সম্ভব কি? গাণিতিকভাবে বিশ্লেষণ করো।
=> ঠিক বিপরীত ঘাটে যেতে আড়াআড়ি বেগ $\sqrt{25 - 9} = 4$ m/s, তাই সময় $120/4 = 30$ s।
=> সবচেয়ে কম সময় 24 s, যা শুধু মুখ লম্ব রাখলে হয়, তখন ভাটিতে 72 m সরে।
=> সিদ্ধান্ত: দুটি একসাথে সম্ভব নয়; কম পথ চাইলে বেশি সময় লাগবে।
:::

## ভর্তি পরীক্ষায় যেভাবে আসে
:::example নৌকার বেগ স্রোতের দ্বিগুণ। ঠিক বিপরীত ঘাটে যেতে লম্বের সাথে উজানে কত কোণে চালাতে হবে?
---
$\cos\theta = -\tfrac{u}{2u} = -\tfrac12 \Rightarrow \theta = 120^\circ$ (স্রোতের সাথে), অর্থাৎ লম্ব থেকে উজানে $30^\circ$।
:::

:::check
সবচেয়ে কম সময় $t_1$ আর সবচেয়ে কম পথের সময় $t_2$ হলে $t_2/t_1$—
- [ ] $u/v$
- [x] $v/\sqrt{v^2 - u^2}$
- [ ] $\sqrt{v^2 - u^2}/v$
- [ ] 1
> $t_1 = d/v$, $t_2 = d/\sqrt{v^2 - u^2}$। $u = 3$, $v = 5$ হলে $25/20 = 1.25 = 5/4$ ✓
:::

## সাধারণ ভুল
:::mistake
- কোণ গুলিয়ে ফেলা: প্রশ্নে কোণ "স্রোতের সাথে" না "তীরের লম্বের সাথে", আগে দেখে নাও।
- সময় বের করতে লব্ধি বেগ দিয়ে ভাগ করা। সময় = প্রস্থ ÷ **আড়াআড়ি** উপাংশ।
- $v < u$ হলেও ঠিক বিপরীত ঘাটের উত্তর বের করার চেষ্টা।
- বৃষ্টিতে ছাতা পেছনে হেলানো। আপেক্ষিক বেগ সামনে থেকে আসে, তাই ছাতা সামনে।
:::

## এক নজরে
:::formula
$\vec{v}_{AB} = \vec{v}_A - \vec{v}_B$ · $t = \dfrac{d}{v\sin\theta}$ · $x = (u + v\cos\theta)t$ · কম সময়: $\theta = 90^\circ$ · কম পথ: $\cos\theta = -u/v$, $t = \dfrac{d}{\sqrt{v^2 - u^2}}$
:::
$note$);

-- ═════ 0019_ssc_syllabus.sql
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

-- ═════ 0020_ssc_more_subjects.sql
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

-- ═════ 0021_csca_import.sql
-- CSCA content imported from the student's csca-prep app (with permission): detailed topic map,
-- questions generated from its templates / theory / statement pools by our own converter, lessons as English notes.

create function pg_temp.topic_id(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$
  select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id
   where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;

create function pg_temp.addq(p_subject text, p_ch int, p_pos int, p_body text, p_opts text, p_key text, p_expl text, p_level int, p_note text) returns void
language plpgsql as $f$
declare qid uuid; tid uuid; cid uuid;
begin
  tid := pg_temp.topic_id(p_subject, p_ch, p_pos);
  select t.chapter_id into cid from topics t where t.id = tid;
  if tid is null then raise exception 'topic %/%/% missing', p_subject, p_ch, p_pos; end if;
  if exists (select 1 from questions where body = p_body and topic_id = tid) then return; end if;
  insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, ai_generated, source_note, review_status)
  values (p_body, 'mcq', 'en', cid, tid, 'csca', p_level, p_opts::jsonb, false, p_note, 'approved') returning id into qid;
  insert into question_keys (question_id, correct, explanation) values (qid, jsonb_build_array(p_key), nullif(p_expl, ''));
end $f$;

insert into chapters (subject_id, number, name_bn, name_en) select id, 0, $q$Foundations$q$, $q$Foundations$q$ from subjects where code = 'csca_math' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 0);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$M0.1 Number skills$q$, $q$M0.1 Number skills$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$M0.2 Indices & surds$q$, $q$M0.2 Indices & surds$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$M0.3 Algebraic manipulation$q$, $q$M0.3 Algebraic manipulation$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$M0.4 Linear & simultaneous equations$q$, $q$M0.4 Linear & simultaneous equations$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$M0.5 Quadratic equations$q$, $q$M0.5 Quadratic equations$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$M0.6 Basic plane geometry$q$, $q$M0.6 Basic plane geometry$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$M0.7 Right-triangle trig$q$, $q$M0.7 Right-triangle trig$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 0;
insert into chapters (subject_id, number, name_bn, name_en) select id, 1, $q$Sets and Inequalities$q$, $q$Sets and Inequalities$q$ from subjects where code = 'csca_math' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 1);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$M1.1 Sets & notation$q$, $q$M1.1 Sets & notation$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$M1.2 Set operations$q$, $q$M1.2 Set operations$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$M1.3 Inequality properties & linear inequalities$q$, $q$M1.3 Inequality properties & linear inequalities$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$M1.4 Quadratic inequalities$q$, $q$M1.4 Quadratic inequalities$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$M1.5 Rational inequalities$q$, $q$M1.5 Rational inequalities$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$M1.6 Absolute-value inequalities; necessary/sufficient conditions$q$, $q$M1.6 Absolute-value inequalities; necessary/sufficient conditions$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 1;
insert into chapters (subject_id, number, name_bn, name_en) select id, 2, $q$Functions$q$, $q$Functions$q$ from subjects where code = 'csca_math' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 2);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$M2.1 Function concept$q$, $q$M2.1 Function concept$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$M2.2 Monotonicity$q$, $q$M2.2 Monotonicity$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$M2.3 Parity & symmetry$q$, $q$M2.3 Parity & symmetry$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$M2.4 Power functions$q$, $q$M2.4 Power functions$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$M2.5 Exponential functions$q$, $q$M2.5 Exponential functions$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$M2.6 Logarithms & log functions$q$, $q$M2.6 Logarithms & log functions$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$M2.7 Angles, radians, unit circle$q$, $q$M2.7 Angles, radians, unit circle$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 8, $q$M2.8 Trig identities$q$, $q$M2.8 Trig identities$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 9, $q$M2.9 Trig graphs & properties$q$, $q$M2.9 Trig graphs & properties$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 10, $q$M2.10 Arithmetic sequences$q$, $q$M2.10 Arithmetic sequences$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 11, $q$M2.11 Geometric sequences$q$, $q$M2.11 Geometric sequences$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 12, $q$M2.12 Derivative: meaning$q$, $q$M2.12 Derivative: meaning$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 13, $q$M2.13 Derivative rules & uses$q$, $q$M2.13 Derivative rules & uses$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 14, $q$M2.14 Inverse functions$q$, $q$M2.14 Inverse functions$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 2;
insert into chapters (subject_id, number, name_bn, name_en) select id, 3, $q$Geometry and Algebra$q$, $q$Geometry and Algebra$q$ from subjects where code = 'csca_math' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 3);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$M3.1 Straight lines$q$, $q$M3.1 Straight lines$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$M3.2 Circles$q$, $q$M3.2 Circles$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$M3.3 Ellipse$q$, $q$M3.3 Ellipse$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$M3.4 Hyperbola$q$, $q$M3.4 Hyperbola$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$M3.5 Parabola$q$, $q$M3.5 Parabola$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$M3.6 Plane vectors$q$, $q$M3.6 Plane vectors$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$M3.7 Complex numbers$q$, $q$M3.7 Complex numbers$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 8, $q$M3.8 3-D coordinates$q$, $q$M3.8 3-D coordinates$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 9, $q$M3.9 Simple solids$q$, $q$M3.9 Simple solids$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 3;
insert into chapters (subject_id, number, name_bn, name_en) select id, 4, $q$Probability and Statistics$q$, $q$Probability and Statistics$q$ from subjects where code = 'csca_math' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 4);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$M4.1 Counting for probability$q$, $q$M4.1 Counting for probability$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$M4.2 Classical probability$q$, $q$M4.2 Classical probability$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$M4.3 Data characteristics$q$, $q$M4.3 Data characteristics$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$M4.4 Normal distribution basics$q$, $q$M4.4 Normal distribution basics$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_math' and c.number = 4;
insert into chapters (subject_id, number, name_bn, name_en) select id, 0, $q$Foundations$q$, $q$Foundations$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 0);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 0) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 0);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P0.1 Units & notation$q$, $q$P0.1 Units & notation$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P0.2 Vectors in physics$q$, $q$P0.2 Vectors in physics$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 0;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P0.3 Reading graphs$q$, $q$P0.3 Reading graphs$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 0;
insert into chapters (subject_id, number, name_bn, name_en) select id, 1, $q$Mechanics$q$, $q$Mechanics$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 1);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P1.1 Describing motion$q$, $q$P1.1 Describing motion$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P1.2 Uniformly accelerated motion$q$, $q$P1.2 Uniformly accelerated motion$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P1.3 Free fall & vertical throw$q$, $q$P1.3 Free fall & vertical throw$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$P1.4 Motion graphs$q$, $q$P1.4 Motion graphs$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$P1.5 Projectile motion$q$, $q$P1.5 Projectile motion$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$P1.6 Forces$q$, $q$P1.6 Forces$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$P1.7 Newton's laws & applications$q$, $q$P1.7 Newton's laws & applications$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 8, $q$P1.8 Momentum & impulse$q$, $q$P1.8 Momentum & impulse$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 9, $q$P1.9 Conservation of momentum$q$, $q$P1.9 Conservation of momentum$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 10, $q$P1.10 Work & power$q$, $q$P1.10 Work & power$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 11, $q$P1.11 KE, PE, work–energy theorem$q$, $q$P1.11 KE, PE, work–energy theorem$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 12, $q$P1.12 Conservation of mechanical energy$q$, $q$P1.12 Conservation of mechanical energy$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 13, $q$P1.13 Uniform circular motion$q$, $q$P1.13 Uniform circular motion$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 14, $q$P1.14 Universal gravitation$q$, $q$P1.14 Universal gravitation$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 15, $q$P1.15 Simple harmonic motion$q$, $q$P1.15 Simple harmonic motion$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 16, $q$P1.16 Mechanical waves$q$, $q$P1.16 Mechanical waves$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 1;
insert into chapters (subject_id, number, name_bn, name_en) select id, 2, $q$Electromagnetism$q$, $q$Electromagnetism$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 2);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P2.1 Charge & Coulomb's law$q$, $q$P2.1 Charge & Coulomb's law$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P2.2 Electric field$q$, $q$P2.2 Electric field$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P2.3 Electric potential$q$, $q$P2.3 Electric potential$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$P2.4 Current, resistance, Ohm's law$q$, $q$P2.4 Current, resistance, Ohm's law$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$P2.5 Series & parallel circuits$q$, $q$P2.5 Series & parallel circuits$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 6, $q$P2.6 Power, EMF, internal resistance$q$, $q$P2.6 Power, EMF, internal resistance$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 7, $q$P2.7 Magnetic field & B$q$, $q$P2.7 Magnetic field & B$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 8, $q$P2.8 Ampère force$q$, $q$P2.8 Ampère force$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 9, $q$P2.9 Lorentz force$q$, $q$P2.9 Lorentz force$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 10, $q$P2.10 Faraday's law$q$, $q$P2.10 Faraday's law$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 11, $q$P2.11 Lenz's law$q$, $q$P2.11 Lenz's law$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 2;
insert into chapters (subject_id, number, name_bn, name_en) select id, 3, $q$Thermodynamics$q$, $q$Thermodynamics$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 3);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 3) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 3);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P3.1 Kinetic theory$q$, $q$P3.1 Kinetic theory$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P3.2 Ideal gas law$q$, $q$P3.2 Ideal gas law$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 3;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P3.3 First law of thermodynamics$q$, $q$P3.3 First law of thermodynamics$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 3;
insert into chapters (subject_id, number, name_bn, name_en) select id, 4, $q$Optics$q$, $q$Optics$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 4);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P4.1 Reflection$q$, $q$P4.1 Reflection$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P4.2 Refraction$q$, $q$P4.2 Refraction$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P4.3 Total internal reflection$q$, $q$P4.3 Total internal reflection$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$P4.4 Interference$q$, $q$P4.4 Interference$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 5, $q$P4.5 Diffraction$q$, $q$P4.5 Diffraction$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 4;
insert into chapters (subject_id, number, name_bn, name_en) select id, 5, $q$Modern Physics$q$, $q$Modern Physics$q$ from subjects where code = 'csca_phy' and not exists (select 1 from chapters c where c.subject_id = subjects.id and c.number = 5);
delete from topics where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5) and not exists (select 1 from topic_notes n where n.topic_id = topics.id);
update topics set position = 100 + position where chapter_id = (select c.id from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5);
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 1, $q$P5.1 Photoelectric effect$q$, $q$P5.1 Photoelectric effect$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 2, $q$P5.2 Atomic structure$q$, $q$P5.2 Atomic structure$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 3, $q$P5.3 Radioactivity$q$, $q$P5.3 Radioactivity$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5;
insert into topics (chapter_id, position, name_bn, name_en) select c.id, 4, $q$P5.4 Nuclear energy$q$, $q$P5.4 Nuclear energy$q$ from chapters c join subjects s on s.id = c.subject_id where s.code = 'csca_phy' and c.number = 5;

insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_math', 0, 7), 'en', $q$## Quick summary
- In a right-angled triangle the longest side, across from the right angle, is the hypotenuse. Looking from an angle θ, the side across from θ is the opposite (perpendicular) and the side next to θ is the adjacent (base).
- Pythagoras: hypotenuse² = base² + perpendicular². Learn the triples 3-4-5, 5-12-13, 8-15-17, 7-24-25 and their multiples (6-8-10).
- sin (sine) θ = opposite/hypotenuse, cos (cosine) θ = adjacent/hypotenuse, tan (tangent) θ = opposite/adjacent — SOH CAH TOA: Sine = Opposite ÷ Hypotenuse, Cosine = Adjacent ÷ Hypotenuse, Tangent = Opposite ÷ Adjacent. Also tan θ = sin θ ÷ cos θ.
- Their upside-downs: cosec (cosecant) θ = 1/sin θ, sec (secant) θ = 1/cos θ, cot (cotangent) θ = 1/tan θ. Some books and calculators write cosec as csc — same thing.
- Special angles: sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2 (cos goes the other way); tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

## Key ideas
- Given one ratio, draw the triangle. sin θ = 3/5 → opposite 3, hypotenuse 5, so the adjacent is 4 → cos θ = 4/5, tan θ = 3/4.
- The ratios do not depend on the size: 3-4-5 and 6-8-10 give the same sin, cos and tan.
- The three angles add to 180°. With the 90° angle, the other two add to 90°, so sin θ = cos(90° − θ).
- For an acute angle sin and cos are between 0 and 1. tan can be any positive number and grows fast near 90°: tan 60° ≈ 1.73, tan 80° ≈ 5.7, tan 90° is undefined (∞).
- Back from a ratio to the angle: sin θ = √3/2 → θ = sin⁻¹(√3/2) = 60°.
- Physics also uses the 3-4-5 triangle as sin 37° ≈ 3/5, cos 37° ≈ 4/5, tan 37° ≈ 3/4.

## Formulas
:::formula
$$c^2 = a^2 + b^2$$
Pythagoras: the square on the hypotenuse equals the two other squares added (hyp² = base² + perp²).
- $c$: hypotenuse (across from the right angle, the longest side)
- $a, b$: the two shorter sides (legs): the base and the perpendicular

**When:** Any right-angled triangle where you know two sides and want the third.
:::
:::formula
$$\sin\theta = \frac{\text{opp}}{\text{hyp}},\quad \cos\theta = \frac{\text{adj}}{\text{hyp}},\quad \tan\theta = \frac{\text{opp}}{\text{adj}}$$
SOH CAH TOA: each ratio compares two sides, looked at from the angle θ.
- $\sin, \cos, \tan$: sine, cosine, tangent
- $\theta$: theta: the angle you look from
- $opp$: opposite (also called the perpendicular): the side across from θ
- $adj$: adjacent (also called the base): the side next to θ that is not the hypotenuse
- $hyp$: hypotenuse: the longest side, across from the right angle

**When:** Find a ratio from the sides, or a side from a ratio and one other side.
:::
:::formula
$$\operatorname{cosec}\theta = \frac{1}{\sin\theta} = \frac{\text{hyp}}{\text{opp}},\quad \sec\theta = \frac{1}{\cos\theta},\quad \cot\theta = \frac{1}{\tan\theta}$$
The three reciprocal ratios: turn sin, cos and tan upside down.
- $\operatorname{cosec}\theta$: cosecant θ = hypotenuse ÷ opposite (some books write csc θ)
- $\sec\theta$: secant θ = hypotenuse ÷ adjacent
- $\cot\theta$: cotangent θ = adjacent ÷ opposite

**When:** A question gives sec, cosec or cot: flip it to cos, sin or tan, then draw the triangle.
:::
:::formula
$$\sin 30^\circ = \tfrac12,\ \sin 45^\circ = \tfrac{\sqrt2}{2},\ \sin 60^\circ = \tfrac{\sqrt3}{2};\quad \tan 30^\circ = \tfrac{\sqrt3}{3},\ \tan 45^\circ = 1,\ \tan 60^\circ = \sqrt3$$
The special angles. cos is the same list backwards: cos 30° = √3/2, cos 45° = √2/2, cos 60° = 1/2.
- $30^\circ, 60^\circ$: half of an equilateral triangle (sides 1, √3, 2)
- $45^\circ$: half of a square (sides 1, 1, √2)

**When:** Whenever 30°, 45° or 60° (π/6, π/4, π/3) appears — no calculator needed.
:::

## Worked example
:::example $\sec\theta = \frac{8}{3}$ and θ is acute. Find $\tan\theta$.
---
1. $\sec\theta = \frac{\text{hyp}}{\text{adj}} = \frac{8}{3}$: draw a triangle with hypotenuse 8 and adjacent side 3.
2. Pythagoras: opposite $= \sqrt{8^2 - 3^2} = \sqrt{64 - 9} = \sqrt{55}$.
3. $\tan\theta = \frac{\text{opp}}{\text{adj}} = \frac{\sqrt{55}}{3}$.

**Answer:** $\frac{\sqrt{55}}{3}$
:::

## Common mistakes
:::mistake
- Mixing up opposite and adjacent: they depend on which angle you look from.
- Putting the hypotenuse into tan: tan θ = opp/adj has no hypotenuse in it.
- Pairing sec with sin: sec θ = 1/cos θ, cosec θ = 1/sin θ.
- Taking 3 or 4 as the hypotenuse of a 3-4-5 triangle: the hypotenuse is always the longest side.
- sin 30° = 1/2 but cos 30° = √3/2: the list turns round between sin and cos.
:::

## No-calculator tricks
:::tip
- Spot multiples of triples: 6-8-10 = 2 × (3-4-5), 9-12-15 = 3 × (3-4-5), 10-24-26 = 2 × (5-12-13).
- Hand trick: sin 0°, 30°, 45°, 60°, 90° = √0/2, √1/2, √2/2, √3/2, √4/2.
- √2 ≈ 1.41, √3 ≈ 1.73.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_math', 1, 4), 'en', $q$## Quick summary
- A quadratic inequality asks WHERE a parabola y = ax² + bx + c is above (> 0) or below (< 0) the x-axis.
- Step 1: move everything to one side and make the x² coefficient positive (multiply by −1 and FLIP the sign if needed).
- Step 2: find the roots (factorise, or use the formula).
- Step 3: an upward parabola is below the axis BETWEEN its roots and above it OUTSIDE its roots.
- Strict signs (<, >) give round brackets ( ); signs with 'or equal' (≤, ≥) include the roots with square brackets [ ].

## Key ideas
- '< 0' with a > 0 → between the roots: (x₁, x₂).
- '> 0' with a > 0 → outside the roots: (−∞, x₁) ∪ (x₂, +∞).
- If the parabola never touches the axis (Δ < 0) and a > 0, it is ALWAYS above: '> 0' is true for every x, '< 0' has no solution (∅).
- If Δ = 0 the parabola just touches the axis at one point: (x − r)² ≥ 0 is always true, (x − r)² < 0 never is.

## Formulas
:::formula
$$ax^2 + bx + c = a(x - x_1)(x - x_2)$$
Writing the quadratic as a product of its root factors shows where it changes sign.
- $x_1, x_2$: the roots (where the parabola meets the x-axis)
- $a$: the x² coefficient: a > 0 opens upward

**When:** Whenever the quadratic factorises nicely.
:::
:::formula
$$\Delta = b^2 - 4ac$$
The discriminant: Δ > 0 → two roots, Δ = 0 → one touching root, Δ < 0 → no real roots.
- $\Delta$: discriminant
- $a, b, c$: coefficients of ax² + bx + c

**When:** To decide whether the parabola crosses the axis at all (questions like 'holds for all real x').
:::
:::formula
$$x_1 + x_2 = -\frac{b}{a},\quad x_1 x_2 = \frac{c}{a}$$
Vieta: the roots add to −b/a and multiply to c/a — a fast way to guess the factors.
- $x_1 + x_2$: sum of roots
- $x_1 x_2$: product of roots

**When:** Factorising x² − 5x + 6: look for two numbers that add to 5 and multiply to 6 (2 and 3).
:::

## Worked example
:::example Solve $-x^2 + 2x + 8 > 0$.
---
1. Make the x² coefficient positive: multiply by −1 and FLIP the sign → $x^2 - 2x - 8 < 0$.
2. Factorise: two numbers that multiply to −8 and add to −2 are −4 and 2 → $(x - 4)(x + 2) < 0$.
3. Roots: $x = -2$ and $x = 4$. Upward parabola, '< 0' → between the roots.
4. Solution set: $(-2, 4)$.

**Answer:** $(-2, 4)$
:::

## Common mistakes
:::mistake
- Forgetting to flip the inequality when multiplying by a negative number.
- Giving 'outside the roots' when the question is '< 0' (or the other way round).
- Using [ ] for strict inequalities (or ( ) for ≤ / ≥).
- Sign error in the roots: (x − 2)(x + 3) has roots 2 and −3, not −2 and 3.
:::

## No-calculator tricks
:::tip
- For x² − sx + m, find two numbers with sum s and product m.
- Check one test point between the roots (e.g. x = 0 if 0 is between them): its sign tells you which side is which.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_math', 2, 7), 'en', $q$## Quick summary
- Two units for angles: a full turn is 360° or 2π radians, so 180° = π rad. Multiply by π/180 to get radians, by 180/π to get degrees (1 rad ≈ 57.3°).
- Smaller than a degree: 1° = 60′ (minutes) and 1′ = 60″ (seconds). So 30′ = ½°.
- Arc length s = rθ and sector area S = ½r²θ — θ must be in RADIANS.
- Any angle: start on the positive x-axis and turn anticlockwise. For a point P(x, y) on the end side, r = √(x² + y²), sin α = y/r, cos α = x/r, tan α = y/x.
- Signs by quadrant: I all positive, II only sin, III only tan, IV only cos ("All Students Take Calculus").

## Key ideas
- On the unit circle (r = 1) the point at angle α is (cos α, sin α): cos is how far across, sin how far up.
- π/6 = 30°, π/4 = 45°, π/3 = 60°, π/2 = 90°, π = 180°, 3π/2 = 270°, 2π = 360°.
- Angles that differ by 2π (360°) end on the same side, so they have the same sin, cos and tan. A negative angle turns clockwise.
- tan α = y/x has no value where x = 0 (α = π/2, 3π/2).
- From the tutor's notes: an object turning at angular speed ω turns θ = ωt and moves s = rθ along the circle, so v = ωr.

## Formulas
:::formula
$$\theta_{\text{rad}} = \theta^\circ \times \frac{\pi}{180},\quad 1^\circ = 60',\quad 1' = 60''$$
Degrees to radians: multiply by π/180. Radians to degrees: multiply by 180/π.
- $\theta_{\text{rad}}$: theta in radians (rad = radian)
- $\theta^\circ$: theta in degrees (°)
- $1'$: one minute (′) = 1/60 of a degree
- $1''$: one second (″) = 1/60 of a minute

**When:** Every question that mixes degrees and radians, and before using s = rθ or S = ½r²θ.
:::
:::formula
$$s = r\theta$$
Arc length: radius × angle in radians.
- $s$: arc length (the curved distance)
- $r$: radius
- $\theta$: theta: the angle at the centre, in RADIANS

**When:** Length of a curved edge, distance travelled round a circle.
:::
:::formula
$$S = \tfrac12 r^2\theta = \tfrac12 s r$$
Sector area: half of radius² × angle in radians.
- $S$: sector area (a slice like a pizza piece)
- $r$: radius
- $\theta$: theta: the angle in RADIANS
- $s$: its arc length

**When:** Area of a fan or pizza-slice shape.
:::
:::formula
$$r = \sqrt{x^2 + y^2},\quad \sin\alpha = \frac{y}{r},\quad \cos\alpha = \frac{x}{r},\quad \tan\alpha = \frac{y}{x}$$
Trig of ANY angle from a point P(x, y) on its end side.
- $x, y$: coordinates of the point P (they may be negative)
- $r$: radius: the distance OP, always positive
- $\alpha$: alpha: the angle from the positive x-axis to OP
- $\sin, \cos, \tan$: sine, cosine, tangent

**When:** "The terminal side of α passes through P(…)" questions.
:::
:::formula
$$\text{I: all}+,\quad \text{II: }\sin +,\quad \text{III: }\tan +,\quad \text{IV: }\cos +$$
Which ratios are positive in each quadrant (All Students Take Calculus).
- $I, II, III, IV$: quadrants 1, 2, 3, 4 (Roman numerals), anticlockwise from the top right
- $ASTC$: All Students Take Calculus: All, Sin, Tan, Cos are the positive ones in I, II, III, IV

**When:** Choosing the + or − sign after a square root, or the sign of a value.
:::
:::formula
$$\sin\tfrac{\pi}{6} = \tfrac12,\ \sin\tfrac{\pi}{4} = \tfrac{\sqrt2}{2},\ \sin\tfrac{\pi}{3} = \tfrac{\sqrt3}{2},\ \sin\tfrac{\pi}{2} = 1;\quad \tan\tfrac{\pi}{4} = 1,\ \tan\tfrac{\pi}{3} = \sqrt3$$
The special values written with radians (π/6 = 30°, π/4 = 45°, π/3 = 60°). cos runs the other way: cos π/3 = 1/2, cos π/6 = √3/2.
- $\tfrac{\pi}{6}, \tfrac{\pi}{4}, \tfrac{\pi}{3}$: 30°, 45°, 60°
- $\pi$: pi ≈ 3.14; as an angle π rad = 180°

**When:** Expressions like (sin π/4 + cos π/4)·tan π/4 — no calculator.
:::

## Worked example
:::example A circle has radius 2 m. How long is the arc for a centre angle of 30′ (30 minutes)?
---
1. Minutes to degrees: 30′ = 30/60 = ½°.
2. Degrees to radians: $\tfrac12 \times \frac{\pi}{180} = \frac{\pi}{360}$ rad.
3. $s = r\theta = 2 \times \frac{\pi}{360} = \frac{\pi}{180}$ m.

**Answer:** $\frac{\pi}{180}$ m
:::

## Common mistakes
:::mistake
- Using degrees in s = rθ or S = ½r²θ: change to radians first.
- Turning π/180 upside down: 135° = 135 × π/180 = 3π/4, not 4π/3.
- Taking r = x + y for a point: r = √(x² + y²) (P(−3, 4) has r = 5, not 1 or 7).
- Putting r into tan: tan α = y/x.
- Forgetting the sign: cos is negative in quadrants II and III.
:::

## No-calculator tricks
:::tip
- Cancel first: 135 × π/180 → 135/180 = 3/4 → 3π/4.
- Learn the radian list: 30° = π/6, 45° = π/4, 60° = π/3, 120° = 2π/3, 135° = 3π/4, 150° = 5π/6.
- Back to degrees: replace π by 180°: 5π/3 = 5 × 180°/3 = 300°.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_math', 2, 8), 'en', $q$## Quick summary
- Everything starts from sin²α + cos²α = 1 and tan α = sin α ÷ cos α: one value plus the quadrant gives all the others.
- Reduction ("odd changes, even keeps; sign by quadrant"): π ± α and 2π − α keep the name (sin stays sin); π/2 ± α swaps sin ↔ cos. The sign is the sign of the ORIGINAL function where the angle lands, pretending α is small.
- Sum and difference: sin(α ± β) = sin α cos β ± cos α sin β; cos(α ± β) = cos α cos β ∓ sin α sin β; tan(α ± β) = (tan α ± tan β) ÷ (1 ∓ tan α tan β).
- Double angle (put β = α): sin 2α = 2 sin α cos α; cos 2α = cos²α − sin²α = 1 − 2sin²α = 2cos²α − 1.
- Half angle (cos 2x read backwards): sin²(α/2) = (1 − cos α)/2, cos²(α/2) = (1 + cos α)/2 — the sign comes from the quadrant of α/2.

## Key ideas
- Divide top and bottom by cos α to turn sin and cos into tan: (cos α − sin α)/(cos α + sin α) = (1 − tan α)/(1 + tan α).
- 1 + tan²α = sec²α (divide sin²α + cos²α = 1 by cos²α); the tutor wrote it as sec²θ − tan²θ = 1.
- Any angle in 3 steps (card F10): find the quadrant; write the angle as 180° − θ (II), 180° + θ (III) or 360° − θ (IV) with θ acute; the answer is the value of θ with the quadrant's sign (All Students Take Calculus). sin 150° = sin(180° − 30°) = +sin 30° = 1/2.
- With 90° ± θ or 270° ± θ the name SWAPS (sin ↔ cos): sin 150° = sin(90° + 60°) = +cos 60° = 1/2 — the same answer. 180° and 360° keep the name, so they are the easier way.
- Exact values from sums: 15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°.
- Sanity check: sin and cos are never bigger than 1. An answer like sin 2θ = 3/2 means a slip somewhere.
- CSCA favourites (Dec 2025 had 7 trig-identity questions out of 48): cos 2α from sin α, sin(α/2) from cos α with a quadrant, cos(π/12), which reduction formula is wrong, tan α from a ratio of sin and cos.

## Formulas
:::formula
$$\sin^2\alpha + \cos^2\alpha = 1,\quad 1 + \tan^2\alpha = \sec^2\alpha$$
The Pythagorean identity: from one of sin, cos (or tan, sec) you get the other.
- $\alpha$: alpha: any angle
- $\sin^2\alpha$: (sin α)², the square of the sine
- $\sec\alpha$: secant α = 1/cos α

**When:** Given sin α, find cos α (or the other way round); given tan α, find sec α.
:::
:::formula
$$\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$$
tan is sine divided by cosine (so its sign is + when sin and cos have the same sign).
- $\tan\alpha$: tangent of alpha
- $\sin\alpha, \cos\alpha$: sine and cosine of the same angle

**When:** tan from sin and cos; ratios like (sin α + cos α)/(sin α − cos α) — divide top and bottom by cos α.
:::
:::formula
$$\sin(\pi - \alpha) = \sin\alpha,\quad \cos(\pi - \alpha) = -\cos\alpha,\quad \sin(\pi + \alpha) = -\sin\alpha,\quad \tan(\pi + \alpha) = \tan\alpha,\quad \cos(-\alpha) = \cos\alpha,\quad \sin\left(\tfrac{\pi}{2} - \alpha\right) = \cos\alpha$$
Reduction formulas: an angle in any quadrant becomes an acute one, with a sign.
- $\pi \pm \alpha,\ 2\pi - \alpha$: keep the name (sin stays sin)
- $\tfrac{\pi}{2} \pm \alpha$: swap the name (sin ↔ cos)
- $\pi$: pi: half a turn (180°)

**When:** sin 150°, cos 240°, tan 300°…, and "which formula is wrong" questions.
:::
:::formula
$$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$$
Sine of a sum or difference: "sin cos ± cos sin" — the sign stays the same.
- $\alpha, \beta$: alpha and beta: any two angles

**When:** sin 75° = sin(45° + 30°), sin(α + β) from the four values.
:::
:::formula
$$\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$$
Cosine of a sum or difference: "cos cos ∓ sin sin" — the sign FLIPS.
- $\alpha, \beta$: alpha and beta: any two angles

**When:** cos 15° = cos(45° − 30°), cos(π/12) = cos(π/4 − π/6).
:::
:::formula
$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$
Tangent of a sum or difference (with β = α: tan 2α = 2 tan α ÷ (1 − tan²α)).
- $\tan\alpha, \tan\beta$: tangent of alpha and of beta

**When:** Given tan α and tan β; tan 15° = tan(45° − 30°); tan 2α from tan α.
:::
:::formula
$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$
Double angle for sine.
- $2\alpha$: twice the angle alpha

**When:** sin 2α from sin α (draw the triangle for cos α first).
:::
:::formula
$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$
Double angle for cosine — three forms: pick the one that uses what you are given.
- $\cos^2\alpha$: (cos α)², the square of the cosine

**When:** Given sin α only → 1 − 2sin²α. Given cos α only → 2cos²α − 1.
:::
:::formula
$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2},\quad \cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$
Half angle: from cos α to the sine or cosine of half the angle (take a square root; choose the sign from where α/2 is).
- $\frac{\alpha}{2}$: half of the angle alpha

**When:** cos α given (often with its quadrant), sin(α/2) or cos(α/2) asked — the most tested CSCA trig idea (9 recalled questions).
:::
:::formula
$$\text{II: } 180^\circ - \theta,\quad \text{III: } 180^\circ + \theta,\quad \text{IV: } 360^\circ - \theta\quad (\theta \text{ acute})$$
Any angle in three steps: (1) find its quadrant; (2) write it as 180° − θ, 180° + θ or 360° − θ with θ between 0° and 90° (the reference angle); (3) the answer is the value of θ with the sign of that quadrant (All Students Take Calculus). With 180° and 360° the name never changes.
- $\theta$: theta: the reference angle — the acute angle between the line and the x-axis (0°–90°)
- $I, II, III, IV$: quadrants: 0°–90°, 90°–180°, 180°–270°, 270°–360°
- $ASTC$: All Students Take Calculus: All, Sin, Tan, Cos are the positive ones in I, II, III, IV

**When:** sin 150°, cos 240°, tan 300° … any angle from 90° to 360°: no long formula list needed.
:::

## Worked example
:::example $\tan\theta = \frac{3}{4}$ and θ is acute. Find $\sin 2\theta$ and $\cos 2\theta$.
---
1. Triangle: opposite 3, adjacent 4, hypotenuse 5, so $\sin\theta = \frac35$ and $\cos\theta = \frac45$.
2. $\sin 2\theta = 2\sin\theta\cos\theta = 2 \times \frac35 \times \frac45 = \frac{24}{25}$.
3. $\cos 2\theta = \cos^2\theta - \sin^2\theta = \frac{16}{25} - \frac{9}{25} = \frac{7}{25}$.
4. Check: $\left(\frac{24}{25}\right)^2 + \left(\frac{7}{25}\right)^2 = \frac{576 + 49}{625} = 1$ ✓

**Answer:** $\sin 2\theta = \frac{24}{25},\ \cos 2\theta = \frac{7}{25}$
:::

## Common mistakes
:::mistake
- Using sec θ = 5/4 in place of cos θ = 4/5: 2 × 3/5 × 5/4 = 3/2 is impossible (sin is never above 1).
- cos 2α = sin²α − cos²α is backwards: it is cos²α − sin²α.
- Forgetting to square: sin α = 1/4 gives cos 2α = 1 − 2 × (1/16) = 7/8, not 1 − 2 × (1/4).
- Taking the half-angle sign from α instead of α/2.
- sin(α + β) = sin α + sin β — wrong; use the sum formula.
- tan(π + α) = −tan α — wrong: tan repeats every π, so tan(π + α) = tan α.
:::

## No-calculator tricks
:::tip
- Signs in the sum formulas: sin keeps the sign (± → ±), cos flips it (± → ∓).
- sin α = 3/5 (acute): sin 2α = 24/25, cos 2α = 7/25. sin α = 5/13: sin 2α = 120/169, cos 2α = 119/169.
- cos 15° = sin 75° = (√6 + √2)/4 ≈ 0.97; sin 15° = cos 75° = (√6 − √2)/4 ≈ 0.26.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_math', 2, 9), 'en', $q$## Quick summary
- y = sin x and y = cos x are waves between −1 and 1 that repeat every 2π. y = tan x repeats every π and has no top or bottom (vertical asymptotes at x = π/2 + kπ).
- y = A sin(ωx + φ) + k: the amplitude |A| stretches the wave up and down, ω squeezes it sideways, φ slides it, k lifts it.
- Period T = 2π/|ω| for sin and cos, T = π/|ω| for tan. Maximum k + |A|, minimum k − |A|.
- Parity: sin x and tan x are odd (f(−x) = −f(x), symmetric about the origin); cos x is even (f(−x) = f(x), symmetric about the y-axis).
- Shift: y = sin(ωx + φ) = sin ω(x + φ/ω) is y = sin ωx moved LEFT by φ/ω (not by φ).

## Key ideas
- sin x increases on [−π/2, π/2]; cos x decreases on [0, π]; tan x increases on each (−π/2 + kπ, π/2 + kπ) but NOT on its whole domain.
- sin x = 0 at x = kπ; cos x = 0 at x = π/2 + kπ; maxima of sin at π/2 + 2kπ, of cos at 2kπ.
- Range: sin and cos give [−1, 1] (ends included); tan gives every real number.
- Dec 2025 Q31 asked for the true statement about y = cos x: period 2π (not odd, not cos(x + π) = cos x, not increasing on [0, π]).

## Formulas
:::formula
$$y = A\sin(\omega x + \varphi) + k:\quad T = \frac{2\pi}{|\omega|};\qquad y = \tan(\omega x + \varphi):\quad T = \frac{\pi}{|\omega|}$$
The (minimum positive) period: how far along x before the graph repeats.
- $T$: period: the length of one full wave
- $A$: amplitude (height of the wave)
- $\omega$: omega: the number in front of x
- $\varphi$: phi: the phase (slides the graph, does not change T)

**When:** "The minimum positive period of y = sin(2x + π/3) is…" → 2π/2 = π.
:::
:::formula
$$y_{\max} = k + |A|,\qquad y_{\min} = k - |A|$$
The highest and lowest values of y = A sin(ωx + φ) + k (sin and cos swing between −1 and 1).
- $y_{\max}, y_{\min}$: the maximum and minimum value of y
- $|A|$: amplitude (half the height of the wave, always positive)
- $k$: the middle line the wave swings around

**When:** Maximum, minimum or range of A sin(…) + k or A cos(…) + k.
:::
:::formula
$$\sin(-x) = -\sin x,\quad \cos(-x) = \cos x,\quad \tan(-x) = -\tan x$$
Parity: sin and tan are odd functions, cos is even.
- $odd$: f(−x) = −f(x): symmetric about the origin
- $even$: f(−x) = f(x): symmetric about the y-axis

**When:** "Which statement about y = cos x is true?", "f(x) = a sin x + …, f(−2) = ?".
:::
:::formula
$$y = \sin(\omega x + \varphi) = \sin\omega\left(x + \frac{\varphi}{\omega}\right)$$
The graph of y = sin(ωx + φ) is the graph of y = sin ωx moved left by φ/ω (right if φ < 0).
- $\frac{\varphi}{\omega}$: phi ÷ omega: the real sideways shift
- $\omega, \varphi$: omega (in front of x) and phi (added inside)

**When:** Shifting graphs: "move y = sin 2x left by π/6 → y = sin(2x + π/3)".
:::

## Worked example
:::example Find the minimum positive period, the maximum and the minimum of $y = 3\sin\left(2x + \frac{\pi}{3}\right) - 1$.
---
1. Period: $T = \frac{2\pi}{|\omega|} = \frac{2\pi}{2} = \pi$ (the $+\frac{\pi}{3}$ only slides it).
2. $\sin(\ldots)$ is between −1 and 1, so $3\sin(\ldots)$ is between −3 and 3.
3. Subtract 1: maximum $3 - 1 = 2$, minimum $-3 - 1 = -4$.

**Answer:** $T = \pi$, max 2, min −4
:::

## Common mistakes
:::mistake
- Period 2πω instead of 2π/ω.
- tan has period π, not 2π.
- Shift by φ instead of φ/ω: y = sin(2x + π/3) is y = sin 2x moved left by π/6.
- Maximum = A + k even when A is negative: use |A|.
- Saying tan x is increasing on its whole domain — only on each interval between asymptotes.
:::

## No-calculator tricks
:::tip
- Periods: sin/cos 2π/ω, tan π/ω. ω = 2 → π; ω = 1/2 → 4π.
- cos is the even one ("cos is c-ymmetric about the y-axis"); sin and tan are odd.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 1), 'en', $q$## Quick summary
- Scalars have only a size (distance, speed, time, mass). Vectors have a size AND a direction (displacement, velocity, acceleration, force).
- Distance is the length of the path you actually travelled. Displacement is the straight-line arrow from start to finish.
- Average speed = total distance ÷ total time. Average velocity = total displacement ÷ total time.
- Acceleration is how fast the VELOCITY changes: a = (v − u)/t. Changing direction at constant speed is also acceleration.

## Key ideas
- Go out and come back: distance > 0 but displacement = 0, so average velocity = 0.
- Two perpendicular legs (east then north): displacement = √(a² + b²) — think 3-4-5 triangles.
- Distance ≥ |displacement|, with equality only for straight-line motion without turning back.
- km/h ÷ 3.6 = m/s (36 km/h = 10 m/s, 72 km/h = 20 m/s, 108 km/h = 30 m/s).

## Formulas
:::formula
$$\bar{v}_{speed} = \frac{\text{total distance}}{\text{total time}}$$
Average speed: how much path per second, direction ignored.
- $\bar{v}_{speed}$: average speed (m/s or km/h)

**When:** 'Average speed' questions, or any path that turns.
:::
:::formula
$$\bar{v} = \frac{\Delta x}{\Delta t}$$
Average velocity: displacement per second, with a direction.
- $\Delta x$: displacement (start → finish)
- $\Delta t$: time taken

**When:** 'Average velocity' questions.
:::
:::formula
$$s = \sqrt{a^2 + b^2}$$
Size of the displacement after two perpendicular legs a and b (Pythagoras).
- $a, b$: the two perpendicular legs
- $s$: straight-line displacement

**When:** East-then-north type paths.
:::
:::formula
$$1\ \text{m/s} = 3.6\ \text{km/h}$$
Unit conversion: km/h ÷ 3.6 → m/s; m/s × 3.6 → km/h.
- $\text{km/h}$: kilometres per hour

**When:** Mixed units in a question.
:::
:::formula
$$a = \frac{v - u}{t}$$
Acceleration = change in velocity per second.
- $a$: acceleration (m/s²)
- $u, v$: velocity at the start / end

**When:** Rate of change of velocity.
:::

## Worked example
:::example A car drives 3 km east and then 4 km north in 0.5 h. Find its average speed and the size of its average velocity.
---
1. Distance = 3 + 4 = 7 km → average speed = 7 / 0.5 = 14 km/h.
2. Displacement = √(3² + 4²) = 5 km (straight line from start to end).
3. Average velocity = 5 / 0.5 = 10 km/h, pointing north-east (53° north of east).

**Answer:** 14 km/h; 10 km/h
:::

## Common mistakes
:::mistake
- Giving the average SPEED when the question asks for average VELOCITY.
- Adding perpendicular legs (3 + 4) instead of using Pythagoras (5).
- Averaging two speeds for equal DISTANCES as (v₁ + v₂)/2 — it is 2v₁v₂/(v₁ + v₂).
- Converting km/h → m/s by multiplying by 3.6 instead of dividing.
:::

## No-calculator tricks
:::tip
- 3-4-5, 6-8-10, 5-12-13 triangles appear again and again.
- ÷3.6 = ×10 then ÷36: 72 km/h → 720/36 = 20 m/s.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 10), 'en', $q$## Quick summary
- A force does WORK when it moves something along the direction of the force: W = Fs cos θ (unit: joule, J = N·m).
- θ is the angle between the force and the movement. Pull along the motion → W = Fs; at 90° → no work; opposite (like friction) → negative work.
- Power is how FAST work is done: P = W/t (unit: watt, W = J/s).
- For something moving at speed v under a force F along the motion: P = Fv. At top (constant) speed the engine's force just equals the resistance.

## Key ideas
- Carrying a bag along a level path: your upward force does NO work (90° to the motion).
- Friction always does negative work on a sliding object: W = −μmg·s.
- Lifting at constant speed: work = mgh, power = mgh/t.
- Rated (maximum) power P: maximum speed v_max = P/f, where f is the total resistance.
- Work is a SCALAR (unit J), even though force and displacement are vectors: vector · vector → scalar.
- Three cases: θ = 0° → positive work W = Fs; θ = 90° → zero work; θ = 180° → negative work W = −Fs.
- Efficiency η = P_out ÷ P_in × 100 %: the useful part of the input. The input is always bigger; the rest is wasted (heat, sound).

## Formulas
:::formula
$$W = Fs\cos\theta$$
Work = force × distance moved × cosine of the angle between them.
- $W$: work (J)
- $F$: force (N)
- $s$: distance moved (m)
- $\theta$: angle between F and the motion

**When:** Work done by ONE particular force.
:::
:::formula
$$W_f = -\mu mg\, s$$
Work done by sliding friction on a horizontal surface (negative: it takes energy away).
- $\mu$: coefficient of friction
- $s$: distance slid (m)

**When:** Energy lost to friction.
:::
:::formula
$$P = \frac{W}{t}$$
Power = work done per second.
- $P$: power (W)
- $t$: time (s)

**When:** Lifting, motors, “how much work per second”. Time in minutes? Change to seconds first (20 min = 1200 s).
:::
:::formula
$$P = \frac{Fs}{t} = Fv$$
Power of a force F that moves something at speed v along the force: work Fs done in time t, so P = Fs/t = Fv.
- $s$: distance moved (m)
- $t$: time (s)
- $v$: speed (m/s), v = s/t

**When:** Cars, trains, rated power. At top speed the driving force F equals the resistance f, so this becomes P = f·v (card F5).
:::
:::formula
$$P = f\,v_{max} \;\Rightarrow\; v_{max} = \frac{P}{f}$$
At top speed the driving force F equals the resistance f, so P = Fv (card F4) becomes P = f·v. Rearranged: v_max = P ÷ f and f = P ÷ v_max.
- $P$: power of the engine (W)
- $f$: total resistive force (N)
- $v_{max}$: top speed (m/s)

**When:** 'Maximum speed of a car / locomotive', or power / resistance at a steady top speed.
:::
:::formula
$$W = Fs$$
Positive work: the force points the same way as the motion (θ = 0°, cos 0° = 1), so all of the force does work.
- $W$: work (J)
- $F$: force along the motion (N)
- $s$: distance moved (m)

**When:** A push or pull along the motion; lifting at a steady speed (W = Fh = mgh).
:::
:::formula
$$W = 0$$
Zero work: a force at right angles to the motion (θ = 90°, cos 90° = 0) does no work. No movement (s = 0) means no work either.
- $W$: work (J)
- $\theta$: 90°: force at right angles to the motion

**When:** Carrying a bag along a level path, gravity or the normal force on a level floor, the pull towards the centre of a circle, holding something still.
:::
:::formula
$$W = -Fs$$
Negative work: the force points opposite to the motion (θ = 180°, cos 180° = −1); it takes energy away.
- $W$: work (J)
- $F$: force against the motion (N)
- $s$: distance moved (m)

**When:** Friction, brakes, air resistance; gravity on something moving up.
:::
:::formula
$$P = \frac{mgh}{t}$$
Power to lift a mass m through a height h in a time t at a steady speed: the work done is mgh, shared over t seconds.
- $P$: power (W)
- $m$: mass lifted (kg)
- $h$: height (m)
- $t$: time (s)

**When:** Motors, cranes, pumps, lifts, a person running up stairs. Time in minutes? Change to seconds first (20 min = 1200 s).
:::
:::formula
$$\eta = \frac{P_{out}}{P_{in}} \times 100\%$$
Efficiency = useful output ÷ input, as a percentage (powers, or energies over the same time). It is always below 100 %: the rest is wasted as heat and sound.
- $\eta$: efficiency (%)
- $P_{out}$: useful output power (W)
- $P_{in}$: input power (W)

**When:** Motors, pumps, cranes. For lifting, P_out = mgh/t (F9); at a steady speed, P_out = Fv (F4). kW → W first.
:::

## Worked example
:::example A 10 N force acts at 60° above the horizontal and moves a block 4 m along the floor. How much work does the force do?
---
1. The angle between the force and the motion is 60°.
2. W = Fs cos θ = 10 × 4 × cos 60°.
3. W = 40 × ½ = 20 J.

**Answer:** 20 J
:::

## Common mistakes
:::mistake
- Forgetting cos θ (40 J instead of 20 J).
- Using sin θ instead of cos θ.
- Counting friction when the question asks only for the work done by the pull.
- Forgetting kW → W (× 1000) in power questions.
- Efficiency upside down (P_in ÷ P_out) gives more than 100 % — impossible.
:::

## No-calculator tricks
:::tip
- cos 60° = ½, cos 30° = √3/2, cos 0° = 1, cos 90° = 0.
- P = Fv: 2000 N × 30 m/s = 60 000 W = 60 kW.
- 60 % of 20 kW = 0.6 × 20 000 = 12 000 W.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 11), 'en', $q$## Quick summary
- Kinetic energy is energy of motion: KE = ½mv². It depends on the SQUARE of the speed and is never negative.
- Gravitational potential energy is energy of height: PE = mgh, measured from a chosen zero level.
- A stretched or squashed spring stores elastic energy ½kx².
- Work–energy theorem: the NET work done on an object equals its change in kinetic energy: W_net = ½mv² − ½mu².

## Key ideas
- Double the speed → 4 × the kinetic energy.
- ΔKE = ½m(v² − u²), NOT ½m(v − u)².
- KE and momentum are different: KE = ½mv² (scalar, J), p = mv (vector, kg·m/s); KE = p²/(2m).
- Only height CHANGES matter for PE: ΔPE = mgΔh.
- Work ⇒ energy: the work done on an object is the energy it gains (E = W). Lifting at a steady speed: W = Fh = mgh.
- Two kinds of potential energy: gravitational (height, mgh) and elastic (a spring, ½kx²).

## Formulas
:::formula
$$E_k = \frac{1}{2}mv^2$$
Kinetic energy of a mass m moving at speed v.
- $E_k$: kinetic energy (J)
- $m$: mass (kg)
- $v$: speed (m/s)

**When:** Energy of anything moving.
:::
:::formula
$$E_p = mgh$$
Gravitational potential energy at height h above the zero level.
- $E_p$: potential energy (J)
- $h$: height (m)

**When:** Lifting, falling, slopes.
:::
:::formula
$$E_{el} = \frac{1}{2}kx^2$$
Elastic potential energy stored in a spring stretched or compressed by x (also written E_p = ½kx²). k is the spring constant: a stiffer spring has a bigger k.
- $k$: spring constant (N/m)
- $x$: extension or compression (m)

**When:** Springs, catapults, bouncing. A spring launching a mass on a smooth floor: ½kx² = ½mv² → x = √(mv²/k).
:::
:::formula
$$W_{net} = \frac{1}{2}mv^2 - \frac{1}{2}mu^2$$
Work–energy theorem: the net work done on an object equals its change in kinetic energy, W = ΔE = E₂ − E₁ = ½mv₂² − ½mv₁² = ½m(v₂² − v₁²). Here u = v₁ (before) and v = v₂ (after). From rest (u = 0): W = ½mv².
- $W_{net}$: work done by the net force (J)
- $u, v$: speed before / after (m/s)

**When:** Forces acting over a distance with a change of speed.
:::
:::formula
$$E_k = \frac{p^2}{2m}$$
Kinetic energy from momentum.
- $p$: momentum (kg·m/s)

**When:** Comparing objects with the same momentum.
:::
:::formula
$$E = W$$
Work ⇒ energy: the work done on an object is the energy it gains (both in joules). Energy is the ability to do work.
- $E$: energy gained (J)
- $W$: work done (J)

**When:** Lifting at a steady speed: W = Fh = mgh becomes PE. Pushing from rest on a smooth floor: W = Fs becomes KE.
:::

## Worked example
:::example A 2 kg object speeds up from 3 m/s to 5 m/s. How much net work is done on it?
---
1. KE before = ½ × 2 × 3² = 9 J.
2. KE after = ½ × 2 × 5² = 25 J.
3. W_net = 25 − 9 = 16 J.

**Answer:** 16 J
:::

## Common mistakes
:::mistake
- Using ½m(v − u)² (gives 4 J above) instead of ½m(v² − u²).
- Forgetting the ½ in ½mv².
- Confusing kinetic energy with momentum.
- Forgetting cm → m in ½kx².
:::

## No-calculator tricks
:::tip
- ½mv²: halve the mass first (½ × 4 × 3² = 2 × 9 = 18).
- v² − u² = (v − u)(v + u): 5² − 3² = 2 × 8 = 16.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 12), 'en', $q$## Quick summary
- Mechanical energy = KE + PE. If only gravity (and springs) do work, it stays CONSTANT: KE + PE at the start = KE + PE at the end.
- Falling or sliding down a SMOOTH slope or curve of height h from rest: mgh = ½mv² → v = √(2gh). The shape of the path and the mass don't matter.
- Starting with speed u: ½mu² + mgh = ½mv² → v² = u² + 2gh.
- With friction, mechanical energy is NOT conserved: some becomes heat. Then ½mv² = mgh − (work done against friction).

## Key ideas
- Smooth = no friction → use conservation. Rough → subtract the friction work.
- Handy heights: 0.45 m → 3 m/s, 0.8 m → 4 m/s, 1.25 m → 5 m/s, 1.8 m → 6 m/s, 5 m → 10 m/s, 20 m → 20 m/s.
- A pendulum released from angle θ falls h = L(1 − cos θ).
- Thrown straight up: KE = PE at HALF the maximum height.
- Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).

## Formulas
:::formula
$$E_k + E_p = \text{constant}$$
Mechanical energy is conserved when only gravity (or springs) do work.
- $E_k$: kinetic energy (J)
- $E_p$: potential energy (J)

**When:** Smooth slopes, free fall, pendulums, throws.
:::
:::formula
$$v = \sqrt{2gh}$$
Speed after dropping a height h from rest (any smooth path).
- $h$: vertical drop (m)
- $v$: speed (m/s)

**When:** 'Slides from rest down a smooth curve of height h'.
:::
:::formula
$$v^2 = u^2 + 2gh$$
Speed after dropping h when it already had speed u.
- $u$: starting speed (m/s)

**When:** Moving at the top, or thrown from a height.
:::
:::formula
$$h = L(1 - \cos\theta)$$
Height a pendulum bob drops from angle θ to the lowest point.
- $L$: string length (m)
- $\theta$: release angle from the vertical

**When:** Pendulum speed at the bottom.
:::
:::formula
$$\tfrac{1}{2}mv^2 = mgh - W_f$$
With friction: the energy lost to friction W_f is subtracted.
- $W_f$: work done against friction (J)

**When:** Rough slopes, 'energy lost to friction'.
:::
:::formula
$$x = \frac{h}{n+1}$$
A body dropped from height h: at height x above the ground its kinetic energy is n times its potential energy.
- $x$: height where E_k = n × E_p (m)
- $h$: height it was dropped from (m)
- $n$: how many times E_k is bigger than E_p

**When:** “At what height is the KE n times the PE?” n = 1 (KE = PE) gives x = h/2. If the PE is 4 times the KE, turn it round: KE = ¼ PE, so put n = ¼: x = h/(¼ + 1) = 4h/5.
:::

## Worked example
:::example A block slides from rest down a smooth curve from a height of 1.8 m (g = 10 m/s²). Find its speed at the bottom.
---
1. Smooth → mechanical energy conserved: mgh = ½mv².
2. v² = 2gh = 2 × 10 × 1.8 = 36.
3. v = 6 m/s (the mass and the shape of the curve don't matter).

**Answer:** 6 m/s
:::

## Common mistakes
:::mistake
- Dropping the 2 (v = √(gh)) or the square root (v² = 2gh).
- Using v = √(2gh) when friction is present.
- Using the length of the slope instead of its vertical height.
- Forgetting the starting speed when the object is already moving.
:::

## No-calculator tricks
:::tip
- 2gh = 20h: h = 1.25 → 25 → v = 5.
- Half the max height ⇔ KE = PE ⇔ speed = u/√2.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 13), 'en', $q$## Quick summary
- Uniform circular motion = going round a circle at constant SPEED. The direction keeps changing, so the VELOCITY changes and the object is accelerating.
- That acceleration points to the centre (centripetal) and has size a = v²/r = ω²r.
- To make a mass m go round, something must pull it inward with F = mv²/r — tension, friction, gravity or a normal force. 'Centripetal force' is a job, not a new kind of force.
- Angular velocity ω (rad/s) says how fast the angle turns; one full turn is 2π rad, so ω = 2π/T and v = ωr.

## Key ideas
- Velocity is along the tangent; acceleration and net force point to the centre (they are perpendicular).
- If the string breaks, the object flies off along the tangent in a straight line — NOT outward along the radius.
- Every point on a rotating wheel has the same ω, but points farther out have bigger v = ωr.
- The centripetal force does no work (it is ⊥ to the motion), so the speed and kinetic energy stay constant.

## Formulas
:::formula
$$\omega = \frac{\theta}{t} = \frac{2\pi}{T}$$
Angular velocity: angle turned per second; one lap = 2π rad in one period T.
- $\omega$: angular velocity (rad/s)
- $\theta$: angle turned (rad)
- $T$: period: time for one lap (s)

**When:** Turning rate, laps, periods.
:::
:::formula
$$v = \frac{2\pi r}{T} = \omega r$$
Speed along the circle = circumference ÷ period = ω × radius.
- $v$: speed (m/s)
- $r$: radius (m)

**When:** Linking the linear speed with ω or T.
:::
:::formula
$$f = \frac{1}{T}$$
Frequency = laps per second.
- $f$: frequency (Hz = 1/s)

**When:** Questions in 'revolutions per second'; then ω = 2πf.
:::
:::formula
$$a = \frac{v^2}{r} = \omega^2 r$$
Centripetal acceleration, always towards the centre.
- $a$: centripetal acceleration (m/s²)

**When:** Size of the acceleration in circular motion.
:::
:::formula
$$F = \frac{mv^2}{r} = m\omega^2 r$$
Net inward force needed to keep mass m on the circle (F = ma).
- $F$: centripetal force (N)
- $m$: mass (kg)

**When:** Tension, friction or gravity that keeps something going round.
:::

## Worked example
:::example A 2 kg ball on a string goes round a horizontal circle of radius 0.5 m, making 2 laps every second. Find ω, v and the tension (take π² ≈ 10 only if needed).
---
1. f = 2 laps/s, so T = 1/f = 0.5 s.
2. ω = 2π/T = 2π/0.5 = 4π rad/s.
3. v = ωr = 4π × 0.5 = 2π m/s.
4. T_string = mω²r = 2 × (4π)² × 0.5 = 16π² ≈ 160 N.

**Answer:** ω = 4π rad/s, v = 2π m/s, tension ≈ 160 N
:::

## Common mistakes
:::mistake
- Forgetting to square v (or ω) in a = v²/r.
- Multiplying by r in v²/r (a bigger circle needs LESS force at the same speed).
- Using πr or πr² instead of the circumference 2πr.
- Thinking the object flies outward when released — it goes along the tangent.
- Mixing up ω (rad/s) and f (laps/s): ω = 2πf.
:::

## No-calculator tricks
:::tip
- v²/r: square first, then divide (6²/4 = 36/4 = 9).
- Ratios: F ∝ v²/r — double v → 4× force; double r (same v) → ½ force.
- With ω: F = mω²r ∝ r — double r (same ω) → 2× force.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 14), 'en', $q$## Quick summary
- Every two masses attract each other with F = Gm₁m₂/d², d measured between their CENTRES. It is inverse-SQUARE (double d → ¼ of F), and the two pulls are equal and opposite.
- At a planet's surface g = GM/R². Above it g falls as 1/r²: at h = R it is g/4, at h = 4R it is g/25.
- Going DOWN a mine g gets smaller in a straight line, $g_d = g(1 - d/R)$, and is 0 at the centre: there a body still has its mass but weighs 0 N.
- For a satellite, gravity IS the centripetal force: GMm/r² = mv²/r, so v = √(GM/r) — higher orbits are slower and take much longer per lap.
- First cosmic velocity $v_1 = \sqrt{gR}$ ≈ 7.9 km/s puts a satellite in orbit just above the ground; escape velocity $v_e = \sqrt{2gR} = \sqrt{2}\,v_1$ ≈ 11.2 km/s frees it for ever.
- Kepler's third law: around one central body T² ∝ r³, so T ∝ r√r. Geostationary satellites have T = 24 h.

## Key ideas
- Mass (kg) is the same everywhere; weight (N) = mg changes from planet to planet.
- 'Height h above the surface' → distance from the centre is R + h. At h = R the field is g/4, not g.
- Handy substitution: GM = gR² (lets you avoid G and the planet's mass).
- Astronauts in orbit feel weightless because they are in free fall together with their spacecraft — gravity is still about 90% of g there.
- Height and depth use DIFFERENT rules: above the surface g ∝ 1/r² (h = R → g/4, h = 4R → g/25); below it g ∝ r (half-way down → g/2).
- Launched at 7.9 km/s → circle just above the ground; between 7.9 and 11.2 km/s → an ellipse; 11.2 km/s or more → escapes. (With the app's g = 10 and R = 6.4×10⁶ m: 8 km/s and 8√2 km/s.)
- Escape velocity depends only on the planet (M and R), not on the mass of the thing being launched.

## Formulas
:::formula
$$F = \frac{G m_1 m_2}{d^2}$$
Newton's law of gravitation: proportional to both masses, inverse-square in the distance.
- $F$: force (N)
- $G$: 6.67×10⁻¹¹ N·m²/kg²
- $m_1, m_2$: masses (kg)
- $d$: distance between centres (m)

**When:** Force between any two masses; ratio questions.
:::
:::formula
$$g = \frac{GM}{R^2}$$
Field strength (acceleration of free fall) at the surface of a planet of mass M and radius R.
- $g$: field strength (N/kg = m/s²)
- $M$: planet mass (kg)
- $R$: planet radius (m)

**When:** 'g on another planet', weight on another planet.
:::
:::formula
$$g' = g\frac{R^2}{(R + h)^2}$$
Field strength at height h above the surface: use the distance from the centre, R + h.
- $h$: height above the surface (m)

**When:** Gravity at a height / in orbit.
:::
:::formula
$$\frac{GMm}{r^2} = \frac{mv^2}{r} \Rightarrow v = \sqrt{\frac{GM}{r}},\; T = \frac{2\pi r}{v}$$
Circular orbit: gravity supplies the centripetal force. Bigger r → smaller v, larger T (T ∝ $r^{3/2}$).
- $r$: orbit radius from the planet's centre (m)
- $v$: orbital speed (m/s)
- $T$: period (s)

**When:** Satellite speeds, periods and comparisons.
:::
:::formula
$$GM = gR^2$$
Swap GM for gR² to get numbers you can handle without G.
- $R$: planet radius (m)

**When:** 'Take g = 10 m/s² and R = 6.4×10⁶ m' questions.
:::
:::formula
$$g_d = g\left(1 - \frac{d}{R}\right)$$
Below the surface only the mass INSIDE your radius pulls you, so g falls in a straight line to 0 at the centre.
- $g_d$: g at depth d (m/s²)
- $d$: depth below the surface (same unit as R)
- $R$: radius of the Earth

**When:** 'depth', 'mine', 'below the surface', 'centre of the Earth'.
:::
:::formula
$$v_1 = \sqrt{\frac{GM}{R}} = \sqrt{gR} \approx 7.9\ \text{km/s}$$
First cosmic velocity: the speed for a circular orbit just above the surface, the smallest launch speed that gives an orbit.
- $v_1$: first cosmic (orbital) velocity
- $R$: radius of the planet
- $g$: g at its surface

**When:** 'minimum speed to orbit close to the surface', 'first cosmic velocity'.
:::
:::formula
$$v_e = \sqrt{\frac{2GM}{R}} = \sqrt{2gR} = \sqrt{2}\,v_1 \approx 11.2\ \text{km/s}$$
Escape velocity: the launch speed that never falls back. Always √2 times the first cosmic velocity.
- $v_e$: escape velocity
- $M$: mass of the planet
- $R$: radius of the planet

**When:** 'escape', 'leave the planet for ever', 'second cosmic velocity'.
:::
:::formula
$$T = 2\pi\sqrt{\frac{r^3}{GM}} \;\Rightarrow\; T^2 \propto r^3$$
Kepler's third law: around the same central body, period² is proportional to orbit radius³. Radius ×4 → period ×8; radius ×9 → period ×27.
- $T$: period of the orbit
- $r$: orbit radius from the centre (r = R + h)
- $M$: mass of the central body

**When:** Comparing periods or radii of two satellites (or planets) of the SAME central body; geostationary satellites (T = 24 h).
:::
:::formula
$$W = mg = \frac{GMm}{R^2}$$
Weight is the planet’s gravitational pull on a mass m. For a satellite, its weight (mg at its height) is exactly the centripetal force that keeps it in orbit: mg = mv²/r.
- $W$: weight (N)
- $m$: mass (kg) — never changes
- $g$: field strength where the object is (N/kg)

**When:** Weight on another planet, at a height or in a mine; the force that holds a satellite in its orbit.
:::

## Worked example
:::example A planet has twice the Earth's mass and twice its radius. Taking g = 10 m/s² on the Earth, find g on the planet and the weight there of a 60 kg person.
---
1. g = GM/R², so g ∝ M/R².
2. g_planet / g_Earth = 2 / 2² = 1/2.
3. g_planet = 10 × ½ = 5 m/s².
4. Weight = mg = 60 × 5 = 300 N (the mass is still 60 kg).

**Answer:** 5 m/s², 300 N
:::

## Common mistakes
:::mistake
- Inverse instead of inverse-SQUARE (double d → ½ instead of ¼).
- Using the height above the surface as d instead of the distance from the centre (R + h).
- Thinking a bigger planet always has bigger g — the radius (squared) matters too.
- Thinking higher satellites move faster (they move SLOWER).
- Mixing up mass (kg, never changes) and weight (N = mg).
- Using the height rule (R/(R+h))² for a depth question, or 1 − d/R for a height question.
- Dropping the square root: v ∝ √(M/R), so 4 times the mass at the same radius gives 2 times the speed, not 4.
- Kepler: T ∝ r^(3/2), not T ∝ r. Radius ×9 → period ×27.
:::

## No-calculator tricks
:::tip
- Ratio trick: write the change as a fraction and square only the distance factor — (×3 distance) → ÷9.
- √(gR) for the Earth: 10 × 6.4×10⁶ = 6.4×10⁷ = 64×10⁶ → √ = 8×10³ m/s.
- √(6.4×10⁷ / 4) = 8000/2 = 4000 m/s: dividing r by 4 inside a root halves the speed.
- k^(3/2) = k√k: 4 → 8, 9 → 27, 16 → 64; and back: period ×8 → radius ×4, period ×27 → radius ×9.
- √2 ≈ 1.41, √27 = 3√3 ≈ 5.2. Escape speed = first cosmic speed × 1.41: 7.9 × 1.41 ≈ 11.2.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 15), 'en', $q$## Quick summary
- SHM is a back-and-forth motion where the restoring force always points to the centre (equilibrium) and grows with the distance from it: F = −kx.
- Period T = time for one full oscillation; frequency f = 1/T = oscillations per second (Hz); angular frequency ω = 2πf = 2π/T.
- Mass on a spring: T = 2π√(m/k). Simple pendulum (small swings): T = 2π√(L/g). Neither depends on the amplitude.
- At the centre: speed is maximum (v = Aω), acceleration is zero. At the ends: speed is zero, acceleration is maximum (a = Aω²).

## Key ideas
- f and T are reciprocals: T = 0.5 s → f = 2 Hz.
- Spring: 4 × the mass → 2 × the period. Pendulum: 4 × the length → 2 × the period; the bob's mass doesn't matter.
- Energy swaps between KE and PE; the total stays constant (no friction).
- Pendulum on the Moon (smaller g) swings more slowly: longer period.

## Formulas
:::formula
$$f = \frac{1}{T},\quad \omega = 2\pi f = \frac{2\pi}{T}$$
Frequency, period and angular frequency.
- $T$: period (s)
- $f$: frequency (Hz)
- $\omega$: angular frequency (rad/s)

**When:** Converting between T, f and ω.
:::
:::formula
$$T = 2\pi\sqrt{\frac{m}{k}}$$
Period of a mass on a spring.
- $m$: mass (kg)
- $k$: spring constant (N/m)

**When:** Spring oscillators.
:::
:::formula
$$T = 2\pi\sqrt{\frac{L}{g}}$$
Period of a simple pendulum (small swings).
- $L$: string length (m)
- $g$: 10 m/s²

**When:** Pendulums; 'take π² ≈ g' tricks.
:::
:::formula
$$v_{max} = A\omega,\quad a_{max} = A\omega^2$$
Largest speed (at the centre) and largest acceleration (at the ends).
- $A$: amplitude (m)

**When:** Maximum speed / acceleration questions.
:::
:::formula
$$F = -kx$$
Restoring force: proportional to the displacement and opposite to it.
- $x$: displacement from equilibrium (m)

**When:** Deciding whether a motion is SHM; direction of the force/acceleration.
:::

## Worked example
:::example A particle in SHM has period 0.5 s and amplitude 0.1 m. Find its frequency, angular frequency and maximum speed.
---
1. f = 1/T = 1/0.5 = 2 Hz.
2. ω = 2πf = 4π rad/s.
3. v_max = Aω = 0.1 × 4π = 0.4π m/s ≈ 1.26 m/s.

**Answer:** 2 Hz, 4π rad/s, 0.4π m/s
:::

## Common mistakes
:::mistake
- Saying f = T (they are reciprocals).
- Mixing up ω (rad/s) and f (Hz): ω = 2πf.
- Writing T = 2π√(k/m) (upside down).
- Thinking a heavier pendulum bob swings with a different period.
:::

## No-calculator tricks
:::tip
- With π² ≈ 10 and g = 10: a 1 m pendulum has T ≈ 2 s.
- √(m/k): 0.4/40 = 0.01 → 0.1 → T = 0.2π s.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 16), 'en', $q$## Quick summary
- A mechanical wave carries ENERGY through a material (string, water, air) without carrying the material along: each particle just oscillates in place.
- Transverse wave: particles move at 90° to the wave's direction (waves on a string). Longitudinal wave: particles move along the wave's direction (sound).
- Wavelength λ = distance between neighbouring crests (or compressions). Frequency f = waves per second, set by the SOURCE. Period T = 1/f.
- Wave speed v = fλ: in one period the wave moves forward exactly one wavelength.

## Key ideas
- Sound in air travels at about 340 m/s; it cannot travel through a vacuum.
- When a wave enters a new medium its frequency stays the same; its speed and wavelength change.
- Crest to the NEXT crest = λ; crest to the nearest trough = λ/2.
- Two waves meeting in step (path difference = whole number of λ) add up: constructive interference; half a wavelength out of step cancel: destructive.

## Formulas
:::formula
$$v = f\lambda$$
Wave speed = frequency × wavelength.
- $v$: wave speed (m/s)
- $f$: frequency (Hz)
- $\lambda$: wavelength (m)

**When:** Every wave calculation.
:::
:::formula
$$T = \frac{1}{f},\quad v = \frac{\lambda}{T}$$
Period and frequency are reciprocals; speed = wavelength ÷ period.
- $T$: period (s)

**When:** When the period is given instead of the frequency.
:::
:::formula
$$v_{sound} \approx 340\ \text{m/s}$$
Speed of sound in air (room temperature).
- $v_{sound}$: speed of sound

**When:** Sound questions that don't give the speed.
:::
:::formula
$$\Delta r = n\lambda \;(\text{loud}),\quad \Delta r = (n + \tfrac{1}{2})\lambda \;(\text{quiet})$$
Interference of two in-phase sources: path difference decides loud or quiet.
- $\Delta r$: path difference (m)
- $n$: 0, 1, 2, …

**When:** Two speakers / two dippers in water.
:::

## Worked example
:::example A wave has frequency 170 Hz and wavelength 2 m. What is its speed? What is its period?
---
1. v = fλ = 170 × 2 = 340 m/s.
2. T = 1/f = 1/170 s ≈ 0.0059 s.

**Answer:** 340 m/s; 1/170 s
:::

## Common mistakes
:::mistake
- Writing v = f/λ instead of v = fλ.
- Mixing up period and frequency.
- Taking crest-to-trough as a whole wavelength (it is λ/2).
- Thinking the particles of the medium travel along with the wave.
:::

## No-calculator tricks
:::tip
- 340 = 2 × 170 = 4 × 85: λ for 170 Hz sound is 2 m, for 85 Hz it is 4 m.
- λ = v/f: 340/680 = 0.5 m.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 2), 'en', $q$## Quick summary
- Uniform (constant) acceleration means the velocity changes by the SAME amount every second.
- Five quantities describe the motion: u (start velocity), v (end velocity), a (acceleration), t (time) and s (displacement).
- Each equation leaves out exactly one of the five, so choose the equation that skips the quantity you are not given and not asked for.
- On a v–t graph the line is straight: its slope is a and the area under it is s.

## Key ideas
- a = (v − u)/t: the change in velocity per second.
- Displacement s is the area under the v–t graph (a trapezium for constant acceleration).
- Average velocity = (u + v)/2 — this only works because the acceleration is constant.
- Pick a positive direction. Anything pointing the other way (e.g. braking) gets a minus sign.
- Starting from rest means u = 0; coming to rest means v = 0.

## Formulas
:::formula
$$v = u + at$$
End velocity = start velocity + (velocity gained each second × number of seconds).
- $v$: final velocity (m/s)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $t$: time (s)

**When:** You know three of u, v, a, t and displacement is not involved.
:::
:::formula
$$s = ut + \frac{1}{2}at^2$$
Distance = what you would cover at the start speed (ut) + the extra covered because you keep speeding up (½at²).
- $s$: displacement (m)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $t$: time (s)

**When:** The final velocity v is not given and not asked.
:::
:::formula
$$v^2 = u^2 + 2as$$
Links speeds and distance without needing the time.
- $v$: final velocity (m/s)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $s$: displacement (m)

**When:** The time t is not given and not asked (e.g. braking distances).
:::
:::formula
$$s = \frac{u + v}{2}\,t$$
Distance = average velocity × time.
- $s$: displacement (m)
- $u$: initial velocity (m/s)
- $v$: final velocity (m/s)
- $t$: time (s)

**When:** The acceleration a is not given and not asked.
:::

## Worked example
:::example A car moving at 4 m/s accelerates uniformly at 2 m/s² for 5 s. How far does it travel?
---
1. Known: u = 4 m/s, a = 2 m/s², t = 5 s. Unknown: s. v is not involved → use s = ut + ½at².
2. ut = 4 × 5 = 20 m.
3. ½at² = ½ × 2 × 5² = 25 m.
4. s = 20 + 25 = 45 m.

**Answer:** 45 m
:::

## Common mistakes
:::mistake
- Forgetting u when the object does not start from rest.
- Forgetting the ½ in s = ut + ½at² (gives double the extra distance).
- Using s = vt when the speed is changing.
- Giving the final speed when the question asks for distance (height of the v–t line vs area under it).
- Braking: a car stops before the time in the question — after it stops it does NOT go backwards.
:::

## No-calculator tricks
:::tip
- a × t first, then add u: fewer carries.
- ½at²: halve whichever of a or t² is even first (½ × 3 × 4² = 3 × 8 = 24).
- From rest, distances in successive seconds go 1 : 3 : 5 : 7 … (times a/2).
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 3), 'en', $q$## Quick summary
- Vertical motion is just uniformly accelerated motion with a = g = 10 m/s² (CSCA questions tell you to take g = 10).
- Falling DOWN from rest: replace u with 0 and a with g → v = gt, h = ½gt², v² = 2gh.
- Going UP: gravity slows the object, so a = −g → v = u − gt, h = ut − ½gt², v² = u² − 2gh.
- At the highest point the velocity is 0 for an instant, but the acceleration is still g downwards.
- Without air resistance, every object falls with the same g — heavy or light.

## Key ideas
- Time up = time down (when it lands at the height it was thrown from).
- It comes back to the hand with the same speed it was thrown at, just pointing down.
- From rest the distances in each second go 5, 15, 25, 35 … m (ratio 1 : 3 : 5 : 7).
- Handy heights: 5 m → 1 s, 20 m → 2 s, 45 m → 3 s, 80 m → 4 s, 125 m → 5 s, 180 m → 6 s.

## Formulas
:::formula
$$v = gt$$
Falling from rest: the speed grows by 10 m/s every second.
- $v$: speed after falling (m/s)
- $g$: 10 m/s²
- $t$: time falling (s)

**When:** Dropped from rest, asking for the speed after a time.
:::
:::formula
$$h = \frac{1}{2}gt^2$$
Falling from rest: distance fallen grows with the SQUARE of the time.
- $h$: distance fallen (m)
- $g$: 10 m/s²
- $t$: time (s)

**When:** Dropped from rest; height ↔ time.
:::
:::formula
$$v^2 = 2gh$$
Falling from rest: landing speed from the height, no time needed.
- $v$: speed (m/s)
- $h$: height fallen (m)

**When:** Dropped from rest; height ↔ speed.
:::
:::formula
$$v = u - gt,\quad h = ut - \frac{1}{2}gt^2$$
Thrown UP at u: gravity takes away 10 m/s every second.
- $u$: launch speed upwards (m/s)
- $v$: velocity, up = + (m/s)
- $h$: height above the launch point (m)

**When:** Anything thrown straight up.
:::
:::formula
$$v^2 = u^2 - 2gh$$
Thrown up: speed at a height, no time needed.
- $u$: launch speed (m/s)
- $h$: height (m)

**When:** Thrown up; speed ↔ height.
:::
:::formula
$$t_{up} = \frac{u}{g},\quad H = \frac{u^2}{2g}$$
At the top v = 0, so u = gt and u² = 2gH.
- $t_{up}$: time to the top (s)
- $H$: maximum height (m)

**When:** Highest point / time to the top.
:::

## Worked example
:::example A ball is thrown vertically upward at 30 m/s. Taking g = 10 m/s², find the time to the top and the maximum height.
---
1. At the top v = 0. Up is positive, so a = −10 m/s².
2. v = u − gt → 0 = 30 − 10t → t = 3 s.
3. v² = u² − 2gH → 0 = 900 − 20H → H = 45 m.
4. Check: average speed going up = (30 + 0)/2 = 15 m/s, × 3 s = 45 m ✓.

**Answer:** 3 s, 45 m
:::

## Common mistakes
:::mistake
- Forgetting the ½ in h = ½gt² (gives double the height).
- Thinking acceleration is zero at the top — only the velocity is zero.
- Using +g on the way up (it must slow the object down).
- Thinking heavy objects fall faster (not without air resistance).
- Giving the time to the top when the question asks for the total time in the air (×2).
:::

## No-calculator tricks
:::tip
- ½gt² with g = 10 is just 5t²: 3 s → 45 m, 4 s → 80 m.
- H = u²/20: 20 m/s → 20 m, 30 m/s → 45 m, 40 m/s → 80 m.
- Landing speed from h: v = √(20h): 20 m → 20 m/s, 45 m → 30 m/s, 80 m → 40 m/s.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 4), 'en', $q$## Quick summary
- An x–t graph shows WHERE the object is; its slope (steepness) is the VELOCITY.
- A v–t graph shows HOW FAST (and which way) it moves; its slope is the ACCELERATION.
- The AREA between a v–t line and the time axis is the DISPLACEMENT (area below the axis counts as negative).
- Straight lines mean constant rates: a straight x–t line = constant velocity, a straight v–t line = constant acceleration.

## Key ideas
- Horizontal x–t line → at rest. Horizontal v–t line → constant velocity (not at rest!).
- A v–t line crossing the time axis → the object stops for an instant and turns around.
- Break odd shapes into triangles (½ × base × height) and rectangles (base × height).
- Distance = total area counting every part as positive; displacement = areas above minus areas below.

## Formulas
:::formula
$$v = \text{slope of } x\text{–}t = \frac{\Delta x}{\Delta t}$$
Velocity from a position–time graph.
- $\Delta x$: change in position (m)
- $\Delta t$: time interval (s)

**When:** Reading speed/velocity off an x–t graph.
:::
:::formula
$$a = \text{slope of } v\text{–}t = \frac{\Delta v}{\Delta t}$$
Acceleration from a velocity–time graph.
- $\Delta v$: change in velocity (m/s)

**When:** Steepness of a v–t line.
:::
:::formula
$$s = \text{area under } v\text{–}t$$
Displacement = area between the v–t line and the time axis.
- $s$: displacement (m)

**When:** How far did it go?
:::
:::formula
$$\text{triangle} = \tfrac{1}{2}bh,\quad \text{trapezium} = \tfrac{(a+b)}{2}h$$
Areas you need for v–t graphs.
- $b, h$: base and height
- $a, b$: parallel sides of a trapezium

**When:** Splitting a v–t graph into simple shapes.
:::

## Worked example
:::example A v–t graph rises uniformly from 0 to 6 m/s in 3 s, then stays at 6 m/s for 2 s. Find the total displacement.
---
1. Split the area: a triangle (0–3 s) and a rectangle (3–5 s).
2. Triangle = ½ × 3 × 6 = 9 m.
3. Rectangle = 2 × 6 = 12 m.
4. Total = 9 + 12 = 21 m.

**Answer:** 21 m
:::

## Common mistakes
:::mistake
- Forgetting the ½ for triangle areas.
- Reading the slope when the area is asked (or the other way round).
- Thinking a horizontal v–t line means 'at rest'.
- Adding areas below the axis as positive when DISPLACEMENT is asked.
:::

## No-calculator tricks
:::tip
- Slope = rise ÷ run: read two clear grid points.
- Trapezium = average height × base: (2 + 8)/2 × 4 = 20.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 5), 'en', $q$## Quick summary
- A projectile moves sideways and falls at the same time. Treat the two directions SEPARATELY; they share only the time t.
- Horizontally there is no force (no air resistance), so the horizontal velocity never changes: x = vₓt.
- Vertically it is free fall with g = 10 m/s²: from a horizontal launch, h = ½gt² and v_y = gt.
- The speed at any moment combines the two parts with Pythagoras: v = √(vₓ² + v_y²).

## Key ideas
- Thrown horizontally or just dropped from the same height → they land at the SAME time.
- The fall time depends only on the height: t = √(2h/g) (5 m → 1 s, 20 m → 2 s, 45 m → 3 s, 80 m → 4 s).
- Angled launch: vₓ = v₀ cos θ, v_y = v₀ sin θ. At the top v_y = 0 but vₓ is still there.
- On level ground the range R = v₀² sin 2θ / g is biggest at 45°; 30° and 60° give the same range.

## Formulas
:::formula
$$t = \sqrt{\frac{2h}{g}}$$
Fall time of a horizontally launched object (or a dropped one) from height h.
- $h$: launch height (m)
- $t$: time in the air (s)

**When:** Horizontal launches: always find t first.
:::
:::formula
$$x = v_0 t$$
Horizontal distance = horizontal speed × time.
- $x$: horizontal distance / range (m)
- $v_0$: horizontal launch speed (m/s)

**When:** How far from the launch point does it land?
:::
:::formula
$$v = \sqrt{v_x^2 + v_y^2},\quad v_y = gt$$
Speed at a moment: combine the horizontal and vertical parts.
- $v_x$: horizontal velocity (m/s)
- $v_y$: vertical velocity (m/s)

**When:** Impact speed, speed after t seconds.
:::
:::formula
$$v_x = v_0\cos\theta,\quad v_y = v_0\sin\theta$$
Splitting an angled launch speed into parts.
- $\theta$: launch angle above the horizontal

**When:** Any launch at an angle.
:::
:::formula
$$T = \frac{2v_0\sin\theta}{g},\; H = \frac{(v_0\sin\theta)^2}{2g},\; R = \frac{v_0^2\sin 2\theta}{g}$$
Flight time, maximum height and range for a launch on level ground.
- $T$: time of flight (s)
- $H$: maximum height (m)
- $R$: range (m)

**When:** Angled launch that lands at the same height.
:::

## Worked example
:::example A ball is thrown horizontally at 8 m/s from a height of 5 m (g = 10 m/s²). Find the time in the air, the horizontal distance and the impact speed.
---
1. Vertical: 5 = ½ × 10 × t² → t = 1 s.
2. Horizontal: x = 8 × 1 = 8 m.
3. At impact v_y = gt = 10 m/s, vₓ = 8 m/s.
4. v = √(8² + 10²) = √164 = 2√41 ≈ 12.8 m/s.

**Answer:** 1 s, 8 m, 2√41 m/s
:::

## Common mistakes
:::mistake
- Thinking a faster horizontal throw stays in the air longer (the time depends only on the height).
- Giving the height as the range.
- Adding vₓ + v_y instead of using Pythagoras for the speed.
- Saying the velocity is zero at the top of an angled launch (only v_y is).
:::

## No-calculator tricks
:::tip
- Heights 5, 20, 45, 80 m → 1, 2, 3, 4 s of falling.
- sin 30° = ½, cos 30° = √3/2; sin 60° = √3/2, cos 60° = ½.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 6), 'en', $q$## Quick summary
- A force is a push or pull (unit: newton, N). It is a vector: size + direction.
- Weight W = mg pulls down; a surface pushes back with a normal force N, perpendicular to the surface.
- A spring pulls back with F = kx, where x is the EXTENSION (stretched length − natural length), in metres.
- Friction opposes sliding. While an object stays still, static friction just matches the push (up to a maximum μN). Once it slides, friction = μN.
- Forces add like arrows: two forces F₁ and F₂ give a resultant between |F₁ − F₂| and F₁ + F₂; at 90° it is √(F₁² + F₂²).

## Key ideas
- Equilibrium = net force zero → the object is at rest OR moving at constant velocity.
- Static friction is NOT always μN: a 5 N push on a box that doesn't move meets exactly 5 N of friction.
- Convert cm → m before using k (N/m): 4 cm = 0.04 m.
- Resolve a slanted force into components: F cos θ (along) and F sin θ (across).
- Will it move? Compare the push with the most static friction μₛ N. Below it: no motion and friction = the push. Above it: it slides and friction = μₖ N.

## Formulas
:::formula
$$W = mg$$
Weight = mass × gravitational field strength (g = 10 N/kg on Earth).
- $W$: weight (N)
- $m$: mass (kg)
- $g$: 10 N/kg

**When:** Any weight / gravity force.
:::
:::formula
$$F = kx$$
Hooke's law: spring force ∝ extension (within the elastic limit).
- $k$: spring constant (N/m)
- $x$: extension = L − L₀ (m)

**When:** Springs, elastic bands, spring balances.
:::
:::formula
$$f_k = \mu_k N$$
Kinetic (sliding) friction: once the object SLIDES, friction has one fixed size μₖN — however hard you push and however fast it goes. When only one μ is given, use it. Your tutor writes R for N.
- $f_k$: kinetic (sliding) friction (N)
- $\mu_k$: coefficient of kinetic friction (no unit)
- $N$: normal force (N); N = mg on a flat floor
- $\mu$: the coefficient when only one is given

**When:** The object is sliding: 'slides', 'moves along', 'at constant speed', or the push is bigger than the most static friction μₛN (card F8).
:::
:::formula
$$f_s = F_{push}\ \text{(at rest)},\qquad f_{s,\max} = \mu_s N$$
Static friction: while the object stays still, friction exactly matches the push — up to a maximum μₛN. Push smaller than μₛN → it stays still and friction = the push. Push bigger → it slides and kinetic friction μₖN (F3) takes over.
- $f_s$: static friction (N) — equal to the push while at rest
- $F_{push}$: the applied push or pull (N)
- $\mu_s$: coefficient of static friction (no unit)
- $f_{s,\max}$: the most static friction the surface can give (N)
- $N$: normal force (N); N = mg on a flat floor

**When:** 'rests', 'does not move', 'will it move?', 'smallest force to start it moving', a push AND μₛ are given: first compare the push with μₛN.
:::
:::formula
$$|F_1 - F_2| \le R \le F_1 + F_2$$
Range of the resultant of two forces (opposite → smallest, same direction → largest).
- $R$: resultant (N)

**When:** 'Which value can the resultant NOT be?'
:::
:::formula
$$R = \sqrt{F_1^2 + F_2^2}\quad (90^\circ)$$
Resultant of two perpendicular forces (Pythagoras).
- $F_1, F_2$: perpendicular forces (N)

**When:** Forces at right angles; 3-4-5 triangles.
:::
:::formula
$$T\cos\theta = mg,\quad T\sin\theta = F \;\Rightarrow\; F = mg\tan\theta$$
A ball on a rope held aside by a sideways force F: the rope’s pull T has an upward part that holds the weight and a sideways part that balances F.
- $T$: tension: the pull of the rope (N)
- $F$: sideways (horizontal) force (N)
- $\theta$: angle of the rope from the VERTICAL
- $mg$: weight (N)

**When:** Three forces in balance, one of them along a slanted rope or string.
:::
:::formula
$$F\cos\theta,\; F\sin\theta;\qquad \text{slope: } mg\sin\theta,\; N = mg\cos\theta$$
Split a slanted force into two parts at right angles: next to the angle → cos, opposite → sin. On a slope the weight splits into mg sin θ (down the slope) and mg cos θ (into it, balanced by the normal force N).
- $F$: force (N)
- $\theta$: angle (to the horizontal, or the slope angle)
- $N$: normal force (N)
- $m$: mass (kg)

**When:** Ropes pulling at an angle, blocks on slopes. A rope pulling upward also lifts: N = mg − F sin θ.
:::

## Worked example
:::example A spring (k = 200 N/m) has a natural length of 10 cm and is stretched to 14 cm. What force is needed?
---
1. Extension x = 14 − 10 = 4 cm = 0.04 m.
2. F = kx = 200 × 0.04.
3. F = 8 N.

**Answer:** 8 N
:::

## Common mistakes
:::mistake
- Using the total length instead of the extension in F = kx.
- Forgetting cm → m (getting 100× too big).
- Using μN for an object that is NOT moving (static friction just balances the push).
- Adding perpendicular forces directly (3 + 4 = 7 instead of 5).
:::

## No-calculator tricks
:::tip
- kx with x in cm: k × x ÷ 100 (200 × 4 ÷ 100 = 8).
- tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 7), 'en', $q$## Quick summary
- 1st law: with no net force, an object stays at rest or keeps moving in a straight line at constant speed (inertia).
- 2nd law: the net force causes acceleration, F_net = ma. Same force on twice the mass → half the acceleration.
- 3rd law: forces come in pairs — A pushes B, B pushes A back equally hard in the opposite direction, on a DIFFERENT object.
- Method: draw the forces on ONE object, find the net force along the motion, then a = F_net/m.

## Key ideas
- Smooth incline: a = g sin θ (mass cancels). At 30°, a = 5 m/s².
- Pulled with friction: a = (F − μmg)/m.
- Blocks pushed together: they share one acceleration a = F/(m₁ + m₂).
- Lift: the scale reads N = m(g + a) — more when accelerating up, less when accelerating down.
- Your tutor writes R for the normal (reaction) force N. Lift: R = m(g ± a); steady speed → R = mg; free fall → R = 0 (weightless). The direction of the ACCELERATION decides + or −, not the direction of motion.

## Formulas
:::formula
$$F_{net} = ma$$
Net force = mass × acceleration (in the direction of the net force).
- $F_{net}$: net (resultant) force (N)
- $m$: mass (kg)
- $a$: acceleration (m/s²)

**When:** Every dynamics problem.
:::
:::formula
$$a = g\sin\theta$$
Acceleration down a smooth (frictionless) incline.
- $\theta$: angle of the slope

**When:** Smooth slopes, 'released from rest on a smooth incline'.
:::
:::formula
$$a = \frac{F - \mu mg}{m}$$
Horizontal pull F against sliding friction μmg.
- $\mu$: coefficient of friction

**When:** Pulled/pushed blocks on rough floors.
:::
:::formula
$$a = \frac{F}{m_1 + m_2}$$
Two blocks moving together share one acceleration.
- $m_1, m_2$: the two masses (kg)

**When:** Connected or touching bodies.
:::
:::formula
$$N = m(g \pm a)$$
Normal force (scale reading) in a lift: + when the acceleration points UP, − when it points DOWN. Constant velocity → N = mg; free fall (a = g down) → N = 0. Your tutor writes R (reaction force).
- $N$: normal force / scale reading (N)

**When:** Lifts, 'apparent weight'.
:::

## Worked example
:::example A 5 kg block is released from rest on a smooth 30° incline (g = 10 m/s²). How far does it slide in 2 s?
---
1. Along the slope the net force is mg sin 30° = 5 × 10 × ½ = 25 N.
2. a = 25 / 5 = 5 m/s² (= g sin 30°; the mass cancels).
3. s = ½at² = ½ × 5 × 2² = 10 m.

**Answer:** 10 m
:::

## Common mistakes
:::mistake
- Using g instead of g sin θ on an incline.
- Forgetting the ½ in s = ½at² (20 m instead of 10 m).
- Forgetting friction (or adding it instead of subtracting).
- Thinking action–reaction forces cancel — they act on DIFFERENT objects.
:::

## No-calculator tricks
:::tip
- sin 30° = ½: g sin 30° = 5 m/s².
- μmg with μ = 0.2, m = 5: 0.2 × 50 = 10 N.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 8), 'en', $q$## Quick summary
- Momentum p = mv measures 'how much motion' an object carries. It is a VECTOR: direction matters.
- A force acting for a time gives an impulse J = F·t (unit N·s = kg·m/s).
- Impulse changes momentum: F·t = mv − mu = Δp. This is just F = ma rewritten, because a = (v − u)/t.
- For a changing force, the impulse is the AREA under the force–time graph.

## Key ideas
- Same Δp in a longer time → smaller force (airbags, bending your knees when landing, catching an egg gently).
- When something bounces back, the momentum changes by m(u + v) — the direction flips, so the changes ADD.
- Momentum and kinetic energy are different: p = mv (vector), KE = ½mv² (scalar). KE = p²/(2m).
- Take one direction as positive and give every velocity in the other direction a minus sign.

## Formulas
:::formula
$$p = mv$$
Momentum = mass × velocity, in the direction of motion.
- $p$: momentum (kg·m/s)
- $m$: mass (kg)
- $v$: velocity (m/s)

**When:** Any 'how much momentum' question.
:::
:::formula
$$J = F t$$
Impulse = force × the time it acts.
- $J$: impulse (N·s)
- $F$: force (N)
- $t$: time (s)

**When:** A constant force acting for a known time.
:::
:::formula
$$F t = mv - mu = \Delta p$$
Impulse–momentum theorem: the impulse of the net force equals the change in momentum.
- $u$: velocity before (m/s)
- $v$: velocity after (m/s)
- $\Delta p$: change in momentum (kg·m/s)

**When:** Linking forces, times and velocity changes (collisions, kicks, catches). If the object comes back (bounces), its v is NEGATIVE: hits a wall at 7 m/s, bounces at 2 m/s → u = +7, v = −2, Δp = m(−2 − 7).
:::
:::formula
$$F = \frac{\Delta p}{\Delta t}$$
Average force = change in momentum ÷ the time it takes.
- $\Delta t$: contact time (s)

**When:** Average force during an impact.
:::

## Worked example
:::example A 0.5 kg ball hits a wall at 8 m/s and bounces straight back at 6 m/s. Contact lasts 0.1 s. Find the change in momentum and the average force.
---
1. Take 'towards the wall' as positive: u = +8 m/s, v = −6 m/s.
2. Δp = mv − mu = 0.5 × (−6) − 0.5 × 8 = −3 − 4 = −7 kg·m/s (size 7).
3. F = Δp/Δt = 7 / 0.1 = 70 N, pointing away from the wall.

**Answer:** Δp = 7 kg·m/s, F = 70 N
:::

## Common mistakes
:::mistake
- Forgetting the direction change when something bounces back (using u − v instead of u + v).
- Mixing up momentum (mv) and kinetic energy (½mv²).
- Using the rectangle F·t when the F–t graph is a triangle (forgot ½).
- Giving the impulse (N·s) when the question asks for a speed (divide by m).
- Forgetting grams → kilograms.
:::

## No-calculator tricks
:::tip
- Units: N·s = kg·m/s, so impulse and momentum can be compared directly.
- Dividing by 0.1 s is ×10; by 0.2 s is ×5; by 0.5 s is ×2.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.topic_id('csca_phy', 1, 9), 'en', $q$## Quick summary
- If no external net force acts on a system, its TOTAL momentum stays the same: Σp before = Σp after.
- In a collision the two objects push each other with equal and opposite forces for the same time, so whatever momentum one loses, the other gains.
- Sticking together (perfectly inelastic): one common velocity afterwards. Momentum is conserved, kinetic energy is NOT (some becomes heat and sound).
- Recoil / explosion from rest: total momentum is 0 before, so afterwards the pieces have equal and opposite momenta.

## Key ideas
- Always choose a positive direction; a velocity the other way is negative.
- Equal masses in an elastic head-on collision (one at rest) swap velocities.
- Recoil: the heavy object moves slowly, the light one fast — same SIZE of momentum (MV = mv).
- Momentum is conserved in every collision; kinetic energy only in elastic ones.

## Formulas
:::formula
$$m_1u_1 + m_2u_2 = m_1v_1 + m_2v_2$$
Total momentum before = total momentum after (no external force).
- $u_1, u_2$: velocities before (m/s, with signs)
- $v_1, v_2$: velocities after (m/s)

**When:** Any collision or explosion of an isolated system.
:::
:::formula
$$v = \frac{m_1u_1 + m_2u_2}{m_1 + m_2}$$
Common velocity when the objects stick together.
- $v$: common velocity after (m/s)

**When:** 'They stick together', 'it embeds', 'they couple'.
:::
:::formula
$$0 = m_1v_1 + m_2v_2 \;\Rightarrow\; m_1v_1 = -m_2v_2$$
Recoil from rest: the two momenta are equal in size and opposite.
- $m_1, v_1$: first piece (e.g. bullet, ball)
- $m_2, v_2$: second piece (e.g. gun, skater)

**When:** Guns, throwing from rest on ice, explosions, a person jumping off a boat.
:::
:::formula
$$E_k = \frac{1}{2}mv^2$$
Kinetic energy — compare before and after to see whether a collision is elastic.
- $E_k$: kinetic energy (J)

**When:** 'How much kinetic energy is lost?'
:::

## Worked example
:::example A 3 kg trolley moving at 4 m/s hits a 1 kg trolley at rest and they stick together. Find their common speed and the kinetic energy lost.
---
1. Momentum before = 3 × 4 + 1 × 0 = 12 kg·m/s.
2. After: (3 + 1)v = 12 → v = 3 m/s.
3. KE before = ½ × 3 × 4² = 24 J; KE after = ½ × 4 × 3² = 18 J.
4. KE lost = 6 J (a quarter, = m₂/(m₁ + m₂) of the original).

**Answer:** 3 m/s, 6 J lost
:::

## Common mistakes
:::mistake
- Forgetting the minus sign for an object moving the other way.
- Dividing by only one mass after the objects stick together.
- Assuming kinetic energy is conserved in a sticking collision.
- In recoil, putting the masses the wrong way round (the heavy object moves SLOWLY).
- Forgetting grams → kilograms (bullets!).
:::

## No-calculator tricks
:::tip
- Sticking with the second one at rest: v = u × m₁/(m₁ + m₂), e.g. 6 × 2/3 = 4.
- Recoil: V = mv/M — do m × v first (0.02 × 400 = 8), then ÷ M.
:::$q$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();

select pg_temp.addq('csca_math', 0, 7, $q$A right-angled triangle has legs 10 cm and 24 cm. How long is its hypotenuse?$q$, $q$[{"key": "a", "text": "34 cm"}, {"key": "b", "text": "$\\sqrt{34}$ cm"}, {"key": "c", "text": "676 cm"}, {"key": "d", "text": "26 cm"}]$q$, 'd', $q$Pythagoras: c² = a² + b².
c² = 10² + 24² = 100 + 576 = 676.
c = √676 = 26 cm.

Why not the others:
- **A:** Sides do not add up like that: square them first, c² = 10² + 24².
- **C:** That is c² = 676; take the square root: c = 26.
- **B:** Square the legs first: c² = 10² + 24², then take the root.

> Pythagoras: hypotenuse² = leg² + leg². Add the squares for the hypotenuse, subtract them for a leg.$q$, 1, $q$csca-prep · M0.7.t001$q$);
select pg_temp.addq('csca_math', 0, 7, $q$A right-angled triangle has hypotenuse 10 cm and one leg 6 cm. How long is the other leg?$q$, $q$[{"key": "a", "text": "8 cm"}, {"key": "b", "text": "$2\\sqrt{34}$ cm"}, {"key": "c", "text": "4 cm"}, {"key": "d", "text": "64 cm"}]$q$, 'a', $q$Pythagoras: c² = a² + b², so b² = c² − a².
b² = 10² − 6² = 100 − 36 = 64.
b = √64 = 8 cm.

Why not the others:
- **C:** Sides do not subtract like that: b² = c² − a².
- **B:** For a leg SUBTRACT: b² = 10² − 6².
- **D:** That is b² = 64; take the square root: b = 8.

> Pythagoras: hypotenuse² = leg² + leg². Add the squares for the hypotenuse, subtract them for a leg.$q$, 1, $q$csca-prep · M0.7.t001$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In triangle ABC the right angle is at C. AC = 5, BC = 12 and AB = 13. Find $\sin B$.$q$, $q$[{"key": "a", "text": "$\\frac{12}{13}$"}, {"key": "b", "text": "$\\frac{5}{13}$"}, {"key": "c", "text": "$\\frac{13}{5}$"}, {"key": "d", "text": "$\\frac{5}{12}$"}]$q$, 'b', $q$Looking from B: the opposite side is AC = 5, the hypotenuse is AB = 13.
sin B = opposite ÷ hypotenuse = 5/13.
$\sin B = \frac{5}{13}$.

Why not the others:
- **A:** That is cos B: BC is NEXT to B. sin uses the side ACROSS from B, which is AC.
- **D:** That is tan B (opposite ÷ adjacent). sin divides by the hypotenuse AB.
- **C:** Upside down: that is cosec B. sin B = opposite ÷ hypotenuse.

> SOH CAH TOA: sin = opposite/hypotenuse, cos = adjacent/hypotenuse, tan = opposite/adjacent — looked at from the angle asked.$q$, 1, $q$csca-prep · M0.7.t002$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In triangle ABC the right angle is at C. AC = 12, BC = 5 and AB = 13. Find $\cos B$.$q$, $q$[{"key": "a", "text": "$\\frac{5}{12}$"}, {"key": "b", "text": "$\\frac{13}{5}$"}, {"key": "c", "text": "$\\frac{5}{13}$"}, {"key": "d", "text": "$\\frac{12}{13}$"}]$q$, 'c', $q$Looking from B: the adjacent side is BC = 5, the hypotenuse is AB = 13.
cos B = adjacent ÷ hypotenuse = 5/13.
$\cos B = \frac{5}{13}$.

Why not the others:
- **D:** That is sin B: AC is ACROSS from B. cos uses the side NEXT to B, which is BC.
- **A:** That is cot B. cos divides by the hypotenuse AB.
- **B:** Upside down: that is sec B. cos B = adjacent ÷ hypotenuse.

> SOH CAH TOA: sin = opposite/hypotenuse, cos = adjacent/hypotenuse, tan = opposite/adjacent — looked at from the angle asked.$q$, 1, $q$csca-prep · M0.7.t002$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In triangle ABC the right angle is at C. AC = 5, BC = 12 and AB = 13. Find $\tan B$.$q$, $q$[{"key": "a", "text": "$\\frac{12}{5}$"}, {"key": "b", "text": "$\\frac{5}{13}$"}, {"key": "c", "text": "$\\frac{12}{13}$"}, {"key": "d", "text": "$\\frac{5}{12}$"}]$q$, 'd', $q$Looking from B: opposite AC = 5, adjacent BC = 12.
tan B = opposite ÷ adjacent = 5/12.
$\tan B = \frac{5}{12}$.

Why not the others:
- **A:** Upside down: that is cot B. tan B = opposite ÷ adjacent = AC ÷ BC.
- **B:** That is sin B. tan has no hypotenuse in it.
- **C:** That is cos B. tan B = opposite ÷ adjacent.

> SOH CAH TOA: sin = opposite/hypotenuse, cos = adjacent/hypotenuse, tan = opposite/adjacent — looked at from the angle asked.$q$, 1, $q$csca-prep · M0.7.t002$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In a right-angled triangle $\sin\theta = \frac{3}{5}$ and the hypotenuse is 20 cm. How long is the side opposite θ?$q$, $q$[{"key": "a", "text": "$\\frac{100}{3}$ cm"}, {"key": "b", "text": "16 cm"}, {"key": "c", "text": "12 cm"}, {"key": "d", "text": "15 cm"}]$q$, 'c', $q$sin θ = opposite ÷ hypotenuse, so opposite = hypotenuse × sin θ.
opposite = 20 × $\frac{3}{5}$.
= 12 cm.

Why not the others:
- **B:** That uses cos θ: H × $\frac{4}{5}$ is the ADJACENT side.
- **A:** Upside down: opposite = hypotenuse × sin θ, not ÷.
- **D:** That uses tan θ = $\frac{3}{4}$; with the hypotenuse use sin θ.

> From one ratio and one side: write the ratio as a fraction of two sides and solve for the missing one.$q$, 1, $q$csca-prep · M0.7.t003$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In a right-angled triangle $\tan\theta = \frac{5}{12}$ and the side opposite θ is 20 cm. How long is the side next to θ (adjacent)?$q$, $q$[{"key": "a", "text": "$\\frac{240}{13}$ cm"}, {"key": "b", "text": "$\\frac{25}{3}$ cm"}, {"key": "c", "text": "52 cm"}, {"key": "d", "text": "48 cm"}]$q$, 'd', $q$tan θ = opposite ÷ adjacent, so adjacent = opposite ÷ tan θ.
adjacent = 20 ÷ $\frac{5}{12}$ = 20 × $\frac{12}{5}$.
= 48 cm.

Why not the others:
- **B:** Upside down: adjacent = opposite ÷ tan θ.
- **C:** That is the hypotenuse (opposite ÷ sin θ).
- **A:** That multiplied by $\frac{12}{13}$ (cos θ). tan uses only opposite and adjacent: adjacent = 20 ÷ $\frac{5}{12}$.

> From one ratio and one side: write the ratio as a fraction of two sides and solve for the missing one.$q$, 1, $q$csca-prep · M0.7.t003$q$);
select pg_temp.addq('csca_math', 0, 7, $q$A right-angled triangle has sides 8, 15 and 17; θ is the angle across from the side 8. Find $\sec\theta$.$q$, $q$[{"key": "a", "text": "$\\frac{15}{17}$"}, {"key": "b", "text": "$\\frac{17}{8}$"}, {"key": "c", "text": "$\\frac{8}{15}$"}, {"key": "d", "text": "$\\frac{17}{15}$"}]$q$, 'd', $q$cos θ = adjacent ÷ hypotenuse = 15/17.
sec θ = 1/cos θ = hypotenuse ÷ adjacent.
$\sec\theta = 17/15 = \frac{17}{15}$.

Why not the others:
- **B:** That is cosec θ (1/sin θ). sec goes with cos: sec θ = hyp/adj.
- **A:** That is cos θ itself; sec θ is its upside-down.
- **C:** That is tan θ. sec θ = hypotenuse ÷ adjacent.

> cosec = 1/sin = hyp/opp, sec = 1/cos = hyp/adj, cot = 1/tan = adj/opp.$q$, 1, $q$csca-prep · M0.7.t004$q$);
select pg_temp.addq('csca_math', 0, 7, $q$A right-angled triangle has sides 8, 15 and 17; θ is the angle across from the side 8. Find $\cot\theta$.$q$, $q$[{"key": "a", "text": "$\\frac{15}{17}$"}, {"key": "b", "text": "$\\frac{8}{15}$"}, {"key": "c", "text": "$\\frac{17}{8}$"}, {"key": "d", "text": "$\\frac{15}{8}$"}]$q$, 'd', $q$tan θ = opposite ÷ adjacent = 8/15.
cot θ = 1/tan θ = adjacent ÷ opposite.
$\cot\theta = 15/8 = \frac{15}{8}$.

Why not the others:
- **B:** That is tan θ itself; cot θ is its upside-down.
- **C:** That is cosec θ. cot θ = adjacent ÷ opposite.
- **A:** That is cos θ. cot θ = 1/tan θ = adjacent ÷ opposite.

> cosec = 1/sin = hyp/opp, sec = 1/cos = hyp/adj, cot = 1/tan = adj/opp.$q$, 1, $q$csca-prep · M0.7.t004$q$);
select pg_temp.addq('csca_math', 0, 7, $q$$\sec\theta = \frac{7}{2}$ and θ is acute. Find $\tan\theta$.$q$, $q$[{"key": "a", "text": "$\\frac{2\\sqrt{5}}{15}$"}, {"key": "b", "text": "$\\frac{3\\sqrt{5}}{7}$"}, {"key": "c", "text": "$\\frac{\\sqrt{53}}{2}$"}, {"key": "d", "text": "$\\frac{3\\sqrt{5}}{2}$"}]$q$, 'd', $q$sec θ = hypotenuse ÷ adjacent: draw hypotenuse 7, adjacent 2.
Opposite = √(7² − 2²) = √45.
$\tan\theta = \frac{\text{opp}}{\text{adj}} = \frac{3\sqrt{5}}{2}$.

Why not the others:
- **B:** That is sin θ (opposite ÷ hypotenuse). tan θ = opposite ÷ adjacent.
- **A:** Upside down: that is cot θ.
- **C:** For a leg SUBTRACT the squares: opposite = √(7² − 2²).

> Flip sec to cos (or cosec to sin), draw the triangle, find the missing side with Pythagoras.$q$, 1, $q$csca-prep · M0.7.t005$q$);
select pg_temp.addq('csca_math', 0, 7, $q$$\sec\theta = \frac{8}{3}$. Find $\cos\theta$.$q$, $q$[{"key": "a", "text": "$\\frac{8}{3}$"}, {"key": "b", "text": "$\\frac{3}{8}$"}, {"key": "c", "text": "$\\frac{\\sqrt{55}}{8}$"}, {"key": "d", "text": "$\\frac{3\\sqrt{55}}{55}$"}]$q$, 'b', $q$sec θ = 1/cos θ, so cos θ = 1/sec θ.
Turn $\frac{8}{3}$ upside down.
$\cos\theta = \frac{3}{8}$.

Why not the others:
- **A:** That is sec θ itself; cos θ = 1/sec θ.
- **C:** That is sin θ. cos θ is just sec θ upside down.
- **D:** That is cot θ. cos θ = 1/sec θ.

> Flip sec to cos (or cosec to sin), draw the triangle, find the missing side with Pythagoras.$q$, 1, $q$csca-prep · M0.7.t005$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Find $\sin 45^\circ$ (no calculator).$q$, $q$[{"key": "a", "text": "$\\sqrt{2}$"}, {"key": "b", "text": "1"}, {"key": "c", "text": "$\\frac{\\sqrt{2}}{2}$"}, {"key": "d", "text": "$\\frac{\\sqrt{3}}{2}$"}]$q$, 'c', $q$Special angles: sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2.
Hand trick: sin 30°, 45°, 60° = √1/2, √2/2, √3/2.
$\sin 45^\circ = \frac{\sqrt{2}}{2}$.

Why not the others:
- **B:** That is tan 45°.
- **A:** Upside down: that is cosec 45°.
- **D:** That is the sine of a different special angle.

> sin 30°, 45°, 60° = 1/2, √2/2, √3/2; cos is the same list backwards; tan 30°, 45°, 60° = √3/3, 1, √3.$q$, 1, $q$csca-prep · M0.7.t006$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Find $\cos 30^\circ$ (no calculator).$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{3}$"}, {"key": "b", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$\\frac{2\\sqrt{3}}{3}$"}]$q$, 'b', $q$cos is the sin list backwards: cos 30° = √3/2, cos 45° = √2/2, cos 60° = 1/2.
Check: cos 30° = sin 60°.
$\cos 30^\circ = \frac{\sqrt{3}}{2}$.

Why not the others:
- **C:** That is sin 30°: cos runs the other way, cos 30° = √3/2, cos 60° = 1/2.
- **D:** Upside down: that is sec 30°.
- **A:** That is tan 30°.

> sin 30°, 45°, 60° = 1/2, √2/2, √3/2; cos is the same list backwards; tan 30°, 45°, 60° = √3/3, 1, √3.$q$, 1, $q$csca-prep · M0.7.t006$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Find $\tan 45^\circ$ (no calculator).$q$, $q$[{"key": "a", "text": "$\\sqrt{3}$"}, {"key": "b", "text": "1"}, {"key": "c", "text": "$\\frac{\\sqrt{3}}{3}$"}, {"key": "d", "text": "$\\frac{\\sqrt{2}}{2}$"}]$q$, 'b', $q$tan = sin ÷ cos.
tan 30° = (1/2) ÷ (√3/2) = 1/√3 = √3/3, tan 45° = 1, tan 60° = √3.
$\tan 45^\circ = 1$.

Why not the others:
- **D:** That is sin 45°; tan = sin ÷ cos.
- **A:** That is the tangent of a different special angle.
- **C:** That is the tangent of a different special angle: tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

> sin 30°, 45°, 60° = 1/2, √2/2, √3/2; cos is the same list backwards; tan 30°, 45°, 60° = √3/3, 1, √3.$q$, 1, $q$csca-prep · M0.7.t006$q$);
select pg_temp.addq('csca_math', 0, 7, $q$A ladder 4 m long leans against a wall and makes 60° with the ground. How high up the wall does it reach?$q$, $q$[{"key": "a", "text": "$2\\sqrt{3}$ m"}, {"key": "b", "text": "$\\frac{8\\sqrt{3}}{3}$ m"}, {"key": "c", "text": "$4\\sqrt{3}$ m"}, {"key": "d", "text": "2 m"}]$q$, 'a', $q$The ladder is the hypotenuse; the wall height is across from the 60° angle.
height = 4 × sin 60° = 4 × $\frac{\sqrt{3}}{2}$.
= $2\sqrt{3}$ m.

Why not the others:
- **D:** That is the distance of the foot from the wall (the side NEXT to the 60° angle).
- **C:** With the hypotenuse (the ladder) use sin, not tan.
- **B:** height = ladder × sin 60°, not ÷.

> Hypotenuse known: opposite = hyp × sin θ, adjacent = hyp × cos θ.$q$, 1, $q$csca-prep · M0.7.t007$q$);
select pg_temp.addq('csca_math', 0, 7, $q$A ladder 8 m long leans against a wall and makes 60° with the ground. How far is its foot from the wall?$q$, $q$[{"key": "a", "text": "$4\\sqrt{3}$ m"}, {"key": "b", "text": "16 m"}, {"key": "c", "text": "$8\\sqrt{3}$ m"}, {"key": "d", "text": "4 m"}]$q$, 'd', $q$The ground side is NEXT to the 60° angle: use cos.
distance = 8 × cos 60° = 8 × $\frac{1}{2}$.
= 4 m.

Why not the others:
- **A:** That is the height up the wall (across from the 60° angle).
- **B:** distance = ladder × cos 60°, not ÷.
- **C:** With the hypotenuse (the ladder) use cos for the side next to the angle.

> Hypotenuse known: opposite = hyp × sin θ, adjacent = hyp × cos θ.$q$, 1, $q$csca-prep · M0.7.t007$q$);
select pg_temp.addq('csca_math', 0, 7, $q$θ is acute and $\sin\theta = \frac{\sqrt{2}}{2}$. Find θ.$q$, $q$[{"key": "a", "text": "$30^{\\circ}$"}, {"key": "b", "text": "$90^{\\circ}$"}, {"key": "c", "text": "$45^{\\circ}$"}, {"key": "d", "text": "$60^{\\circ}$"}]$q$, 'c', $q$Read the special-angle table backwards: which angle has sine $\frac{\sqrt{2}}{2}$?
sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2.
θ = sin⁻¹($\frac{\sqrt{2}}{2}$) = $45^{\circ}$.

Why not the others:
- **A:** sin 30° = $\frac{1}{2}$, not $\frac{\sqrt{2}}{2}$.
- **D:** sin 60° = $\frac{\sqrt{3}}{2}$, not $\frac{\sqrt{2}}{2}$.
- **B:** sin 90° = 1.

> Going back from a special value to the angle: sin θ = √3/2 → θ = 60°.$q$, 1, $q$csca-prep · M0.7.t008$q$);
select pg_temp.addq('csca_math', 0, 7, $q$θ is acute and $\tan\theta = \frac{\sqrt{3}}{3}$. Find θ.$q$, $q$[{"key": "a", "text": "$60^{\\circ}$"}, {"key": "b", "text": "$30^{\\circ}$"}, {"key": "c", "text": "$90^{\\circ}$"}, {"key": "d", "text": "$45^{\\circ}$"}]$q$, 'b', $q$Read the table backwards: which angle has tangent $\frac{\sqrt{3}}{3}$?
tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
θ = tan⁻¹($\frac{\sqrt{3}}{3}$) = $30^{\circ}$.

Why not the others:
- **A:** tan 60° = $\sqrt{3}$, not $\frac{\sqrt{3}}{3}$.
- **D:** tan 45° = 1, not $\frac{\sqrt{3}}{3}$.
- **C:** tan 90° is undefined (it shoots up to ∞).

> Going back from a special value to the angle: sin θ = √3/2 → θ = 60°.$q$, 1, $q$csca-prep · M0.7.t008$q$);
select pg_temp.addq('csca_math', 0, 7, $q$α is an acute angle and $\sin\alpha = \frac{1}{2}$. Then $\tan\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{3}$"}, {"key": "b", "text": "$\\frac{3}{4}$"}, {"key": "c", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "d", "text": "$\\sqrt{3}$"}]$q$, 'a', $q$sin α = $\frac{1}{2}$ and α is acute, so α = 30°.
cos α = $\frac{\sqrt{3}}{2}$.
tan α = sin α ÷ cos α = $\frac{\sqrt{3}}{3}$.

Why not the others:
- **C:** That is cos α. tan α = sin α ÷ cos α.
- **D:** Upside down: that is cot α (the tangent of the OTHER acute angle).
- **B:** That is cos²α. tan α = sin α ÷ cos α.

> Recognise the special value, name the angle, then read the other ratio from the table.$q$, 4, $q$csca-prep · M0.7.t101$q$);
select pg_temp.addq('csca_math', 0, 7, $q$α is an acute angle and $\cos\alpha = \frac{\sqrt{3}}{2}$. Then $\tan\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{3}$"}, {"key": "b", "text": "$\\sqrt{3}$"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$\\frac{1}{4}$"}]$q$, 'a', $q$cos α = $\frac{\sqrt{3}}{2}$ and α is acute, so α = 30°.
sin α = $\frac{1}{2}$.
tan α = sin α ÷ cos α = $\frac{\sqrt{3}}{3}$.

Why not the others:
- **C:** That is sin α. tan α = sin α ÷ cos α.
- **B:** Upside down: that is cot α.
- **D:** That is sin²α. tan α = sin α ÷ cos α.

> Recognise the special value, name the angle, then read the other ratio from the table.$q$, 4, $q$csca-prep · M0.7.t101$q$);
select pg_temp.addq('csca_math', 0, 7, $q$In a right-angled triangle, which side is the hypotenuse?$q$, $q$[{"key": "a", "text": "The side across from the smallest angle"}, {"key": "b", "text": "The bottom side (the base)"}, {"key": "c", "text": "The side next to the angle θ"}, {"key": "d", "text": "The side across from the right angle"}]$q$, 'd', $q$The right angle is the biggest angle, so the side across from it is the longest.
That longest side is the hypotenuse.
Opposite and adjacent depend on θ; the hypotenuse never changes.

Why not the others:
- **A:** Across from the smallest angle is the SHORTEST side.
- **C:** The side next to θ (not the hypotenuse) is the adjacent side.
- **B:** The base can be any leg; the hypotenuse is the slanted longest side.$q$, 1, $q$csca-prep · M0.7.q001$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Without a calculator, which value could be $\tan 80^\circ$?$q$, $q$[{"key": "a", "text": "0.17"}, {"key": "b", "text": "5.67"}, {"key": "c", "text": "1.73"}, {"key": "d", "text": "0.98"}]$q$, 'b', $q$tan grows from 0 at 0° to 1 at 45° and √3 ≈ 1.73 at 60°.
Near 90° the adjacent side becomes tiny, so opposite ÷ adjacent shoots up.
So tan 80° must be much more than 1.73: about 5.67.

Why not the others:
- **C:** 1.73 is tan 60° = √3. tan keeps growing towards 90°, so tan 80° is bigger.
- **D:** 0.98 is sin 80°: sin never passes 1, but tan does.
- **A:** 0.17 is cos 80°.$q$, 1, $q$csca-prep · M0.7.q002$q$);
select pg_temp.addq('csca_math', 0, 7, $q$$\sec\theta$ is the same as:$q$, $q$[{"key": "a", "text": "$\\dfrac{1}{\\sin\\theta}$"}, {"key": "b", "text": "$\\dfrac{1}{\\cos\\theta}$"}, {"key": "c", "text": "$\\dfrac{1}{\\tan\\theta}$"}, {"key": "d", "text": "$\\dfrac{\\cos\\theta}{\\sin\\theta}$"}]$q$, 'b', $q$sec pairs with cos: sec θ = 1/cos θ = hyp/adj.
cosec pairs with sin, cot pairs with tan.
Memory hook: each "co-" name pairs with a function WITHOUT "co".

Why not the others:
- **A:** 1/sin θ is cosec θ.
- **C:** 1/tan θ is cot θ.
- **D:** cos θ / sin θ is cot θ too.$q$, 1, $q$csca-prep · M0.7.q003$q$);
select pg_temp.addq('csca_math', 0, 7, $q$One acute angle of a right-angled triangle is 35°. What is the other acute angle?$q$, $q$[{"key": "a", "text": "65°"}, {"key": "b", "text": "145°"}, {"key": "c", "text": "45°"}, {"key": "d", "text": "55°"}]$q$, 'd', $q$The three angles add to 180°.
90° + 35° + other = 180°.
other = 180° − 90° − 35° = 55° (the two acute angles add to 90°).

Why not the others:
- **B:** 145° is 180° − 35°; the right angle already uses 90°.
- **A:** 90° − 35° is 55°, not 65°.
- **C:** Only an isosceles right triangle has two 45° angles.$q$, 1, $q$csca-prep · M0.7.q004$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Which statement is true?$q$, $q$[{"key": "a", "text": "$\\sin 30^\\circ = \\dfrac{\\sqrt3}{2}$"}, {"key": "b", "text": "In a 3-4-5 right triangle the hypotenuse is 5."}, {"key": "c", "text": "$\\sec\\theta = \\dfrac{1}{\\sin\\theta}$"}, {"key": "d", "text": "$\\tan\\theta = \\dfrac{\\text{opp}}{\\text{hyp}}$"}]$q$, 'b', $q$- **A** (false): sin 30° = 1/2; √3/2 is cos 30°.
- **B** (true): The hypotenuse is the longest side.
- **C** (false): sec θ = 1/cos θ.
- **D** (false): tan θ = opp/adj; opp/hyp is sin θ.$q$, 1, $q$csca-prep · M0.7.sp001$q$);
select pg_temp.addq('csca_math', 0, 7, $q$Which statement is false?$q$, $q$[{"key": "a", "text": "In a 3-4-5 right triangle the hypotenuse is 5."}, {"key": "b", "text": "$\\operatorname{cosec}\\theta = \\dfrac{1}{\\sin\\theta}$"}, {"key": "c", "text": "$\\tan\\theta = \\dfrac{\\sin\\theta}{\\cos\\theta}$"}, {"key": "d", "text": "$\\sec\\theta = \\dfrac{1}{\\sin\\theta}$"}]$q$, 'd', $q$- **A** (true): The hypotenuse is the longest side.
- **B** (true): cosec pairs with sin.
- **C** (true): (opp/hyp) ÷ (adj/hyp) = opp/adj.
- **D** (false): sec θ = 1/cos θ.$q$, 1, $q$csca-prep · M0.7.sp001$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Solve $x^{2}-10x+21 < 0$.$q$, $q$[{"key": "a", "text": "$(-7, -3)$"}, {"key": "b", "text": "$[3, 7]$"}, {"key": "c", "text": "$(3, 7)$"}, {"key": "d", "text": "$(-\\infty, 3) \\cup (7, +\\infty)$"}]$q$, 'c', $q$Factor: $x^{2}-10x+21 = (x - 3)(x - 7)$.
Roots: $x = 3$ and $x = 7$. The parabola opens upward (coefficient of x² is positive).
An upward parabola is below the x-axis (< 0) between its roots.
Solution set: $(3, 7)$.

Why not the others:
- **D:** That is where the parabola is ABOVE the x-axis (> 0), not below.
- **B:** Square brackets include the roots, but the inequality is strict (< 0).
- **A:** Sign error: the roots are 3 and 7, not −3 and −7.

> For an upward parabola, '< 0' means between the roots and '> 0' means outside the roots.$q$, 4, $q$csca-prep · M1.4.t001$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $(x - 2)(x - 6) \ge 0$ is:$q$, $q$[{"key": "a", "text": "$(-\\infty, 2] \\cup [6, +\\infty)$"}, {"key": "b", "text": "$(-\\infty, 2) \\cup (6, +\\infty)$"}, {"key": "c", "text": "$[2, 6]$"}, {"key": "d", "text": "$(-\\infty, -6] \\cup [-2, +\\infty)$"}]$q$, 'a', $q$Roots: $x = 2$ (from the first bracket) and $x = 6$ (from the second).
Expanded, the x² coefficient is +1, so the parabola opens upward.
Upward parabola ≥ 0 → outside the roots, and the roots count because of '='.
Solution set: $(-\infty, 2] \cup [6, +\infty)$.

Why not the others:
- **C:** Between the roots the product is NEGATIVE (≤ 0). '≥ 0' is outside the roots.
- **B:** '≥' allows equality, so the roots themselves are solutions: use square brackets.
- **D:** Sign error: the factor $(x - 2)$ = 0 gives x = 2, not x = −2.

> '≥ 0' for an upward parabola: outside the roots, roots included (square brackets).$q$, 1, $q$csca-prep · M1.4.t002$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $-x^{2}+6x-5 > 0$ is:$q$, $q$[{"key": "a", "text": "$(-5, -1)$"}, {"key": "b", "text": "$[1, 5]$"}, {"key": "c", "text": "$(-\\infty, 1) \\cup (5, +\\infty)$"}, {"key": "d", "text": "$(1, 5)$"}]$q$, 'd', $q$Multiply by −1 and flip the sign: $x^{2}-6x+5 < 0$.
Factor: $(x - 1)(x - 5) < 0$, roots 1 and 5.
Upward parabola < 0 → between the roots.
Solution set: $(1, 5)$.

Why not the others:
- **C:** You multiplied by −1 but did not flip the inequality sign (or forgot the parabola opens DOWNWARD).
- **B:** The inequality is strict (> 0), so the roots are not included.
- **A:** Sign error in the roots.

> A downward parabola (−x² …) is ABOVE the axis between its roots. Multiplying by −1 flips both the picture and the inequality sign.$q$, 4, $q$csca-prep · M1.4.t003$q$);
select pg_temp.addq('csca_math', 1, 4, $q$For every real x, $x^2 - 2kx + 16 > 0$. Find the range of k.$q$, $q$[{"key": "a", "text": "$(-\\infty, -4) \\cup (4, +\\infty)$"}, {"key": "b", "text": "$(-16, 16)$"}, {"key": "c", "text": "$[-4, 4]$"}, {"key": "d", "text": "$(-4, 4)$"}]$q$, 'd', $q$'> 0 for all x' with an upward parabola means it never touches the axis: Δ < 0.
Δ = (−2k)² − 4 × 1 × 16 = 4k² − 64 < 0  →  k² < 16.
So −4 < k < 4: the range is $(-4, 4)$.

Why not the others:
- **C:** At k = ±4 we get Δ = 0: the parabola TOUCHES the axis, so '> 0' fails at that point.
- **A:** That is where Δ > 0: the parabola crosses the axis and is negative between its roots.
- **B:** You solved k < 16 instead of k² < 16: take the square root.

> 'ax² + bx + c > 0 for every x' (a > 0) ⇔ the parabola floats above the axis ⇔ Δ < 0.$q$, 4, $q$csca-prep · M1.4.t004$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Find $\Delta = b^2 - 4ac$ for the quadratic $2x^{2}-4x-5$.$q$, $q$[{"key": "a", "text": "36"}, {"key": "b", "text": "−24"}, {"key": "c", "text": "32"}, {"key": "d", "text": "56"}]$q$, 'd', $q$Here a = 2, b = −4, c = −5.
Δ = b² − 4ac = 16 − 4 × 2 × (−5).
Δ = 56.

Why not the others:
- **B:** Sign error: Δ = b² MINUS 4ac.
- **A:** Square b first.
- **C:** b² means b × b, not 2 × b.

> Δ = b² − 4ac: > 0 two roots, = 0 one repeated root, < 0 no real roots.$q$, 1, $q$csca-prep · M1.4.t006$q$);
select pg_temp.addq('csca_math', 1, 4, $q$How many real roots does $x^{2}+5x-5 = 0$ have?$q$, $q$[{"key": "a", "text": "No real roots ($\\Delta = 45$)"}, {"key": "b", "text": "It depends on the sign of c"}, {"key": "c", "text": "Two different real roots ($\\Delta = 45 > 0$)"}, {"key": "d", "text": "One repeated root"}]$q$, 'c', $q$Δ = 25 − 4 × 1 × (−5) = 45.
Δ > 0.
Two different real roots (the parabola crosses the x-axis twice).

Why not the others:
- **A:** A POSITIVE discriminant means two roots.
- **D:** That needs Δ = 0 exactly.
- **B:** Only Δ = b² − 4ac decides it.

> Δ = b² − 4ac: > 0 two roots, = 0 one repeated root, < 0 no real roots.$q$, 1, $q$csca-prep · M1.4.t006$q$);
select pg_temp.addq('csca_math', 1, 4, $q$How many real roots does $2x^{2}-3x+6 = 0$ have?$q$, $q$[{"key": "a", "text": "Two roots, because b is not 0"}, {"key": "b", "text": "One repeated root"}, {"key": "c", "text": "No real roots ($\\Delta = -39 < 0$)"}, {"key": "d", "text": "Two real roots ($\\Delta = -39$)"}]$q$, 'c', $q$Δ = 9 − 4 × 2 × (6) = −39.
Δ < 0.
No real roots (the parabola never touches the x-axis).

Why not the others:
- **D:** A NEGATIVE discriminant means no real roots.
- **B:** That needs Δ = 0 exactly.
- **A:** Only the sign of Δ decides it.

> Δ = b² − 4ac: > 0 two roots, = 0 one repeated root, < 0 no real roots.$q$, 1, $q$csca-prep · M1.4.t006$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Without solving, find the sum of the roots of $x^{2}-9x+20 = 0$.$q$, $q$[{"key": "a", "text": "9"}, {"key": "b", "text": "20"}, {"key": "c", "text": "−20"}, {"key": "d", "text": "−9"}]$q$, 'a', $q$Vieta: x₁ + x₂ = −b/a.
Here a = 1, b = −9.
x₁ + x₂ = −(−9) ÷ 1 = 9.

Why not the others:
- **D:** Sign error: x₁ + x₂ = −b/a.
- **B:** That is the PRODUCT c/a.
- **C:** That is −c/a. The sum of the roots is −b/a.

> Vieta: for ax² + bx + c = 0, x₁ + x₂ = −b/a and x₁x₂ = c/a.$q$, 1, $q$csca-prep · M1.4.t007$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Without solving, find the product of the roots of $x^{2}+5x+6 = 0$.$q$, $q$[{"key": "a", "text": "−6"}, {"key": "b", "text": "5"}, {"key": "c", "text": "6"}, {"key": "d", "text": "−5"}]$q$, 'c', $q$Vieta: x₁x₂ = c/a.
Here a = 1, c = 6.
x₁x₂ = 6 ÷ 1 = 6.

Why not the others:
- **A:** No minus sign for the product: x₁x₂ = c/a.
- **D:** That is the SUM −b/a.
- **B:** That is b/a, the sum with its sign flipped. The product of the roots is c/a.

> Vieta: for ax² + bx + c = 0, x₁ + x₂ = −b/a and x₁x₂ = c/a.$q$, 1, $q$csca-prep · M1.4.t007$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Solve $2x^{2}-7x+6 \le 0$.$q$, $q$[{"key": "a", "text": "$[3, 2]$"}, {"key": "b", "text": "$[\\frac{3}{2}, 2]$"}, {"key": "c", "text": "$(\\frac{3}{2}, 2)$"}, {"key": "d", "text": "$[-2, -\\frac{3}{2}]$"}]$q$, 'b', $q$Factor: $2x^{2}-7x+6 = (2x - 3)(x - 2)$.
Roots: x = $\frac{3}{2}$ and x = 2; the parabola opens upward.
It is ≤ 0 between the roots, ends included: $[\frac{3}{2}, 2]$.

Why not the others:
- **D:** Sign error: each factor is 0 at its root, x = $\frac{3}{2}$ and x = 2.
- **A:** The root of (2x $- 3$) is 3 ÷ 2, not 3.
- **C:** The inequality is ≤: the roots themselves are included.

> When a ≠ 1, factor as (ax − n)(x − q): the roots are n/a and q. Then read the sign from the upward parabola.$q$, 4, $q$csca-prep · M1.4.t010$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Solve $3x^{2}-14x+8 > 0$.$q$, $q$[{"key": "a", "text": "$(-\\infty, \\frac{2}{3}) \\cup (4, +\\infty)$"}, {"key": "b", "text": "$(-\\infty, \\frac{2}{3}] \\cup [4, +\\infty)$"}, {"key": "c", "text": "$(-\\infty, 2) \\cup (4, +\\infty)$"}, {"key": "d", "text": "$(\\frac{2}{3}, 4)$"}]$q$, 'a', $q$Factor: $3x^{2}-14x+8 = (3x - 2)(x - 4)$.
Roots: x = $\frac{2}{3}$ and x = 4; the parabola opens upward.
Above 0 outside the roots: $(-\infty, \frac{2}{3}) \cup (4, +\infty)$.

Why not the others:
- **D:** That is where it is BELOW 0. An upward parabola is above 0 outside its roots.
- **B:** Strict > 0: the roots are not included.
- **C:** The root of (3x $- 2$) is 2 ÷ 3, not 2.

> When a ≠ 1, factor as (ax − n)(x − q): the roots are n/a and q. Then read the sign from the upward parabola.$q$, 4, $q$csca-prep · M1.4.t010$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Solve $x^2 > 4x$.$q$, $q$[{"key": "a", "text": "$(0, 4)$"}, {"key": "b", "text": "$x > 4$"}, {"key": "c", "text": "$(-\\infty, 0) \\cup (4, +\\infty)$"}, {"key": "d", "text": "$(-\\infty, 4)$"}]$q$, 'c', $q$Do not divide by x. Move everything to one side: x² − 4x > 0.
Factor: x(x − 4) > 0, roots 0 and 4.
Outside the roots: $(-\infty, 0) \cup (4, +\infty)$.

Why not the others:
- **B:** Dividing by x is not allowed: x might be negative (or 0). Move everything to one side: x(x − 4) > 0.
- **A:** That is where x² < 4x. Above 0 is outside the roots 0 and 4.
- **D:** Factor x(x − 4): the roots are 0 and 4.

> Move everything to ONE side first, then factor. Never divide by x: it could be negative or zero.$q$, 4, $q$csca-prep · M1.4.t011$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Solve $x^2 < -4x+5$.$q$, $q$[{"key": "a", "text": "$(-5, 1)$"}, {"key": "b", "text": "$[-5, 1]$"}, {"key": "c", "text": "$(-1, 5)$"}, {"key": "d", "text": "$(-\\infty, -5) \\cup (1, +\\infty)$"}]$q$, 'a', $q$Move everything to one side: $x^{2}+4x-5 < 0$.
Factor: $(x + 5)(x - 1) < 0$, roots −5 and 1.
Between the roots: $(-5, 1)$.

Why not the others:
- **D:** Below 0 for an upward parabola is BETWEEN the roots.
- **C:** Move everything to the left first: $x^{2}+4x-5 < 0$. Its roots are −5 and 1.
- **B:** Strict <: the roots are not included.

> Move everything to ONE side first, then factor. Never divide by x: it could be negative or zero.$q$, 4, $q$csca-prep · M1.4.t011$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $x^2 + bx + c < 0$ is $(-1, 5)$. What is b?$q$, $q$[{"key": "a", "text": "−4"}, {"key": "b", "text": "−5"}, {"key": "c", "text": "4"}, {"key": "d", "text": "5"}]$q$, 'a', $q$"< 0" holds between the roots, so the roots are −1 and 5.
Vieta (a = 1): x₁ + x₂ = −b → b = −(−1 + 5).
b = −4.

Why not the others:
- **C:** Vieta: the roots ADD to −b, so b = −(−1 + 5).
- **D:** b comes from the SUM of the roots, not the product.
- **B:** That is c (the product of the roots).

> The solution set of x² + bx + c < 0 is the interval between the roots. So its ends ARE the roots: Vieta gives b = −(sum) and c = product.$q$, 4, $q$csca-prep · M1.4.t012$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $x^2 + bx + c < 0$ is $(-4, 6)$. What is c?$q$, $q$[{"key": "a", "text": "−2"}, {"key": "b", "text": "24"}, {"key": "c", "text": "2"}, {"key": "d", "text": "−24"}]$q$, 'd', $q$"< 0" holds between the roots, so the roots are −4 and 6.
Vieta (a = 1): x₁x₂ = c.
c = −4 × 6 = −24.

Why not the others:
- **B:** Vieta: with a = 1 the roots MULTIPLY to c, with no minus sign.
- **C:** That is the sum of the roots (= −b).
- **A:** That is b.

> The solution set of x² + bx + c < 0 is the interval between the roots. So its ends ARE the roots: Vieta gives b = −(sum) and c = product.$q$, 4, $q$csca-prep · M1.4.t012$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The equation $x^2 + kx + 16 = 0$ has two different real roots. What is the range of the real number k?$q$, $q$[{"key": "a", "text": "$(-\\infty, -8) \\cup (8, +\\infty)$"}, {"key": "b", "text": "$(-\\infty, -8] \\cup [8, +\\infty)$"}, {"key": "c", "text": "$(8, +\\infty)$"}, {"key": "d", "text": "$(-8, 8)$"}]$q$, 'a', $q$Two different real roots ⟺ Δ = k² − 4 × 16 > 0.
k² > 64 → k < −8 or k > 8.
Range: $(-\infty, -8) \cup (8, +\infty)$.

Why not the others:
- **D:** That makes Δ < 0: NO real roots. Two roots need Δ > 0.
- **B:** At k = ±8, Δ = 0: only ONE (repeated) root.
- **C:** k² > 64 also holds for negative k below −8.

> Two different real roots ⟺ Δ > 0; one repeated root ⟺ Δ = 0; no real roots ⟺ Δ < 0. For x² + kx + c: Δ = k² − 4c.$q$, 4, $q$csca-prep · M1.4.t013$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The equation $x^2 + kx + 1 = 0$ has exactly one (repeated) real root. What is k?$q$, $q$[{"key": "a", "text": "$k = \\pm 4$"}, {"key": "b", "text": "$k = \\pm 2$"}, {"key": "c", "text": "$k = 2$"}, {"key": "d", "text": "$k = 0$"}]$q$, 'b', $q$One repeated root ⟺ Δ = k² − 4 × 1 = 0.
k² = 4.
k = ±2.

Why not the others:
- **C:** k² = 4 also has the negative solution k = −2.
- **A:** Δ = 0 gives k² = 4, so k = ±2.
- **D:** Then Δ = −4 < 0: no real roots at all.

> Two different real roots ⟺ Δ > 0; one repeated root ⟺ Δ = 0; no real roots ⟺ Δ < 0. For x² + kx + c: Δ = k² − 4c.$q$, 4, $q$csca-prep · M1.4.t013$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $ax^2 + bx + c > 0$ is $(1, 2)$. What is the solution set of $cx^2 + bx + a > 0$?$q$, $q$[{"key": "a", "text": "$(1, 2)$"}, {"key": "b", "text": "$(\\frac{1}{2}, 1)$"}, {"key": "c", "text": "$(-1, -\\frac{1}{2})$"}, {"key": "d", "text": "$(-\\infty, \\frac{1}{2}) \\cup (1, +\\infty)$"}]$q$, 'b', $q$"> 0" only between 1 and 2 → a < 0; Vieta: b = −a × 3, c = a × 2.
cx² + bx + a = a(2x² − 3x + 1) > 0. Divide by a < 0 and FLIP: (1x − 1)(2x − 1) < 0.
Roots 1/1 and 1/2: the solution is $(\frac{1}{2}, 1)$.

Why not the others:
- **A:** Swapping a and c changes the roots to 1/1 and 1/2.
- **D:** a < 0, so dividing by a FLIPS the inequality: the answer lies between the new roots.
- **C:** Sign error: (1x − 1)(2x − 1) has roots +1/1 and +1/2.

> A solution set between two roots for "> 0" means a < 0. Vieta then writes b and c in terms of a; divide the new inequality by a < 0 and FLIP it.$q$, 4, $q$csca-prep · M1.4.t014$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The inequality $kx^2 - kx + 3 > 0$ holds for every real x. What is the range of the real number k?$q$, $q$[{"key": "a", "text": "$(-\\infty, 0) \\cup (12, +\\infty)$"}, {"key": "b", "text": "$[0, 12]$"}, {"key": "c", "text": "$(0, 12)$"}, {"key": "d", "text": "$[0, 12)$"}]$q$, 'd', $q$k = 0: the inequality becomes 3 > 0, true for every x.
k ≠ 0: need k > 0 (opens upward) and Δ = k² − 4 × k × 3 < 0, so 0 < k < 12.
Together: $[0, 12)$.

Why not the others:
- **C:** k = 0 works too: then the inequality is 3 > 0, which is always true.
- **B:** At k = 12, Δ = 0: the parabola touches the axis, so "> 0" fails there.
- **A:** k < 0 opens the parabola DOWNWARD: it cannot stay above 0 for every x.

> "For every real x" with a parameter in front of x²: check the case where that coefficient is 0 separately. Otherwise the parabola must open upward with Δ < 0.$q$, 4, $q$csca-prep · M1.4.t015$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The inequality $kx^2 - 2kx + 3 > 0$ holds for every real x. What is the range of the real number k?$q$, $q$[{"key": "a", "text": "$(0, 3)$"}, {"key": "b", "text": "$[0, 3]$"}, {"key": "c", "text": "$[0, 12)$"}, {"key": "d", "text": "$[0, 3)$"}]$q$, 'd', $q$k = 0: the inequality becomes 3 > 0, true for every x.
k ≠ 0: need k > 0 and Δ = 4k² − 4 × k × 3 < 0, so 0 < k < 3.
Together: $[0, 3)$.

Why not the others:
- **A:** k = 0 works too: then the inequality is 3 > 0, which is always true.
- **B:** At k = 3, Δ = 0: the parabola touches the axis, so "> 0" fails there.
- **C:** Here Δ = (2k)² − 4k × 3 = 4k² − 4kc: the bound is k < 3.

> "For every real x" with a parameter in front of x²: check the case where that coefficient is 0 separately. Otherwise the parabola must open upward with Δ < 0.$q$, 4, $q$csca-prep · M1.4.t015$q$);
select pg_temp.addq('csca_math', 1, 4, $q$If $x_1 < x_2$ are the roots of $x^2 + bx + c = 0$, then $x^2 + bx + c < 0$ exactly when:$q$, $q$[{"key": "a", "text": "$x < x_1$ or $x > x_2$"}, {"key": "b", "text": "$x_1 \\le x \\le x_2$"}, {"key": "c", "text": "$x_1 < x < x_2$"}, {"key": "d", "text": "for every real $x$"}]$q$, 'c', $q$The x² coefficient is +1, so the parabola opens upward (a valley).
A valley dips below the axis only between where it crosses.
Strict '<' excludes the crossing points.

Why not the others:
- **A:** Outside the roots an upward parabola is ABOVE the axis (> 0).
- **B:** At the roots y = 0, which is not < 0.
- **D:** It crosses the axis, so it cannot be negative everywhere.$q$, 4, $q$csca-prep · M1.4.q001$q$);
select pg_temp.addq('csca_math', 1, 4, $q$When both sides of an inequality are multiplied by a negative number, the inequality sign must be:$q$, $q$[{"key": "a", "text": "replaced by '='"}, {"key": "b", "text": "reversed"}, {"key": "c", "text": "removed"}, {"key": "d", "text": "kept the same"}]$q$, 'b', $q$Multiplying by a negative number mirrors the number line.
Bigger numbers become smaller and smaller become bigger.
So '<' becomes '>' and '≤' becomes '≥'.

Why not the others:
- **D:** −1 < 2 but 1 > −2: multiplying by a negative swaps the order.
- **A:** The two sides do not become equal.
- **C:** The inequality still exists, it just points the other way.$q$, 4, $q$csca-prep · M1.4.q002$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $x^2 + 1 > 0$ is:$q$, $q$[{"key": "a", "text": "$(-1, 1)$"}, {"key": "b", "text": "$\\mathbb{R}$ (all real numbers)"}, {"key": "c", "text": "$(-\\infty, -1) \\cup (1, +\\infty)$"}, {"key": "d", "text": "$\\varnothing$ (no solution)"}]$q$, 'b', $q$Δ = 0 − 4 = −4 < 0: no real roots.
An upward parabola with no roots floats above the axis.
So it is positive for every real $x$.

Why not the others:
- **D:** x² ≥ 0, so x² + 1 ≥ 1 > 0 for every x.
- **A:** Even outside (−1, 1) it is positive — there is no restriction.
- **C:** x² + 1 has no real roots, so there are no ±1 boundaries.$q$, 4, $q$csca-prep · M1.4.q003$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $(x - 2)^2 \le 0$ is:$q$, $q$[{"key": "a", "text": "$\\varnothing$"}, {"key": "b", "text": "$\\mathbb{R}$"}, {"key": "c", "text": "$\\{2\\}$"}, {"key": "d", "text": "$(-\\infty, 2]$"}]$q$, 'c', $q$A square is always ≥ 0.
'≤ 0' can only hold where the square equals 0.
(x − 2)² = 0 only at x = 2.

Why not the others:
- **A:** x = 2 gives 0 ≤ 0, which is true.
- **B:** A square is never negative, so only the point where it equals 0 works.
- **D:** For x < 2 the square is positive, not ≤ 0.$q$, 4, $q$csca-prep · M1.4.q004$q$);
select pg_temp.addq('csca_math', 1, 4, $q$If $a > 0$ and $\Delta = b^2 - 4ac < 0$, then $ax^2 + bx + c$ is:$q$, $q$[{"key": "a", "text": "positive for every real $x$"}, {"key": "b", "text": "zero at exactly one point"}, {"key": "c", "text": "negative for every real $x$"}, {"key": "d", "text": "positive only between its roots"}]$q$, 'a', $q$Δ < 0 means the parabola never meets the x-axis.
a > 0 means it opens upward, so it sits entirely above the axis.
Therefore it is positive for every x.

Why not the others:
- **C:** That happens when a < 0 and Δ < 0.
- **B:** That is the case Δ = 0.
- **D:** With Δ < 0 there are no real roots at all.$q$, 4, $q$csca-prep · M1.4.q005$q$);
select pg_temp.addq('csca_math', 1, 4, $q$The solution set of $-x^2 + 4 > 0$ is:$q$, $q$[{"key": "a", "text": "$[-2, 2]$"}, {"key": "b", "text": "$(-\\infty, -2) \\cup (2, +\\infty)$"}, {"key": "c", "text": "$(-4, 4)$"}, {"key": "d", "text": "$(-2, 2)$"}]$q$, 'd', $q$4 − x² > 0 ⇔ x² < 4.
x² < 4 ⇔ −2 < x < 2.
Or: the downward parabola is above the axis between its roots ±2.

Why not the others:
- **B:** This is where 4 − x² < 0 (outside the roots).
- **A:** Strict '>' excludes x = ±2.
- **C:** The roots of 4 − x² are ±2, not ±4.$q$, 4, $q$csca-prep · M1.4.q006$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Which statement about quadratic inequalities is true?$q$, $q$[{"key": "a", "text": "The solution set of $x^2 - 4 < 0$ is $(-\\infty, -2) \\cup (2, +\\infty)$."}, {"key": "b", "text": "$x^2 + x + 1 > 0$ has no solution."}, {"key": "c", "text": "$(x - 1)(x + 2) < 0$ has solution set $(-1, 2)$."}, {"key": "d", "text": "The solution set of $x^2 + 2 < 0$ is $\\varnothing$."}]$q$, 'd', $q$- **A** (false): That is where x² − 4 > 0.
- **B** (false): Δ = 1 − 4 < 0 and a > 0, so it is positive for EVERY x.
- **C** (false): The roots are 1 and −2, so the set is (−2, 1).
- **D** (true): x² + 2 ≥ 2 for every x.$q$, 4, $q$csca-prep · M1.4.sp001$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Which of the following statements is incorrect?$q$, $q$[{"key": "a", "text": "$x(x - 3) > 0$ has solution set $(-\\infty, 0) \\cup (3, +\\infty)$."}, {"key": "b", "text": "The solution set of $x^2 + 2 < 0$ is $\\varnothing$."}, {"key": "c", "text": "If $x^2 + bx + c < 0$ has solution set $(1, 3)$, then $b = -4$."}, {"key": "d", "text": "The solution set of $x^2 - 5x + 6 \\le 0$ is $(2, 3)$."}]$q$, 'd', $q$- **A** (true): Upward parabola, positive outside the roots 0 and 3.
- **B** (true): x² + 2 ≥ 2 for every x.
- **C** (true): Roots 1 and 3: sum 4 = −b, so b = −4.
- **D** (false): '≤' includes the roots: [2, 3].$q$, 4, $q$csca-prep · M1.4.sp001$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Which statement about interval notation is correct?$q$, $q$[{"key": "a", "text": "$(2, 5)$ includes 2."}, {"key": "b", "text": "$x < 1$ or $x > 4$ is written $(1, 4)$."}, {"key": "c", "text": "$(3, 3)$ contains the number 3."}, {"key": "d", "text": "$(-\\infty, 3]$ means $x \\le 3$."}]$q$, 'd', $q$- **A** (false): Round brackets exclude the endpoints.
- **B** (false): (1, 4) is BETWEEN 1 and 4; 'or' outside needs (−∞, 1) ∪ (4, +∞).
- **C** (false): It is empty: no x satisfies 3 < x < 3.
- **D** (true): Infinity always takes a round bracket; 3 is included.$q$, 4, $q$csca-prep · M1.4.sp002$q$);
select pg_temp.addq('csca_math', 1, 4, $q$Which statement about interval notation is incorrect?$q$, $q$[{"key": "a", "text": "$(-\\infty, 1) \\cup (4, +\\infty)$ means $x < 1$ or $x > 4$."}, {"key": "b", "text": "$(-\\infty, 3]$ means $x \\le 3$."}, {"key": "c", "text": "$[2, 5]$ includes both 2 and 5."}, {"key": "d", "text": "$(3, 3)$ contains the number 3."}]$q$, 'd', $q$- **A** (true): ∪ joins the two pieces.
- **B** (true): Infinity always takes a round bracket; 3 is included.
- **C** (true): Square brackets include the endpoints.
- **D** (false): It is empty: no x satisfies 3 < x < 3.$q$, 4, $q$csca-prep · M1.4.sp002$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Write 315° in radians.$q$, $q$[{"key": "a", "text": "$\\frac{7\\pi}{2}$"}, {"key": "b", "text": "$\\frac{7\\pi}{4}$"}, {"key": "c", "text": "$\\frac{4\\pi}{7}$"}, {"key": "d", "text": "$\\frac{7\\pi}{8}$"}]$q$, 'b', $q$Degrees → radians: multiply by π/180.
315 × π/180: cancel 315/180 = $\frac{7}{4}$.
315° = $\frac{7\pi}{4}$ rad.

Why not the others:
- **C:** The fraction is upside down: 315° × π/180 = $\frac{7\pi}{4}$.
- **D:** Use 180° = π, not 360° = π.
- **A:** Use 180° = π, not 90° = π.

> 180° = π rad: × π/180 to radians, × 180/π (π → 180°) back to degrees.$q$, 1, $q$csca-prep · M2.7.t001$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Write $\frac{\pi}{3}$ rad in degrees.$q$, $q$[{"key": "a", "text": "$60^{\\circ}$"}, {"key": "b", "text": "$120^{\\circ}$"}, {"key": "c", "text": "$540^{\\circ}$"}, {"key": "d", "text": "$30^{\\circ}$"}]$q$, 'a', $q$Radians → degrees: replace π by 180° (multiply by 180/π).
$\frac{\pi}{3}$ × 180/π.
= $60^{\circ}$.

Why not the others:
- **C:** The fraction is read upside down: replace π by 180° in $\frac{\pi}{3}$.
- **D:** Replace π by 180°, not by 90°.
- **B:** Replace π by 180°, not by 360°.

> 180° = π rad: × π/180 to radians, × 180/π (π → 180°) back to degrees.$q$, 1, $q$csca-prep · M2.7.t001$q$);
select pg_temp.addq('csca_math', 2, 7, $q$How many degrees is 30′ (minutes)?$q$, $q$[{"key": "a", "text": "$\\frac{1}{2}$"}, {"key": "b", "text": "$\\frac{3}{10}$"}, {"key": "c", "text": "$\\frac{1}{120}$"}, {"key": "d", "text": "2"}]$q$, 'a', $q$1° = 60′, so 1′ = 1/60°.
30′ = 30/60 degrees.
= $\frac{1}{2}$ degrees.

Why not the others:
- **B:** A minute is 1/60 of a degree, not 1/100.
- **C:** 1/3600 of a degree is a SECOND; a minute is 1/60.
- **D:** Upside down: degrees = minutes ÷ 60.

> 1° = 60′ and 1′ = 60″: divide by 60 to go one unit up.$q$, 1, $q$csca-prep · M2.7.t002$q$);
select pg_temp.addq('csca_math', 2, 7, $q$How many minutes (′) is 30″ (seconds)?$q$, $q$[{"key": "a", "text": "$\\frac{1}{120}$"}, {"key": "b", "text": "2"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$\\frac{3}{10}$"}]$q$, 'c', $q$1′ = 60″, so 1″ = 1/60′.
30″ = 30/60 minutes.
= $\frac{1}{2}$ minutes.

Why not the others:
- **D:** A second is 1/60 of a minute, not 1/100.
- **A:** Dividing by 3600 gives DEGREES; for minutes divide by 60.
- **B:** Upside down: minutes = seconds ÷ 60.

> 1° = 60′ and 1′ = 60″: divide by 60 to go one unit up.$q$, 1, $q$csca-prep · M2.7.t002$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Write 120′ (minutes) in radians.$q$, $q$[{"key": "a", "text": "2"}, {"key": "b", "text": "$\\frac{2\\pi}{3}$"}, {"key": "c", "text": "$\\frac{\\pi}{150}$"}, {"key": "d", "text": "$\\frac{\\pi}{90}$"}]$q$, 'd', $q$120′ = 120/60 = 2°.
2° × π/180.
= $\frac{\pi}{90}$ rad.

Why not the others:
- **B:** First change minutes to degrees: 120′ = 2°.
- **A:** That is in DEGREES; multiply by π/180 to get radians.
- **C:** A minute is 1/60 of a degree, not 1/100.

> 1° = 60′ and 1′ = 60″: divide by 60 to go one unit up.$q$, 1, $q$csca-prep · M2.7.t002$q$);
select pg_temp.addq('csca_math', 2, 7, $q$A circle has radius 6 cm. How long is the arc cut off by a centre angle of 180°?$q$, $q$[{"key": "a", "text": "1080 cm"}, {"key": "b", "text": "$12\\pi$ cm"}, {"key": "c", "text": "$6\\pi$ cm"}, {"key": "d", "text": "$\\pi$ cm"}]$q$, 'c', $q$180° = 180 × π/180 = $\pi$ rad.
s = rθ = 6 × $\pi$.
= $6\pi$ cm.

Why not the others:
- **A:** θ must be in radians: 180° = $\pi$.
- **D:** Multiply by the radius: s = rθ.
- **B:** That is the whole circle; the arc is only the 180° part of it.

> s = rθ with θ in radians: change degrees with × π/180 first.$q$, 1, $q$csca-prep · M2.7.t003$q$);
select pg_temp.addq('csca_math', 2, 7, $q$An arc of length $\frac{3\pi}{2}$ cm has a centre angle of $\frac{\pi}{2}$ rad. What is the radius?$q$, $q$[{"key": "a", "text": "$\\frac{\\pi}{60}$ cm"}, {"key": "b", "text": "6 cm"}, {"key": "c", "text": "3 cm"}, {"key": "d", "text": "$\\frac{3}{4}$ cm"}]$q$, 'c', $q$s = rθ, so r = s ÷ θ.
r = $\frac{3\pi}{2}$ ÷ $\frac{\pi}{2}$.
= 3 cm.

Why not the others:
- **D:** That treats the arc as the whole circle (2πr). Only the part θ is used: r = s ÷ θ.
- **A:** θ must be in radians ($\frac{\pi}{2}$), not degrees.
- **B:** s = rθ, so r = s ÷ θ.

> s = rθ with θ in radians: change degrees with × π/180 first.$q$, 1, $q$csca-prep · M2.7.t003$q$);
select pg_temp.addq('csca_math', 2, 7, $q$An arc of length $3\pi$ cm lies on a circle of radius 4 cm. What is its centre angle in radians?$q$, $q$[{"key": "a", "text": "$12\\pi$"}, {"key": "b", "text": "$\\frac{3\\pi}{4}$"}, {"key": "c", "text": "$\\frac{3}{8}$"}, {"key": "d", "text": "135"}]$q$, 'b', $q$s = rθ, so θ = s ÷ r.
θ = $3\pi$ ÷ 4.
= $\frac{3\pi}{4}$ rad.

Why not the others:
- **D:** That is the angle in DEGREES; the question asks for radians.
- **C:** That is the fraction of a full turn, not the angle in radians.
- **A:** θ = s ÷ r, not s × r.

> s = rθ with θ in radians: change degrees with × π/180 first.$q$, 1, $q$csca-prep · M2.7.t003$q$);
select pg_temp.addq('csca_math', 2, 7, $q$A sector of a circle of radius 6 cm has a centre angle of 90°. What is its area?$q$, $q$[{"key": "a", "text": "$\\frac{3\\pi}{2}$ cm²"}, {"key": "b", "text": "1620 cm²"}, {"key": "c", "text": "$18\\pi$ cm²"}, {"key": "d", "text": "$9\\pi$ cm²"}]$q$, 'd', $q$90° = $\frac{\pi}{2}$ rad.
S = ½r²θ = ½ × 6² × $\frac{\pi}{2}$.
= $9\pi$ cm².

Why not the others:
- **C:** Forgot the ½: S = ½r²θ.
- **A:** Square the radius: S = ½r²θ.
- **B:** θ must be in radians: 90° = $\frac{\pi}{2}$.

> Sector area S = ½r²θ with θ in radians (the full disc, θ = 2π, gives πr²).$q$, 1, $q$csca-prep · M2.7.t004$q$);
select pg_temp.addq('csca_math', 2, 7, $q$A sector of a circle of radius 2 cm has area $\frac{2\pi}{3}$ cm². What is its centre angle in radians?$q$, $q$[{"key": "a", "text": "60"}, {"key": "b", "text": "$\\frac{\\pi}{3}$"}, {"key": "c", "text": "$\\frac{\\pi}{6}$"}, {"key": "d", "text": "$\\frac{2\\pi}{3}$"}]$q$, 'b', $q$S = ½r²θ, so θ = 2S ÷ r².
θ = 2 × $\frac{2\pi}{3}$ ÷ 4.
= $\frac{\pi}{3}$ rad.

Why not the others:
- **C:** Forgot the ½: θ = 2S ÷ r².
- **D:** Square the radius: θ = 2S ÷ r².
- **A:** That is the angle in DEGREES; the question asks for radians.

> Sector area S = ½r²θ with θ in radians (the full disc, θ = 2π, gives πr²).$q$, 1, $q$csca-prep · M2.7.t004$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The end side of angle α passes through P(−4, 3). Find $\sin\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{3}{5}$"}, {"key": "b", "text": "$-\\frac{4}{5}$"}, {"key": "c", "text": "$\\frac{3}{7}$"}, {"key": "d", "text": "$-\\frac{3}{5}$"}]$q$, 'a', $q$r = √(x² + y²) = √(16 + 9) = 5.
sin α = y ÷ r = 3/5.
$\sin\alpha = \frac{3}{5}$.

Why not the others:
- **B:** That is cos α (across ÷ r). sin α = y ÷ r.
- **C:** r is the DISTANCE OP = √(x² + y²) = 5, not |x| + |y|.
- **D:** Keep the sign of y: P is at y = 3.

> From a point P(x, y): r = √(x² + y²) > 0, sin = y/r, cos = x/r, tan = y/x — the signs come from x and y.$q$, 1, $q$csca-prep · M2.7.t005$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The end side of angle α passes through P(−6, −8). Find $\tan\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{3}{4}$"}, {"key": "b", "text": "$-\\frac{4}{5}$"}, {"key": "c", "text": "$-\\frac{4}{3}$"}, {"key": "d", "text": "$\\frac{4}{3}$"}]$q$, 'd', $q$tan α = y ÷ x.
tan α = −8 ÷ (−6).
$\tan\alpha = \frac{4}{3}$.

Why not the others:
- **A:** Upside down: tan α = y ÷ x.
- **B:** That is sin α. tan α = y ÷ x (no r).
- **C:** Keep both signs: y ÷ x = −8 ÷ (−6).

> From a point P(x, y): r = √(x² + y²) > 0, sin = y/r, cos = x/r, tan = y/x — the signs come from x and y.$q$, 1, $q$csca-prep · M2.7.t005$q$);
select pg_temp.addq('csca_math', 2, 7, $q$P(3, 4) is on the end side of angle α. How far is P from the origin (r)?$q$, $q$[{"key": "a", "text": "7"}, {"key": "b", "text": "5"}, {"key": "c", "text": "25"}, {"key": "d", "text": "1"}]$q$, 'b', $q$r = √(x² + y²).
r = √(9 + 16) = √25.
r = 5.

Why not the others:
- **A:** r is the straight-line distance: √(x² + y²), not |x| + |y|.
- **C:** That is r²; take the square root.
- **D:** r is not the difference of the coordinates: r = √(x² + y²).

> From a point P(x, y): r = √(x² + y²) > 0, sin = y/r, cos = x/r, tan = y/x — the signs come from x and y.$q$, 1, $q$csca-prep · M2.7.t005$q$);
select pg_temp.addq('csca_math', 2, 7, $q$$\alpha \in \left(\pi, \frac{3\pi}{2}\right)$ and $\sin\alpha = -\frac{3}{5}$. Find $\cos\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{3}{4}$"}, {"key": "b", "text": "$-\\frac{4}{5}$"}, {"key": "c", "text": "$\\frac{2}{5}$"}, {"key": "d", "text": "$\\frac{4}{5}$"}]$q$, 'b', $q$|cos α| = √(1 − sin²α) = √(1 − $\frac{9}{25}$) = $\frac{4}{5}$.
α is in quadrant 3; cos is positive only in quadrants I and IV.
$\cos\alpha = -\frac{4}{5}$.

Why not the others:
- **D:** Wrong sign: cos is positive only in quadrants I and IV.
- **C:** Square first: cos²α = 1 − sin²α.
- **A:** That is tan α.

> Size from the right triangle, sign from the quadrant: I all +, II sin +, III tan +, IV cos +.$q$, 1, $q$csca-prep · M2.7.t006$q$);
select pg_temp.addq('csca_math', 2, 7, $q$$\alpha \in \left(\pi, \frac{3\pi}{2}\right)$ and $\cos\alpha = -\frac{4}{5}$. Find $\tan\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{4}{3}$"}, {"key": "b", "text": "$-\\frac{3}{4}$"}, {"key": "c", "text": "$-\\frac{3}{5}$"}, {"key": "d", "text": "$\\frac{3}{4}$"}]$q$, 'd', $q$|sin α| = √(1 − cos²α) = $\frac{3}{5}$; α is in quadrant 3, where sin has the sign of y.
sin α = $-\frac{3}{5}$.
$\tan\alpha = \frac{\sin\alpha}{\cos\alpha} = \frac{3}{4}$.

Why not the others:
- **B:** Wrong sign: tan is positive only in quadrants I and III.
- **A:** Upside down: tan α = sin α ÷ cos α.
- **C:** That is sin α; divide it by cos α.

> Size from the right triangle, sign from the quadrant: I all +, II sin +, III tan +, IV cos +.$q$, 1, $q$csca-prep · M2.7.t006$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Find $\sin \frac{\pi}{6}$.$q$, $q$[{"key": "a", "text": "$-\\frac{1}{2}$"}, {"key": "b", "text": "2"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$\\frac{\\sqrt{3}}{2}$"}]$q$, 'c', $q$$\frac{\pi}{6}$ = 30°.
From the table: sin 30° = $\frac{1}{2}$.
$\sin \frac{\pi}{6} = \frac{1}{2}$.

Why not the others:
- **D:** That is cos $\frac{\pi}{6}$.
- **B:** Upside down.
- **A:** Wrong sign.

> π/6 = 30°, π/4 = 45°, π/3 = 60°, π/2 = 90°, π = 180°: then use the special-angle table.$q$, 1, $q$csca-prep · M2.7.t007$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Find $\cos \frac{\pi}{3}$.$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "b", "text": "$-\\frac{1}{2}$"}, {"key": "c", "text": "0"}, {"key": "d", "text": "$\\frac{1}{2}$"}]$q$, 'd', $q$$\frac{\pi}{3}$ = 60°.
From the table: cos 60° = $\frac{1}{2}$.
$\cos \frac{\pi}{3} = \frac{1}{2}$.

Why not the others:
- **A:** That is sin $\frac{\pi}{3}$; cos runs the other way.
- **B:** Wrong sign.
- **C:** That is the cosine of a different angle.

> π/6 = 30°, π/4 = 45°, π/3 = 60°, π/2 = 90°, π = 180°: then use the special-angle table.$q$, 1, $q$csca-prep · M2.7.t007$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Find $\tan \frac{\pi}{3}$.$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "b", "text": "$\\sqrt{3}$"}, {"key": "c", "text": "$\\frac{\\sqrt{3}}{3}$"}, {"key": "d", "text": "$\\frac{1}{2}$"}]$q$, 'b', $q$$\frac{\pi}{3}$ = 60°.
tan = sin ÷ cos = $\frac{\sqrt{3}}{2}$ ÷ $\frac{1}{2}$.
$\tan \frac{\pi}{3} = \sqrt{3}$.

Why not the others:
- **C:** Upside down: that is cot.
- **A:** That is sin; tan = sin ÷ cos.
- **D:** That is cos; tan = sin ÷ cos.

> π/6 = 30°, π/4 = 45°, π/3 = 60°, π/2 = 90°, π = 180°: then use the special-angle table.$q$, 1, $q$csca-prep · M2.7.t007$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Evaluate $\left(\sin \frac{\pi}{6} + \cos \frac{\pi}{3}\right)\tan \frac{\pi}{4}$.$q$, $q$[{"key": "a", "text": "2"}, {"key": "b", "text": "0"}, {"key": "c", "text": "1"}, {"key": "d", "text": "$\\frac{1}{2}$"}]$q$, 'c', $q$sin $\frac{\pi}{6}$ = $\frac{1}{2}$, cos $\frac{\pi}{3}$ = $\frac{1}{2}$, tan $\frac{\pi}{4}$ = 1.
Bracket: $\frac{1}{2}$ + $\frac{1}{2}$ = 1.
× 1 = 1.

Why not the others:
- **D:** Both terms in the bracket count: sin $\frac{\pi}{6}$ + cos $\frac{\pi}{3}$ = 1.
- **A:** The bracket is MULTIPLIED by the tangent.

> Swap each special angle for its exact value first, then do the arithmetic.$q$, 4, $q$csca-prep · M2.7.t101$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The point P(2, y) lies on the end side of angle α and $\tan\alpha = 2$. Then y =$q$, $q$[{"key": "a", "text": "1"}, {"key": "b", "text": "2"}, {"key": "c", "text": "−4"}, {"key": "d", "text": "4"}]$q$, 'd', $q$tan α = y ÷ x.
y = x · tan α = (2) × (2).
y = 4.

Why not the others:
- **A:** Upside down: tan α = y ÷ x, so y = x · tan α.
- **B:** Multiply by x = 2: y = x · tan α.
- **C:** Keep the signs: y = (2) × (2).

> tan α = y/x for any point on the end side: one coordinate and tan α give the other.$q$, 4, $q$csca-prep · M2.7.t102$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The point P(x, −1) lies on the end side of angle α and $\tan\alpha = \frac{1}{2}$. Then x =$q$, $q$[{"key": "a", "text": "$\\frac{1}{2}$"}, {"key": "b", "text": "$-\\frac{1}{2}$"}, {"key": "c", "text": "−2"}, {"key": "d", "text": "2"}]$q$, 'c', $q$tan α = y ÷ x, so x = y ÷ tan α.
x = (−1) ÷ ($\frac{1}{2}$).
x = −2.

Why not the others:
- **B:** tan α = y ÷ x, so x = y ÷ tan α (not ×).
- **D:** Use y = −1: x = y ÷ tan α.
- **A:** Divide by tan α (not ×) and keep the signs: x = (−1) ÷ ($\frac{1}{2}$).

> tan α = y/x for any point on the end side: one coordinate and tan α give the other.$q$, 4, $q$csca-prep · M2.7.t102$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The end side of angle α passes through P(12, −5). Find $\sin\alpha - \cos\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{17}{13}$"}, {"key": "b", "text": "$-\\frac{17}{13}$"}, {"key": "c", "text": "$\\frac{7}{13}$"}, {"key": "d", "text": "$-\\frac{7}{13}$"}]$q$, 'b', $q$r = √(144 + 25) = 13.
sin α = $-\frac{5}{13}$, cos α = $\frac{12}{13}$.
sin α − cos α = $-\frac{17}{13}$.

Why not the others:
- **C:** That is sin α + cos α. Here it is MINUS cos α = minus ($\frac{12}{13}$).
- **A:** Order swapped: that is cos α − sin α.
- **D:** Keep the signs of x and y: sin α = $-\frac{5}{13}$, cos α = $\frac{12}{13}$.

> r = √(x² + y²) is always positive; the signs of sin and cos come from y and x.$q$, 4, $q$csca-prep · M2.7.t103$q$);
select pg_temp.addq('csca_math', 2, 7, $q$The end side of angle α passes through P(12, 5). Find $\sin\alpha + \cos\alpha$.$q$, $q$[{"key": "a", "text": "17"}, {"key": "b", "text": "$-\\frac{7}{13}$"}, {"key": "c", "text": "$\\frac{17}{13}$"}, {"key": "d", "text": "1"}]$q$, 'c', $q$r = √(144 + 25) = 13.
sin α = $\frac{5}{13}$, cos α = $\frac{12}{13}$.
sin α + cos α = $\frac{17}{13}$.

Why not the others:
- **B:** That is sin α − cos α.
- **D:** r = √(x² + y²) = 13, not |x| + |y|.
- **A:** Divide by r: sin α = y/r and cos α = x/r with r = 13.

> r = √(x² + y²) is always positive; the signs of sin and cos come from y and x.$q$, 4, $q$csca-prep · M2.7.t103$q$);
select pg_temp.addq('csca_math', 2, 7, $q$In which quadrant is $\sin\alpha > 0$ and $\cos\alpha < 0$?$q$, $q$[{"key": "a", "text": "III"}, {"key": "b", "text": "I"}, {"key": "c", "text": "IV"}, {"key": "d", "text": "II"}]$q$, 'd', $q$sin has the sign of y: positive above the x-axis (I, II).
cos has the sign of x: negative left of the y-axis (II, III).
Both together: quadrant II.

Why not the others:
- **B:** In I both are positive.
- **A:** In III both are negative.
- **C:** In IV sin < 0 and cos > 0.$q$, 1, $q$csca-prep · M2.7.q001$q$);
select pg_temp.addq('csca_math', 2, 7, $q$1 radian is about how many degrees?$q$, $q$[{"key": "a", "text": "60°"}, {"key": "b", "text": "3.14°"}, {"key": "c", "text": "57.3°"}, {"key": "d", "text": "180°"}]$q$, 'c', $q$π rad = 180°.
1 rad = 180°/π ≈ 180 ÷ 3.14.
≈ 57.3° — a little less than 60°.

Why not the others:
- **D:** 180° is π radians, not 1.
- **B:** 3.14 is π itself.
- **A:** 60° is π/3 ≈ 1.05 rad.$q$, 1, $q$csca-prep · M2.7.q002$q$);
select pg_temp.addq('csca_math', 2, 7, $q$What is the sign of $\tan 200^\circ$?$q$, $q$[{"key": "a", "text": "it is undefined"}, {"key": "b", "text": "zero"}, {"key": "c", "text": "positive"}, {"key": "d", "text": "negative"}]$q$, 'c', $q$200° is between 180° and 270°: quadrant III.
There x < 0 and y < 0.
tan = y/x = (−)/(−) = positive.

Why not the others:
- **D:** 200° is in quadrant III, where sin and cos are BOTH negative: their quotient is positive.
- **B:** tan is 0 only at 0°, 180°, 360°.
- **A:** tan is undefined only at 90° and 270°.$q$, 1, $q$csca-prep · M2.7.q003$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Which angle has the same terminal side as 30°?$q$, $q$[{"key": "a", "text": "390°"}, {"key": "b", "text": "210°"}, {"key": "c", "text": "150°"}, {"key": "d", "text": "330°"}]$q$, 'a', $q$Adding a full turn (360°) brings you back to the same side.
30° + 360° = 390°.
So 390° has the same sin, cos and tan as 30°.

Why not the others:
- **C:** 150° = 180° − 30° is its mirror image across the y-axis (same sin, different cos).
- **D:** 330° = −30° is its mirror image across the x-axis.
- **B:** 210° = 180° + 30° points the opposite way.$q$, 1, $q$csca-prep · M2.7.q004$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Which of the following is correct?$q$, $q$[{"key": "a", "text": "$\\tan\\alpha = \\dfrac{y}{r}$ for a point P(x, y) on the end side."}, {"key": "b", "text": "If P(−3, 4) is on the end side of α, then $r = 1$."}, {"key": "c", "text": "On the unit circle the point at angle α is $(\\cos\\alpha, \\sin\\alpha)$."}, {"key": "d", "text": "In quadrant II, $\\cos\\alpha > 0$."}]$q$, 'c', $q$- **A** (false): tan α = y/x; y/r is sin α.
- **B** (false): r = √(9 + 16) = 5.
- **C** (true): r = 1, so x = cos α and y = sin α.
- **D** (false): x < 0 there, so cos α < 0.$q$, 1, $q$csca-prep · M2.7.sp001$q$);
select pg_temp.addq('csca_math', 2, 7, $q$Which statement is false?$q$, $q$[{"key": "a", "text": "$\\dfrac{5\\pi}{3} = 300^\\circ$"}, {"key": "b", "text": "On the unit circle the point at angle α is $(\\cos\\alpha, \\sin\\alpha)$."}, {"key": "c", "text": "$\\tan\\alpha = \\dfrac{y}{r}$ for a point P(x, y) on the end side."}, {"key": "d", "text": "An arc of angle π/3 on a circle of radius 6 has length 2π."}]$q$, 'c', $q$- **A** (true): 5 × 180°/3 = 300°.
- **B** (true): r = 1, so x = cos α and y = sin α.
- **C** (false): tan α = y/x; y/r is sin α.
- **D** (true): s = rθ = 6 × π/3.$q$, 1, $q$csca-prep · M2.7.sp001$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\sin\alpha = \frac{5}{13}$. Find $\cos\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{12}{13}$"}, {"key": "b", "text": "$\\frac{5}{12}$"}, {"key": "c", "text": "$\\frac{8}{13}$"}, {"key": "d", "text": "$\\frac{144}{169}$"}]$q$, 'a', $q$cos²α = 1 − sin²α = 1 − $\frac{25}{169}$ = $\frac{144}{169}$.
α is acute, so cos α > 0: take the positive root.
$\cos\alpha = \frac{12}{13}$.

Why not the others:
- **C:** Square first: cos²α = 1 − sin²α = 1 − $\frac{25}{169}$.
- **D:** That is cos²α; take the square root.
- **B:** That is tan α.

> sin²α + cos²α = 1: square the known one, subtract from 1, take the root (sign from the quadrant).$q$, 1, $q$csca-prep · M2.8.t001$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\cos\alpha = \frac{3}{5}$. Find $\sin\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{4}{5}$"}, {"key": "b", "text": "$\\frac{4}{3}$"}, {"key": "c", "text": "$\\frac{16}{25}$"}, {"key": "d", "text": "$\\frac{2}{5}$"}]$q$, 'a', $q$sin²α = 1 − cos²α = 1 − $\frac{9}{25}$ = $\frac{16}{25}$.
α is acute, so sin α > 0.
$\sin\alpha = \frac{4}{5}$.

Why not the others:
- **D:** Square first: sin²α = 1 − cos²α = 1 − $\frac{9}{25}$.
- **C:** That is sin²α; take the square root.
- **B:** That is tan α (sin ÷ cos).

> sin²α + cos²α = 1: square the known one, subtract from 1, take the root (sign from the quadrant).$q$, 1, $q$csca-prep · M2.8.t001$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\tan\alpha = \frac{8}{15}$. Find $\sec\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{289}{225}$"}, {"key": "b", "text": "$\\frac{17}{15}$"}, {"key": "c", "text": "$\\frac{23}{15}$"}, {"key": "d", "text": "$\\frac{17}{8}$"}]$q$, 'b', $q$sec²α = 1 + tan²α = 1 + $\frac{64}{225}$ = $\frac{289}{225}$.
α is acute, so sec α > 0.
$\sec\alpha = \frac{17}{15}$.

Why not the others:
- **C:** 1 + tan²α = sec²α: square tan α first.
- **A:** That is sec²α; take the square root.
- **D:** That is cosec α (hyp ÷ opp); sec α = hyp ÷ adj.

> 1 + tan²α = sec²α (the tutor's sec²θ − tan²θ = 1).$q$, 1, $q$csca-prep · M2.8.t002$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\sec\alpha = \frac{13}{5}$. Find $\tan\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{5}{13}$"}, {"key": "b", "text": "$\\frac{12}{5}$"}, {"key": "c", "text": "$\\frac{5}{12}$"}, {"key": "d", "text": "$\\frac{144}{25}$"}]$q$, 'b', $q$tan²α = sec²α − 1 = $\frac{169}{25}$ − 1 = $\frac{144}{25}$.
α is acute, so tan α > 0.
$\tan\alpha = \frac{12}{5}$.

Why not the others:
- **A:** That is cos α (1 ÷ sec α). tan α = √(sec²α − 1).
- **D:** That is tan²α; take the square root.
- **C:** Upside down: that is cot α.

> 1 + tan²α = sec²α (the tutor's sec²θ − tan²θ = 1).$q$, 1, $q$csca-prep · M2.8.t002$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{4}{5}$ and $\cos\alpha = -\frac{3}{5}$. Find $\tan\alpha$.$q$, $q$[{"key": "a", "text": "$-\\frac{12}{25}$"}, {"key": "b", "text": "$-\\frac{3}{4}$"}, {"key": "c", "text": "$\\frac{4}{3}$"}, {"key": "d", "text": "$-\\frac{4}{3}$"}]$q$, 'd', $q$tan α = sin α ÷ cos α.
= $\frac{4}{5}$ ÷ $-\frac{3}{5}$ — the r's cancel.
$\tan\alpha = -\frac{4}{3}$.

Why not the others:
- **B:** Upside down: tan α = sin α ÷ cos α.
- **A:** Divide, don't multiply: tan α = sin α ÷ cos α.
- **C:** Keep both signs: ($\frac{4}{5}$) ÷ ($-\frac{3}{5}$).

> tan α = sin α ÷ cos α; its sign is + when sin and cos have the same sign.$q$, 1, $q$csca-prep · M2.8.t003$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = -\frac{3}{4}$ and $\cos\alpha = -\frac{4}{5}$. Find $\sin\alpha$.$q$, $q$[{"key": "a", "text": "$-\\frac{4}{5}$"}, {"key": "b", "text": "$\\frac{15}{16}$"}, {"key": "c", "text": "$-\\frac{3}{5}$"}, {"key": "d", "text": "$\\frac{3}{5}$"}]$q$, 'd', $q$tan α = sin α ÷ cos α, so sin α = tan α × cos α.
= ($-\frac{3}{4}$) × ($-\frac{4}{5}$).
$\sin\alpha = \frac{3}{5}$.

Why not the others:
- **B:** sin α = tan α × cos α, not ÷.
- **A:** That is cos α itself.
- **C:** Keep the signs: ($-\frac{3}{4}$) × ($-\frac{4}{5}$).

> tan α = sin α ÷ cos α; its sign is + when sin and cos have the same sign.$q$, 1, $q$csca-prep · M2.8.t003$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = 5$. Find $\dfrac{\sin\alpha + \cos\alpha}{\sin\alpha - \cos\alpha}$.$q$, $q$[{"key": "a", "text": "$\\frac{2}{3}$"}, {"key": "b", "text": "5"}, {"key": "c", "text": "$\\frac{3}{2}$"}, {"key": "d", "text": "$\\frac{6}{5}$"}]$q$, 'c', $q$Divide top and bottom by cos α: sin α/cos α = tan α, cos α/cos α = 1.
The fraction becomes (tan α + 1) ÷ (tan α − 1) = (5 + 1) ÷ (5 − 1).
= $\frac{3}{2}$.

Why not the others:
- **A:** Upside down: the top is sin α + cos α → tan α + 1.
- **D:** Divide EVERY term by cos α: the bottom becomes tan α − 1.
- **B:** Divide top and bottom by cos α; the answer is (tan α + 1)/(tan α − 1).

> A fraction with sin and cos in every term: divide top and bottom by cos α to get only tan α.$q$, 1, $q$csca-prep · M2.8.t004$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = -2$. Find $\dfrac{\cos\alpha - \sin\alpha}{\cos\alpha + \sin\alpha}$.$q$, $q$[{"key": "a", "text": "$-\\frac{1}{3}$"}, {"key": "b", "text": "$-\\frac{3}{2}$"}, {"key": "c", "text": "3"}, {"key": "d", "text": "−3"}]$q$, 'd', $q$Divide top and bottom by cos α.
The fraction becomes (1 − tan α) ÷ (1 + tan α) = $(1 + 2) \div (1 - 2)$.
= −3.

Why not the others:
- **A:** Upside down: the top is cos α − sin α → 1 − tan α.
- **B:** Divide EVERY term by cos α: the bottom becomes 1 + tan α.
- **C:** Keep the order: top 1 − tan α, bottom 1 + tan α.

> A fraction with sin and cos in every term: divide top and bottom by cos α to get only tan α.$q$, 1, $q$csca-prep · M2.8.t004$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Find $\sin 120^\circ$.$q$, $q$[{"key": "a", "text": "$\\frac{1}{2}$"}, {"key": "b", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "c", "text": "$-\\frac{\\sqrt{3}}{2}$"}, {"key": "d", "text": "$-\\frac{1}{2}$"}]$q$, 'b', $q$120° lies in quadrant 2 and makes 60° with the x-axis.
Size: sin 60° = $\frac{\sqrt{3}}{2}$.
Sign of sin in quadrant 2 → $\sin 120^\circ = \frac{\sqrt{3}}{2}$.

Why not the others:
- **C:** Wrong sign: sin is + in quadrants I and II, − in III and IV.
- **D:** That is cos 120°: π ± α keeps the name sin.
- **A:** The size is sin 60° = $\frac{\sqrt{3}}{2}$; cos is a different value.

> Reduce to the acute angle with the x-axis, then give the sign of the quadrant.$q$, 1, $q$csca-prep · M2.8.t005$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Find $\cos 120^\circ$.$q$, $q$[{"key": "a", "text": "$\\frac{1}{2}$"}, {"key": "b", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "c", "text": "$-\\frac{1}{2}$"}, {"key": "d", "text": "$-\\frac{\\sqrt{3}}{2}$"}]$q$, 'c', $q$120° lies in quadrant 2 and makes 60° with the x-axis.
Size: cos 60° = $\frac{1}{2}$.
Sign of cos in quadrant 2 → $\cos 120^\circ = -\frac{1}{2}$.

Why not the others:
- **A:** Wrong sign: cos is + in quadrants I and IV, − in II and III.
- **B:** That is sin 120°: π ± α keeps the name cos.
- **D:** The size is cos 60° = $\frac{1}{2}$; sin is a different value.

> Reduce to the acute angle with the x-axis, then give the sign of the quadrant.$q$, 1, $q$csca-prep · M2.8.t005$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Find $\tan 330^\circ$.$q$, $q$[{"key": "a", "text": "$-\\frac{\\sqrt{3}}{3}$"}, {"key": "b", "text": "$-\\sqrt{3}$"}, {"key": "c", "text": "$\\sqrt{3}$"}, {"key": "d", "text": "$\\frac{\\sqrt{3}}{3}$"}]$q$, 'a', $q$330° lies in quadrant 4 and makes 30° with the x-axis.
Size: tan 30° = $\frac{\sqrt{3}}{3}$.
Sign of tan in quadrant 4 → $\tan 330^\circ = -\frac{\sqrt{3}}{3}$.

Why not the others:
- **D:** Wrong sign: tan is + in quadrants I and III, − in II and IV.
- **B:** Upside down: that is cot 330°.
- **C:** The size is tan 30° = $\frac{\sqrt{3}}{3}$.

> Reduce to the acute angle with the x-axis, then give the sign of the quadrant.$q$, 1, $q$csca-prep · M2.8.t005$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{3}{5}$, $\cos\alpha = \frac{4}{5}$, $\sin\beta = \frac{12}{13}$, $\cos\beta = \frac{5}{13}$. Find $\sin(\alpha + \beta)$.$q$, $q$[{"key": "a", "text": "$-\\frac{33}{65}$"}, {"key": "b", "text": "$\\frac{56}{65}$"}, {"key": "c", "text": "$\\frac{99}{65}$"}, {"key": "d", "text": "$\\frac{63}{65}$"}]$q$, 'd', $q$sin(α + β) = sin α cos β + cos α sin β.
= $\frac{3}{5}$ × $\frac{5}{13}$ + $\frac{4}{5}$ × $\frac{12}{13}$ = 15/65 + 48/65.
= $\frac{63}{65}$.

Why not the others:
- **B:** That mixes in the cos formula. sin(α + β) = sin α cos β + cos α sin β.
- **A:** For α + β the sign is +: sin keeps the sign.
- **C:** sin(α + β) is NOT sin α + sin β.

> sin(α ± β) = sin α cos β ± cos α sin β: "sin cos, cos sin", same sign.$q$, 1, $q$csca-prep · M2.8.t006$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{3}{5}$, $\cos\alpha = \frac{4}{5}$, $\sin\beta = \frac{5}{13}$, $\cos\beta = \frac{12}{13}$. Find $\sin(\alpha - \beta)$.$q$, $q$[{"key": "a", "text": "$\\frac{14}{65}$"}, {"key": "b", "text": "$\\frac{16}{65}$"}, {"key": "c", "text": "$\\frac{56}{65}$"}, {"key": "d", "text": "$-\\frac{16}{65}$"}]$q$, 'b', $q$sin(α − β) = sin α cos β − cos α sin β.
= 36/65 − 20/65.
= $\frac{16}{65}$.

Why not the others:
- **C:** For α − β the sign is −: sin(α − β) = sin α cos β − cos α sin β.
- **D:** Order: sin α cos β comes first.
- **A:** sin(α − β) is NOT sin α − sin β.

> sin(α ± β) = sin α cos β ± cos α sin β: "sin cos, cos sin", same sign.$q$, 1, $q$csca-prep · M2.8.t006$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{4}{5}$, $\cos\alpha = \frac{3}{5}$, $\sin\beta = \frac{12}{13}$, $\cos\beta = \frac{5}{13}$. Find $\cos(\alpha + \beta)$.$q$, $q$[{"key": "a", "text": "$\\frac{63}{65}$"}, {"key": "b", "text": "$\\frac{3}{13}$"}, {"key": "c", "text": "$-\\frac{33}{65}$"}, {"key": "d", "text": "$\\frac{56}{65}$"}]$q$, 'c', $q$cos(α + β) = cos α cos β − sin α sin β.
= 15/65 − 48/65.
= $-\frac{33}{65}$.

Why not the others:
- **A:** For α + β the cos formula has MINUS: cos α cos β − sin α sin β.
- **D:** That is sin(α + β).
- **B:** Both products count: cos α cos β − sin α sin β.

> cos(α ± β) = cos α cos β ∓ sin α sin β: "cos cos, sin sin", the sign flips.$q$, 1, $q$csca-prep · M2.8.t007$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{3}{5}$, $\cos\alpha = \frac{4}{5}$, $\sin\beta = \frac{8}{17}$, $\cos\beta = \frac{15}{17}$. Find $\cos(\alpha - \beta)$.$q$, $q$[{"key": "a", "text": "$\\frac{36}{85}$"}, {"key": "b", "text": "$\\frac{84}{85}$"}, {"key": "c", "text": "$-\\frac{7}{85}$"}, {"key": "d", "text": "$\\frac{13}{85}$"}]$q$, 'b', $q$cos(α − β) = cos α cos β + sin α sin β.
= 60/85 + 24/85.
= $\frac{84}{85}$.

Why not the others:
- **A:** For α − β the cos formula has PLUS: the sign flips.
- **D:** That is sin(α − β).
- **C:** cos(α − β) is NOT cos α − cos β.

> cos(α ± β) = cos α cos β ∓ sin α sin β: "cos cos, sin sin", the sign flips.$q$, 1, $q$csca-prep · M2.8.t007$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = \frac{1}{4}$ and $\tan\beta = \frac{1}{7}$. Find $\tan(\alpha + \beta)$.$q$, $q$[{"key": "a", "text": "$\\frac{1}{11}$"}, {"key": "b", "text": "$\\frac{11}{28}$"}, {"key": "c", "text": "$\\frac{11}{27}$"}, {"key": "d", "text": "$\\frac{11}{29}$"}]$q$, 'c', $q$tan(α + β) = (tan α + tan β) ÷ (1 − tan α tan β).
Top: 1/4 + 1/7 = $\frac{11}{28}$. Bottom: 1 − 1/28 = $\frac{27}{28}$.
= $\frac{11}{27}$.

Why not the others:
- **B:** Divide by 1 − tan α tan β: the bottom of the formula is missing.
- **D:** For α + β the bottom is 1 MINUS tan α tan β.
- **A:** Add the tangents as fractions, then use the formula.

> tan(α ± β) = (tan α ± tan β) ÷ (1 ∓ tan α tan β); with β = α: tan 2α = 2 tan α ÷ (1 − tan²α).$q$, 1, $q$csca-prep · M2.8.t008$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = \frac{1}{2}$. Find $\tan 2\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{4}{3}$"}, {"key": "b", "text": "$\\frac{1}{4}$"}, {"key": "c", "text": "$\\frac{4}{5}$"}, {"key": "d", "text": "1"}]$q$, 'a', $q$tan 2α = 2 tan α ÷ (1 − tan²α) (tan(α + α)).
Top: 2 × 1/2 = 1. Bottom: 1 − 1/4 = $\frac{3}{4}$.
= $\frac{4}{3}$.

Why not the others:
- **D:** Divide by 1 − tan²α.
- **C:** That is sin 2α = 2 tan α ÷ (1 + tan²α); tan 2α has 1 MINUS tan²α.
- **B:** tan 2α is not tan²α.

> tan(α ± β) = (tan α ± tan β) ÷ (1 ∓ tan α tan β); with β = α: tan 2α = 2 tan α ÷ (1 − tan²α).$q$, 1, $q$csca-prep · M2.8.t008$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\sin\alpha = \frac{12}{13}$. Find $\sin 2\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{60}{169}$"}, {"key": "b", "text": "$\\frac{120}{169}$"}, {"key": "c", "text": "$\\frac{24}{5}$"}, {"key": "d", "text": "$\\frac{24}{13}$"}]$q$, 'b', $q$Triangle: opposite 12, hypotenuse 13, so adjacent 5 and cos α = $\frac{5}{13}$.
sin 2α = 2 sin α cos α = 2 × $\frac{12}{13}$ × $\frac{5}{13}$.
= $\frac{120}{169}$.

Why not the others:
- **D:** Forgot cos α: sin 2α = 2 sin α cos α.
- **A:** Forgot the 2: sin 2α = 2 sin α cos α.
- **C:** You used sec α = 13/5 instead of cos α = 5/13.

> sin 2α = 2 sin α cos α — find cos α from the triangle first.$q$, 1, $q$csca-prep · M2.8.t009$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\tan\alpha = \frac{5}{12}$. Find $\sin 2\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{120}{169}$"}, {"key": "b", "text": "$\\frac{5}{6}$"}, {"key": "c", "text": "$\\frac{119}{169}$"}, {"key": "d", "text": "$\\frac{60}{169}$"}]$q$, 'a', $q$Triangle: opposite 5, adjacent 12, hypotenuse 13: sin α = $\frac{5}{13}$, cos α = $\frac{12}{13}$.
sin 2α = 2 × $\frac{5}{13}$ × $\frac{12}{13}$.
= $\frac{120}{169}$.

Why not the others:
- **B:** You used sec α (or tan α) instead of cos α: 2 × $\frac{5}{13}$ × $\frac{13}{12}$ — sin can't be more than 1!
- **D:** Forgot the 2: sin 2α = 2 sin α cos α.
- **C:** That is cos 2α.

> sin 2α = 2 sin α cos α — find cos α from the triangle first.$q$, 1, $q$csca-prep · M2.8.t009$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{4}{5}$. Find $\cos 2\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{9}{25}$"}, {"key": "b", "text": "$\\frac{7}{25}$"}, {"key": "c", "text": "$-\\frac{7}{25}$"}, {"key": "d", "text": "$-\\frac{3}{5}$"}]$q$, 'c', $q$cos 2α = 1 − 2sin²α (the form with sin only).
= 1 − 2 × $\frac{16}{25}$.
= $-\frac{7}{25}$.

Why not the others:
- **B:** Backwards: cos 2α = 1 − 2sin²α (cos² − sin², not sin² − cos²).
- **D:** Square first: 1 − 2 × ($\frac{4}{5}$)².
- **A:** That is cos²α; cos 2α = 1 − 2sin²α.

> cos 2α = 1 − 2sin²α = 2cos²α − 1 = cos²α − sin²α: use the form that matches what is given.$q$, 1, $q$csca-prep · M2.8.t010$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\cos\alpha = \frac{5}{13}$. Find $\cos 2\alpha$.$q$, $q$[{"key": "a", "text": "$\\frac{50}{169}$"}, {"key": "b", "text": "$\\frac{119}{169}$"}, {"key": "c", "text": "$-\\frac{3}{13}$"}, {"key": "d", "text": "$-\\frac{119}{169}$"}]$q$, 'd', $q$cos 2α = 2cos²α − 1 (the form with cos only).
= 2 × $\frac{25}{169}$ − 1.
= $-\frac{119}{169}$.

Why not the others:
- **B:** With cos given use 2cos²α − 1.
- **C:** Square first: 2 × ($\frac{5}{13}$)² − 1.
- **A:** Don't forget the − 1: cos 2α = 2cos²α − 1.

> cos 2α = 1 − 2sin²α = 2cos²α − 1 = cos²α − sin²α: use the form that matches what is given.$q$, 1, $q$csca-prep · M2.8.t010$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\cos\alpha = \frac{3}{5}$. Find $\sin\dfrac{\alpha}{2}$.$q$, $q$[{"key": "a", "text": "$\\frac{1}{5}$"}, {"key": "b", "text": "$\\frac{2\\sqrt{5}}{5}$"}, {"key": "c", "text": "$\\frac{\\sqrt{10}}{5}$"}, {"key": "d", "text": "$\\frac{\\sqrt{5}}{5}$"}]$q$, 'd', $q$sin²(α/2) = (1 − cos α)/2 = (1 − $\frac{3}{5}$)/2 = $\frac{1}{5}$.
α is acute, so α/2 is too: sin(α/2) > 0.
sin(α/2) = $\frac{\sqrt{5}}{5}$.

Why not the others:
- **A:** That is sin²(α/2); take the square root.
- **C:** Divide by 2 before the root: √((1 − cos α)/2).
- **B:** That is cos(α/2); the sine uses 1 MINUS cos α.

> Half angle: sin²(α/2) = (1 − cos α)/2, cos²(α/2) = (1 + cos α)/2, then a square root.$q$, 1, $q$csca-prep · M2.8.t011$q$);
select pg_temp.addq('csca_math', 2, 8, $q$α is acute and $\cos\alpha = \frac{1}{9}$. Find $\cos\dfrac{\alpha}{2}$.$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{5}}{3}$"}, {"key": "b", "text": "$\\frac{2}{3}$"}, {"key": "c", "text": "$\\frac{\\sqrt{10}}{3}$"}, {"key": "d", "text": "$\\frac{5}{9}$"}]$q$, 'a', $q$cos²(α/2) = (1 + cos α)/2 = (1 + $\frac{1}{9}$)/2 = $\frac{5}{9}$.
α is acute, so cos(α/2) > 0.
cos(α/2) = $\frac{\sqrt{5}}{3}$.

Why not the others:
- **D:** That is cos²(α/2); take the square root.
- **C:** Divide by 2 before the root: √((1 + cos α)/2).
- **B:** That is sin(α/2); the cosine uses 1 PLUS cos α.

> Half angle: sin²(α/2) = (1 − cos α)/2, cos²(α/2) = (1 + cos α)/2, then a square root.$q$, 1, $q$csca-prep · M2.8.t011$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\sin\alpha = \frac{3}{5}$, then $\cos 2\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{16}{25}$"}, {"key": "b", "text": "$-\\frac{7}{25}$"}, {"key": "c", "text": "$\\frac{7}{25}$"}, {"key": "d", "text": "$\\frac{18}{25}$"}]$q$, 'c', $q$With only sin α given, use cos 2α = 1 − 2sin²α.
sin²α = ($\frac{3}{5}$)² = $\frac{9}{25}$.
cos 2α = 1 − 2 × $\frac{9}{25}$ = $\frac{7}{25}$.

Why not the others:
- **B:** Backwards: cos 2α = 1 − 2sin²α, not 2sin²α − 1.
- **D:** Don't forget the "1 −": cos 2α = 1 − 2sin²α.
- **A:** That is cos²α; cos 2α = 1 − 2sin²α.

> cos 2α = 1 − 2sin²α = 2cos²α − 1; sin 2α = 2 sin α cos α (cos α takes the sign of its quadrant).$q$, 4, $q$csca-prep · M2.8.t101$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\cos\alpha = \frac{2}{3}$, then $\cos 2\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{8}{9}$"}, {"key": "b", "text": "$\\frac{4}{9}$"}, {"key": "c", "text": "$\\frac{1}{9}$"}, {"key": "d", "text": "$-\\frac{1}{9}$"}]$q$, 'd', $q$With only cos α given, use cos 2α = 2cos²α − 1.
cos²α = $\frac{4}{9}$.
cos 2α = 2 × $\frac{4}{9}$ − 1 = $-\frac{1}{9}$.

Why not the others:
- **C:** With cos α given use cos 2α = 2cos²α − 1.
- **A:** Don't forget the "− 1": cos 2α = 2cos²α − 1.
- **B:** That is cos²α; cos 2α = 2cos²α − 1.

> cos 2α = 1 − 2sin²α = 2cos²α − 1; sin 2α = 2 sin α cos α (cos α takes the sign of its quadrant).$q$, 4, $q$csca-prep · M2.8.t101$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{4}{5}$ and $\alpha \in \left(\frac{\pi}{2}, \pi\right)$. Then $\sin 2\alpha =$$q$, $q$[{"key": "a", "text": "$-\\frac{7}{25}$"}, {"key": "b", "text": "$-\\frac{24}{25}$"}, {"key": "c", "text": "$\\frac{24}{25}$"}, {"key": "d", "text": "$\\frac{8}{5}$"}]$q$, 'b', $q$α is in quadrant II, so cos α = −√(1 − sin²α) = −$\frac{3}{5}$.
sin 2α = 2 sin α cos α = 2 × $\frac{4}{5}$ × (−$\frac{3}{5}$).
= $-\frac{24}{25}$.

Why not the others:
- **C:** In quadrant II cos α is NEGATIVE: cos α = −$\frac{3}{5}$.
- **D:** Forgot cos α: sin 2α = 2 sin α cos α.
- **A:** That is cos 2α.

> cos 2α = 1 − 2sin²α = 2cos²α − 1; sin 2α = 2 sin α cos α (cos α takes the sign of its quadrant).$q$, 4, $q$csca-prep · M2.8.t101$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\cos\alpha = -\frac{7}{25}$ and $\alpha \in \left(\frac{\pi}{2}, \pi\right)$, then $\sin\dfrac{\alpha}{2} =$$q$, $q$[{"key": "a", "text": "$-\\frac{3}{5}$"}, {"key": "b", "text": "$\\frac{3}{5}$"}, {"key": "c", "text": "$-\\frac{4}{5}$"}, {"key": "d", "text": "$\\frac{4}{5}$"}]$q$, 'd', $q$sin²(α/2) = (1 − cos α)/2 = (1 − ($-\frac{7}{25}$))/2 = $\frac{16}{25}$.
α ∈ (π/2, π) → α/2 ∈ (π/4, π/2): quadrant I, so sin(α/2) > 0.
sin(α/2) = $\frac{4}{5}$.

Why not the others:
- **C:** α/2 lies in (π/4, π/2) — quadrant I — so sin(α/2) is POSITIVE.
- **B:** That is cos(α/2). The sine uses 1 − cos α.
- **A:** The sine uses 1 − cos α, and α/2 is in quadrant I (positive).

> Half angle: square root of (1 ∓ cos α)/2; the sign comes from the quadrant of α/2.$q$, 4, $q$csca-prep · M2.8.t102$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If α is acute and $\cos\alpha = \frac{1}{9}$, then $\sin\dfrac{\alpha}{2} =$$q$, $q$[{"key": "a", "text": "$\\frac{4}{9}$"}, {"key": "b", "text": "$\\frac{2}{3}$"}, {"key": "c", "text": "$\\frac{\\sqrt{5}}{3}$"}, {"key": "d", "text": "$-\\frac{2}{3}$"}]$q$, 'b', $q$sin²(α/2) = (1 − cos α)/2 = (1 − $\frac{1}{9}$)/2 = $\frac{4}{9}$.
α is acute → α/2 is acute → positive root.
sin(α/2) = $\frac{2}{3}$.

Why not the others:
- **C:** That is cos(α/2). The sine uses 1 − cos α.
- **D:** α/2 is acute too, so sin(α/2) is positive — no ±.
- **A:** That is sin²(α/2); take the square root.

> Half angle: square root of (1 ∓ cos α)/2; the sign comes from the quadrant of α/2.$q$, 4, $q$csca-prep · M2.8.t102$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\cos\alpha = -\frac{7}{25}$ and $\alpha \in \left(\pi, \frac{3\pi}{2}\right)$, then $\cos\dfrac{\alpha}{2} =$$q$, $q$[{"key": "a", "text": "$\\frac{9}{25}$"}, {"key": "b", "text": "$-\\frac{3}{5}$"}, {"key": "c", "text": "$\\frac{3}{5}$"}, {"key": "d", "text": "$-\\frac{4}{5}$"}]$q$, 'b', $q$cos²(α/2) = (1 + cos α)/2 = (1 + ($-\frac{7}{25}$))/2 = $\frac{9}{25}$.
α ∈ (π, 3π/2) → α/2 ∈ (π/2, 3π/4): quadrant II, so cos(α/2) < 0.
cos(α/2) = $-\frac{3}{5}$.

Why not the others:
- **C:** α/2 lies in (π/2, 3π/4) — quadrant II — where cos is NEGATIVE. The sign comes from α/2, not α.
- **D:** The cosine uses 1 + cos α.
- **A:** That is cos²(α/2); take the square root (and choose the sign).

> Half angle: square root of (1 ∓ cos α)/2; the sign comes from the quadrant of α/2.$q$, 4, $q$csca-prep · M2.8.t102$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Using the cosine difference formula, $\cos\dfrac{\pi}{12} =$$q$, $q$[{"key": "a", "text": "$\\dfrac{1 + \\sqrt3}{4}$"}, {"key": "b", "text": "$\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}, {"key": "c", "text": "$\\dfrac{\\sqrt6}{4}$"}, {"key": "d", "text": "$\\dfrac{\\sqrt6 - \\sqrt2}{4}$"}]$q$, 'b', $q$π/12 = π/4 − π/6 (45° − 30°).
cos(π/4 − π/6) = cos π/4 cos π/6 + sin π/4 sin π/6 = √2/2 · √3/2 + √2/2 · 1/2.
= √6/4 + √2/4 = (√6 + √2)/4.

Why not the others:
- **D:** cos(A − B) = cos A cos B + sin A sin B: PLUS for a difference.
- **A:** √2/2 × √3/2 = √6/4 and √2/2 × 1/2 = √2/4: keep the √2.
- **C:** Both products count: + sin π/4 sin π/6 = √2/4.

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin 75^\circ =$$q$, $q$[{"key": "a", "text": "$\\dfrac{\\sqrt6 - \\sqrt2}{4}$"}, {"key": "b", "text": "$\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}, {"key": "c", "text": "$\\dfrac{\\sqrt3 + 1}{4}$"}, {"key": "d", "text": "$\\dfrac{\\sqrt6}{4}$"}]$q$, 'b', $q$75° = 45° + 30°.
sin(45° + 30°) = sin 45° cos 30° + cos 45° sin 30° = √2/2 · √3/2 + √2/2 · 1/2.
= (√6 + √2)/4.

Why not the others:
- **A:** sin(A + B) = sin A cos B + cos A sin B: PLUS for a sum (that minus answer is sin 15°).
- **C:** sin 45° cos 30° = √2/2 × √3/2 = √6/4: keep the √2.
- **D:** Both products count: + cos 45° sin 30° = √2/4.

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin 15^\circ =$$q$, $q$[{"key": "a", "text": "$\\dfrac{\\sqrt6 - \\sqrt2}{4}$"}, {"key": "b", "text": "$\\dfrac{\\sqrt3 - 1}{4}$"}, {"key": "c", "text": "$\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}, {"key": "d", "text": "$\\dfrac{\\sqrt2 - \\sqrt6}{4}$"}]$q$, 'a', $q$15° = 45° − 30°.
sin(45° − 30°) = sin 45° cos 30° − cos 45° sin 30° = √6/4 − √2/4.
= (√6 − √2)/4.

Why not the others:
- **C:** sin(A − B) = sin A cos B − cos A sin B: MINUS for a difference (the plus answer is cos 15°).
- **B:** sin 45° cos 30° = √6/4, not √3/4: keep the √2.
- **D:** That is negative, but sin 15° > 0 (order: sin 45° cos 30° first).

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\cos 75^\circ =$$q$, $q$[{"key": "a", "text": "$\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}, {"key": "b", "text": "$\\dfrac{\\sqrt6}{4}$"}, {"key": "c", "text": "$\\dfrac{\\sqrt2 - \\sqrt6}{4}$"}, {"key": "d", "text": "$\\dfrac{\\sqrt6 - \\sqrt2}{4}$"}]$q$, 'd', $q$75° = 45° + 30°.
cos(45° + 30°) = cos 45° cos 30° − sin 45° sin 30° = √6/4 − √2/4.
= (√6 − √2)/4.

Why not the others:
- **A:** cos(A + B) = cos A cos B − sin A sin B: MINUS for a sum.
- **C:** That is negative, but cos 75° > 0 (75° is acute).
- **B:** Both products count: − sin 45° sin 30° = −√2/4.

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\cos 105^\circ =$$q$, $q$[{"key": "a", "text": "$\\dfrac{\\sqrt2 - \\sqrt6}{4}$"}, {"key": "b", "text": "$-\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}, {"key": "c", "text": "$\\dfrac{\\sqrt6 - \\sqrt2}{4}$"}, {"key": "d", "text": "$\\dfrac{\\sqrt6 + \\sqrt2}{4}$"}]$q$, 'a', $q$105° = 60° + 45°.
cos(60° + 45°) = cos 60° cos 45° − sin 60° sin 45° = √2/4 − √6/4.
= (√2 − √6)/4 (negative: 105° is in quadrant II).

Why not the others:
- **C:** 105° is in quadrant II, where cos is NEGATIVE.
- **D:** cos(A + B) has a MINUS, and the result must be negative.
- **B:** cos 60° cos 45° − sin 60° sin 45° = √2/4 − √6/4: a minus between them.

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan 15^\circ =$$q$, $q$[{"key": "a", "text": "$1 - \\dfrac{\\sqrt3}{3}$"}, {"key": "b", "text": "$2 + \\sqrt3$"}, {"key": "c", "text": "$\\sqrt3 - 2$"}, {"key": "d", "text": "$2 - \\sqrt3$"}]$q$, 'd', $q$tan(45° − 30°) = (tan 45° − tan 30°) ÷ (1 + tan 45° tan 30°) = (1 − √3/3) ÷ (1 + √3/3).
Multiply top and bottom by 3: (3 − √3)/(3 + √3); then by (3 − √3): (9 − 6√3 + 3)/(9 − 3).
= (12 − 6√3)/6 = 2 − √3.

Why not the others:
- **B:** That is tan 75°: for 45° − 30° the top has a minus and the bottom a plus.
- **A:** That is only the top, tan 45° − tan 30°; divide by 1 + tan 45° tan 30°.
- **C:** Negative, but tan 15° > 0.

> Split the angle into special angles (15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°) and use the sum/difference formula.$q$, 4, $q$csca-prep · M2.8.t103$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\dfrac{\cos\alpha - \sin\alpha}{\cos\alpha + \sin\alpha} = \frac{3}{5}$, then $\tan\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{2}{5}$"}, {"key": "b", "text": "$\\frac{3}{5}$"}, {"key": "c", "text": "$\\frac{1}{4}$"}, {"key": "d", "text": "4"}]$q$, 'c', $q$Divide top and bottom by cos α: (1 − tan α)/(1 + tan α) = $\frac{3}{5}$.
With t = tan α: 1 − t = $\frac{3}{5}$ + $\frac{3}{5}$t, so t(1 + $\frac{3}{5}$) = 1 − $\frac{3}{5}$.
tan α = $\frac{2}{5}$ ÷ $\frac{8}{5}$ = $\frac{1}{4}$.

Why not the others:
- **B:** That is the given ratio. Divide top and bottom by cos α: (1 − tan α)/(1 + tan α) = $\frac{3}{5}$, then solve.
- **A:** Solve (1 − t)/(1 + t) = $\frac{3}{5}$ properly: 1 − t = $\frac{3}{5}$(1 + t).
- **D:** Upside down: t = (1 − $\frac{3}{5}$) ÷ (1 + $\frac{3}{5}$).

> sin and cos in every term: divide top and bottom by cos α to get tan α, then solve.$q$, 4, $q$csca-prep · M2.8.t104$q$);
select pg_temp.addq('csca_math', 2, 8, $q$If $\dfrac{\sin\alpha + \cos\alpha}{\sin\alpha - \cos\alpha} = 2$, then $\tan\alpha =$$q$, $q$[{"key": "a", "text": "$\\frac{1}{3}$"}, {"key": "b", "text": "2"}, {"key": "c", "text": "3"}, {"key": "d", "text": "−3"}]$q$, 'c', $q$Divide top and bottom by cos α: (tan α + 1)/(tan α − 1) = 2.
With t = tan α: $t + 1 = 2t - 2$, so $t(2 - 1) = 2 + 1$.
tan α = 3 ÷ 1 = 3.

Why not the others:
- **B:** That is the given ratio. Divide top and bottom by cos α first.
- **A:** Upside down: (t + 1) = 2(t − 1) gives t = (2 + 1)/(2 − 1).
- **D:** Sign slip when collecting the t terms.

> sin and cos in every term: divide top and bottom by cos α to get tan α, then solve.$q$, 4, $q$csca-prep · M2.8.t104$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin\alpha = \frac{7}{25}$ and $\alpha \in \left(\frac{\pi}{2}, \pi\right)$. Then $\tan\alpha =$$q$, $q$[{"key": "a", "text": "$-\\frac{24}{7}$"}, {"key": "b", "text": "$\\frac{7}{24}$"}, {"key": "c", "text": "$-\\frac{24}{25}$"}, {"key": "d", "text": "$-\\frac{7}{24}$"}]$q$, 'd', $q$cos α = −√(1 − sin²α) = −$\frac{24}{25}$ (negative in quadrant II).
tan α = sin α ÷ cos α = $\frac{7}{25}$ ÷ (−$\frac{24}{25}$).
= $-\frac{7}{24}$.

Why not the others:
- **B:** In quadrant II cos α < 0, so tan α = sin α ÷ cos α is NEGATIVE.
- **A:** Upside down: tan α = sin α ÷ cos α.
- **C:** That is cos α.

> Size from the triangle (or sin² + cos² = 1), sign from the quadrant, tan = sin ÷ cos.$q$, 4, $q$csca-prep · M2.8.t105$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\cos\alpha = \frac{4}{5}$ and $\alpha \in \left(\frac{3\pi}{2}, 2\pi\right)$. Then $\sin\alpha =$$q$, $q$[{"key": "a", "text": "$-\\frac{3}{5}$"}, {"key": "b", "text": "$-\\frac{3}{4}$"}, {"key": "c", "text": "$\\frac{1}{5}$"}, {"key": "d", "text": "$\\frac{3}{5}$"}]$q$, 'a', $q$sin²α = 1 − cos²α = 1 − $\frac{16}{25}$ = $\frac{9}{25}$.
Quadrant IV: sin α < 0.
sin α = $-\frac{3}{5}$.

Why not the others:
- **D:** In quadrant IV sin α is NEGATIVE.
- **B:** That is tan α.
- **C:** Square first: sin²α = 1 − cos²α.

> Size from the triangle (or sin² + cos² = 1), sign from the quadrant, tan = sin ÷ cos.$q$, 4, $q$csca-prep · M2.8.t105$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\tan\alpha = \frac{12}{5}$ and $\alpha \in \left(\pi, \frac{3\pi}{2}\right)$. Then $\cos\alpha =$$q$, $q$[{"key": "a", "text": "$-\\frac{5}{13}$"}, {"key": "b", "text": "$-\\frac{13}{5}$"}, {"key": "c", "text": "$\\frac{5}{13}$"}, {"key": "d", "text": "$-\\frac{12}{13}$"}]$q$, 'a', $q$Triangle: opposite 12, adjacent 5, hypotenuse 13.
Quadrant III: sin and cos are both negative.
cos α = $-\frac{5}{13}$.

Why not the others:
- **C:** In quadrant III cos α is NEGATIVE (tan is positive because sin is negative too).
- **D:** That is sin α.
- **B:** Upside down: that is sec α.

> Size from the triangle (or sin² + cos² = 1), sign from the quadrant, tan = sin ÷ cos.$q$, 4, $q$csca-prep · M2.8.t105$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Which of the following reduction formulas is correct?$q$, $q$[{"key": "a", "text": "$\\tan(\\pi + \\alpha) = -\\tan\\alpha$"}, {"key": "b", "text": "$\\sin(\\pi - \\alpha) = \\sin\\alpha$"}, {"key": "c", "text": "$\\sin(2\\pi - \\alpha) = \\sin\\alpha$"}, {"key": "d", "text": "$\\sin(\\pi + \\alpha) = \\sin\\alpha$"}]$q$, 'b', $q$- **A** (false): tan repeats every π: tan(π + α) = tan α (quadrant III, tan positive).
- **B** (true): π − α mirrors across the y-axis: same height (sin).
- **C** (false): 2π − α is in quadrant IV, where sin is negative: −sin α.
- **D** (false): π + α is in quadrant III, where sin is negative: −sin α.$q$, 4, $q$csca-prep · M2.8.sp101$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Which of the following reduction formulas is incorrect?$q$, $q$[{"key": "a", "text": "$\\tan(\\pi + \\alpha) = \\tan\\alpha$"}, {"key": "b", "text": "$\\tan(\\pi - \\alpha) = -\\tan\\alpha$"}, {"key": "c", "text": "$\\sin\\left(\\frac{\\pi}{2} + \\alpha\\right) = -\\cos\\alpha$"}, {"key": "d", "text": "$\\sin(-\\alpha) = -\\sin\\alpha$"}]$q$, 'c', $q$- **A** (true): tan repeats every π.
- **B** (true): π − α is in quadrant II, where tan is negative.
- **C** (false): π/2 + α is in quadrant II, where sin is positive: +cos α.
- **D** (true): sin is odd.$q$, 4, $q$csca-prep · M2.8.sp101$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Which expression is equal to $\cos 2\alpha$?$q$, $q$[{"key": "a", "text": "$1 - \\sin^2\\alpha$"}, {"key": "b", "text": "$\\sin^2\\alpha - \\cos^2\\alpha$"}, {"key": "c", "text": "$\\cos^2\\alpha - \\sin^2\\alpha$"}, {"key": "d", "text": "$2\\sin\\alpha\\cos\\alpha$"}]$q$, 'c', $q$cos(α + β) = cos α cos β − sin α sin β.
Put β = α: cos 2α = cos²α − sin²α.
Check with α = 0: cos 0 = 1 and cos²0 − sin²0 = 1 ✓ (the backwards one gives −1).

Why not the others:
- **B:** Backwards: that is −cos 2α.
- **D:** That is sin 2α.
- **A:** That is cos²α.$q$, 1, $q$csca-prep · M2.8.q001$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sec^2\theta - \tan^2\theta =$$q$, $q$[{"key": "a", "text": "1"}, {"key": "b", "text": "$\\sec\\theta + \\tan\\theta$"}, {"key": "c", "text": "0"}, {"key": "d", "text": "−1"}]$q$, 'a', $q$Divide sin²θ + cos²θ = 1 by cos²θ: tan²θ + 1 = sec²θ.
So sec²θ − tan²θ = 1.
Check θ = 45°: sec² = 2, tan² = 1 → 2 − 1 = 1 ✓

Why not the others:
- **C:** They differ by exactly 1, not 0.
- **D:** sec² is the bigger one: 1 + tan² = sec².
- **B:** That would need factorising; the identity gives a number.$q$, 1, $q$csca-prep · M2.8.q002$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\cos\left(\frac{\pi}{2} + \alpha\right) =$$q$, $q$[{"key": "a", "text": "$-\\sin\\alpha$"}, {"key": "b", "text": "$-\\cos\\alpha$"}, {"key": "c", "text": "$\\cos\\alpha$"}, {"key": "d", "text": "$\\sin\\alpha$"}]$q$, 'a', $q$"Odd changes": π/2 is an odd multiple of π/2, so cos → sin.
Sign: pretend α is small; π/2 + α is in quadrant II, where cos (the ORIGINAL function) is negative.
So cos(π/2 + α) = −sin α.

Why not the others:
- **D:** π/2 + α is in quadrant II, where cos is negative.
- **C:** π/2 ± α SWAPS the name: cos becomes sin.
- **B:** π/2 ± α swaps the name: cos becomes sin (with a sign).$q$, 1, $q$csca-prep · M2.8.q003$q$);
select pg_temp.addq('csca_math', 2, 8, $q$$\sin(\alpha + \beta) =$$q$, $q$[{"key": "a", "text": "$\\sin\\alpha\\cos\\beta + \\cos\\alpha\\sin\\beta$"}, {"key": "b", "text": "$\\sin\\alpha\\cos\\beta - \\cos\\alpha\\sin\\beta$"}, {"key": "c", "text": "$\\cos\\alpha\\cos\\beta - \\sin\\alpha\\sin\\beta$"}, {"key": "d", "text": "$\\sin\\alpha + \\sin\\beta$"}]$q$, 'a', $q$sin(α ± β) = sin α cos β ± cos α sin β.
sin keeps the sign; cos flips it.
Check α = β = 45°: √2/2·√2/2 + √2/2·√2/2 = 1 = sin 90° ✓

Why not the others:
- **D:** sin is not "linear": sin 30° + sin 60° ≠ sin 90°.
- **C:** That is cos(α + β).
- **B:** That is sin(α − β).$q$, 1, $q$csca-prep · M2.8.q004$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Write 315° as 180° − θ, 180° + θ or 360° − θ, with θ between 0° and 90°. What is θ?$q$, $q$[{"key": "a", "text": "$30^{\\circ}$"}, {"key": "b", "text": "$45^{\\circ}$"}, {"key": "c", "text": "$135^{\\circ}$"}, {"key": "d", "text": "$60^{\\circ}$"}]$q$, 'b', $q$315° is in quadrant 4.
$ 315^\circ = 360^\circ - 45^\circ $.
θ = $45^{\circ}$.

Why not the others:
- **C:** That form belongs to another quadrant, so θ comes out bigger than 90°. 315° is in quadrant 4: $ 315^\circ = 360^\circ - 45^\circ $.
- **D:** Work it out, don't guess: $ 315^\circ = 360^\circ - 45^\circ $.
- **A:** Work it out, don't guess: $ 315^\circ = 360^\circ - 45^\circ $.

> Any angle: quadrant → write it as 180° − θ, 180° + θ or 360° − θ → value of θ with the quadrant's sign.$q$, 1, $q$csca-prep · M2.8.t012$q$);
select pg_temp.addq('csca_math', 2, 8, $q$In which quadrant (1, 2, 3 or 4) does 240° lie?$q$, $q$[{"key": "a", "text": "1"}, {"key": "b", "text": "4"}, {"key": "c", "text": "3"}, {"key": "d", "text": "2"}]$q$, 'c', $q$Each quadrant is 90° wide, counted anticlockwise from the positive x-axis.
240° is between 180° and 270°.
Quadrant 3.

Why not the others:
- **B:** Quadrants go anticlockwise: I 0°–90°, II 90°–180°, III 180°–270°, IV 270°–360°.
- **A:** Count anticlockwise from the positive x-axis: 90° per quadrant.
- **D:** Quadrants go anticlockwise: I 0°–90°, II 90°–180°, III 180°–270°, IV 270°–360°.

> Any angle: quadrant → write it as 180° − θ, 180° + θ or 360° − θ → value of θ with the quadrant's sign.$q$, 1, $q$csca-prep · M2.8.t012$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Use 180° − θ, 180° + θ or 360° − θ to find $\sin 135^\circ$.$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "b", "text": "$\\frac{\\sqrt{2}}{2}$"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$-\\frac{\\sqrt{2}}{2}$"}]$q$, 'b', $q$135° is in quadrant 2: $ 135^\circ = 180^\circ - 45^\circ $, so θ = 45°.
Size: sin 45° = $\frac{\sqrt{2}}{2}$ (180° and 360° keep the name sin).
Sign: sin is + only in quadrants I and II → $\sin 135^\circ = \frac{\sqrt{2}}{2}$.

Why not the others:
- **D:** Wrong sign: sin is + in quadrants I and II, − in III and IV.
- **C:** That is the size for 30° (sin 30° = 1/2). Here θ = 45°: sin 45° = √2/2.
- **A:** That is the size for 60° (sin 60° = √3/2). Here θ = 45°: sin 45° = √2/2.

> Any angle: quadrant → write it as 180° − θ, 180° + θ or 360° − θ → value of θ with the quadrant's sign.$q$, 1, $q$csca-prep · M2.8.t012$q$);
select pg_temp.addq('csca_math', 2, 8, $q$Use 180° − θ, 180° + θ or 360° − θ to find $\cos 330^\circ$.$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{3}}{2}$"}, {"key": "b", "text": "$\\frac{1}{2}$"}, {"key": "c", "text": "$-\\frac{\\sqrt{3}}{2}$"}, {"key": "d", "text": "$-\\frac{1}{2}$"}]$q$, 'a', $q$330° is in quadrant 4: $ 330^\circ = 360^\circ - 30^\circ $, so θ = 30°.
Size: cos 30° = $\frac{\sqrt{3}}{2}$ (180° and 360° keep the name cos).
Sign: cos is + only in quadrants I and IV → $\cos 330^\circ = \frac{\sqrt{3}}{2}$.

Why not the others:
- **C:** Wrong sign: cos is + in quadrants I and IV, − in II and III.
- **D:** 180° and 360° keep the name: cos stays cos.
- **B:** 180° and 360° keep the name: cos stays cos (only 90° and 270° swap it).

> Any angle: quadrant → write it as 180° − θ, 180° + θ or 360° − θ → value of θ with the quadrant's sign.$q$, 1, $q$csca-prep · M2.8.t012$q$);
select pg_temp.addq('csca_math', 2, 9, $q$What is the period of $y = 2\sin(\frac{1}{3}x)$?$q$, $q$[{"key": "a", "text": "$6\\pi$"}, {"key": "b", "text": "$\\frac{2\\pi}{3}$"}, {"key": "c", "text": "$2\\pi$"}, {"key": "d", "text": "$3\\pi$"}]$q$, 'a', $q$For y = A sin(ωx): T = 2π ÷ |ω| (A does not change it).
T = 2π ÷ $\frac{1}{3}$.
T = $6\pi$.

Why not the others:
- **B:** Divide by ω, don't multiply: T = 2π ÷ ω.
- **D:** That is the period of tan(ωx); sin needs 2π ÷ ω.
- **C:** The $\frac{1}{3}$ in front of x squeezes the wave: T = 2π ÷ $\frac{1}{3}$.

> Period: 2π/|ω| for sin and cos, π/|ω| for tan.$q$, 1, $q$csca-prep · M2.9.t001$q$);
select pg_temp.addq('csca_math', 2, 9, $q$What is the period of $y = \tan(\frac{2}{3}x)$?$q$, $q$[{"key": "a", "text": "$\\frac{3\\pi}{2}$"}, {"key": "b", "text": "$\\frac{2\\pi}{3}$"}, {"key": "c", "text": "$\\pi$"}, {"key": "d", "text": "$3\\pi$"}]$q$, 'a', $q$tan repeats every π, so y = tan(ωx) repeats every π ÷ |ω|.
T = π ÷ $\frac{2}{3}$.
T = $\frac{3\pi}{2}$.

Why not the others:
- **D:** That is the period of sin and cos; tan repeats every π ÷ ω.
- **B:** Divide by ω, don't multiply: T = π ÷ ω.
- **C:** The $\frac{2}{3}$ in front of x squeezes it: T = π ÷ $\frac{2}{3}$.

> Period: 2π/|ω| for sin and cos, π/|ω| for tan.$q$, 1, $q$csca-prep · M2.9.t001$q$);
select pg_temp.addq('csca_math', 2, 9, $q$y = sin(ωx) with ω > 0 has period $\pi$. Find ω.$q$, $q$[{"key": "a", "text": "$\\pi$"}, {"key": "b", "text": "1"}, {"key": "c", "text": "2"}, {"key": "d", "text": "$\\frac{1}{2}$"}]$q$, 'c', $q$T = 2π ÷ ω, so ω = 2π ÷ T.
ω = 2π ÷ $\pi$.
ω = 2.

Why not the others:
- **D:** Upside down: ω = 2π ÷ T.
- **B:** That uses the tan period π; sin uses 2π: ω = 2π ÷ T.
- **A:** That is the period T itself; ω = 2π ÷ T.

> Period: 2π/|ω| for sin and cos, π/|ω| for tan.$q$, 1, $q$csca-prep · M2.9.t001$q$);
select pg_temp.addq('csca_math', 2, 9, $q$What is the maximum value of $y = 2\sin x - 1$?$q$, $q$[{"key": "a", "text": "2"}, {"key": "b", "text": "3"}, {"key": "c", "text": "1"}, {"key": "d", "text": "−3"}]$q$, 'c', $q$sin x is between −1 and 1.
2 sin x is between −2 and 2.
max = 2 + (−1) = 1.

Why not the others:
- **A:** Add the middle line k = −1: max = k + |A|.
- **D:** That is the minimum.
- **B:** Add the middle line: max = |A| + (−1).

> max = k + |A|, min = k − |A| for y = A sin(…) + k.$q$, 1, $q$csca-prep · M2.9.t002$q$);
select pg_temp.addq('csca_math', 2, 9, $q$What is the minimum value of $y = 3\sin x + 1$?$q$, $q$[{"key": "a", "text": "−2"}, {"key": "b", "text": "4"}, {"key": "c", "text": "−3"}, {"key": "d", "text": "0"}]$q$, 'a', $q$sin x is between −1 and 1.
3 sin x is between −3 and 3.
min = −3 + (1) = −2.

Why not the others:
- **C:** Add the middle line k = 1: min = k − |A|.
- **B:** That is the maximum.
- **D:** The amplitude is |A| = 3, not 1: min = k − |A|.

> max = k + |A|, min = k − |A| for y = A sin(…) + k.$q$, 1, $q$csca-prep · M2.9.t002$q$);
select pg_temp.addq('csca_math', 2, 9, $q$$f(x) = a\sin x$ ($a$ is a constant). If $f(t) = 4$, find $f(-t)$.$q$, $q$[{"key": "a", "text": "0"}, {"key": "b", "text": "4"}, {"key": "c", "text": "−4"}, {"key": "d", "text": "$\\frac{1}{4}$"}]$q$, 'c', $q$sin is odd: sin(−t) = −sin t.
f(−t) = a sin(−t) = −a sin t = −f(t).
f(−t) = −(4) = −4.

Why not the others:
- **B:** sin is ODD: sin(−t) = −sin t, so f(−t) = −f(t).
- **A:** sin(−t) is not 0; it is −sin t.
- **D:** Odd means f(−t) = −f(t), not 1/f(t).

> sin and tan are odd (f(−x) = −f(x)); cos is even (f(−x) = f(x)). A constant added is neither: split it off.$q$, 1, $q$csca-prep · M2.9.t003$q$);
select pg_temp.addq('csca_math', 2, 9, $q$$g(x) = a\cos x$ ($a$ is a constant). If $g(t) = 3$, find $g(-t)$.$q$, $q$[{"key": "a", "text": "3"}, {"key": "b", "text": "$\\frac{1}{3}$"}, {"key": "c", "text": "−3"}, {"key": "d", "text": "0"}]$q$, 'a', $q$cos is even: cos(−t) = cos t.
g(−t) = a cos(−t) = a cos t = g(t).
g(−t) = 3.

Why not the others:
- **C:** cos is EVEN: cos(−t) = cos t, so g(−t) = g(t).
- **D:** cos(−t) is not 0; it equals cos t.
- **B:** Even means g(−t) = g(t).

> sin and tan are odd (f(−x) = −f(x)); cos is even (f(−x) = f(x)). A constant added is neither: split it off.$q$, 1, $q$csca-prep · M2.9.t003$q$);
select pg_temp.addq('csca_math', 2, 9, $q$$f(x) = a\sin x + bx + 3$ ($a$, $b$ constants). If $f(t) = 4$, find $f(-t)$.$q$, $q$[{"key": "a", "text": "−1"}, {"key": "b", "text": "2"}, {"key": "c", "text": "−4"}, {"key": "d", "text": "4"}]$q$, 'b', $q$Write f(x) = h(x) + 3 with h(x) = a sin x + bx, which is odd.
h(t) = 4 − 3 = 1, so h(−t) = −1.
f(−t) = h(−t) + 3 = 2.

Why not the others:
- **C:** Only a sin x + bx is odd; the + 3 does not change sign.
- **A:** That negates all of f(t) and then adds 3. Negate only the odd part: h(t) = 4 − 3 = 1, so f(−t) = −(1) + 3.
- **D:** a sin x + bx is odd: it changes sign at −t.

> sin and tan are odd (f(−x) = −f(x)); cos is even (f(−x) = f(x)). A constant added is neither: split it off.$q$, 1, $q$csca-prep · M2.9.t003$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The graph of $y = \sin(3x + \frac{\pi}{6})$ is the graph of $y = \sin 3x$ moved left by:$q$, $q$[{"key": "a", "text": "$\\frac{\\pi}{36}$"}, {"key": "b", "text": "$\\frac{\\pi}{18}$"}, {"key": "c", "text": "$\\frac{\\pi}{2}$"}, {"key": "d", "text": "$\\frac{\\pi}{6}$"}]$q$, 'b', $q$3x + $\frac{\pi}{6}$ = 3(x + $\frac{\pi}{6}$ ÷ 3).
Replacing x by x + c moves a graph LEFT by c.
Shift = $\frac{\pi}{6}$ ÷ 3 = $\frac{\pi}{18}$.

Why not the others:
- **D:** Take ω out first: 3x + $\frac{\pi}{6}$ = 3(x + $\frac{\pi}{18}$). The shift is φ ÷ ω.
- **C:** Divide by ω, don't multiply.
- **A:** Only divide by ω = 3.

> y = sin(ωx + φ) = sin ω(x + φ/ω): the shift is φ/ω, not φ.$q$, 1, $q$csca-prep · M2.9.t004$q$);
select pg_temp.addq('csca_math', 2, 9, $q$Moving $y = \sin 4x$ left by $\frac{\pi}{12}$ gives $y = \sin(4x + \varphi)$. Find φ.$q$, $q$[{"key": "a", "text": "$-\\frac{\\pi}{3}$"}, {"key": "b", "text": "$\\frac{\\pi}{48}$"}, {"key": "c", "text": "$\\frac{\\pi}{12}$"}, {"key": "d", "text": "$\\frac{\\pi}{3}$"}]$q$, 'd', $q$Left by c: replace x by x + c.
sin 4(x + $\frac{\pi}{12}$) = sin(4x + 4 × $\frac{\pi}{12}$).
φ = $\frac{\pi}{3}$.

Why not the others:
- **C:** sin 4(x + $\frac{\pi}{12}$) = sin(4x + 4 × $\frac{\pi}{12}$): multiply by ω.
- **B:** Multiply by ω, don't divide.
- **A:** Moving LEFT adds to x: the sign is +.

> y = sin(ωx + φ) = sin ω(x + φ/ω): the shift is φ/ω, not φ.$q$, 1, $q$csca-prep · M2.9.t004$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The minimum positive period of $y = 3\sin\left(4x + \frac{\pi}{6}\right)$ is$q$, $q$[{"key": "a", "text": "$8\\pi$"}, {"key": "b", "text": "$\\frac{\\pi}{4}$"}, {"key": "c", "text": "$2\\pi$"}, {"key": "d", "text": "$\\frac{\\pi}{2}$"}]$q$, 'd', $q$Only ω changes the period; A = 3 and φ = $\frac{\pi}{6}$ do not.
T = 2π ÷ |ω| = 2π ÷ 4.
T = $\frac{\pi}{2}$.

Why not the others:
- **A:** Divide by ω: T = 2π ÷ 4.
- **B:** That is half the period (the tan rule); sin needs 2π ÷ ω.
- **C:** The 4 in front of x changes the period; the $\frac{\pi}{6}$ does not.

> Period: 2π/|ω| (sin, cos), π/|ω| (tan); A, φ and k never change it.$q$, 4, $q$csca-prep · M2.9.t101$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The minimum positive period of $y = \cos\left(3x - \frac{\pi}{6}\right) + 3$ is$q$, $q$[{"key": "a", "text": "$\\frac{2\\pi}{3}$"}, {"key": "b", "text": "$2\\pi$"}, {"key": "c", "text": "$6\\pi$"}, {"key": "d", "text": "$\\frac{\\pi}{3}$"}]$q$, 'a', $q$Only ω changes the period.
T = 2π ÷ 3.
T = $\frac{2\pi}{3}$.

Why not the others:
- **C:** Divide by ω: T = 2π ÷ 3.
- **D:** cos has period 2π like sin; π ÷ ω is for tan.
- **B:** The 3 in front of x changes the period.

> Period: 2π/|ω| (sin, cos), π/|ω| (tan); A, φ and k never change it.$q$, 4, $q$csca-prep · M2.9.t101$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The minimum positive period of $y = \tan\left(2x + \frac{2\pi}{3}\right)$ is$q$, $q$[{"key": "a", "text": "$2\\pi$"}, {"key": "b", "text": "$\\frac{\\pi}{2}$"}, {"key": "c", "text": "$\\pi$"}, {"key": "d", "text": "$\\frac{\\pi}{4}$"}]$q$, 'b', $q$tan repeats every π.
T = π ÷ |ω| = π ÷ 2.
T = $\frac{\pi}{2}$.

Why not the others:
- **C:** tan repeats every π, not 2π: T = π ÷ ω.
- **A:** Divide by ω: T = π ÷ 2.

> Period: 2π/|ω| (sin, cos), π/|ω| (tan); A, φ and k never change it.$q$, 4, $q$csca-prep · M2.9.t101$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The maximum value of $y = -2\sin\left(2x + \frac{\pi}{2}\right) + 3$ is$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "5"}, {"key": "c", "text": "2"}, {"key": "d", "text": "1"}]$q$, 'b', $q$sin(…) is between −1 and 1, so −2 sin(…) is between −2 and 2.
Add 3.
max = 2 + (3) = 5.

Why not the others:
- **D:** That is the minimum: k − |A|.
- **C:** Add the middle line 3: max = |A| + k.
- **A:** The amplitude is |A| = 2, not 1.

> max = k + |A|, min = k − |A|: the inside (ωx + φ) never matters for the max and min.$q$, 4, $q$csca-prep · M2.9.t102$q$);
select pg_temp.addq('csca_math', 2, 9, $q$The minimum value of $y = 2\cos\left(2x - \frac{\pi}{3}\right) + 2$ is$q$, $q$[{"key": "a", "text": "0"}, {"key": "b", "text": "1"}, {"key": "c", "text": "4"}, {"key": "d", "text": "−2"}]$q$, 'a', $q$cos(…) is between −1 and 1, so 2 cos(…) is between −2 and 2.
Add 2.
min = −2 + (2) = 0.

Why not the others:
- **C:** That is the maximum.
- **D:** Add the middle line 2: min = k − |A|.
- **B:** The amplitude is |A| = 2, not 1.

> max = k + |A|, min = k − |A|: the inside (ωx + φ) never matters for the max and min.$q$, 4, $q$csca-prep · M2.9.t102$q$);
select pg_temp.addq('csca_math', 2, 9, $q$For y = cos x, which of the following is true?$q$, $q$[{"key": "a", "text": "Its graph is symmetric about the origin."}, {"key": "b", "text": "It is an odd function."}, {"key": "c", "text": "Its range is $(-1, 1)$."}, {"key": "d", "text": "Its maximum value is 1."}]$q$, 'd', $q$- **A** (false): That is sin (odd); cos is symmetric about the y-axis.
- **B** (false): cos(−x) = cos x: even, not odd.
- **C** (false): The ends are reached: the range is [−1, 1].
- **D** (true): cos 0 = 1 and cos never exceeds 1.$q$, 4, $q$csca-prep · M2.9.sp101$q$);
select pg_temp.addq('csca_math', 2, 9, $q$Which statement about y = cos x is false?$q$, $q$[{"key": "a", "text": "It is increasing on $[0, \\pi]$."}, {"key": "b", "text": "It is an even function."}, {"key": "c", "text": "Its maximum value is 1."}, {"key": "d", "text": "Its minimum positive period is $2\\pi$."}]$q$, 'a', $q$- **A** (false): It DEcreases from 1 to −1 there.
- **B** (true): cos(−x) = cos x.
- **C** (true): cos 0 = 1 and cos never exceeds 1.
- **D** (true): cos(x + 2π) = cos x and no smaller shift works.$q$, 4, $q$csca-prep · M2.9.sp101$q$);
select pg_temp.addq('csca_math', 2, 9, $q$Which statement about the function y = tan x is correct?$q$, $q$[{"key": "a", "text": "It is an odd function."}, {"key": "b", "text": "Its minimum positive period is $2\\pi$."}, {"key": "c", "text": "It is defined for every real x."}, {"key": "d", "text": "It is an even function."}]$q$, 'a', $q$- **A** (true): tan(−x) = −tan x.
- **B** (false): tan repeats every π.
- **C** (false): Not at π/2 + kπ.
- **D** (false): tan(−x) = −tan x: odd.$q$, 4, $q$csca-prep · M2.9.sp102$q$);
select pg_temp.addq('csca_math', 2, 9, $q$Which statement about y = tan x is false?$q$, $q$[{"key": "a", "text": "It has no maximum value."}, {"key": "b", "text": "Its minimum positive period is $\\pi$."}, {"key": "c", "text": "It is not defined at $x = \\frac{\\pi}{2}$."}, {"key": "d", "text": "Its minimum positive period is $2\\pi$."}]$q$, 'd', $q$- **A** (true): Its range is all real numbers.
- **B** (true): tan(x + π) = tan x.
- **C** (true): cos(π/2) = 0, and tan = sin ÷ cos.
- **D** (false): tan repeats every π.$q$, 4, $q$csca-prep · M2.9.sp102$q$);
select pg_temp.addq('csca_math', 2, 9, $q$Which function is even?$q$, $q$[{"key": "a", "text": "$y = \\cos x$"}, {"key": "b", "text": "$y = \\sin x$"}, {"key": "c", "text": "$y = \\tan x$"}, {"key": "d", "text": "$y = \\sin x + \\cos x$"}]$q$, 'a', $q$Even means f(−x) = f(x): the graph is symmetric about the y-axis.
cos(−x) = cos x.
sin and tan are odd.

Why not the others:
- **B:** sin(−x) = −sin x: odd.
- **C:** tan(−x) = −tan x: odd.
- **D:** At x = −π/4 it is 0 but at π/4 it is √2: neither.$q$, 1, $q$csca-prep · M2.9.q001$q$);
select pg_temp.addq('csca_math', 2, 9, $q$What is the period of $y = \tan x$?$q$, $q$[{"key": "a", "text": "$2\\pi$"}, {"key": "b", "text": "$\\frac{\\pi}{2}$"}, {"key": "c", "text": "$4\\pi$"}, {"key": "d", "text": "$\\pi$"}]$q$, 'd', $q$tan x = sin x ÷ cos x.
Half a turn changes the sign of both sin and cos, so the quotient stays the same.
So tan repeats every π.

Why not the others:
- **A:** 2π is the period of sin and cos.
- **B:** tan(x + π/2) ≠ tan x.
- **C:** 4π is a repeat but not the smallest one.$q$, 1, $q$csca-prep · M2.9.q002$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$Starting from point O, a student walks 12 m east, then turns and goes 16 m north. How far is the student from O in a straight line?$q$, $q$[{"key": "a", "text": "28 m"}, {"key": "b", "text": "20 m"}, {"key": "c", "text": "400 m"}, {"key": "d", "text": "4 m"}]$q$, 'b', $q$The two legs are perpendicular, so they form a right triangle.
Displacement = √(12² + 16²) = √(144 + 256) = √400.
= 20 m (a 3-4-5 triangle scaled by 4).

Why not the others:
- **A:** That is the DISTANCE (path length). Displacement is the straight line from start to finish: use Pythagoras.
- **D:** The legs are perpendicular, not opposite: you can't subtract them.
- **C:** You forgot the square root: √(12² + 16²).

> Distance adds path lengths; displacement is the single arrow from the start to the end.$q$, 1, $q$csca-prep · P1.1.t001$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A drone flies 3 m due east and then 4 m due north. What total DISTANCE does the drone cover?$q$, $q$[{"key": "a", "text": "1 m"}, {"key": "b", "text": "7 m"}, {"key": "c", "text": "14 m"}, {"key": "d", "text": "5 m"}]$q$, 'b', $q$Distance is the total length of the path, direction ignored.
Distance = 3 + 4.
= 7 m.

Why not the others:
- **D:** That is the displacement (straight line). Distance is the whole path: 3 + 4.
- **A:** Distance never cancels: add every piece of the path.

> Distance adds path lengths; displacement is the single arrow from the start to the end.$q$, 1, $q$csca-prep · P1.1.t001$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A car travels at 72 km/h. What is its speed in m/s?$q$, $q$[{"key": "a", "text": "259.2 m/s"}, {"key": "b", "text": "1.2 m/s"}, {"key": "c", "text": "1200 m/s"}, {"key": "d", "text": "20 m/s"}]$q$, 'd', $q$1 km/h = 1000 m ÷ 3600 s = 1/3.6 m/s.
72 km/h = 72 ÷ 3.6.
= 20 m/s.

Why not the others:
- **A:** Wrong way round: km/h → m/s means DIVIDE by 3.6 (m/s is the bigger unit).
- **C:** You changed km to m and hours to MINUTES — divide by 60 once more (3600 s in an hour).
- **B:** You only divided by 60. 1 km/h = 1000 m / 3600 s, so divide by 3.6.

> Converting units: change both the length and the time unit; m/s × 3.6 = km/h.$q$, 1, $q$csca-prep · P1.1.t003$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A bus travels at 10 m/s. What is this speed in km/h?$q$, $q$[{"key": "a", "text": "$\\frac{25}{9}$ km/h"}, {"key": "b", "text": "600 km/h"}, {"key": "c", "text": "36 km/h"}, {"key": "d", "text": "$3.6\\times10^{4}$ km/h"}]$q$, 'c', $q$1 m/s = 3600 m per hour = 3.6 km/h.
10 m/s = 10 × 3.6.
= 36 km/h.

Why not the others:
- **B:** One hour is 3600 s, and 1 km is 1000 m: multiply by 3.6, not 60.
- **D:** You converted seconds to hours but forgot metres → kilometres (÷1000).
- **A:** Wrong way round: m/s → km/h means MULTIPLY by 3.6.

> Converting units: change both the length and the time unit; m/s × 3.6 = km/h.$q$, 1, $q$csca-prep · P1.1.t003$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A bus moves along a straight road from position x = 16 m to x = 40 m in 6 s. What is its average velocity?$q$, $q$[{"key": "a", "text": "$\\frac{20}{3}$ m/s"}, {"key": "b", "text": "$\\frac{28}{3}$ m/s"}, {"key": "c", "text": "144 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'd', $q$Displacement Δx = x₂ − x₁ = 40 − 16 = 24 m.
Time Δt = 6 s.
Average velocity = Δx ÷ Δt = 24 ÷ 6 = 4 m/s.

Why not the others:
- **A:** You used the final position, not the CHANGE in position (Δx = x₂ − x₁).
- **B:** You added the positions. Displacement = final position − initial position.
- **C:** You multiplied by the time instead of dividing.

> Average velocity = displacement ÷ time, and displacement is the change in position (final − initial).$q$, 1, $q$csca-prep · P1.1.t007$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A toy car moves along a straight track from x = 5 m to x = 29 m with an average velocity of 3 m/s. How long does this take?$q$, $q$[{"key": "a", "text": "$\\frac{34}{3}$ s"}, {"key": "b", "text": "$\\frac{29}{3}$ s"}, {"key": "c", "text": "72 s"}, {"key": "d", "text": "8 s"}]$q$, 'd', $q$Δx = 29 − 5 = 24 m.
Average velocity = Δx/Δt, so Δt = Δx ÷ v̄ = 24 ÷ 3.
Δt = 8 s.

Why not the others:
- **C:** time = displacement ÷ velocity, not ×.
- **B:** You used the final position instead of the displacement 24 m.
- **A:** You added the positions; displacement is their difference.

> Average velocity = displacement ÷ time, and displacement is the change in position (final − initial).$q$, 1, $q$csca-prep · P1.1.t007$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$In 3 s a motorbike slows uniformly from 10 m/s to 4 m/s. Find its acceleration.$q$, $q$[{"key": "a", "text": "$-\\frac{10}{3}$ m/s²"}, {"key": "b", "text": "$-\\frac{14}{3}$ m/s²"}, {"key": "c", "text": "−2 m/s²"}, {"key": "d", "text": "2 m/s²"}]$q$, 'c', $q$Change = final − start = 4 − 10 = −6 m/s.
a = change ÷ time = −6 ÷ 3.
a = −2 m/s² (minus means it is slowing down).

Why not the others:
- **D:** It is slowing down: the change (final − start) is negative, so a is negative.
- **A:** Use the CHANGE in speed: final − start = 4 − 10.
- **B:** The change is final − start, not a sum of the speeds.

> Acceleration is the change in velocity each second: a = (v − u)/t. Speeding up: a > 0; slowing down: a < 0.$q$, 1, $q$csca-prep · P1.1.t008$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A motorbike accelerates steadily at 4 m/s² for 7 s. By how much does its speed increase?$q$, $q$[{"key": "a", "text": "28 m/s"}, {"key": "b", "text": "$\\frac{4}{7}$ m/s"}, {"key": "c", "text": "11 m/s"}, {"key": "d", "text": "98 m/s"}]$q$, 'a', $q$4 m/s² means the speed grows by 4 m/s each second.
In 7 s: Δv = a × t = 4 × 7.
Δv = 28 m/s.

Why not the others:
- **B:** 4 m/s² means 4 m/s more EVERY second: multiply by the time.
- **C:** Multiply: each of the 7 seconds adds 4 m/s.
- **D:** ½at² is a distance; the speed change is a × t.

> Acceleration is the change in velocity each second: a = (v − u)/t. Speeding up: a > 0; slowing down: a < 0.$q$, 1, $q$csca-prep · P1.1.t008$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$Which of the following quantities is a vector?$q$, $q$[{"key": "a", "text": "displacement"}, {"key": "b", "text": "time"}, {"key": "c", "text": "speed"}, {"key": "d", "text": "distance"}]$q$, 'a', $q$Vectors: displacement, velocity, acceleration, force, momentum.
Scalars: distance, speed, time, mass, energy.
Displacement says how far AND which way.

Why not the others:
- **D:** Distance is only a length — no direction.
- **C:** Speed is the size of velocity only — a scalar.
- **B:** Time has no direction.$q$, 4, $q$csca-prep · P1.1.q001$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$Which of the following is NOT a vector quantity?$q$, $q$[{"key": "a", "text": "acceleration"}, {"key": "b", "text": "displacement"}, {"key": "c", "text": "speed"}, {"key": "d", "text": "velocity"}]$q$, 'c', $q$Speed tells only how fast.
Velocity = speed + direction.
So speed is the scalar here.

Why not the others:
- **D:** Velocity has a direction (e.g. 5 m/s north).
- **A:** Acceleration has a direction (e.g. g points down).
- **B:** Displacement has a direction.$q$, 4, $q$csca-prep · P1.1.q002$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A runner completes exactly one lap of a 400 m track in 80 s. Her average speed and average velocity are:$q$, $q$[{"key": "a", "text": "0 and 0"}, {"key": "b", "text": "5 m/s and 5 m/s"}, {"key": "c", "text": "0 and 5 m/s"}, {"key": "d", "text": "5 m/s and 0"}]$q$, 'd', $q$Average speed = 400 m / 80 s = 5 m/s.
Displacement after a full lap = 0.
Average velocity = 0 / 80 = 0.

Why not the others:
- **B:** She ends where she started: displacement 0, so average velocity 0.
- **C:** Speed uses the 400 m path, so it is not 0.
- **A:** She did run 400 m, so the average speed is 5 m/s.$q$, 4, $q$csca-prep · P1.1.q003$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A car's speedometer shows the car's:$q$, $q$[{"key": "a", "text": "instantaneous speed"}, {"key": "b", "text": "average speed for the trip"}, {"key": "c", "text": "displacement per hour"}, {"key": "d", "text": "average velocity"}]$q$, 'a', $q$The needle shows how fast the car is going right now.
That is the instantaneous speed.
It is the size of the instantaneous velocity.

Why not the others:
- **B:** It changes every moment; a trip average would be one fixed number.
- **D:** It shows no direction, so it is not a velocity.
- **C:** Displacement per hour would be an average velocity.$q$, 4, $q$csca-prep · P1.1.q004$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A car goes round a bend at a constant speed of 15 m/s. Its acceleration is:$q$, $q$[{"key": "a", "text": "15 m/s²"}, {"key": "b", "text": "zero, because the speed is constant"}, {"key": "c", "text": "in the direction the car is moving"}, {"key": "d", "text": "not zero, because the direction of the velocity changes"}]$q$, 'd', $q$Velocity includes direction.
Turning changes the direction, so the velocity changes.
A changing velocity means an acceleration (towards the centre of the bend).

Why not the others:
- **B:** Acceleration is the rate of change of VELOCITY; the direction changes.
- **A:** Speed (m/s) and acceleration (m/s²) are different things.
- **C:** At constant speed nothing speeds it up along its path; the acceleration points into the bend.$q$, 4, $q$csca-prep · P1.1.q005$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$The average speed of an object equals the size of its average velocity when:$q$, $q$[{"key": "a", "text": "always"}, {"key": "b", "text": "it returns to its starting point"}, {"key": "c", "text": "it moves in a circle at constant speed"}, {"key": "d", "text": "it moves in a straight line without turning back"}]$q$, 'd', $q$Speed uses distance; velocity uses displacement.
They are equal in size only when distance = |displacement|.
That happens for straight-line motion in one direction.

Why not the others:
- **C:** On a circle the path is longer than the straight-line displacement.
- **B:** Returning means displacement 0 but distance > 0.
- **A:** Not always: turning or reversing makes the distance bigger.$q$, 4, $q$csca-prep · P1.1.q006$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$Which statement about scalars and vectors is correct?$q$, $q$[{"key": "a", "text": "Force is a vector."}, {"key": "b", "text": "Displacement is always equal to the distance travelled."}, {"key": "c", "text": "Time is a vector because it only goes forward."}, {"key": "d", "text": "Two vectors of 3 and 4 units always add to 7 units."}]$q$, 'a', $q$- **A** (true): A push or pull in some direction.
- **B** (false): Only for one-way straight-line motion.
- **C** (false): It has no direction in space: scalar.
- **D** (false): Only if they point the same way; at 90° they give 5.$q$, 4, $q$csca-prep · P1.1.sp001$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$Which statement about scalars and vectors is incorrect?$q$, $q$[{"key": "a", "text": "Distance is a vector."}, {"key": "b", "text": "Velocity is a vector; speed is a scalar."}, {"key": "c", "text": "Acceleration is a vector."}, {"key": "d", "text": "Force is a vector."}]$q$, 'a', $q$- **A** (false): It is a scalar (path length).
- **B** (true): Velocity has a direction.
- **C** (true): It has a direction (e.g. g down).
- **D** (true): A push or pull in some direction.$q$, 4, $q$csca-prep · P1.1.sp001$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A boy walks 30 m east, then 40 m north, in 50 s. Which statement is correct?$q$, $q$[{"key": "a", "text": "His displacement is 70 m."}, {"key": "b", "text": "His displacement is 10 m."}, {"key": "c", "text": "His average velocity has size 1 m/s."}, {"key": "d", "text": "His displacement points due north."}]$q$, 'c', $q$- **A** (false): 70 m is the distance.
- **B** (false): Perpendicular legs don't subtract: √(900 + 1600) = 50.
- **C** (true): 50 m / 50 s.
- **D** (false): It points north-east (from start to finish).$q$, 4, $q$csca-prep · P1.1.sp002$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A boy walks 30 m east, then 40 m north, in 50 s. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "His average speed is 1.4 m/s."}, {"key": "b", "text": "His displacement is 50 m."}, {"key": "c", "text": "His average velocity has size 1 m/s."}, {"key": "d", "text": "His average velocity has size 1.4 m/s."}]$q$, 'd', $q$- **A** (true): 70 / 50.
- **B** (true): √(30² + 40²) = 50.
- **C** (true): 50 m / 50 s.
- **D** (false): That is the average speed.$q$, 4, $q$csca-prep · P1.1.sp002$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A cyclist’s trip computer shows that she rode 24 km in a total time of 4 h. What was her average speed?$q$, $q$[{"key": "a", "text": "6 km/h"}, {"key": "b", "text": "96 km/h"}, {"key": "c", "text": "3 km/h"}, {"key": "d", "text": "24 km/h"}]$q$, 'a', $q$Average speed = total distance ÷ total time.
Total distance 24 km, total time 4 h.
24 ÷ 4 = 6 km/h.

Why not the others:
- **B:** Average speed = distance ÷ time, not ×.
- **D:** 24 km is the distance; divide it by the time, 4 h.
- **C:** Total distance ÷ total time; do not halve it.

> Average speed = total distance ÷ total time (stops included).$q$, 1, $q$csca-prep · P1.1.t016$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A cyclist averages 15 km/h on a 30 km ride. How long does the ride take?$q$, $q$[{"key": "a", "text": "450 h"}, {"key": "b", "text": "4 h"}, {"key": "c", "text": "0.5 h"}, {"key": "d", "text": "2 h"}]$q$, 'd', $q$time = total distance ÷ average speed.
Distance 30 km, average speed 15 km/h.
30 ÷ 15 = 2 h.

Why not the others:
- **A:** time = distance ÷ speed.
- **C:** Upside down: time = distance ÷ speed.
- **B:** No 2 here: time = distance ÷ average speed.

> Average speed = total distance ÷ total time (stops included).$q$, 1, $q$csca-prep · P1.1.t016$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$An object moves from A to C along two semicircles, each of radius 4 m (A, B and C lie on one straight line). The trip takes 2 s. What is the size of its average velocity?$q$, $q$[{"key": "a", "text": "$4\\pi$ m/s"}, {"key": "b", "text": "$2\\pi$ m/s"}, {"key": "c", "text": "4 m/s"}, {"key": "d", "text": "8 m/s"}]$q$, 'd', $q$Displacement = straight line from A to C = two diameters = 4R = 16 m.
Average velocity = displacement ÷ time = 16 ÷ 2.
= 8 m/s.

Why not the others:
- **A:** That is the average SPEED (path 2πR ÷ time). Velocity uses the straight-line displacement AC = 4R.
- **C:** One semicircle moves it 2R; two semicircles move it 4R = 16 m.
- **B:** That is one semicircle’s path ÷ time; velocity needs the displacement AC = 4R.

> Average velocity = straight-line displacement ÷ time; average speed = path length ÷ time. On curves they differ.$q$, 4, $q$csca-prep · P1.1.t017$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$An object moves from A to C along two semicircles, each of radius 4 m (A, B and C lie on one straight line). The trip takes 4 s. What is its average SPEED?$q$, $q$[{"key": "a", "text": "4 m/s"}, {"key": "b", "text": "$\\pi$ m/s"}, {"key": "c", "text": "$4\\pi$ m/s"}, {"key": "d", "text": "$2\\pi$ m/s"}]$q$, 'd', $q$Path = two semicircles = 2 × πR = 8π m.
Average speed = path ÷ time = 8π ÷ 4.
= $2\pi$ m/s.

Why not the others:
- **A:** That is the average velocity (straight line AC); average speed uses the path length.
- **B:** Two semicircles: the path is 2 × πR.
- **C:** A semicircle is πR long, not 2πR.

> Average velocity = straight-line displacement ÷ time; average speed = path length ÷ time. On curves they differ.$q$, 4, $q$csca-prep · P1.1.t017$q$);
select pg_temp.addq('csca_phy', 1, 1, $q$A car drives 9 km east and then 12 km north, taking 1 h in total. What is the size of its average velocity?$q$, $q$[{"key": "a", "text": "12 km/h"}, {"key": "b", "text": "21 km/h"}, {"key": "c", "text": "15 km/h"}, {"key": "d", "text": "30 km/h"}]$q$, 'c', $q$Displacement = √(9² + 12²) = 15 km (a 3-4-5 triangle).
Average velocity = 15 ÷ 1.
= 15 km/h.

Why not the others:
- **B:** That is the average SPEED, (9 + 12) ÷ time. Velocity uses the straight-line displacement √(9² + 12²) = 15 km.
- **A:** That is only the last leg; the displacement goes from start to finish, 15 km.

> Displacement is the straight line from start to finish (Pythagoras for east-then-north); average velocity = displacement ÷ time.$q$, 4, $q$csca-prep · P1.1.t018$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 20 N force pulls a block 6 m along a horizontal floor. The force acts at 60° above the horizontal. How much work does this force do?$q$, $q$[{"key": "a", "text": "120 J"}, {"key": "b", "text": "30 J"}, {"key": "c", "text": "60 J"}, {"key": "d", "text": "$\\frac{10}{3}$ J"}]$q$, 'c', $q$Angle between the force and the motion: θ = 60°.
W = Fs cos θ = 20 × 6 × cos 60°.
W = 60 J.

Why not the others:
- **A:** Only the part of the force along the motion does work: multiply by cos θ.
- **D:** Work = force × distance (× cos θ), not force ÷ distance.

> Work counts only the force component along the movement: F cos θ.$q$, 1, $q$csca-prep · P1.10.t001$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A motor lifts a 20 kg load through a height of 6 m at constant speed in 10 s (g = 10 m/s²). What is the motor's power output?$q$, $q$[{"key": "a", "text": "$1.2\\times10^{4}$ W"}, {"key": "b", "text": "12 W"}, {"key": "c", "text": "1200 W"}, {"key": "d", "text": "120 W"}]$q$, 'd', $q$Work = mgh = 20 × 10 × 6 = 1200 J.
Power = work ÷ time = 1200 / 10.
P = 120 W.

Why not the others:
- **B:** The force needed is the WEIGHT mg, not m: multiply by g.
- **C:** That is the WORK (J). Power = work ÷ time.
- **A:** Power = work ÷ time, not × time.

> Lifting at constant speed: the force equals the weight, so the work is mgh and the power is mgh/t.$q$, 1, $q$csca-prep · P1.10.t003$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 2 kg crate slides 19 m across a level floor (coefficient of friction 0.1, g = 10 m/s²). How much work is done against friction?$q$, $q$[{"key": "a", "text": "38 J"}, {"key": "b", "text": "380 J"}, {"key": "c", "text": "3.8 J"}, {"key": "d", "text": "2 J"}]$q$, 'a', $q$Friction f = μmg = 0.1 × 2 × 10 = 2 N.
Work against friction = f × s = 2 × 19.
W = 38 J (friction itself does −38 J).

Why not the others:
- **C:** Friction is μ × normal force = μmg; you left out g.
- **D:** That is the friction force; work = force × distance.
- **B:** On a level floor the weight does no work; the friction force is μmg.

> Work done by friction on a level surface: W = −μmg s (it takes energy away).$q$, 1, $q$csca-prep · P1.10.t006$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 20 kg box slides along a level floor (μ = 0.4, g = 10 m/s²). By the time it stops, 720 J has been done against friction. How far did it slide?$q$, $q$[{"key": "a", "text": "90 m"}, {"key": "b", "text": "18 m"}, {"key": "c", "text": "3.6 m"}, {"key": "d", "text": "9 m"}]$q$, 'd', $q$Friction f = μmg = 80 N.
W = f s → s = W ÷ f = 720 ÷ 80.
s = 9 m.

Why not the others:
- **A:** Divide by the friction FORCE μmg = 80 N.
- **C:** Divide by the friction force μmg, not the weight.

> Work done by friction on a level surface: W = −μmg s (it takes energy away).$q$, 1, $q$csca-prep · P1.10.t006$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A pump does 1200 J of work in 2 s. What is its power?$q$, $q$[{"key": "a", "text": "1200 W"}, {"key": "b", "text": "2400 W"}, {"key": "c", "text": "600 W"}, {"key": "d", "text": "300 W"}]$q$, 'c', $q$Power = work done ÷ time taken.
P = 1200 ÷ 2.
P = 600 W.

Why not the others:
- **B:** Power = work ÷ time, not ×.
- **A:** That is the work (J); divide by the time.

> Power is the rate of doing work: P = W/t (1 W = 1 J/s).$q$, 1, $q$csca-prep · P1.10.t007$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 300 W motor has to do 1500 J of work. How long does it take?$q$, $q$[{"key": "a", "text": "1500 s"}, {"key": "b", "text": "$4.5\\times10^{5}$ s"}, {"key": "c", "text": "5 s"}, {"key": "d", "text": "0.2 s"}]$q$, 'c', $q$P = W/t → t = W ÷ P.
t = 1500 ÷ 300.
t = 5 s.

Why not the others:
- **B:** t = W ÷ P, not W × P.
- **D:** Upside down: t = W ÷ P.
- **A:** That is the work, not a time.

> Power is the rate of doing work: P = W/t (1 W = 1 J/s).$q$, 1, $q$csca-prep · P1.10.t007$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A car moves at a steady 30 m/s while its engine provides a driving force of 4000 N. What power does the engine deliver?$q$, $q$[{"key": "a", "text": "4000 W"}, {"key": "b", "text": "$6\\times10^{4}$ W"}, {"key": "c", "text": "$1.2\\times10^{5}$ W"}, {"key": "d", "text": "$\\frac{400}{3}$ W"}]$q$, 'c', $q$Power = force × velocity.
P = 4000 × 30.
P = $1.2\times10^{5}$ W.

Why not the others:
- **D:** P = F × v, not F ÷ v.
- **A:** That is the force; power = force × speed.
- **B:** Do not halve: at a steady speed P = Fv.

> P = Fv: for a given power, a bigger driving force means a lower speed.$q$, 1, $q$csca-prep · P1.10.t008$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A car's engine delivers 2000 W while the driving force is 200 N. How fast is the car moving?$q$, $q$[{"key": "a", "text": "2000 m/s"}, {"key": "b", "text": "0.1 m/s"}, {"key": "c", "text": "$4\\times10^{5}$ m/s"}, {"key": "d", "text": "10 m/s"}]$q$, 'd', $q$P = Fv → v = P ÷ F.
v = 2000 ÷ 200.
v = 10 m/s.

Why not the others:
- **C:** v = P ÷ F, not P × F.
- **B:** Upside down: v = P ÷ F.
- **A:** That is the power, not a speed.

> P = Fv: for a given power, a bigger driving force means a lower speed.$q$, 1, $q$csca-prep · P1.10.t008$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A horse pulls a cart 3 m along a straight road with a steady 40 N force pointing the way the cart moves. How much work does the horse do on the cart?$q$, $q$[{"key": "a", "text": "43 J"}, {"key": "b", "text": "120 J"}, {"key": "c", "text": "$\\frac{40}{3}$ J"}, {"key": "d", "text": "60 J"}]$q$, 'b', $q$The force points along the motion: θ = 0°, cos 0° = 1, so this is positive work W = Fs.
W = 40 × 3.
W = 120 J.

Why not the others:
- **C:** Work = force × distance, not force ÷ distance.
- **A:** Multiply, do not add: W = F × s.
- **D:** There is no ½ in W = Fs (the ½ belongs to kinetic energy, ½mv²).

> Positive work: when the force points the same way as the motion (θ = 0°), all of it does work: W = Fs.$q$, 1, $q$csca-prep · P1.10.t012$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A force pointing the same way as the motion does 240 J of work while it moves a box 6 m. How big is the force?$q$, $q$[{"key": "a", "text": "$2.5\\times10^{-2}$ N"}, {"key": "b", "text": "40 N"}, {"key": "c", "text": "234 N"}, {"key": "d", "text": "1440 N"}]$q$, 'b', $q$Positive work: W = Fs (force along the motion).
F = W ÷ s = 240 ÷ 6.
F = 40 N.

Why not the others:
- **D:** Divide, do not multiply: F = W ÷ s.
- **A:** Upside down: F = W ÷ s.
- **C:** W = F × s, so undo the × with ÷: F = W ÷ s.

> Positive work: when the force points the same way as the motion (θ = 0°), all of it does work: W = Fs.$q$, 1, $q$csca-prep · P1.10.t012$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 40 N force pushes a trolley in the direction it moves and does 120 J of work. How far does the trolley move?$q$, $q$[{"key": "a", "text": "3 m"}, {"key": "b", "text": "80 m"}, {"key": "c", "text": "4800 m"}, {"key": "d", "text": "$\\frac{1}{3}$ m"}]$q$, 'a', $q$W = Fs → s = W ÷ F.
s = 120 ÷ 40.
s = 3 m.

Why not the others:
- **C:** Divide, do not multiply: s = W ÷ F.
- **D:** Upside down: s = W ÷ F.
- **B:** W = F × s, so s = W ÷ F (divide, do not subtract).

> Positive work: when the force points the same way as the motion (θ = 0°), all of it does work: W = Fs.$q$, 1, $q$csca-prep · P1.10.t012$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 10 N force acts on a trolley at 90° (right angles) to the direction it moves. The trolley moves 2 m. How much work does this force do?$q$, $q$[{"key": "a", "text": "10 J"}, {"key": "b", "text": "0 J"}, {"key": "c", "text": "−20 J"}, {"key": "d", "text": "20 J"}]$q$, 'b', $q$W = Fs cos θ with θ = 90°.
cos 90° = 0, so W = 10 × 2 × 0.
W = 0 J (zero work).

Why not the others:
- **D:** That would be for a force ALONG the motion (θ = 0°). At 90°, cos 90° = 0, so W = 0.
- **A:** cos 90° is 0, not ½: W = Fs × 0 = 0.
- **C:** Negative work is for a force OPPOSITE the motion (180°). At 90° the work is zero.

> Zero work: a force at right angles to the motion (θ = 90°) does no work, because cos 90° = 0.$q$, 1, $q$csca-prep · P1.10.t013$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A boy holds a 5 kg bag at a fixed height and walks 6 m along a level road. His upward force on the bag is at 90° to the way it moves. How much work does his upward force do on the bag? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "30 J"}, {"key": "b", "text": "300 J"}, {"key": "c", "text": "0 J"}, {"key": "d", "text": "50 J"}]$q$, 'c', $q$Upward force, sideways motion: θ = 90°.
W = Fs cos 90° = Fs × 0.
W = 0 J (the mass and distance do not matter).

Why not the others:
- **B:** The upward force (mg) is at 90° to the horizontal motion: W = mg·s·cos 90° = 0.
- **A:** At 90° no work is done at all, whatever the mass and distance.
- **D:** That is the size of the force (the weight), not the work.

> Zero work: a force at right angles to the motion (θ = 90°) does no work, because cos 90° = 0.$q$, 1, $q$csca-prep · P1.10.t013$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A box slides 4 m along a floor. The friction force on it is 10 N, pointing opposite to the motion. How much work does friction do on the box?$q$, $q$[{"key": "a", "text": "−40 J"}, {"key": "b", "text": "40 J"}, {"key": "c", "text": "0 J"}, {"key": "d", "text": "−2.5 J"}]$q$, 'a', $q$Friction acts against the motion: θ = 180°, cos 180° = −1.
W = −Fs = −10 × 4.
W = −40 J (negative work: friction takes energy away).

Why not the others:
- **B:** Friction points OPPOSITE the motion: θ = 180°, cos 180° = −1, so the work is negative.
- **C:** Zero work is for a force at 90°. Friction is at 180°: W = −Fs.
- **D:** Multiply, do not divide: W = −F × s.

> Negative work: a force opposite to the motion (θ = 180°, cos 180° = −1) does W = −Fs; it takes energy away (friction, brakes, gravity on a rising ball).$q$, 1, $q$csca-prep · P1.10.t019$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 3 kg ball is thrown straight up and rises 5 m. How much work does gravity do on the ball on the way up? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "−15 J"}, {"key": "b", "text": "−150 J"}, {"key": "c", "text": "150 J"}, {"key": "d", "text": "0 J"}]$q$, 'b', $q$Gravity (mg = 30 N) points down; the ball moves up: θ = 180°.
W = −Fs = −30 × 5.
W = −150 J.

Why not the others:
- **C:** Gravity points DOWN while the ball moves UP: θ = 180°, so the work is negative.
- **D:** Gravity is not at 90° here; it is exactly opposite the motion: W = −mgh.
- **A:** Use the weight mg = 30 N, not the mass.

> Negative work: a force opposite to the motion (θ = 180°, cos 180° = −1) does W = −Fs; it takes energy away (friction, brakes, gravity on a rising ball).$q$, 1, $q$csca-prep · P1.10.t019$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A motor lifts a 50 kg load up through a height of 2 m at a steady speed in 10 s. What is its power? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "1000 W"}, {"key": "b", "text": "10000 W"}, {"key": "c", "text": "10 W"}, {"key": "d", "text": "100 W"}]$q$, 'd', $q$Work to lift it: W = mgh = 50 × 10 × 2 = 1000 J.
P = W ÷ t = 1000 ÷ 10.
P = 100 W.

Why not the others:
- **C:** Use the weight mg = 500 N, not the mass: P = mgh/t.
- **B:** Divide by the time, do not multiply: power = work ÷ time.
- **A:** That is the work done (mgh); power is work ÷ time.

> Lifting power: P = W/t = mgh/t (the work is mgh, done in t seconds).$q$, 1, $q$csca-prep · P1.10.t020$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 500 W motor lifts a load up through a height of 2 m at a steady speed in 2 s. What is the mass of the load? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "500 kg"}, {"key": "b", "text": "25 kg"}, {"key": "c", "text": "0.02 kg"}, {"key": "d", "text": "50 kg"}]$q$, 'd', $q$P = mgh/t → m = Pt ÷ (gh).
m = 500 × 2 ÷ (10 × 2) = 1000 ÷ 20.
m = 50 kg.

Why not the others:
- **A:** You forgot g: m = Pt ÷ (gh).
- **B:** Multiply P by the time first: m = Pt ÷ (gh).
- **C:** Upside down: m = Pt ÷ (gh).

> Lifting power: P = W/t = mgh/t (the work is mgh, done in t seconds).$q$, 1, $q$csca-prep · P1.10.t020$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$How long does a 250 W motor take to lift a 10 kg load up through a height of 5 m at a steady speed? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "2 s"}, {"key": "b", "text": "0.2 s"}, {"key": "c", "text": "0.5 s"}, {"key": "d", "text": "4 s"}]$q$, 'a', $q$P = mgh/t → t = mgh ÷ P.
t = 500 ÷ 250.
t = 2 s.

Why not the others:
- **C:** Upside down: t = mgh ÷ P.
- **B:** Use the weight mg = 100 N: t = mgh ÷ P.

> Lifting power: P = W/t = mgh/t (the work is mgh, done in t seconds).$q$, 1, $q$csca-prep · P1.10.t020$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 5 kg coconut falls 20 m from a tree to the ground. How much work does gravity do on it? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "70 J"}, {"key": "b", "text": "100 J"}, {"key": "c", "text": "1000 J"}, {"key": "d", "text": "−1000 J"}]$q$, 'c', $q$Gravity’s force = weight = mg = 50 N, pointing down; the fall is 20 m down.
Same direction (θ = 0°): W = Fs = 50 × 20.
W = 1000 J.

Why not the others:
- **B:** Gravity’s force is the weight mg = 50 N, not the mass.
- **D:** Gravity points DOWN and the coconut moves DOWN: same direction, so the work is positive.
- **A:** Multiply: W = F × s = mg × h.

> Gravity does positive work on anything falling: W = mg × (height fallen).$q$, 1, $q$csca-prep · P1.10.t022$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$Gravity does 20 J of work on a 1 kg stone as it falls. How far does the stone fall? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "2 m"}, {"key": "b", "text": "200 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "0.5 m"}]$q$, 'a', $q$W = Fs with F = mg = 10 N.
h = W ÷ (mg) = 20 ÷ 10.
h = 2 m.

Why not the others:
- **C:** Divide by the weight mg = 10 N, not the mass.
- **D:** Upside down: h = W ÷ (mg).
- **B:** Divide: s = W ÷ F.

> Gravity does positive work on anything falling: W = mg × (height fallen).$q$, 1, $q$csca-prep · P1.10.t022$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A worker pushes a crate 5 m along the floor with a horizontal force of 150 N, taking 10 s. What is the average power of the worker’s push?$q$, $q$[{"key": "a", "text": "750 W"}, {"key": "b", "text": "75 W"}, {"key": "c", "text": "7500 W"}, {"key": "d", "text": "300 W"}]$q$, 'b', $q$Work: W = Fs = 150 × 5 = 750 J.
P = W ÷ t = 750 ÷ 10.
P = 75 W.

Why not the others:
- **A:** That is the work; power = work ÷ time.
- **C:** Divide by the time, do not multiply.
- **D:** P = (F × s) ÷ t.

> Two steps: work W = Fs, then power P = W/t.$q$, 1, $q$csca-prep · P1.10.t028$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A worker who can deliver 200 W pushes a crate 5 m with a horizontal force of 200 N. How long does it take?$q$, $q$[{"key": "a", "text": "5 s"}, {"key": "b", "text": "0.2 s"}, {"key": "c", "text": "$2\\times10^{5}$ s"}, {"key": "d", "text": "1 s"}]$q$, 'a', $q$Work: W = 200 × 5 = 1000 J.
t = W ÷ P = 1000 ÷ 200.
t = 5 s.

Why not the others:
- **B:** Upside down: t = W ÷ P.
- **C:** Divide the work by the power.
- **D:** First find the work: W = F × s.

> Two steps: work W = Fs, then power P = W/t.$q$, 1, $q$csca-prep · P1.10.t028$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$An electric motor takes in 500 W of electrical power and gives out 400 W of useful power. What is its efficiency?$q$, $q$[{"key": "a", "text": "80 %"}, {"key": "b", "text": "0.8 %"}, {"key": "c", "text": "20 %"}, {"key": "d", "text": "125 %"}]$q$, 'a', $q$η = P_out ÷ P_in × 100 %.
= 400 ÷ 500 × 100 %.
η = 80 %.

Why not the others:
- **D:** Upside down: efficiency = output ÷ input. It can never be over 100 %.
- **C:** That is the WASTED share; efficiency is the useful share.
- **B:** Multiply by 100 to get a percentage.

> Efficiency = useful output ÷ input × 100 %. The input is always bigger: the difference is wasted as heat and sound.$q$, 1, $q$csca-prep · P1.10.t116$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A motor with an efficiency of 45 % takes in 2000 W. How much useful power does it give out?$q$, $q$[{"key": "a", "text": "1100 W"}, {"key": "b", "text": "1800 W"}, {"key": "c", "text": "900 W"}, {"key": "d", "text": "2000 W"}]$q$, 'c', $q$η = P_out ÷ P_in × 100 % → P_out = η × P_in.
P_out = 0.45 × 2000.
P_out = 900 W.

Why not the others:
- **A:** That is the WASTED power; useful = 45 % of 2000 W.
- **D:** Not all of the input becomes useful output.

> Efficiency = useful output ÷ input × 100 %. The input is always bigger: the difference is wasted as heat and sound.$q$, 1, $q$csca-prep · P1.10.t116$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A pump must give out 600 W of useful power. Its efficiency is 50 %. What input power does it need?$q$, $q$[{"key": "a", "text": "1200 W"}, {"key": "b", "text": "600 W"}, {"key": "c", "text": "300 W"}, {"key": "d", "text": "2400 W"}]$q$, 'a', $q$η = P_out ÷ P_in × 100 % → P_in = P_out ÷ η.
P_in = 600 ÷ 0.5.
P_in = 1200 W.

Why not the others:
- **C:** That is smaller than the output, but the INPUT must be bigger: divide by η.
- **B:** A machine below 100 % needs MORE input than it gives out.

> Efficiency = useful output ÷ input × 100 %. The input is always bigger: the difference is wasted as heat and sound.$q$, 1, $q$csca-prep · P1.10.t116$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A man carries a heavy bag at constant height while walking 20 m along a level path. The work done by his upward force on the bag is:$q$, $q$[{"key": "a", "text": "the bag's weight × 20 m"}, {"key": "b", "text": "negative"}, {"key": "c", "text": "positive but small"}, {"key": "d", "text": "zero"}]$q$, 'd', $q$W = Fs cos θ.
The force is up, the motion is sideways: θ = 90°.
cos 90° = 0, so W = 0 (he still gets tired — muscles use energy internally).

Why not the others:
- **A:** The force is vertical but the motion is horizontal: cos 90° = 0.
- **C:** No part of the upward force lies along the horizontal motion.
- **B:** Negative work needs a force against the motion.$q$, 4, $q$csca-prep · P1.10.q001$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$The joule is equal to:$q$, $q$[{"key": "a", "text": "1 kg·m/s"}, {"key": "b", "text": "1 N·m"}, {"key": "c", "text": "1 N/m"}, {"key": "d", "text": "1 W·s⁻¹"}]$q$, 'b', $q$W = Fs: newtons × metres.
1 J = 1 N·m.
Also 1 J = 1 W × 1 s.

Why not the others:
- **C:** N/m is the unit of a spring constant.
- **D:** 1 W = 1 J/s, so 1 J = 1 W·s, not W/s.
- **A:** kg·m/s is momentum.$q$, 4, $q$csca-prep · P1.10.q002$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$As a box slides along a rough floor, the work done on it by friction is:$q$, $q$[{"key": "a", "text": "equal to μmg"}, {"key": "b", "text": "zero, because friction is a small force"}, {"key": "c", "text": "negative, because friction acts opposite to the motion"}, {"key": "d", "text": "positive"}]$q$, 'c', $q$W = Fs cos θ with θ = 180°.
cos 180° = −1, so W = −μmg·s.
Negative work takes kinetic energy away (it becomes heat).

Why not the others:
- **D:** Friction points against the motion: θ = 180°, cos 180° = −1.
- **B:** Any non-zero force along the line of motion does work.
- **A:** μmg is a force (N); work is force × distance.$q$, 4, $q$csca-prep · P1.10.q003$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$Two motors lift identical loads to the same height. Motor A takes 10 s, motor B takes 20 s. Then:$q$, $q$[{"key": "a", "text": "B has twice the power"}, {"key": "b", "text": "both do the same work, A has twice the power"}, {"key": "c", "text": "both have the same power"}, {"key": "d", "text": "A does twice the work"}]$q$, 'b', $q$Work = mgh — same load, same height.
Power = work ÷ time.
Half the time → twice the power.

Why not the others:
- **D:** Work = mgh is the same for both.
- **A:** B is slower, so it has LESS power.
- **C:** Same work in different times → different power.$q$, 4, $q$csca-prep · P1.10.q004$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A car drives at its maximum speed on a level road at full power. Which is true?$q$, $q$[{"key": "a", "text": "the driving force is zero"}, {"key": "b", "text": "the driving force equals the total resistance"}, {"key": "c", "text": "the driving force is greater than the resistance"}, {"key": "d", "text": "the power is zero"}]$q$, 'b', $q$Top speed → no acceleration → net force 0.
Driving force = resistance.
P = fv_max, so v_max = P/f.

Why not the others:
- **A:** The engine is still working hard against resistance.
- **C:** Then the car would still be speeding up.
- **D:** P = Fv with F = resistance — not zero.$q$, 4, $q$csca-prep · P1.10.q005$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A force does the most work on a moving object (same force, same distance) when the angle between the force and the motion is:$q$, $q$[{"key": "a", "text": "0°"}, {"key": "b", "text": "90°"}, {"key": "c", "text": "30°"}, {"key": "d", "text": "60°"}]$q$, 'a', $q$W = Fs cos θ.
cos θ is largest (1) at θ = 0°.
So pulling straight along the motion does the most work.

Why not the others:
- **C:** cos 30° ≈ 0.87 < 1.
- **D:** cos 60° = 0.5.
- **B:** cos 90° = 0: no work at all.$q$, 4, $q$csca-prep · P1.10.q006$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$Which statement about work and power is correct?$q$, $q$[{"key": "a", "text": "At top speed a car's engine produces no force."}, {"key": "b", "text": "A force at 90° to the motion does no work."}, {"key": "c", "text": "Holding a heavy box still does a lot of work on it."}, {"key": "d", "text": "Work done by gravity on a ball moving horizontally is mg × distance."}]$q$, 'b', $q$- **A** (false): It balances the resistance.
- **B** (true): cos 90° = 0.
- **C** (false): No movement → no work.
- **D** (false): Gravity is ⊥ to horizontal motion: zero.$q$, 4, $q$csca-prep · P1.10.sp001$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$Which statement about work and power is incorrect?$q$, $q$[{"key": "a", "text": "Friction on a sliding object does negative work."}, {"key": "b", "text": "A 10 N force at 60° moving an object 4 m does 20 J of work."}, {"key": "c", "text": "Work done by gravity on a ball moving horizontally is mg × distance."}, {"key": "d", "text": "1 W = 1 J/s."}]$q$, 'c', $q$- **A** (true): It acts opposite to the motion.
- **B** (true): 10 × 4 × ½.
- **C** (false): Gravity is ⊥ to horizontal motion: zero.
- **D** (true): Power = work per second.$q$, 4, $q$csca-prep · P1.10.sp001$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A car (rated power 60 kW) meets a total resistance of 2000 N on a level road. Which statement is correct?$q$, $q$[{"key": "a", "text": "At top speed the driving force is 2000 N."}, {"key": "b", "text": "At top speed its net force is 2000 N."}, {"key": "c", "text": "Its maximum speed is 0.03 m/s."}, {"key": "d", "text": "At full power its driving force stays the same at every speed."}]$q$, 'a', $q$- **A** (true): Equal to the resistance.
- **B** (false): Net force is 0 at constant speed.
- **C** (false): Convert kW → W: 60 000 W.
- **D** (false): F = P/v changes with v.$q$, 4, $q$csca-prep · P1.10.sp002$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A car (rated power 60 kW) meets a total resistance of 2000 N on a level road. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "At full power its acceleration decreases as it speeds up."}, {"key": "b", "text": "At top speed the driving force is 60 000 N."}, {"key": "c", "text": "At top speed the driving force is 2000 N."}, {"key": "d", "text": "Its maximum speed is 30 m/s."}]$q$, 'b', $q$- **A** (true): F = P/v falls as v grows.
- **B** (false): It is 2000 N.
- **C** (true): Equal to the resistance.
- **D** (true): 60 000 / 2000.$q$, 4, $q$csca-prep · P1.10.sp002$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A horizontal pull of 20 N drags a 10 kg box 2 m along a rough floor; the friction on the box is 5 N. How much work does the PULL do?$q$, $q$[{"key": "a", "text": "30 J"}, {"key": "b", "text": "50 J"}, {"key": "c", "text": "40 J"}, {"key": "d", "text": "−10 J"}]$q$, 'c', $q$Work by one force = that force × the distance (same direction).
Pull: 20 × 2.
= 40 J (friction does not change the PULL’s work).

Why not the others:
- **A:** 30 J is the NET work (pull − friction); the pull alone does 20 × 2.
- **D:** That is the work done by friction.
- **B:** Friction does not add to the pull’s work.

> "Work done by the pull" counts only the pull; "net work" uses the net force (pull − friction).$q$, 4, $q$csca-prep · P1.10.t120$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A horizontal pull of 10 N drags a 10 kg box 5 m along a rough floor; the friction on the box is 2 N. How much NET work is done on the box?$q$, $q$[{"key": "a", "text": "40 J"}, {"key": "b", "text": "−10 J"}, {"key": "c", "text": "60 J"}, {"key": "d", "text": "50 J"}]$q$, 'a', $q$Net force = 10 − 2 = 8 N.
Net work = net force × distance = 8 × 5.
= 40 J.

Why not the others:
- **D:** That is the pull’s work only; friction takes 10 J.
- **C:** Friction acts against the motion: subtract it.
- **B:** That is friction’s work alone.

> "Work done by the pull" counts only the pull; "net work" uses the net force (pull − friction).$q$, 4, $q$csca-prep · P1.10.t120$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 1 kg block starts from rest on a level surface. A steady 4 N force pushes it forwards and a friction force of 2 N acts on it. How much work does the NET force do in the first 3 s?$q$, $q$[{"key": "a", "text": "9 J"}, {"key": "b", "text": "36 J"}, {"key": "c", "text": "6 J"}, {"key": "d", "text": "18 J"}]$q$, 'd', $q$a = (F − f) ÷ m = (4 − 2) ÷ 1 = 2 m/s².
In 3 s from rest: s = ½at² = 9 m.
Net work = (F − f) × s = 2 × 9 = 18 J.

Why not the others:
- **B:** That is the push’s work only; friction takes 18 J.
- **C:** Work = force × DISTANCE, not × time.

> Net work = net force × distance; find the distance from a = F_net ÷ m and s = ½at².$q$, 4, $q$csca-prep · P1.10.t121$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A 10 N force pulls a block 3 m along the floor. The force acts at 60° above the horizontal. How much work does it do?$q$, $q$[{"key": "a", "text": "15 J"}, {"key": "b", "text": "5 J"}, {"key": "c", "text": "30 J"}, {"key": "d", "text": "$15\\sqrt{3}$ J"}]$q$, 'a', $q$Only F cos θ moves the block along: W = Fs cos θ.
cos 60° = ½, so F cos 60° = 5 N.
W = 5 × 3 = 15 J.

Why not the others:
- **C:** Only the part along the motion, F cos 60° = 5 N, does work.
- **D:** Use cos 60° (= ½), not sin 60°.
- **B:** 5 N is the force along the floor; multiply by the distance, 3 m.

> W = Fs cos θ: only the part of the force along the motion does work.$q$, 4, $q$csca-prep · P1.10.t122$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$A train’s engine has a rated power of 1200 kW. At its top speed on a level track the total resistance is 40 kN. What is its top speed?$q$, $q$[{"key": "a", "text": "30 m/s"}, {"key": "b", "text": "15 m/s"}, {"key": "c", "text": "$3\\times10^{4}$ m/s"}, {"key": "d", "text": "$4.8\\times10^{4}$ m/s"}]$q$, 'a', $q$At top speed the driving force equals the resistance: F = 40 kN.
P = Fv → v = P ÷ F = 1200 kW ÷ 40 kN.
= 30 m/s.

Why not the others:
- **D:** v = P ÷ F, not P × F.
- **C:** kW ÷ kN already gives m/s: the thousands cancel.
- **B:** No ½: at top speed P = Fv, so v = P ÷ F.

> At top speed the engine’s force just equals the resistance, so P = Fv = f × v_max.$q$, 4, $q$csca-prep · P1.10.t123$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$At its top speed of 15 m/s on a level track, a train’s engine works at its rated power of 900 kW. How big is the total resistance?$q$, $q$[{"key": "a", "text": "$6\\times10^{4}$ kN"}, {"key": "b", "text": "60 kN"}, {"key": "c", "text": "120 kN"}, {"key": "d", "text": "15 kN"}]$q$, 'b', $q$At top speed the driving force equals the resistance.
P = Fv → F = P ÷ v = 900 kW ÷ 15 m/s.
= 60 kN.

Why not the others:
- **A:** kW ÷ (m/s) already gives kN.
- **D:** Divide the power by the speed: F = P ÷ v.

> At top speed the engine’s force just equals the resistance, so P = Fv = f × v_max.$q$, 4, $q$csca-prep · P1.10.t123$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$An electric scooter’s motor gives 300 W. At its top speed the total resistance is 60 N. What is its top speed?$q$, $q$[{"key": "a", "text": "$1.8\\times10^{4}$ m/s"}, {"key": "b", "text": "5 m/s"}, {"key": "c", "text": "0.2 m/s"}, {"key": "d", "text": "2.5 m/s"}]$q$, 'b', $q$At top speed the driving force equals the resistance.
P = Fv, so v = P ÷ f = 300 ÷ 60.
= 5 m/s.

Why not the others:
- **A:** v = P ÷ f, not P × f.
- **C:** Upside down: v = P ÷ f.
- **D:** No ½: v = P ÷ f.

> At top speed the driving force just equals the resistance: P = f × v_max.$q$, 1, $q$csca-prep · P1.10.t124$q$);
select pg_temp.addq('csca_phy', 1, 10, $q$An electric scooter’s motor gives 600 W and its top speed is 10 m/s. How big is the resistance at that speed?$q$, $q$[{"key": "a", "text": "6000 N"}, {"key": "b", "text": "60 N"}, {"key": "c", "text": "30 N"}, {"key": "d", "text": "120 N"}]$q$, 'b', $q$At top speed the driving force equals the resistance.
P = fv, so f = P ÷ v = 600 ÷ 10.
= 60 N.

Why not the others:
- **A:** f = P ÷ v, not P × v.
- **C:** No ½: f = P ÷ v.

> At top speed the driving force just equals the resistance: P = f × v_max.$q$, 1, $q$csca-prep · P1.10.t124$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg ball moves at 2 m/s. What is its kinetic energy?$q$, $q$[{"key": "a", "text": "4 J"}, {"key": "b", "text": "16 J"}, {"key": "c", "text": "8 J"}, {"key": "d", "text": "9 J"}]$q$, 'c', $q$KE = ½mv².
= ½ × 4 × 2² = ½ × 4 × 4.
= 8 J.

Why not the others:
- **B:** You forgot the ½: KE = ½mv².
- **A:** You forgot to square the speed.

> Kinetic energy grows with the SQUARE of the speed.$q$, 1, $q$csca-prep · P1.11.t001$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 1 kg ball has 2 J of kinetic energy. How fast is it moving?$q$, $q$[{"key": "a", "text": "$\\sqrt{2}$ m/s"}, {"key": "b", "text": "2 m/s"}, {"key": "c", "text": "1 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'b', $q$KE = ½mv² → v² = 2KE/m.
v² = 2 × 2 / 1 = 4.
v = 2 m/s.

Why not the others:
- **A:** You forgot the 2: v = √(2KE/m).
- **D:** That is v². Take the square root.

> Kinetic energy grows with the SQUARE of the speed.$q$, 1, $q$csca-prep · P1.11.t001$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 2 kg box is lifted up through a height of 5 m. Taking g = 10 m/s², by how much does its gravitational potential energy increase?$q$, $q$[{"key": "a", "text": "50 J"}, {"key": "b", "text": "100 J"}, {"key": "c", "text": "10 J"}, {"key": "d", "text": "20 J"}]$q$, 'b', $q$ΔPE = mgh.
= 2 × 10 × 5.
= 100 J.

Why not the others:
- **C:** You forgot g: PE = mgh.
- **A:** There is no ½ in mgh (that's in ½mv²).
- **D:** That is the WEIGHT (N). Multiply by the height.

> Lifting a weight mg through a height h stores energy mgh.$q$, 1, $q$csca-prep · P1.11.t002$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$Lifting a 5 kg box increases its potential energy by 450 J (g = 10 m/s²). How high was it lifted?$q$, $q$[{"key": "a", "text": "90 m"}, {"key": "b", "text": "18 m"}, {"key": "c", "text": "45 m"}, {"key": "d", "text": "9 m"}]$q$, 'd', $q$PE = mgh → h = PE/(mg).
h = 450 / (5 × 10) = 450 / 50.
h = 9 m.

Why not the others:
- **A:** Divide by the WEIGHT mg, not just m.
- **C:** Divide by the mass too: h = PE/(mg).

> Lifting a weight mg through a height h stores energy mgh.$q$, 1, $q$csca-prep · P1.11.t002$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg object speeds up from 6 m/s to 7 m/s. How much net work is done on it?$q$, $q$[{"key": "a", "text": "2 J"}, {"key": "b", "text": "98 J"}, {"key": "c", "text": "26 J"}, {"key": "d", "text": "170 J"}]$q$, 'c', $q$KE before = ½ × 4 × 6² = 72 J; KE after = ½ × 4 × 7² = 98 J.
Work–energy theorem: W_net = ΔKE.
W_net = 98 − 72 = 26 J.

Why not the others:
- **A:** ΔKE = ½m(v² − u²), not ½m(v − u)²: square each speed FIRST, then subtract.
- **D:** The work is the CHANGE in KE: subtract, don't add.
- **B:** It didn't start from rest: subtract the starting KE 72 J.

> The net work equals the change in kinetic energy: compute KE before and after, then subtract.$q$, 1, $q$csca-prep · P1.11.t003$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$How much energy is stored in a 100 N/m spring compressed by 0.3 m?$q$, $q$[{"key": "a", "text": "30 J"}, {"key": "b", "text": "15 J"}, {"key": "c", "text": "9 J"}, {"key": "d", "text": "4.5 J"}]$q$, 'd', $q$Eₑₗ = ½kx².
Eₑₗ = ½ × 100 × 0.3².
Eₑₗ = 4.5 J.

Why not the others:
- **C:** You forgot the ½.
- **B:** You forgot to square x.
- **A:** That is the spring FORCE (N), not the energy.

> A stretched or squashed spring stores Eₑₗ = ½kx² (the area under the F–x line).$q$, 1, $q$csca-prep · P1.11.t006$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A spring stretched by 0.4 m stores 32 J of elastic potential energy. What is its spring constant?$q$, $q$[{"key": "a", "text": "160 N/m"}, {"key": "b", "text": "200 N/m"}, {"key": "c", "text": "80 N/m"}, {"key": "d", "text": "400 N/m"}]$q$, 'd', $q$Eₑₗ = ½kx² → k = 2E ÷ x².
k = 2 × 32 ÷ 0.4².
k = 400 N/m.

Why not the others:
- **B:** You forgot the 2: k = 2E/x².
- **A:** Square x: k = 2E/x².
- **C:** Rearrange ½kx² = E properly: k = 2E/x².

> A stretched or squashed spring stores Eₑₗ = ½kx² (the area under the F–x line).$q$, 1, $q$csca-prep · P1.11.t006$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 10 kg cart speeds up from 3 m/s to 8 m/s. How much work does the net force do on it?$q$, $q$[{"key": "a", "text": "125 J"}, {"key": "b", "text": "275 J"}, {"key": "c", "text": "320 J"}, {"key": "d", "text": "550 J"}]$q$, 'b', $q$Work–energy theorem: W_net = ½mv² − ½mu².
W = ½ × 10 × (8² − 3²).
W = 275 J.

Why not the others:
- **A:** Subtract the energies, not the speeds first: ½mv² − ½mu².
- **C:** You forgot the energy it already had (½mu²).
- **D:** You forgot the ½.

> Net work = change in kinetic energy.$q$, 1, $q$csca-prep · P1.11.t007$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 5 kg block moving at 4 m/s has 22.5 J of work done on it by the net force. What is its new speed?$q$, $q$[{"key": "a", "text": "3 m/s"}, {"key": "b", "text": "7 m/s"}, {"key": "c", "text": "5 m/s"}, {"key": "d", "text": "25 m/s"}]$q$, 'c', $q$½mv² = ½mu² + W → v² = u² + 2W/m.
v² = 4² + 2 × 22.5 ÷ 5 = 25.
v = 5 m/s.

Why not the others:
- **D:** That is v²; take the square root.
- **A:** You left out the speed it already had.
- **B:** Energies add, speeds do not: v² = u² + 2W/m.

> Net work = change in kinetic energy.$q$, 1, $q$csca-prep · P1.11.t007$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg ball has a momentum of 4 kg·m/s. What is its kinetic energy?$q$, $q$[{"key": "a", "text": "32 J"}, {"key": "b", "text": "4 J"}, {"key": "c", "text": "0.5 J"}, {"key": "d", "text": "2 J"}]$q$, 'd', $q$E_k = p²/(2m) (from ½mv² with v = p/m).
E_k = 4² ÷ (2 × 4).
E_k = 2 J.

Why not the others:
- **B:** You forgot the 2: E_k = p²/(2m).
- **C:** Square the momentum.
- **A:** Divide by m, do not multiply.

> Momentum and kinetic energy are linked: E_k = p²/(2m).$q$, 1, $q$csca-prep · P1.11.t008$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 1 kg ball has 72 J of kinetic energy. What is the size of its momentum?$q$, $q$[{"key": "a", "text": "72 kg·m/s"}, {"key": "b", "text": "12 kg·m/s"}, {"key": "c", "text": "$6\\sqrt{2}$ kg·m/s"}, {"key": "d", "text": "144 kg·m/s"}]$q$, 'b', $q$E_k = p²/(2m) → p² = 2mE_k.
p² = 2 × 1 × 72 = 144.
p = 12 kg·m/s.

Why not the others:
- **D:** That is p²; take the square root.
- **C:** You forgot the 2: p = √(2mE_k).
- **A:** Rearrange properly: p² = 2mE_k.

> Momentum and kinetic energy are linked: E_k = p²/(2m).$q$, 1, $q$csca-prep · P1.11.t008$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A girl lifts a 2 kg box at a steady speed onto a shelf 3 m higher. How much work does she do? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "23 J"}, {"key": "b", "text": "6 J"}, {"key": "c", "text": "30 J"}, {"key": "d", "text": "60 J"}]$q$, 'd', $q$Lifting at a steady speed: the lifting force = weight = mg = 20 N.
W = Fs = Fh = mgh = 20 × 3.
W = 60 J, and that work is stored as potential energy (E = W).

Why not the others:
- **B:** Use the weight mg = 20 N, not the mass: W = Fh = mgh.
- **C:** There is no ½ in mgh; the ½ is only in ½mv².
- **A:** Multiply: W = mg × h.

> Work ⇒ energy: the work done on an object is the energy it gains (E = W). Lifting at a steady speed: W = Fh = mgh.$q$, 1, $q$csca-prep · P1.11.t011$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A boy does 80 J of work lifting a 2 kg box straight up at a steady speed. How high does he lift it? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "1600 m"}, {"key": "b", "text": "0.25 m"}, {"key": "c", "text": "4 m"}, {"key": "d", "text": "40 m"}]$q$, 'c', $q$E = W: the work done becomes PE, so W = mgh.
h = W ÷ (mg) = 80 ÷ 20.
h = 4 m.

Why not the others:
- **D:** Divide by the weight mg = 20 N, not by the mass.
- **A:** Divide: h = W ÷ (mg).
- **B:** Upside down: h = W ÷ (mg).

> Work ⇒ energy: the work done on an object is the energy it gains (E = W). Lifting at a steady speed: W = Fh = mgh.$q$, 1, $q$csca-prep · P1.11.t011$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A crane does 250 J of work lifting a load at a steady speed. How much potential energy does the load gain?$q$, $q$[{"key": "a", "text": "500 J"}, {"key": "b", "text": "25 J"}, {"key": "c", "text": "125 J"}, {"key": "d", "text": "250 J"}]$q$, 'd', $q$Work ⇒ energy: E = W.
All 250 J of work goes into potential energy.
E = 250 J.

Why not the others:
- **C:** All the work becomes energy: E = W.
- **A:** The energy gained equals the work done, not twice it.
- **B:** Do not divide by g: the energy gained IS the work done.

> Work ⇒ energy: the work done on an object is the energy it gains (E = W). Lifting at a steady speed: W = Fh = mgh.$q$, 1, $q$csca-prep · P1.11.t011$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A trolley starts from rest on a smooth level floor. A horizontal 10 N force pushes it 10 m. How much kinetic energy does the trolley gain?$q$, $q$[{"key": "a", "text": "50 J"}, {"key": "b", "text": "1 J"}, {"key": "c", "text": "20 J"}, {"key": "d", "text": "100 J"}]$q$, 'd', $q$Smooth floor: all the work done goes into kinetic energy (E = W).
W = Fs = 10 × 10.
E_k = 100 J.

Why not the others:
- **A:** No ½ here: all the work becomes kinetic energy, E_k = W = Fs.
- **B:** Work = force × distance, not ÷.
- **C:** Multiply: W = F × s.

> Push something from rest on a smooth surface: the kinetic energy it gains equals the work done, E_k = Fs.$q$, 1, $q$csca-prep · P1.11.t012$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A puck starts from rest on smooth ice and gains 120 J of kinetic energy while a steady force pushes it 3 m in the direction it moves. How big is the force?$q$, $q$[{"key": "a", "text": "360 N"}, {"key": "b", "text": "80 N"}, {"key": "c", "text": "$2.5\\times10^{-2}$ N"}, {"key": "d", "text": "40 N"}]$q$, 'd', $q$E = W = Fs.
F = 120 ÷ 3.
F = 40 N.

Why not the others:
- **A:** Divide: F = E ÷ s.
- **B:** No 2 here: E_k = W = Fs, so F = E ÷ s.
- **C:** Upside down: F = E ÷ s.

> Push something from rest on a smooth surface: the kinetic energy it gains equals the work done, E_k = Fs.$q$, 1, $q$csca-prep · P1.11.t012$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 20 kg crate is lowered from 5 m to 3 m above the ground. By how much does its potential energy decrease? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "1000 J"}, {"key": "b", "text": "1600 J"}, {"key": "c", "text": "400 J"}, {"key": "d", "text": "40 J"}]$q$, 'c', $q$Height change: 5 − 3 = 2 m.
ΔPE = mgΔh = 200 × 2.
= 400 J.

Why not the others:
- **A:** Only the height CHANGE counts: 5 − 3 = 2 m.
- **B:** Subtract the heights, do not add them.
- **D:** Use the weight mg = 200 N.

> Only changes of height matter: ΔPE = mgΔh.$q$, 1, $q$csca-prep · P1.11.t017$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 10 kg crate starts 8 m above the ground and is lowered until its potential energy has dropped by 500 J. How high is it now? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "5 m"}, {"key": "b", "text": "13 m"}, {"key": "c", "text": "3 m"}, {"key": "d", "text": "−42 m"}]$q$, 'c', $q$Drop: Δh = ΔPE ÷ (mg) = 500 ÷ 100 = 5 m.
New height = 8 − 5.
= 3 m.

Why not the others:
- **A:** That is how far it was LOWERED; it is now 8 m minus that.
- **B:** Lowered means lower: subtract.
- **D:** Divide by the weight mg, not the mass.

> Only changes of height matter: ΔPE = mgΔh.$q$, 1, $q$csca-prep · P1.11.t017$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A ball moving at 4 m/s has 80 J of kinetic energy. What is its mass?$q$, $q$[{"key": "a", "text": "10 kg"}, {"key": "b", "text": "5 kg"}, {"key": "c", "text": "0.1 kg"}, {"key": "d", "text": "40 kg"}]$q$, 'a', $q$E = ½mv² → m = 2E ÷ v².
m = 2 × 80 ÷ 4² = 160 ÷ 16.
m = 10 kg.

Why not the others:
- **B:** KE = ½mv² → m = 2E/v²: you lost the 2.
- **D:** Square the speed: m = 2E/v².
- **C:** Upside down: m = 2E/v².

> Rearrange ½mv² for the mass: m = 2E/v².$q$, 1, $q$csca-prep · P1.11.t019$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 10 kg ball speeds up from 3 m/s to 6 m/s. By how much does its kinetic energy increase?$q$, $q$[{"key": "a", "text": "135 J"}, {"key": "b", "text": "45 J"}, {"key": "c", "text": "90 J"}, {"key": "d", "text": "180 J"}]$q$, 'a', $q$Before: ½ × 10 × 3² = 45 J. After: ½ × 10 × 6² = 180 J.
Increase = 180 − 45.
= 135 J.

Why not the others:
- **B:** That is ½m(2v − v)², the KE of the speed DIFFERENCE; use ½m(v₂² − v₁²).
- **D:** That is the NEW KE; subtract the old ½mv².
- **C:** Doubling the speed does not double the KE: it becomes 4 times as big.

> Double the speed → 4 × the KE, so the increase is 3 × the old KE.$q$, 1, $q$csca-prep · P1.11.t022$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$On a planet where g = 25 N/kg, a 20 kg rock is lifted up through a height of 10 m. How much potential energy does it gain?$q$, $q$[{"key": "a", "text": "5000 J"}, {"key": "b", "text": "2000 J"}, {"key": "c", "text": "200 J"}, {"key": "d", "text": "500 J"}]$q$, 'a', $q$PE = mgh with g = 25 N/kg.
= 20 × 25 × 10.
= 5000 J.

Why not the others:
- **B:** Use the planet’s g = 25 N/kg, not the Earth’s 10.
- **C:** PE = mgh: multiply by g too.
- **D:** Multiply by the height too.

> PE = mgh with the g of the place you are.$q$, 1, $q$csca-prep · P1.11.t040$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$If the speed of a car doubles, its kinetic energy becomes:$q$, $q$[{"key": "a", "text": "2 times as large"}, {"key": "b", "text": "the same"}, {"key": "c", "text": "4 times as large"}, {"key": "d", "text": "8 times as large"}]$q$, 'c', $q$KE = ½mv².
Doubling v multiplies v² by 4.
So the braking distance (which needs KE removed) also grows a lot.

Why not the others:
- **A:** KE ∝ v², not v.
- **B:** KE depends on the speed.
- **D:** That would be v³.$q$, 4, $q$csca-prep · P1.11.q001$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$The net work done on an object equals the change in its:$q$, $q$[{"key": "a", "text": "potential energy"}, {"key": "b", "text": "momentum"}, {"key": "c", "text": "kinetic energy"}, {"key": "d", "text": "mass"}]$q$, 'c', $q$W_net = F_net × s.
F_net = ma and v² = u² + 2as.
So F_net s = ½mv² − ½mu² = ΔKE.

Why not the others:
- **A:** Work done by GRAVITY alone relates to PE; the NET work gives ΔKE.
- **B:** Impulse (F·t) changes momentum; work (F·s) changes KE.
- **D:** Mass doesn't change.$q$, 4, $q$csca-prep · P1.11.q002$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A crate is lifted at constant speed. Which is correct?$q$, $q$[{"key": "a", "text": "the lifting force does positive work and gravity does equal negative work; KE stays the same"}, {"key": "b", "text": "no work is done because the speed is constant"}, {"key": "c", "text": "the kinetic energy increases"}, {"key": "d", "text": "the net work is mgh"}]$q$, 'a', $q$Lift force = mg (constant speed).
Lift does +mgh, gravity does −mgh: net 0 = ΔKE.
The energy goes into potential energy.

Why not the others:
- **D:** Net work = ΔKE = 0 at constant speed.
- **B:** The lifting force does work mgh (stored as PE).
- **C:** Constant speed: KE doesn't change.$q$, 4, $q$csca-prep · P1.11.q003$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A book on a 1 m high table has PE = 20 J measured from the floor. Measured from the table top, its PE is:$q$, $q$[{"key": "a", "text": "still 20 J"}, {"key": "b", "text": "0 J — PE depends on the chosen zero level, only CHANGES in PE are physical"}, {"key": "c", "text": "−20 J"}, {"key": "d", "text": "10 J"}]$q$, 'b', $q$PE = mgh with h measured from a reference level.
From the table top, h = 0 → PE = 0.
Differences in PE (what matters for motion) are the same from any reference.

Why not the others:
- **A:** The value of PE depends on where h = 0 is chosen.
- **C:** The book is AT the table level, not below it.
- **D:** No reason to halve it.$q$, 4, $q$csca-prep · P1.11.q004$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$Two balls have the same kinetic energy. Ball A has 4 times the mass of ball B. Compared with B, A's speed is:$q$, $q$[{"key": "a", "text": "a quarter of B's speed"}, {"key": "b", "text": "the same speed"}, {"key": "c", "text": "twice B's speed"}, {"key": "d", "text": "half of B's speed"}]$q$, 'd', $q$½m_A v_A² = ½m_B v_B².
m_A = 4m_B → v_A² = v_B²/4.
v_A = v_B/2.

Why not the others:
- **A:** v ∝ 1/√m for equal KE: √4 = 2, not 4.
- **B:** Different masses need different speeds for equal KE.
- **C:** Heavier → slower, not faster.$q$, 4, $q$csca-prep · P1.11.q005$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$Which statement about kinetic energy is correct?$q$, $q$[{"key": "a", "text": "a vector pointing along the velocity"}, {"key": "b", "text": "the same as momentum"}, {"key": "c", "text": "a scalar that can never be negative"}, {"key": "d", "text": "negative when the object moves backwards"}]$q$, 'c', $q$KE = ½mv² uses v squared.
Squares are never negative.
Energy is a scalar measured in joules.

Why not the others:
- **A:** Energy has no direction.
- **D:** v² is always positive, so KE ≥ 0.
- **B:** Momentum is mv (vector); KE is ½mv² (scalar).$q$, 4, $q$csca-prep · P1.11.q006$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$Which statement about energy is correct?$q$, $q$[{"key": "a", "text": "Doubling the speed doubles the kinetic energy."}, {"key": "b", "text": "A spring (k = 200 N/m) compressed 10 cm stores 1 J."}, {"key": "c", "text": "A 2 kg ball at 3 m/s has 18 J of kinetic energy."}, {"key": "d", "text": "Speeding a 2 kg object from 3 m/s to 5 m/s needs 4 J."}]$q$, 'b', $q$- **A** (false): It quadruples.
- **B** (true): ½ × 200 × 0.01.
- **C** (false): Forgot ½: 9 J.
- **D** (false): That's ½m(Δv)²; correct is ½m(v² − u²) = 16 J.$q$, 4, $q$csca-prep · P1.11.sp001$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$Which statement about energy is incorrect?$q$, $q$[{"key": "a", "text": "A 2 kg ball at 3 m/s has 9 J of kinetic energy."}, {"key": "b", "text": "A spring compressed 10 cm (k = 200 N/m) stores 1000 J."}, {"key": "c", "text": "Lifting 5 kg through 2 m stores 100 J (g = 10 m/s²)."}, {"key": "d", "text": "A spring (k = 200 N/m) compressed 10 cm stores 1 J."}]$q$, 'b', $q$- **A** (true): ½ × 2 × 9.
- **B** (false): Forgot cm → m: 1 J.
- **C** (true): 5 × 10 × 2.
- **D** (true): ½ × 200 × 0.01.$q$, 4, $q$csca-prep · P1.11.sp001$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg block slows from 6 m/s to 2 m/s while sliding on a rough floor. Which statement is correct?$q$, $q$[{"key": "a", "text": "Friction does −32 J of work."}, {"key": "b", "text": "64 J becomes heat."}, {"key": "c", "text": "Its kinetic energy falls from 144 J to 16 J."}, {"key": "d", "text": "No work is done because the block keeps moving."}]$q$, 'b', $q$- **A** (false): That's ½m(Δv)²; correct is −64 J.
- **B** (true): Energy lost by the block.
- **C** (false): Forgot the ½.
- **D** (false): Friction removes 64 J.$q$, 4, $q$csca-prep · P1.11.sp002$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg block slows from 6 m/s to 2 m/s while sliding on a rough floor. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "Its kinetic energy falls from 72 J to 8 J."}, {"key": "b", "text": "Friction does −64 J of work on it."}, {"key": "c", "text": "Friction does positive work on the block."}, {"key": "d", "text": "Its momentum falls from 24 to 8 kg·m/s."}]$q$, 'c', $q$- **A** (true): ½ × 4 × 36 and ½ × 4 × 4.
- **B** (true): ΔKE = 8 − 72.
- **C** (false): It opposes the motion: negative.
- **D** (true): 4 × 6 and 4 × 2.$q$, 4, $q$csca-prep · P1.11.sp002$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 4 kg ball’s speed rises from 2 m/s to 6 m/s. How much work is done on it?$q$, $q$[{"key": "a", "text": "80 J"}, {"key": "b", "text": "64 J"}, {"key": "c", "text": "32 J"}, {"key": "d", "text": "72 J"}]$q$, 'b', $q$Work–energy theorem: W = ½mv² − ½mu².
= ½ × 4 × (6² − 2²) = ½ × 4 × 32.
= 64 J.

Why not the others:
- **C:** Use the change in v², not (Δv)²: ½m(v² − u²).
- **D:** It already had ½ × 4 × 2² = 8 J at the start.
- **A:** Subtract the starting energy; do not add it.

> Work done = change in kinetic energy = ½m(v² − u²), with the speeds squared first.$q$, 4, $q$csca-prep · P1.11.t116$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 2 kg block starts from rest on a smooth floor. A horizontal 15 N pull moves it 2 m. How much kinetic energy does it gain?$q$, $q$[{"key": "a", "text": "60 J"}, {"key": "b", "text": "15 J"}, {"key": "c", "text": "31 J"}, {"key": "d", "text": "30 J"}]$q$, 'd', $q$Smooth floor: the pull is the only horizontal force.
Work–energy: KE gained = work = F × s = 15 × 2.
= 30 J (the mass is not needed).

Why not the others:
- **B:** No ½: on a smooth floor all the work F × s becomes kinetic energy.
- **A:** KE gained = F × s; the mass is not needed.

> On a smooth floor the work done by the pull all becomes kinetic energy: ΔKE = Fs.$q$, 4, $q$csca-prep · P1.11.t117$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A 2 kg ball bounces straight up 2 m from the floor and falls back to the floor. What is the total change in its gravitational potential energy? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "0 J"}, {"key": "b", "text": "40 J"}, {"key": "c", "text": "80 J"}, {"key": "d", "text": "4 J"}]$q$, 'a', $q$PE depends only on height: ΔPE = mg × (change in height).
It ends at the height it started from, so the change in height is 0.
ΔPE = 0 J.

Why not the others:
- **B:** That is the change on the way UP; it loses the same on the way down.
- **C:** Up then down: the two changes cancel, they do not add.
- **D:** Back at the same height → the change in PE is 0.

> Potential energy depends only on where the object is: back at the start height, the total change is 0.$q$, 4, $q$csca-prep · P1.11.t118$q$);
select pg_temp.addq('csca_phy', 1, 11, $q$A bullet passes through a wooden board and its speed falls from 560 m/s to 400 m/s. It then passes through a second, identical board, losing the same amount of kinetic energy. How fast is it moving after the second board?$q$, $q$[{"key": "a", "text": "0 m/s"}, {"key": "b", "text": "240 m/s"}, {"key": "c", "text": "200 m/s"}, {"key": "d", "text": "80 m/s"}]$q$, 'd', $q$Energy lost in one board: ½m(560² − 400²).
After the second board: v² = 400² − (560² − 400²) = 2 × 400² − 560² = 6400.
v = 80 m/s.

Why not the others:
- **B:** Equal ENERGY loss, not equal speed loss: work with v².
- **C:** The speed does not halve: each board takes a fixed amount of ENERGY.
- **A:** It does not stop: after the second board v² = 2 × 400² − 560² = 6400 is still left.

> Identical boards take the same KINETIC ENERGY each time, so the speed drops faster and faster.$q$, 4, $q$csca-prep · P1.11.t119$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 2 kg block slides from rest down a frictionless ramp from a height of 1.25 m. Taking g = 10 m/s², what is its speed at the bottom?$q$, $q$[{"key": "a", "text": "$\\frac{5\\sqrt{2}}{2}$ m/s"}, {"key": "b", "text": "25 m/s"}, {"key": "c", "text": "12.5 m/s"}, {"key": "d", "text": "5 m/s"}]$q$, 'd', $q$Smooth → mechanical energy is conserved: mgh = ½mv².
v² = 2gh = 2 × 10 × 1.25 = 25.
v = 5 m/s (the mass cancels).

Why not the others:
- **C:** You dropped both the 2 and the square root: v = √(2gh).
- **B:** That is v²; take the square root.
- **A:** You forgot the 2: mgh = ½mv² → v² = 2gh.

> With no friction, the potential energy lost becomes kinetic energy — the path shape and the mass don't matter.$q$, 1, $q$csca-prep · P1.12.t001$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$From what height must a block slide from rest down a smooth curved slide to reach 8 m/s at the bottom (g = 10 m/s²)?$q$, $q$[{"key": "a", "text": "3.2 m"}, {"key": "b", "text": "6.4 m"}, {"key": "c", "text": "160 m"}, {"key": "d", "text": "0.4 m"}]$q$, 'a', $q$mgh = ½mv² → h = v²/(2g).
h = 64 / 20.
h = 3.2 m.

Why not the others:
- **B:** You forgot the 2: h = v²/(2g).
- **D:** Square the speed: h = v²/(2g).
- **C:** Rearrange v² = 2gh → h = v²/(2g).

> With no friction, the potential energy lost becomes kinetic energy — the path shape and the mass don't matter.$q$, 1, $q$csca-prep · P1.12.t001$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A skier moving at 4 m/s at the top of a smooth slope descends a vertical height of 1 m. Taking g = 10 m/s² and ignoring friction, what is the skier's speed at the bottom?$q$, $q$[{"key": "a", "text": "6 m/s"}, {"key": "b", "text": "$2\\sqrt{5}$ m/s"}, {"key": "c", "text": "4 m/s"}, {"key": "d", "text": "36 m/s"}]$q$, 'a', $q$Energy: ½mu² + mgh = ½mv².
v² = u² + 2gh = 16 + 20 × 1 = 36.
v = 6 m/s.

Why not the others:
- **B:** The skier was already moving: add the starting KE, v² = u² + 2gh.
- **D:** That is v²; take the square root.
- **C:** Going downhill turns PE into extra KE: the speed must increase.

> Add the energies, not the speeds: the KE at the bottom = starting KE + PE lost.$q$, 1, $q$csca-prep · P1.12.t002$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is thrown straight down at 30 m/s from a balcony 35 m above the ground. How fast does it hit the ground? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "80 m/s"}, {"key": "b", "text": "40 m/s"}, {"key": "c", "text": "1600 m/s"}, {"key": "d", "text": "$10\\sqrt{7}$ m/s"}]$q$, 'b', $q$Energy: ½mv² = ½mu² + mgh → v² = u² + 2gh.
v² = 30² + 20 × 35 = 1600.
v = 40 m/s.

Why not the others:
- **C:** That is v²; take the square root.
- **D:** You left out the starting speed 30 m/s.

> Energy gives v² = u² + 2gh for any fall of height h.$q$, 1, $q$csca-prep · P1.12.t007$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball thrown down at 15 m/s from a balcony hits the ground at 35 m/s. How high is the balcony? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "100 m"}, {"key": "b", "text": "61.25 m"}, {"key": "c", "text": "50 m"}, {"key": "d", "text": "20 m"}]$q$, 'c', $q$v² = u² + 2gh → h = (v² − u²)/(2g).
v² − u² = 1225 − 225 = 1000.
h = 1000 ÷ 20 = 50 m.

Why not the others:
- **A:** You forgot the 2: h = (v² − u²)/(2g).
- **D:** Square each speed first.
- **B:** You left out the starting speed.

> Energy gives v² = u² + 2gh for any fall of height h.$q$, 1, $q$csca-prep · P1.12.t007$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A pendulum of length 10 m is pulled aside until the string makes 53° with the vertical (sin 37° = cos 53° = 0.6, cos 37° = sin 53° = 0.8). How high has the bob risen above its lowest point?$q$, $q$[{"key": "a", "text": "2 m"}, {"key": "b", "text": "6 m"}, {"key": "c", "text": "4 m"}, {"key": "d", "text": "8 m"}]$q$, 'c', $q$Below the pivot: L cos θ = 10 × 0.6 = 6 m (it was 10 m at the bottom).
Rise h = L − L cos θ = L(1 − cos θ).
h = 10 × (1 − 0.6) = 4 m.

Why not the others:
- **B:** L cos θ is how far the bob is BELOW the pivot; the rise is L − L cos θ.
- **D:** L sin θ is the sideways distance, not the rise.
- **A:** Use cos θ (the vertical side next to the angle).

> A pendulum at angle θ is L(1 − cos θ) higher than at the bottom.$q$, 1, $q$csca-prep · P1.12.t008$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A pendulum bob rises 1 m when the string is pulled to 37° from the vertical (cos 37° = 0.8, cos 53° = 0.6). How long is the string?$q$, $q$[{"key": "a", "text": "5 m"}, {"key": "b", "text": "1 m"}, {"key": "c", "text": "0.2 m"}, {"key": "d", "text": "1.25 m"}]$q$, 'a', $q$h = L(1 − cos θ) → L = h ÷ (1 − cos θ).
L = 1 ÷ (1 − 0.8).
L = 5 m.

Why not the others:
- **D:** Divide by (1 − cos θ), not cos θ.
- **C:** Rearranging: L = h ÷ (1 − cos θ).
- **B:** The rise is only a part of the length.

> A pendulum at angle θ is L(1 − cos θ) higher than at the bottom.$q$, 1, $q$csca-prep · P1.12.t008$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is dropped from a height of 30 m. Ignoring air resistance, at what height above the ground is its kinetic energy 4 times its potential energy?$q$, $q$[{"key": "a", "text": "6 m"}, {"key": "b", "text": "24 m"}, {"key": "c", "text": "7.5 m"}, {"key": "d", "text": "10 m"}]$q$, 'a', $q$Total energy = mgh. At height x: PE = mgx and KE = 4 × PE.
mgh = 4·mgx + mgx = 5·mgx → x = h/(n + 1).
x = 30 ÷ 5 = 6 m.

Why not the others:
- **C:** Use n + 1: total energy = KE + PE = n·PE + PE = (n + 1)·PE.
- **B:** That is where the PE is 4 times the KE — the other way round.
- **D:** x = h/(n + 1), not h/(n − 1).

> Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).$q$, 1, $q$csca-prep · P1.12.t012$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A stone is dropped from 80 m. Ignoring air resistance, at what height above the ground are its kinetic and potential energies equal?$q$, $q$[{"key": "a", "text": "40 m"}, {"key": "b", "text": "$\\frac{80}{3}$ m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "80 m"}]$q$, 'a', $q$KE = PE means n = 1.
x = h/(n + 1) = 80 ÷ 2.
x = 40 m.

Why not the others:
- **B:** KE = PE means n = 1: x = h/(1 + 1) = h/2.
- **C:** Equal energies means equal halves of mgh: x = h/2.
- **D:** At 80 m it is all PE (KE = 0).

> Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).$q$, 1, $q$csca-prep · P1.12.t012$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A stone is dropped from rest. At 10 m above the ground its kinetic energy is 2 times its potential energy. From what height was it dropped? (no air resistance)$q$, $q$[{"key": "a", "text": "30 m"}, {"key": "b", "text": "10 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "$\\frac{10}{3}$ m"}]$q$, 'a', $q$x = h/(n + 1) → h = (n + 1)x.
h = 3 × 10.
h = 30 m.

Why not the others:
- **C:** h = (n + 1) × x: add the PE share too.
- **D:** Multiply, do not divide: h = (n + 1)x.
- **B:** h = (n + 1)x, not (n − 1)x.

> Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).$q$, 1, $q$csca-prep · P1.12.t012$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball dropped from 80 m passes a point 16 m above the ground. How many times bigger is its kinetic energy than its potential energy there? (no air resistance)$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "5"}, {"key": "c", "text": "6"}, {"key": "d", "text": "0.25"}]$q$, 'a', $q$x = h/(n + 1) → n + 1 = h/x = 80 ÷ 16 = 5.
n = 5 − 1.
n = 4: the KE is 4 times the PE.

Why not the others:
- **B:** h/x = n + 1 (total ÷ PE); take away the PE share: n = h/x − 1.
- **C:** n = h/x − 1, not + 1.
- **D:** Upside down: that is PE ÷ KE.

> Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).$q$, 1, $q$csca-prep · P1.12.t012$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A child on a swing is pulled back until the seat is 0.8 m higher than its lowest point, then let go. How fast is the seat moving at the lowest point? (g = 10 m/s², no friction or air resistance)$q$, $q$[{"key": "a", "text": "8 m/s"}, {"key": "b", "text": "4 m/s"}, {"key": "c", "text": "16 m/s"}, {"key": "d", "text": "$2\\sqrt{2}$ m/s"}]$q$, 'b', $q$PE at the top becomes KE at the bottom: mgh = ½mv².
v² = 2 × 10 × 0.8 = 16.
v = 4 m/s.

Why not the others:
- **D:** mgh = ½mv² → v² = 2gh.
- **C:** That is v²: take the square root.
- **A:** v = √(2gh).

> Height ↔ speed at the lowest point: mgh = ½mv², so v = √(2gh) and h = v²/(2g).$q$, 1, $q$csca-prep · P1.12.t016$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A roller-coaster car passes the bottom of a dip at 20 m/s. How high above the bottom can it climb before it stops? (g = 10 m/s², no friction or air resistance)$q$, $q$[{"key": "a", "text": "20 m"}, {"key": "b", "text": "40 m"}, {"key": "c", "text": "1 m"}, {"key": "d", "text": "8000 m"}]$q$, 'a', $q$½mv² = mgh → h = v²/(2g).
h = 20² ÷ 20.
h = 20 m.

Why not the others:
- **B:** h = v²/(2g): divide by 2g = 20.
- **C:** Square the speed.
- **D:** Divide by 2g.

> Height ↔ speed at the lowest point: mgh = ½mv², so v = √(2gh) and h = v²/(2g).$q$, 1, $q$csca-prep · P1.12.t016$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is thrown horizontally at 3 m/s from the edge of a 0.8 m high table top. How fast is it moving just before it lands? (g = 10 m/s², no friction or air resistance)$q$, $q$[{"key": "a", "text": "7 m/s"}, {"key": "b", "text": "5 m/s"}, {"key": "c", "text": "25 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'b', $q$½mv² = ½mu² + mgh → v² = u² + 2gh (the direction does not matter).
v² = 3² + 20 × 0.8 = 9 + 16 = 25.
v = 5 m/s.

Why not the others:
- **D:** Add the KE it started with: v² = u² + 2gh.
- **A:** Add ENERGIES (squares), not speeds.
- **C:** That is v²: take the square root.

> Energy has no direction: thrown sideways, the landing speed is still v² = u² + 2gh.$q$, 1, $q$csca-prep · P1.12.t017$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 4 kg ball is 10 m above the ground and moving at 2 m/s. Taking PE = 0 at the ground, what is its total mechanical energy? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "400 J"}, {"key": "b", "text": "408 J"}, {"key": "c", "text": "8 J"}, {"key": "d", "text": "416 J"}]$q$, 'b', $q$PE = mgh = 40 × 10 = 400 J.
KE = ½ × 4 × 2² = 8 J.
Total = 408 J.

Why not the others:
- **A:** Add its kinetic energy ½mv² too.
- **C:** Add its potential energy mgh too.
- **D:** KE = ½mv²: you lost the ½.

> Mechanical energy = KE + PE.$q$, 1, $q$csca-prep · P1.12.t019$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$Water leaves a small hole in the side of a tank 5 m below the water surface. How fast does it come out? (treat each bit of water as falling freely from the surface, g = 10 m/s²)$q$, $q$[{"key": "a", "text": "$5\\sqrt{2}$ m/s"}, {"key": "b", "text": "100 m/s"}, {"key": "c", "text": "10 m/s"}, {"key": "d", "text": "50 m/s"}]$q$, 'c', $q$Each bit of water loses height 5 m: mgh = ½mv².
v² = 2 × 10 × 5 = 100.
v = 10 m/s.

Why not the others:
- **A:** v² = 2gh.
- **B:** That is v²: take the square root.
- **D:** v = √(2gh).

> Water leaving a hole h below the surface moves like something that fell h: v = √(2gh).$q$, 1, $q$csca-prep · P1.12.t032$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$On a smooth track a cart has 40 J of kinetic energy and 100 J of potential energy at point A. At point B its potential energy is 120 J. What is its kinetic energy at B?$q$, $q$[{"key": "a", "text": "−20 J"}, {"key": "b", "text": "160 J"}, {"key": "c", "text": "40 J"}, {"key": "d", "text": "20 J"}]$q$, 'd', $q$Total at A: 40 + 100 = 140 J.
At B: KE = total − PE_B = 140 − 120.
= 20 J.

Why not the others:
- **A:** Add the KE it already had at A.
- **B:** Total at A = 140 J; subtract the PE at B.
- **C:** The PE changed, so the KE changed too.

> KE + PE is the same at A and B: KE_B = KE_A + PE_A − PE_B.$q$, 1, $q$csca-prep · P1.12.t074$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A puck is pushed up a smooth ramp and just reaches the top, 0.8 m higher than its start. How fast was it moving at the start? (g = 10 m/s², no friction or air resistance)$q$, $q$[{"key": "a", "text": "$2\\sqrt{2}$ m/s"}, {"key": "b", "text": "16 m/s"}, {"key": "c", "text": "$4\\sqrt{2}$ m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'd', $q$“Just reaches” → v = 0 at the top.
½mu² = mgh → u² = 2gh = 16.
u = 4 m/s.

Why not the others:
- **A:** ½mu² = mgh → u² = 2gh.
- **B:** That is u²: take the square root.
- **C:** u² = 2gh, not 4gh.

> "Just reaches" hides v = 0 at the top: ½mu² = mgh.$q$, 1, $q$csca-prep · P1.12.t048$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$Mechanical energy (KE + PE) is conserved when:$q$, $q$[{"key": "a", "text": "friction acts"}, {"key": "b", "text": "the object is at rest"}, {"key": "c", "text": "only gravity (or springs) do work — no friction or air resistance"}, {"key": "d", "text": "the object moves at constant speed"}]$q$, 'c', $q$Gravity and springs just swap energy between KE and PE.
Friction and air resistance turn it into heat.
So conservation needs no friction (smooth).

Why not the others:
- **D:** A sledge sliding at constant speed down a rough slope loses PE but keeps the same KE: not conserved.
- **B:** At rest is a special case, not the condition.
- **A:** Friction turns mechanical energy into heat.$q$, 4, $q$csca-prep · P1.12.q001$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$Two identical balls start from rest at the same height. One falls straight down; the other rolls down a smooth curved track. Ignoring friction, at the bottom:$q$, $q$[{"key": "a", "text": "they have the same speed"}, {"key": "b", "text": "the ball on the track is faster"}, {"key": "c", "text": "the falling ball is faster"}, {"key": "d", "text": "it depends on the track's length"}]$q$, 'a', $q$PE lost = mgh for both.
No friction → all of it becomes KE.
v = √(2gh) for both (they may take different TIMES).

Why not the others:
- **C:** Both lose the same PE (same height), so they gain the same KE.
- **B:** The track doesn't add energy.
- **D:** Only the vertical drop matters, not the length.$q$, 4, $q$csca-prep · P1.12.q002$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A swinging pendulum bob has its greatest kinetic energy:$q$, $q$[{"key": "a", "text": "at the highest point of the swing"}, {"key": "b", "text": "halfway up"}, {"key": "c", "text": "everywhere equally"}, {"key": "d", "text": "at the lowest point of the swing"}]$q$, 'd', $q$PE is least at the lowest point.
KE + PE is constant (no friction).
So KE (and speed) is greatest at the bottom.

Why not the others:
- **A:** At the ends it stops for an instant: KE = 0.
- **B:** It is still losing height on the way down to the bottom.
- **C:** PE changes, so KE changes.$q$, 4, $q$csca-prep · P1.12.q003$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A box slides down a rough slope. Which statement is correct?$q$, $q$[{"key": "a", "text": "kinetic energy must stay constant"}, {"key": "b", "text": "mechanical energy is conserved"}, {"key": "c", "text": "total energy decreases"}, {"key": "d", "text": "total energy is conserved but mechanical energy decreases"}]$q$, 'd', $q$Friction does negative work.
That energy becomes heat (internal energy).
KE + PE falls, but KE + PE + heat is constant.

Why not the others:
- **B:** Friction turns some mechanical energy into heat.
- **C:** Energy is never destroyed; it changes form.
- **A:** KE may increase, decrease or stay the same depending on the slope.$q$, 4, $q$csca-prep · P1.12.q004$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A heavy block and a light block slide from rest down the same smooth slope. At the bottom:$q$, $q$[{"key": "a", "text": "they have the same kinetic energy"}, {"key": "b", "text": "the heavy block is faster"}, {"key": "c", "text": "they have the same speed, but the heavy block has more kinetic energy"}, {"key": "d", "text": "the light block is faster"}]$q$, 'c', $q$mgh = ½mv² → v = √(2gh) for both.
KE = mgh: 5 times as much for the 5 kg block.
Same speed, different energies.

Why not the others:
- **B:** v = √(2gh): the mass cancels.
- **A:** KE = mgh is bigger for the heavier block.
- **D:** No — same speed.$q$, 4, $q$csca-prep · P1.12.q005$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball thrown straight up reaches its highest point. There:$q$, $q$[{"key": "a", "text": "both energies are zero"}, {"key": "b", "text": "its kinetic energy is zero and its potential energy is greatest"}, {"key": "c", "text": "its kinetic energy is greatest"}, {"key": "d", "text": "its total energy is greatest"}]$q$, 'b', $q$At the top v = 0 → KE = 0.
Height is greatest → PE is greatest.
All the starting KE has become PE.

Why not the others:
- **C:** It stops for an instant: KE = 0.
- **A:** It is high up, so PE is not zero.
- **D:** The total stays the same everywhere.$q$, 4, $q$csca-prep · P1.12.q006$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 2 kg block slides from rest down a SMOOTH slope of height 5 m (g = 10 m/s²). Which statement is correct?$q$, $q$[{"key": "a", "text": "Its speed at the bottom is 100 m/s."}, {"key": "b", "text": "A longer slope of the same height gives a lower speed."}, {"key": "c", "text": "Halfway down (2.5 m) its KE equals its PE (PE = 0 at the bottom)."}, {"key": "d", "text": "A 4 kg block would reach twice the speed."}]$q$, 'c', $q$- **A** (false): That's 2gh = v²; v = 10 m/s.
- **B** (false): Smooth: same speed.
- **C** (true): 50 J each.
- **D** (false): Speed doesn't depend on mass.$q$, 4, $q$csca-prep · P1.12.sp001$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 2 kg block slides from rest down a SMOOTH slope of height 5 m (g = 10 m/s²). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "Its kinetic energy at the bottom is 100 J."}, {"key": "b", "text": "A steeper slope of the same height gives the same final speed."}, {"key": "c", "text": "Its total mechanical energy decreases on the way down."}, {"key": "d", "text": "Halfway down (2.5 m) its KE equals its PE (PE = 0 at the bottom)."}]$q$, 'c', $q$- **A** (true): mgh = 2 × 10 × 5.
- **B** (true): Only the height matters.
- **C** (false): Smooth → conserved.
- **D** (true): 50 J each.$q$, 4, $q$csca-prep · P1.12.sp001$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is thrown straight up at 20 m/s (g = 10 m/s², no air resistance, PE = 0 at the launch point). Which statement is correct?$q$, $q$[{"key": "a", "text": "At 10 m its speed is 10√2 m/s."}, {"key": "b", "text": "At 5 m its KE equals its PE."}, {"key": "c", "text": "It rises 40 m."}, {"key": "d", "text": "It returns to the launch point slower than 20 m/s."}]$q$, 'a', $q$- **A** (true): u/√2.
- **B** (false): That happens at 10 m.
- **C** (false): Forgot the 2: 20 m.
- **D** (false): No losses: 20 m/s.$q$, 4, $q$csca-prep · P1.12.sp002$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is thrown straight up at 20 m/s (g = 10 m/s², no air resistance, PE = 0 at the launch point). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "At 10 m its KE equals its PE."}, {"key": "b", "text": "At 10 m its speed is 10√2 m/s."}, {"key": "c", "text": "Its total mechanical energy is largest at the top."}, {"key": "d", "text": "It returns to the launch point at 20 m/s."}]$q$, 'c', $q$- **A** (true): Half the max height.
- **B** (true): u/√2.
- **C** (false): It is constant.
- **D** (true): Energy conserved.$q$, 4, $q$csca-prep · P1.12.sp002$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 1 kg ball is dropped from a height of 10 m. Air resistance takes 50 J of its energy on the way down. How fast is it moving just before it hits the ground? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "$10\\sqrt{2}$ m/s"}, {"key": "b", "text": "10 m/s"}, {"key": "c", "text": "50 m/s"}, {"key": "d", "text": "100 m/s"}]$q$, 'b', $q$½mv² = mgh − W_f = 1 × 10 × 10 − 50 = 50 J.
v² = 2 × 50 ÷ 1 = 100.
v = 10 m/s.

Why not the others:
- **D:** That is v²; take the square root.
- **C:** 50 J is the kinetic energy at the bottom; the question asks for the speed.
- **A:** That ignores the air: take the 50 J away first.

> With friction or air resistance: ½mv² = mgh − W_f. The energy taken away is subtracted first.$q$, 1, $q$csca-prep · P1.12.t116$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A 4 kg ball is dropped from a height of 10 m and hits the ground at 10 m/s. How much energy did air resistance take on the way down? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "400 J"}, {"key": "b", "text": "600 J"}, {"key": "c", "text": "200 J"}, {"key": "d", "text": "100 J"}]$q$, 'c', $q$Energy at the top: mgh = 4 × 10 × 10 = 400 J.
Energy left at the bottom: ½mv² = ½ × 4 × 10² = 200 J.
Taken by air resistance: 400 − 200 = 200 J.

Why not the others:
- **A:** 400 J is all the energy it started with; take away the 200 J it still has.
- **B:** Subtract the kinetic energy, do not add it.

> With friction or air resistance: ½mv² = mgh − W_f. The energy taken away is subtracted first.$q$, 1, $q$csca-prep · P1.12.t116$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A block slides from rest down a smooth curved track from a height of 0.45 m. How fast is it moving at the bottom? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "4.5 m/s"}, {"key": "b", "text": "3 m/s"}, {"key": "c", "text": "$\\frac{3\\sqrt{2}}{2}$ m/s"}, {"key": "d", "text": "9 m/s"}]$q$, 'b', $q$Smooth track: PE at the top → KE at the bottom: mgh = ½mv².
v² = 2gh = 2 × 10 × 0.45 = 9.
v = 3 m/s.

Why not the others:
- **A:** That is gh; v = √(2gh).
- **D:** That is v² = 2gh; take the square root.
- **C:** v = √(2gh): the 2 was left out.

> On a smooth track only the height matters: v = √(2gh), whatever the shape or the mass.$q$, 4, $q$csca-prep · P1.12.t117$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A ball is thrown straight up at 10 m/s. Using energy, at what height above the launch point has its speed dropped to 6 m/s? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "0.8 m"}, {"key": "b", "text": "6.4 m"}, {"key": "c", "text": "6.8 m"}, {"key": "d", "text": "3.2 m"}]$q$, 'd', $q$Energy: ½mu² = ½mv² + mgh, so h = (u² − v²) ÷ (2g).
= (100 − 36) ÷ 20 = 64 ÷ 20.
h = 3.2 m.

Why not the others:
- **C:** Going up it LOSES kinetic energy: use u² − v².
- **B:** Divide by 2g = 20, not by g.
- **A:** Square each speed first: u² − v², not (u − v)².

> Thrown up, kinetic energy turns into potential energy: ½mu² = ½mv² + mgh.$q$, 4, $q$csca-prep · P1.12.t118$q$);
select pg_temp.addq('csca_phy', 1, 12, $q$A pendulum bob is pulled aside until it is 20 cm above its lowest point, then released from rest. How fast does it pass the lowest point? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "20 m/s"}, {"key": "b", "text": "4 m/s"}, {"key": "c", "text": "2 m/s"}, {"key": "d", "text": "1 m/s"}]$q$, 'c', $q$Only gravity does work: mgh = ½mv².
h = 20 cm = 0.2 m, so v² = 2 × 10 × 0.2 = 4.
v = 2 m/s.

Why not the others:
- **A:** Change cm to m first: 20 cm = 0.2 m.
- **B:** That is v²; take the square root.

> A pendulum swings like a smooth track: v = √(2gh) at the bottom, with h in metres.$q$, 4, $q$csca-prep · P1.12.t119$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A 2 kg stone in a sling moves around a horizontal circle of radius 10 m at a constant speed of 10 m/s. What centripetal force acts on it?$q$, $q$[{"key": "a", "text": "2000 N"}, {"key": "b", "text": "10 N"}, {"key": "c", "text": "2 N"}, {"key": "d", "text": "20 N"}]$q$, 'd', $q$Known: m = 2 kg, v = 10 m/s, r = 10 m. Unknown: F.
a = v²/r = 100/10 = 10 m/s² (towards the centre).
F = ma = 2 × 10 = 20 N.

Why not the others:
- **C:** You forgot to square v: F = mv²/r.
- **A:** You multiplied by r. A smaller circle needs a BIGGER force: divide by r.
- **B:** There is no ½ here — you mixed it up with kinetic energy ½mv².

> Moving in a circle means the velocity's DIRECTION changes all the time, so a net inward force F = mv²/r is needed.$q$, 1, $q$csca-prep · P1.13.t001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A stone in a sling moves at a steady 10 m/s around a horizontal circle of radius 2 m. What is the size of its centripetal acceleration?$q$, $q$[{"key": "a", "text": "50 m/s²"}, {"key": "b", "text": "20 m/s²"}, {"key": "c", "text": "100 m/s²"}, {"key": "d", "text": "5 m/s²"}]$q$, 'a', $q$Constant speed in a circle still means acceleration, towards the centre.
a = v²/r = 10²/2 = 100/2.
a = 50 m/s².

Why not the others:
- **D:** You forgot to square v: a = v²/r.
- **C:** You forgot to divide by the radius.
- **B:** a = v²/r: the radius goes in the denominator.

> Moving in a circle means the velocity's DIRECTION changes all the time, so a net inward force F = mv²/r is needed.$q$, 1, $q$csca-prep · P1.13.t001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A 4 kg stone in a sling moves around a horizontal circle of radius 2 m. The centripetal force on it is 72 N. What is its speed?$q$, $q$[{"key": "a", "text": "12 m/s"}, {"key": "b", "text": "3 m/s"}, {"key": "c", "text": "36 m/s"}, {"key": "d", "text": "6 m/s"}]$q$, 'd', $q$F = mv²/r → v² = Fr/m.
v² = 72 × 2 / 4 = 36.
v = √36 = 6 m/s.

Why not the others:
- **C:** You forgot the square root: Fr/m = v², not v.
- **A:** You forgot to divide by the mass: v² = Fr/m.
- **B:** Rearranged wrongly: from F = mv²/r, v² = Fr/m (multiply by r).

> Moving in a circle means the velocity's DIRECTION changes all the time, so a net inward force F = mv²/r is needed.$q$, 1, $q$csca-prep · P1.13.t001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A runner completes one lap of a circular track of radius 3 m in 5 s at steady speed. What is the runner's speed?$q$, $q$[{"key": "a", "text": "$\\frac{6\\pi}{5}$ m/s"}, {"key": "b", "text": "$30\\pi$ m/s"}, {"key": "c", "text": "$\\frac{3\\pi}{5}$ m/s"}, {"key": "d", "text": "$\\frac{2\\pi}{5}$ m/s"}]$q$, 'a', $q$One lap = circumference = 2πr = 2π × 3 m.
Time for one lap = period T = 5 s.
v = 2πr/T = $\frac{6\pi}{5}$ m/s.

Why not the others:
- **C:** One lap is the circumference 2πr — you used πr (half a lap).
- **B:** You multiplied by the period. Speed = distance ÷ time = 2πr/T.
- **D:** That is the angular velocity ω (rad/s). Multiply by r to get the speed.

> Speed = distance ÷ time; in one period the object covers one circumference 2πr and turns through 2π radians.$q$, 1, $q$csca-prep · P1.13.t002$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A wheel of radius 2 m turns at a steady rate, making one full turn every 5 s. What is its angular velocity?$q$, $q$[{"key": "a", "text": "$\\frac{4\\pi}{5}$ rad/s"}, {"key": "b", "text": "$10\\pi$ rad/s"}, {"key": "c", "text": "$\\frac{\\pi}{5}$ rad/s"}, {"key": "d", "text": "$\\frac{2\\pi}{5}$ rad/s"}]$q$, 'd', $q$One full turn = 2π rad, taking T = 5 s.
ω = 2π/T = 2π/5.
ω = $\frac{2\pi}{5}$ rad/s.

Why not the others:
- **C:** One full turn is 2π rad, not π.
- **B:** ω = angle ÷ time = 2π/T: divide by the period.
- **A:** That is the speed of the rim v = ωr, in m/s.

> Speed = distance ÷ time; in one period the object covers one circumference 2πr and turns through 2π radians.$q$, 1, $q$csca-prep · P1.13.t002$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A merry-go-round spins at a constant angular velocity of 5 rad/s. What is the speed of a child that is 3 m from the centre?$q$, $q$[{"key": "a", "text": "15 m/s"}, {"key": "b", "text": "75 m/s"}, {"key": "c", "text": "$\\frac{5}{3}$ m/s"}, {"key": "d", "text": "45 m/s"}]$q$, 'a', $q$Known: ω = 5 rad/s, r = 3 m. Unknown: v.
v = ωr = 5 × 3.
v = 15 m/s.

Why not the others:
- **C:** v = ωr: multiply by the radius, don't divide.
- **D:** v = ωr, not ωr².
- **B:** That is the centripetal acceleration ω²r, not the speed.

> All points of a rigid spinning object share one ω; v = ωr and a = ω²r both grow with the distance from the centre.$q$, 1, $q$csca-prep · P1.13.t003$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A spinning disc spins at a constant angular velocity of 3 rad/s. What is the centripetal acceleration of a small coin that is 0.5 m from the centre?$q$, $q$[{"key": "a", "text": "4.5 m/s²"}, {"key": "b", "text": "0.75 m/s²"}, {"key": "c", "text": "1.5 m/s²"}, {"key": "d", "text": "18 m/s²"}]$q$, 'a', $q$a = ω²r (or v²/r with v = ωr).
a = 3² × 0.5 = 9 × 0.5.
a = 4.5 m/s² (check: v = 1.5 m/s, v²/r = 4.5).

Why not the others:
- **C:** That is the speed v = ωr, not the acceleration.
- **D:** a = ω²r: a point farther out has MORE acceleration.
- **B:** a = ω²r (square ω, not r).

> All points of a rigid spinning object share one ω; v = ωr and a = ω²r both grow with the distance from the centre.$q$, 1, $q$csca-prep · P1.13.t003$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$The period of a fan blade is 2 s. Find its frequency of rotation.$q$, $q$[{"key": "a", "text": "$\\pi$ Hz"}, {"key": "b", "text": "2 Hz"}, {"key": "c", "text": "0.5 Hz"}, {"key": "d", "text": "30 Hz"}]$q$, 'c', $q$Frequency = number of turns per second = 1 ÷ T.
f = 1 ÷ 2.
f = 0.5 Hz.

Why not the others:
- **B:** That is the period; frequency = 1 ÷ period.
- **A:** 2π/T is the angular velocity ω (rad/s), not the frequency.
- **D:** That is turns per MINUTE; frequency is turns per second.

> Period T (seconds per turn) and frequency f (turns per second) are reciprocals: f = 1/T.$q$, 1, $q$csca-prep · P1.13.t006$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A bicycle wheel turns with a frequency of 0.2 Hz. What is its period?$q$, $q$[{"key": "a", "text": "300 s"}, {"key": "b", "text": "0.2 s"}, {"key": "c", "text": "$\\frac{2\\pi}{5}$ s"}, {"key": "d", "text": "5 s"}]$q$, 'd', $q$Period = time for one turn = 1 ÷ f.
T = 1 ÷ 0.2.
T = 5 s.

Why not the others:
- **B:** That is the frequency; period = 1 ÷ frequency.
- **C:** That is the angular velocity ω.
- **A:** Seconds per turn = 1 ÷ f, not 60 ÷ f.

> Period T (seconds per turn) and frequency f (turns per second) are reciprocals: f = 1/T.$q$, 1, $q$csca-prep · P1.13.t006$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A wheel turns through 15 rad in 3 s at a steady rate. What is its angular velocity?$q$, $q$[{"key": "a", "text": "5 rad/s"}, {"key": "b", "text": "45 rad/s"}, {"key": "c", "text": "12 rad/s"}, {"key": "d", "text": "$10\\pi$ rad/s"}]$q$, 'a', $q$ω = θ ÷ t.
ω = 15 ÷ 3.
ω = 5 rad/s.

Why not the others:
- **B:** ω = θ ÷ t.
- **C:** Divide, do not subtract.
- **D:** θ is already in radians: no 2π needed.

> ω = θ/t, with θ in radians.$q$, 1, $q$csca-prep · P1.13.t009$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A point on a spinning wheel moves at 20 m/s. The wheel turns at 2 rad/s. How far is the point from the centre?$q$, $q$[{"key": "a", "text": "40 m"}, {"key": "b", "text": "18 m"}, {"key": "c", "text": "10 m"}, {"key": "d", "text": "0.1 m"}]$q$, 'c', $q$v = ωr → r = v ÷ ω.
r = 20 ÷ 2.
r = 10 m.

Why not the others:
- **A:** r = v ÷ ω.
- **B:** Divide, do not subtract.
- **D:** Upside down: r = v ÷ ω.

> v = ωr → r = v/ω.$q$, 1, $q$csca-prep · P1.13.t010$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$An object moves round a circle at a steady 10 m/s with a centripetal acceleration of 50 m/s². What is the radius of the circle?$q$, $q$[{"key": "a", "text": "0.2 m"}, {"key": "b", "text": "5000 m"}, {"key": "c", "text": "2 m"}, {"key": "d", "text": "0.5 m"}]$q$, 'c', $q$a = v²/r → r = v² ÷ a.
r = 10² ÷ 50 = 100 ÷ 50.
r = 2 m.

Why not the others:
- **A:** r = v² ÷ a: square the speed.
- **D:** Upside down: r = v² ÷ a.
- **B:** Divide by a.

> a = v²/r → r = v²/a.$q$, 1, $q$csca-prep · P1.13.t011$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A 0.5 kg puck on a smooth table is tied to a pin by a string 0.5 m long and goes round at 3 rad/s. What is the tension in the string?$q$, $q$[{"key": "a", "text": "9 N"}, {"key": "b", "text": "0.75 N"}, {"key": "c", "text": "2.25 N"}, {"key": "d", "text": "$\\frac{9}{8}$ N"}]$q$, 'c', $q$F = mω²r.
F = 0.5 × 3² × 0.5.
F = 2.25 N.

Why not the others:
- **B:** That is m × v; F = mω²r.
- **D:** F = mω²r, not mω²r².
- **A:** With ω, F = mω²r: multiply by r.

> F = mω²r: with ω, multiply by r.$q$, 1, $q$csca-prep · P1.13.t015$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A 30 kg child sits 1 m from the centre of a merry-go-round turning at 1 rad/s. What friction force keeps the child moving in the circle?$q$, $q$[{"key": "a", "text": "330 N"}, {"key": "b", "text": "30 N"}, {"key": "c", "text": "15 N"}, {"key": "d", "text": "60 N"}]$q$, 'b', $q$Friction is the centripetal force: F = mω²r.
F = 30 × 1² × 1.
F = 30 N.

Why not the others:
- **A:** Friction only gives the sideways (centripetal) force; the weight is held by the seat.

> F = mω²r: with ω, multiply by r.$q$, 1, $q$csca-prep · P1.13.t015$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A cyclist rides round a circular track of radius 100 m at a steady 20 m/s. How long does one lap take?$q$, $q$[{"key": "a", "text": "$5\\pi$ s"}, {"key": "b", "text": "5 s"}, {"key": "c", "text": "$10\\pi$ s"}, {"key": "d", "text": "$\\frac{2\\pi}{5}$ s"}]$q$, 'c', $q$One lap = 2πr = 200π m.
T = 2πr ÷ v = 200π ÷ 20.
T = 10π s.

Why not the others:
- **B:** One lap is the circumference 2πr, not r.
- **A:** The circumference is 2πr, not πr.
- **D:** Upside down: time = distance ÷ speed.

> One lap = 2πr; time = distance ÷ speed.$q$, 1, $q$csca-prep · P1.13.t022$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$For an object in uniform circular motion, the acceleration points:$q$, $q$[{"key": "a", "text": "along the tangent, in the direction of motion"}, {"key": "b", "text": "there is no acceleration because the speed is constant"}, {"key": "c", "text": "outward, away from the centre"}, {"key": "d", "text": "towards the centre of the circle"}]$q$, 'd', $q$Velocity = speed + direction; in a circle the direction keeps changing.
The change in velocity always points to the centre.
So a = v²/r points to the centre (centripetal = 'centre-seeking').

Why not the others:
- **A:** That is the direction of the VELOCITY. The speed doesn't change, so there is no acceleration along the path.
- **C:** Nothing pushes it outward; 'centrifugal' is just the feeling of inertia.
- **B:** The direction of the velocity changes, so the velocity changes — that IS acceleration.$q$, 4, $q$csca-prep · P1.13.q001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$An object moves in a circle at constant speed. Which statement is correct?$q$, $q$[{"key": "a", "text": "it has no net force on it"}, {"key": "b", "text": "its speed and velocity both change"}, {"key": "c", "text": "its velocity is constant"}, {"key": "d", "text": "its velocity changes but its speed does not"}]$q$, 'd', $q$Speed is a scalar (size only); velocity is a vector (size + direction).
Going round, the size stays the same but the direction turns.
So the velocity changes, and a net inward force is needed.

Why not the others:
- **C:** Velocity includes direction, which keeps changing.
- **B:** The speed is steady — only the direction changes.
- **A:** A changing velocity needs a net force (towards the centre).$q$, 4, $q$csca-prep · P1.13.q002$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A stone is whirled on a string in a horizontal circle. If the string suddenly breaks, the stone moves:$q$, $q$[{"key": "a", "text": "in a straight line along the tangent"}, {"key": "b", "text": "in a spiral towards the centre"}, {"key": "c", "text": "on along the same circle"}, {"key": "d", "text": "straight outward along the radius"}]$q$, 'a', $q$Before the break the velocity is along the tangent.
After the break no horizontal force acts (Newton's first law).
So it continues in a straight line along that tangent.

Why not the others:
- **D:** There is no outward force — with no force at all it just keeps its velocity, which is along the tangent.
- **B:** Nothing pulls it inward any more.
- **C:** Without the inward force it can't keep turning.$q$, 4, $q$csca-prep · P1.13.q003$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A car goes round a flat bend at constant speed. Which force provides the centripetal force?$q$, $q$[{"key": "a", "text": "a separate 'centripetal force' produced by turning"}, {"key": "b", "text": "friction between the tyres and the road"}, {"key": "c", "text": "the normal force from the road"}, {"key": "d", "text": "the car's weight"}]$q$, 'b', $q$The car needs a horizontal force towards the centre.
On a flat road the only horizontal force is friction from the road.
That is why cars skid outward on ice: not enough friction.

Why not the others:
- **D:** Weight acts straight down; it can't push the car sideways.
- **C:** On a flat road the normal force is vertical.
- **A:** Centripetal force is not an extra force; some real force must do the job.$q$, 4, $q$csca-prep · P1.13.q004$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$The period of a rotating wheel doubles. Its angular velocity:$q$, $q$[{"key": "a", "text": "halves"}, {"key": "b", "text": "doubles"}, {"key": "c", "text": "stays the same"}, {"key": "d", "text": "becomes 4 times as large"}]$q$, 'a', $q$ω = 2π/T.
T is in the denominator.
Doubling T halves ω.

Why not the others:
- **B:** ω = 2π/T: a longer period means SLOWER turning.
- **C:** ω depends on T, so it must change.
- **D:** There is no square in ω = 2π/T.$q$, 4, $q$csca-prep · P1.13.q005$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Points A and B are on a spinning disc; B is twice as far from the centre as A. Compared with A, point B has:$q$, $q$[{"key": "a", "text": "the same angular velocity and twice the speed"}, {"key": "b", "text": "the same speed and the same angular velocity"}, {"key": "c", "text": "twice the angular velocity and the same speed"}, {"key": "d", "text": "half the angular velocity and twice the speed"}]$q$, 'a', $q$A rigid disc turns as one piece: every point has the same ω (and T).
v = ωr, so doubling r doubles v.
B also has double the centripetal acceleration ω²r.

Why not the others:
- **C:** The whole disc turns together, so every point has the same ω.
- **B:** B covers a bigger circle in the same time, so it is faster.
- **D:** ω is the same for every point of a rigid disc.$q$, 4, $q$csca-prep · P1.13.q006$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$In uniform circular motion, the work done by the centripetal force over one revolution is:$q$, $q$[{"key": "a", "text": "mv²/r × 2πr"}, {"key": "b", "text": "zero, because the force is perpendicular to the motion"}, {"key": "c", "text": "negative, because it pulls inward"}, {"key": "d", "text": "positive, because the force acts all the time"}]$q$, 'b', $q$The centripetal force is always at 90° to the velocity.
W = Fs cos 90° = 0.
So the kinetic energy (and the speed) stays constant.

Why not the others:
- **A:** W = Fs cos θ with θ = 90°, so cos θ = 0 at every moment.
- **D:** A force that does positive work would speed the object up.
- **C:** Negative work would slow it down; the speed is constant.$q$, 4, $q$csca-prep · P1.13.q007$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$One complete revolution is equal to:$q$, $q$[{"key": "a", "text": "$\\pi$ rad"}, {"key": "b", "text": "360 rad"}, {"key": "c", "text": "1 rad"}, {"key": "d", "text": "$2\\pi$ rad"}]$q$, 'd', $q$A radian is the angle whose arc equals the radius.
The full circumference is 2πr, i.e. 2π radii.
So 360° = 2π rad and 180° = π rad.

Why not the others:
- **A:** π rad is half a turn (180°).
- **B:** One turn is 360 DEGREES, not radians.
- **C:** 1 rad ≈ 57°, much less than a turn.$q$, 4, $q$csca-prep · P1.13.q008$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Which statement about uniform circular motion is correct?$q$, $q$[{"key": "a", "text": "Since the speed is constant, the acceleration is zero."}, {"key": "b", "text": "The object is accelerating even though its speed is constant."}, {"key": "c", "text": "The centripetal force points outward, away from the centre."}, {"key": "d", "text": "If the string breaks, the object flies straight outward along the radius."}]$q$, 'b', $q$- **A** (false): The velocity's direction changes, so a = v²/r ≠ 0.
- **B** (true): Its direction (so its velocity) changes.
- **C** (false): It points inward.
- **D** (false): It moves along the tangent.$q$, 4, $q$csca-prep · P1.13.sp001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Which statement about uniform circular motion is incorrect?$q$, $q$[{"key": "a", "text": "The velocity is always perpendicular to the radius."}, {"key": "b", "text": "The net force on the object points to the centre."}, {"key": "c", "text": "If the string breaks, the object flies straight outward along the radius."}, {"key": "d", "text": "The kinetic energy of the object stays constant."}]$q$, 'c', $q$- **A** (true): Velocity is along the tangent.
- **B** (true): F = ma with a towards the centre.
- **C** (false): It moves along the tangent.
- **D** (true): The speed is constant; the inward force does no work.$q$, 4, $q$csca-prep · P1.13.sp001$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Which statement about angular velocity and period is correct?$q$, $q$[{"key": "a", "text": "Every point on a rigid spinning wheel has the same angular velocity."}, {"key": "b", "text": "One full turn is 360 rad."}, {"key": "c", "text": "ω = 2πT."}, {"key": "d", "text": "v = ω/r."}]$q$, 'a', $q$- **A** (true): The wheel turns as one piece.
- **B** (false): It is 2π rad (= 360°).
- **C** (false): ω = 2π/T.
- **D** (false): v = ωr.$q$, 4, $q$csca-prep · P1.13.sp002$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Which statement about angular velocity and period is incorrect?$q$, $q$[{"key": "a", "text": "v = ω/r."}, {"key": "b", "text": "v = ωr, so points farther from the centre move faster."}, {"key": "c", "text": "A wheel making 2 turns per second has ω = 4π rad/s."}, {"key": "d", "text": "ω = 2π/T."}]$q$, 'a', $q$- **A** (false): v = ωr.
- **B** (true): Same ω, bigger r.
- **C** (true): ω = 2πf = 2π × 2.
- **D** (true): One turn (2π rad) every period T.$q$, 4, $q$csca-prep · P1.13.sp002$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$An object moves at a steady 8 m/s round a circle of radius 1 m. What is its angular velocity?$q$, $q$[{"key": "a", "text": "$\\frac{1}{8}$ rad/s"}, {"key": "b", "text": "$16\\pi$ rad/s"}, {"key": "c", "text": "16 rad/s"}, {"key": "d", "text": "8 rad/s"}]$q$, 'd', $q$v = ωr, so ω = v ÷ r.
ω = 8 ÷ 1.
= 8 rad/s.

Why not the others:
- **B:** No 2π: ω = v ÷ r already gives rad/s.
- **A:** Upside down: ω = v ÷ r.

> v = ωr and T = 2πr ÷ v = 2π ÷ ω.$q$, 4, $q$csca-prep · P1.13.t049$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$An object moves at a steady 10 m/s round a circle of radius 2 m. How long does one full turn take?$q$, $q$[{"key": "a", "text": "$\\frac{2\\pi}{5}$ s"}, {"key": "b", "text": "$\\frac{\\pi}{5}$ s"}, {"key": "c", "text": "$10\\pi$ s"}, {"key": "d", "text": "0.4 s"}]$q$, 'a', $q$One turn = circumference 2πr = 4π m.
T = 2πr ÷ v = 4π ÷ 10.
T = $\frac{2\pi}{5}$ s.

Why not the others:
- **C:** T = 2πr ÷ v (distance round ÷ speed).
- **B:** One full turn is 2πr, not πr.
- **D:** The distance round is 2πr.

> v = ωr and T = 2πr ÷ v = 2π ÷ ω.$q$, 4, $q$csca-prep · P1.13.t049$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$A body moves at a steady 8 m/s round a circle of radius 2 m. What is its centripetal acceleration?$q$, $q$[{"key": "a", "text": "128 m/s²"}, {"key": "b", "text": "4 m/s²"}, {"key": "c", "text": "64 m/s²"}, {"key": "d", "text": "32 m/s²"}]$q$, 'd', $q$Centripetal acceleration a = v² ÷ r.
= 8² ÷ 2 = 64 ÷ 2.
= 32 m/s².

Why not the others:
- **C:** Divide by the radius: a = v² ÷ r.
- **B:** That is ω (rad/s); a = v² ÷ r.
- **A:** a = v² ÷ r, not × r.

> Centripetal acceleration a = v² ÷ r = ω²r, pointing to the centre.$q$, 4, $q$csca-prep · P1.13.t050$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Points A and B are on the same turning disk, A 20 cm and B 50 cm from the centre. A moves at 4 m/s. How fast does B move?$q$, $q$[{"key": "a", "text": "1.6 m/s"}, {"key": "b", "text": "10 m/s"}, {"key": "c", "text": "25 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'b', $q$Same disk → same angular velocity ω.
v = ωr, so v ∝ r: v_B = 4 × 50 ÷ 20.
= 10 m/s.

Why not the others:
- **D:** On one disk ω is the same, not v: v ∝ r.
- **A:** Upside down: the point farther out moves FASTER.
- **C:** v ∝ r, not r².

> One turning body: same ω everywhere, v ∝ r. Belt or gears: same rim speed v, ω ∝ 1/r.$q$, 4, $q$csca-prep · P1.13.t051$q$);
select pg_temp.addq('csca_phy', 1, 13, $q$Two pulleys are joined by a belt that does not slip. The small pulley (radius 10 cm) turns at 6 rad/s. At what angular velocity does the big pulley (radius 60 cm) turn?$q$, $q$[{"key": "a", "text": "1 rad/s"}, {"key": "b", "text": "6 rad/s"}, {"key": "c", "text": "36 rad/s"}, {"key": "d", "text": "$\\frac{1}{6}$ rad/s"}]$q$, 'a', $q$The belt moves both rims at the same speed v.
v = ωr → ω_big = 6 × 10 ÷ 60.
= 1 rad/s.

Why not the others:
- **B:** A belt gives both rims the same SPEED, not the same ω.
- **C:** The bigger pulley turns SLOWER: ω ∝ 1/r.
- **D:** ω ∝ 1/r, not 1/r².

> One turning body: same ω everywhere, v ∝ r. Belt or gears: same rim speed v, ω ∝ 1/r.$q$, 4, $q$csca-prep · P1.13.t051$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The distance between the centres of two objects is multiplied by 3. The gravitational force between them is multiplied by:$q$, $q$[{"key": "a", "text": "$\\frac{1}{3}$"}, {"key": "b", "text": "9"}, {"key": "c", "text": "3"}, {"key": "d", "text": "$\\frac{1}{9}$"}]$q$, 'd', $q$F = Gm₁m₂/d², so F ∝ 1/d².
New/old = 1/(3)².
= $\frac{1}{9}$.

Why not the others:
- **A:** Gravity is inverse-SQUARE: F ∝ 1/d², not 1/d.
- **B:** Upside down: a LARGER distance gives a SMALLER force.
- **C:** The force falls as the distance grows — and it goes with the square of it.

> F = Gm₁m₂/d²: each mass factor multiplies the force, the distance factor divides it SQUARED.$q$, 1, $q$csca-prep · P1.14.t001$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$One mass is multiplied by $\frac{1}{2}$, the other mass by 3, and the distance between their centres by $\frac{1}{2}$. The gravitational force between them is multiplied by:$q$, $q$[{"key": "a", "text": "14"}, {"key": "b", "text": "$\\frac{3}{8}$"}, {"key": "c", "text": "3"}, {"key": "d", "text": "6"}]$q$, 'd', $q$F ∝ m₁m₂/d².
New/old = $\frac{1}{2}$ × 3 ÷ ($\frac{1}{2}$)².
= 6.

Why not the others:
- **C:** You forgot to square the distance factor: F ∝ m₁m₂/d².
- **B:** The distance is in the DENOMINATOR: divide by its square.
- **A:** Mass factors MULTIPLY (F ∝ m₁ × m₂), they don't add.

> F = Gm₁m₂/d²: each mass factor multiplies the force, the distance factor divides it SQUARED.$q$, 1, $q$csca-prep · P1.14.t001$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites move in circular orbits around the Earth. The orbit radius of B is 4 times the orbit radius of A. What is $v_A / v_B$, the ratio of their speeds?$q$, $q$[{"key": "a", "text": "$\\frac{1}{2}$"}, {"key": "b", "text": "2"}, {"key": "c", "text": "4"}, {"key": "d", "text": "16"}]$q$, 'b', $q$Gravity supplies the centripetal force: GMm/r² = mv²/r → v = √(GM/r).
$v_A / v_B = \sqrt{r_B / r_A}$ = √4.
= 2.

Why not the others:
- **C:** You used v ∝ 1/r. From GMm/r² = mv²/r, v = √(GM/r), so v ∝ 1/√r.
- **A:** Upside down: the FARTHER satellite (B) is the SLOWER one.
- **D:** That is the ratio of the accelerations (∝ 1/r²), not the speeds.

> For orbits: a ∝ 1/r², v ∝ 1/√r, T ∝ $r^{3/2}$ — farther out means weaker pull, slower speed, much longer lap.$q$, 1, $q$csca-prep · P1.14.t004$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites move in circular orbits around the Earth. The orbit radius of B is 4 times that of A. What is $T_B / T_A$, the ratio of their periods?$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "8"}, {"key": "c", "text": "2"}, {"key": "d", "text": "64"}]$q$, 'b', $q$T = 2πr/v and v ∝ 1/√r, so T ∝ r × √r = $r^{3/2}$.
$T_B / T_A$ = 4^(3/2) = 4 × √4.
= 8.

Why not the others:
- **A:** The period grows faster than r: T = 2πr/v and v also DROPS, so T ∝ $r^{3/2}$.
- **D:** That is T² ratio (T² ∝ r³). Take the square root.
- **C:** That is the speed ratio $v_A/v_B$. T = 2πr/v brings in another factor of r.

> For orbits: a ∝ 1/r², v ∝ 1/√r, T ∝ $r^{3/2}$ — farther out means weaker pull, slower speed, much longer lap.$q$, 1, $q$csca-prep · P1.14.t004$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites move in circular orbits around the Earth. The orbit radius of B is 9 times that of A. What is $a_A / a_B$, the ratio of their centripetal accelerations?$q$, $q$[{"key": "a", "text": "81"}, {"key": "b", "text": "9"}, {"key": "c", "text": "3"}, {"key": "d", "text": "162"}]$q$, 'a', $q$A satellite's acceleration is the local g: a = GM/r².
$a_A / a_B = (r_B / r_A)^2$ = 9².
= 81.

Why not the others:
- **B:** Gravity is inverse-SQUARE: a = GM/r².
- **C:** That is the speed ratio; acceleration goes as 1/r².

> For orbits: a ∝ 1/r², v ∝ 1/√r, T ∝ $r^{3/2}$ — farther out means weaker pull, slower speed, much longer lap.$q$, 1, $q$csca-prep · P1.14.t004$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The distance between two masses is doubled. The gravitational force between them becomes:$q$, $q$[{"key": "a", "text": "¼ of the original"}, {"key": "b", "text": "4 times the original"}, {"key": "c", "text": "½ of the original"}, {"key": "d", "text": "2 times the original"}]$q$, 'a', $q$F = Gm₁m₂/d².
Doubling d multiplies d² by 4.
So F becomes ¼ as large.

Why not the others:
- **C:** That would be an inverse law (1/d). Gravity is inverse-SQUARE (1/d²).
- **D:** Moving apart makes the force smaller, not larger.
- **B:** Upside down: 2² = 4, but it DIVIDES the force.$q$, 4, $q$csca-prep · P1.14.q001$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The Earth pulls an apple with a force of 2 N. The apple pulls the Earth with a force of:$q$, $q$[{"key": "a", "text": "much more than 2 N, because the Earth is huge"}, {"key": "b", "text": "2 N"}, {"key": "c", "text": "it depends on how high the apple is"}, {"key": "d", "text": "almost 0 N, because the apple's mass is tiny"}]$q$, 'b', $q$Gravity is an interaction between two masses.
The force on each is Gm₁m₂/d² — the same number.
The apple accelerates a lot (small mass), the Earth almost not at all (huge mass).

Why not the others:
- **D:** Newton's third law: the pulls are always equal and opposite. The Earth just accelerates very little.
- **A:** The Earth's large mass doesn't make the apple's pull on it bigger; F = Gm₁m₂/d² is the same for both.
- **C:** Height changes BOTH forces equally; they stay equal.$q$, 4, $q$csca-prep · P1.14.q002$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$An astronaut travels from the Earth to the Moon. Compared with on the Earth, on the Moon her:$q$, $q$[{"key": "a", "text": "mass and weight are both the same"}, {"key": "b", "text": "mass and weight are both smaller"}, {"key": "c", "text": "mass is smaller but her weight is the same"}, {"key": "d", "text": "mass is the same but her weight is smaller"}]$q$, 'd', $q$Mass (kg) is a property of the object.
Weight (N) = mg depends on where you are.
The Moon's g is about 1.6 m/s², so her weight drops to about 1/6.

Why not the others:
- **B:** Mass is the amount of matter: it doesn't change from place to place.
- **C:** Mass doesn't change; weight = mg does, because g on the Moon is smaller.
- **A:** g on the Moon is about 1/6 of the Earth's, so the weight changes.$q$, 4, $q$csca-prep · P1.14.q003$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Compared with a satellite in a low orbit, a satellite in a higher circular orbit has:$q$, $q$[{"key": "a", "text": "a smaller speed and a longer period"}, {"key": "b", "text": "a smaller speed and a shorter period"}, {"key": "c", "text": "the same speed, because both are in orbit"}, {"key": "d", "text": "a larger speed and a longer period"}]$q$, 'a', $q$Gravity supplies mv²/r, so v = √(GM/r).
Higher orbit → weaker gravity → lower speed.
T = 2πr/v: bigger r and smaller v both make T longer.

Why not the others:
- **D:** v = √(GM/r): a bigger r gives a SMALLER speed.
- **B:** It is slower AND has farther to go per lap, so its period is longer.
- **C:** The orbital speed depends on r.$q$, 4, $q$csca-prep · P1.14.q004$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Astronauts in an orbiting space station float around because:$q$, $q$[{"key": "a", "text": "they and the station are falling freely around the Earth together"}, {"key": "b", "text": "there is no gravity in space"}, {"key": "c", "text": "the station is too far away for the Earth's gravity to reach"}, {"key": "d", "text": "the air inside the station holds them up"}]$q$, 'a', $q$Gravity is what keeps the station in orbit.
The station and everything in it are in free fall (falling around the Earth).
Nothing pushes up on the astronauts, so they feel weightless.

Why not the others:
- **B:** Gravity reaches everywhere; at a low orbit it is still about 90% of g.
- **C:** If gravity were zero there, the station would fly off in a straight line instead of orbiting.
- **D:** Air pressure doesn't support people's weight.$q$, 4, $q$csca-prep · P1.14.q005$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$At a height equal to the Earth's radius above the Earth's surface, the gravitational field strength is about:$q$, $q$[{"key": "a", "text": "10 m/s²"}, {"key": "b", "text": "0 m/s²"}, {"key": "c", "text": "5 m/s²"}, {"key": "d", "text": "2.5 m/s²"}]$q$, 'd', $q$The distance from the centre is R + R = 2R.
g ∝ 1/r², so g drops by 2² = 4.
10 ÷ 4 = 2.5 m/s².

Why not the others:
- **C:** That uses 1/r instead of 1/r².
- **A:** g weakens with distance from the centre.
- **B:** Gravity never drops to zero at a finite distance.$q$, 4, $q$csca-prep · P1.14.q006$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Which statement about G and g is correct?$q$, $q$[{"key": "a", "text": "G and g are both the same everywhere"}, {"key": "b", "text": "G and g are two names for the same quantity"}, {"key": "c", "text": "G is the same everywhere in the universe; g depends on the planet and the height"}, {"key": "d", "text": "g is the same everywhere; G depends on the planet"}]$q$, 'c', $q$G is a universal constant: 6.67×10⁻¹¹ N·m²/kg².
g is the local acceleration of free fall: g = GM/r².
On the Moon g ≈ 1.6 m/s², but G is unchanged.

Why not the others:
- **A:** g = GM/R² changes with the planet's mass and radius and with height.
- **D:** It is the other way round.
- **B:** G (6.67×10⁻¹¹ N·m²/kg²) and g (≈ 10 m/s² on Earth) have different values and units.$q$, 4, $q$csca-prep · P1.14.q007$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A geostationary satellite stays above the same point on the Earth. Which is true?$q$, $q$[{"key": "a", "text": "it is not moving, so gravity does not act on it"}, {"key": "b", "text": "its period is 24 hours and it orbits above the equator"}, {"key": "c", "text": "it orbits at any height as long as it moves fast enough"}, {"key": "d", "text": "it can stay above any city, for example above Beijing"}]$q$, 'b', $q$To stay above one spot it must turn with the Earth: T = 24 h.
Every orbit is centred on the Earth's centre, so it must be over the equator.
T ∝ $r^{3/2}$ means there is exactly one radius with T = 24 h.

Why not the others:
- **A:** It moves fast (about 3 km/s) — it just keeps pace with the Earth's spin. Gravity keeps it in orbit.
- **D:** An orbit must circle the Earth's centre, so a fixed position is only possible above the equator.
- **C:** A 24-hour period fixes the orbit radius (T ∝ $r^{3/2}$): only one height works.$q$, 4, $q$csca-prep · P1.14.q008$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Which statement about universal gravitation is correct?$q$, $q$[{"key": "a", "text": "A bigger planet always has a larger g at its surface."}, {"key": "b", "text": "The Earth pulls an apple harder than the apple pulls the Earth."}, {"key": "c", "text": "The Earth pulls the Moon exactly as hard as the Moon pulls the Earth."}, {"key": "d", "text": "Doubling the distance halves the gravitational force."}]$q$, 'c', $q$- **A** (false): g = GM/R²: a big radius can make g smaller.
- **B** (false): The pulls are equal and opposite.
- **C** (true): Newton's third law.
- **D** (false): It quarters it (inverse-square).$q$, 4, $q$csca-prep · P1.14.sp001$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Which statement about universal gravitation is incorrect?$q$, $q$[{"key": "a", "text": "A planet with twice the Earth's mass and twice its radius has half the Earth's g."}, {"key": "b", "text": "A bigger planet always has a larger g at its surface."}, {"key": "c", "text": "Tripling the distance between centres makes the force 1/9 as large."}, {"key": "d", "text": "The Earth pulls the Moon exactly as hard as the Moon pulls the Earth."}]$q$, 'b', $q$- **A** (true): g ∝ M/R² = 2/4.
- **B** (false): g = GM/R²: a big radius can make g smaller.
- **C** (true): F ∝ 1/d².
- **D** (true): Newton's third law.$q$, 4, $q$csca-prep · P1.14.sp001$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Satellites A and B orbit the Earth in circles; B's orbit radius is 4 times A's. Which statement is correct?$q$, $q$[{"key": "a", "text": "A's speed is 4 times B's speed."}, {"key": "b", "text": "A's centripetal acceleration is 4 times B's."}, {"key": "c", "text": "B is faster because it travels on a bigger circle."}, {"key": "d", "text": "A's speed is twice B's speed."}]$q$, 'd', $q$- **A** (false): That uses 1/r; it is 1/√r → 2 times.
- **B** (false): Inverse-square: 16 times.
- **C** (false): Higher orbits are slower.
- **D** (true): v ∝ 1/√r: √4 = 2.$q$, 4, $q$csca-prep · P1.14.sp002$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Satellites A and B orbit the Earth in circles; B's orbit radius is 4 times A's. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "A's centripetal acceleration is 16 times B's."}, {"key": "b", "text": "A's speed is 4 times B's speed."}, {"key": "c", "text": "Gravity provides the centripetal force for both satellites."}, {"key": "d", "text": "A's speed is twice B's speed."}]$q$, 'b', $q$- **A** (true): a ∝ 1/r²: 4² = 16.
- **B** (false): That uses 1/r; it is 1/√r → 2 times.
- **C** (true): GMm/r² = mv²/r.
- **D** (true): v ∝ 1/√r: √4 = 2.$q$, 4, $q$csca-prep · P1.14.sp002$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The first cosmic velocity of a planet (circular orbit just above its surface) is 4 km/s. What is the escape velocity from its surface?$q$, $q$[{"key": "a", "text": "$2\\sqrt{2}$ km/s"}, {"key": "b", "text": "4 km/s"}, {"key": "c", "text": "$4\\sqrt{2}$ km/s"}, {"key": "d", "text": "8 km/s"}]$q$, 'c', $q$$v_1 = \sqrt{gR}$ and $v_e = \sqrt{2gR}$, so $v_e = \sqrt{2}\,v_1$.
$v_e$ = √2 × 4.
= $4\sqrt{2}$ km/s (about 1.41 × 4).

Why not the others:
- **D:** The factor is √2, not 2: $v_e = \sqrt{2gR} = \sqrt{2}\sqrt{gR}$.
- **B:** Escaping needs MORE than orbiting: twice the kinetic energy, so √2 times the speed.
- **A:** Upside down: escape velocity is the bigger one.

> $v_1 = \sqrt{gR}$ for a low circular orbit; $v_e = \sqrt{2gR} = \sqrt{2}\,v_1$ to escape. Earth: 7.9 km/s and 11.2 km/s.$q$, 1, $q$csca-prep · P1.14.t007$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A satellite in a circular orbit of radius r around a planet takes 5 h per orbit. Another satellite of the same planet orbits at radius 4r. What is its period?$q$, $q$[{"key": "a", "text": "40 h"}, {"key": "b", "text": "80 h"}, {"key": "c", "text": "20 h"}, {"key": "d", "text": "320 h"}]$q$, 'a', $q$Kepler's third law: $T^2 \propto r^3$, so $T_2/T_1 = \sqrt{(r_2/r_1)^3}$.
√(4³) = 4 × √4 = 4 × 2 = 8.
$T_2$ = 5 × 8 = 40 h.

Why not the others:
- **C:** T is not proportional to r. Kepler's third law: T² ∝ r³, so T ∝ r√r.
- **B:** Square of the radius ratio — the power is 3/2, not 2.
- **D:** That is the T² ratio. Take the square root: T ratio = √(4³).

> Kepler's third law around one central body: $T^2 \propto r^3$. Radius ×4 → period ×8; ×9 → ×27.$q$, 1, $q$csca-prep · P1.14.t009$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites orbit the same planet in circles. Satellite B's period is 27 times satellite A's. What is $r_B / r_A$, the ratio of their orbit radii?$q$, $q$[{"key": "a", "text": "27"}, {"key": "b", "text": "$3\\sqrt{3}$"}, {"key": "c", "text": "9"}, {"key": "d", "text": "729"}]$q$, 'c', $q$$r^3 \propto T^2$, so $r_B/r_A = \sqrt[3]{(T_B/T_A)^2}$.
27² = 27 × 27; its cube root is 9 (because 9³ = 27²).
$r_B/r_A$ = 9.

Why not the others:
- **A:** Radius doesn't grow as fast as the period: $r^3 \propto T^2$.
- **D:** Upside down use of Kepler: it is $r^3 \propto T^2$, not $r \propto T^2$.
- **B:** Take T², then the CUBE root: r ratio = the cube root of 27².

> Kepler's third law around one central body: $T^2 \propto r^3$. Radius ×4 → period ×8; ×9 → ×27.$q$, 1, $q$csca-prep · P1.14.t009$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A geostationary satellite orbits the Earth once every 24 h. Another satellite orbits at 1/4 of the geostationary orbit radius. What is its period?$q$, $q$[{"key": "a", "text": "192 h"}, {"key": "b", "text": "3 h"}, {"key": "c", "text": "12 h"}, {"key": "d", "text": "6 h"}]$q$, 'b', $q$$T^2 \propto r^3$, so radius ÷ 4 → period ÷ 4√4 = ÷ 8.
T = 24 ÷ 8.
= 3 h.

Why not the others:
- **D:** T is not proportional to r: T ∝ r√r, so divide by 4√4 = 8.
- **C:** Only √ of the ratio: the period changes by r^(3/2) = 8.
- **A:** The lower orbit is FASTER: its period is shorter, not longer.

> Kepler's third law around one central body: $T^2 \propto r^3$. Radius ×4 → period ×8; ×9 → ×27.$q$, 1, $q$csca-prep · P1.14.t009$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet has the same radius as the Earth but $\frac{1}{2}$ times its mass. Taking g = 10 m/s² on the Earth, what is g at the planet’s surface?$q$, $q$[{"key": "a", "text": "20 m/s²"}, {"key": "b", "text": "5 m/s²"}, {"key": "c", "text": "2.5 m/s²"}, {"key": "d", "text": "10 m/s²"}]$q$, 'b', $q$g = GM/R²; R is the same, so g ∝ M.
Mass × $\frac{1}{2}$ → g × $\frac{1}{2}$.
g = 10 × $\frac{1}{2}$ = 5 m/s².

Why not the others:
- **A:** g = GM/R²: more mass gives MORE pull, so multiply.
- **C:** g ∝ M, not M².
- **D:** The mass has changed, so g changes.

> Surface gravity g = GM/R²: ∝ mass, ∝ 1/radius².$q$, 1, $q$csca-prep · P1.14.t010$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet has the same mass as the Earth but $\frac{1}{2}$ times its radius. Its surface g is how many times the Earth’s?$q$, $q$[{"key": "a", "text": "$\\frac{1}{4}$"}, {"key": "b", "text": "4"}, {"key": "c", "text": "2"}, {"key": "d", "text": "$\\frac{1}{2}$"}]$q$, 'b', $q$g = GM/R²; M is the same, so g ∝ 1/R².
Radius × $\frac{1}{2}$ → g ÷ ($\frac{1}{2}$)² = g ÷ $\frac{1}{4}$.
g there is 4 of the Earth’s g.

Why not the others:
- **C:** g ∝ 1/R², not 1/R: square the radius factor.
- **A:** Upside down: a bigger radius gives a SMALLER g.
- **D:** A bigger radius puts you further from the centre: g falls, and with the square.

> Surface gravity g = GM/R²: ∝ mass, ∝ 1/radius².$q$, 1, $q$csca-prep · P1.14.t010$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s gravitational field strength at its surface (radius R) is 4 m/s². What is the field strength at a point 2R from the planet’s CENTRE?$q$, $q$[{"key": "a", "text": "1 m/s²"}, {"key": "b", "text": "2 m/s²"}, {"key": "c", "text": "$\\frac{4}{9}$ m/s²"}, {"key": "d", "text": "16 m/s²"}]$q$, 'a', $q$g ∝ 1/r² (r from the centre).
r × 2 → g ÷ 4.
g = 4 ÷ 4 = 1 m/s².

Why not the others:
- **B:** Gravity falls with the SQUARE of the distance from the centre: divide by 4, not 2.
- **C:** 2R is the distance from the CENTRE, not the height above the surface.
- **D:** Upside down: further away means weaker.

> g = g₀(R/r)² with r measured from the centre of the planet.$q$, 1, $q$csca-prep · P1.14.t011$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s gravitational field strength at its surface (radius R) is 18 m/s². How far from the planet’s CENTRE is the field strength 2 m/s²?$q$, $q$[{"key": "a", "text": "4R"}, {"key": "b", "text": "2R"}, {"key": "c", "text": "3R"}, {"key": "d", "text": "9R"}]$q$, 'c', $q$g ∝ 1/r²: 18 ÷ 2 = 9, so r² is 9 times R².
r = √9 × R.
r = 3R from the centre (that is 2R above the surface).

Why not the others:
- **D:** g ∝ 1/r²: g falls 9 times when r grows only √9 = 3 times.
- **B:** That is the HEIGHT above the surface; the question asks for the distance from the centre.
- **A:** Do not add R: g = 10/9 happens at r = 3R from the centre.

> g = g₀(R/r)² with r measured from the centre of the planet.$q$, 1, $q$csca-prep · P1.14.t011$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s first cosmic velocity is 4 km/s. What is its escape velocity?$q$, $q$[{"key": "a", "text": "$4\\sqrt{2}$ km/s"}, {"key": "b", "text": "$2\\sqrt{2}$ km/s"}, {"key": "c", "text": "4 km/s"}, {"key": "d", "text": "8 km/s"}]$q$, 'a', $q$v_e = √(2GM/R) and v₁ = √(GM/R), so v_e = √2 × v₁.
v_e = √2 × 4.
v_e = $4\sqrt{2}$ km/s.

Why not the others:
- **D:** The factor is √2 (about 1.41), not 2.
- **B:** Escape needs MORE speed than orbiting: multiply by √2.
- **C:** Orbiting is not escaping; you need √2 times more speed.

> Escape velocity = √2 × first cosmic velocity (11.2 ≈ 1.41 × 7.9 km/s for the Earth).$q$, 1, $q$csca-prep · P1.14.t015$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The escape velocity from a planet is 6 km/s. What is its first cosmic velocity?$q$, $q$[{"key": "a", "text": "$6\\sqrt{2}$ km/s"}, {"key": "b", "text": "6 km/s"}, {"key": "c", "text": "$3\\sqrt{2}$ km/s"}, {"key": "d", "text": "3 km/s"}]$q$, 'c', $q$v_e = √2 v₁ → v₁ = v_e ÷ √2.
v₁ = 6 ÷ √2.
v₁ = $3\sqrt{2}$ km/s.

Why not the others:
- **D:** Divide by √2, not by 2.
- **A:** Orbiting needs LESS speed than escaping: divide by √2.
- **B:** v₁ is √2 times smaller than v_e.

> Escape velocity = √2 × first cosmic velocity (11.2 ≈ 1.41 × 7.9 km/s for the Earth).$q$, 1, $q$csca-prep · P1.14.t015$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites orbit the same planet. B’s period is 64 times A’s. How many times bigger is B’s orbit radius?$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "16"}, {"key": "c", "text": "64"}, {"key": "d", "text": "4096"}]$q$, 'b', $q$Kepler III: T² ∝ r³.
T ratio 64 → T² ratio 4096 = 16³.
r ratio = 16.

Why not the others:
- **C:** T and r are not proportional: T² ∝ r³.
- **A:** Square the period ratio first: r³ ∝ T² → (64)² = 4096 = 16³.
- **D:** That is the ratio of T²; the radius ratio is its CUBE root.

> For satellites of one planet T²/r³ is the same: T² ∝ r³.$q$, 1, $q$csca-prep · P1.14.t016$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Two satellites orbit the same planet. B’s orbit radius is 16 times A’s. How many times longer is B’s period?$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "16"}, {"key": "c", "text": "64"}, {"key": "d", "text": "256"}]$q$, 'c', $q$Kepler III: T² ∝ r³ → T ∝ r√r.
r ratio 16 → T ratio 16 × √16 = 16 × 4.
T ratio = 64.

Why not the others:
- **B:** T² ∝ r³, so T is not simply proportional to r.
- **D:** That would be T ∝ r²; it is T ∝ r^{3/2}.
- **A:** T ∝ r^{3/2} = (16)^{3/2} = 4³, not 4.

> For satellites of one planet T²/r³ is the same: T² ∝ r³.$q$, 1, $q$csca-prep · P1.14.t016$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The escape velocity from planet A is 24 km/s. Planet B has the same mass but 4 times the radius. What is the escape velocity from B?$q$, $q$[{"key": "a", "text": "12 km/s"}, {"key": "b", "text": "24 km/s"}, {"key": "c", "text": "6 km/s"}, {"key": "d", "text": "48 km/s"}]$q$, 'a', $q$v_e = √(2GM/R); M is the same, so v_e ∝ 1/√R.
Radius × 4 → v_e ÷ √4 = ÷ 2.
v_e = 24 ÷ 2 = 12 km/s.

Why not the others:
- **C:** v_e = √(2GM/R) ∝ 1/√R, not 1/R.
- **D:** Upside down: a bigger planet of the same mass is easier to escape.
- **B:** The radius changes, so the escape velocity changes.

> Write the formula as a proportion (v_e ∝ √(M/R), g ∝ M/R²) and scale each factor.$q$, 1, $q$csca-prep · P1.14.t018$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet has 5 times the mass AND 5 times the radius of the Earth. Taking g = 10 m/s² on the Earth, what is g on the planet?$q$, $q$[{"key": "a", "text": "2 m/s²"}, {"key": "b", "text": "50 m/s²"}, {"key": "c", "text": "10 m/s²"}, {"key": "d", "text": "0.4 m/s²"}]$q$, 'a', $q$g ∝ M/R².
Mass × 5, radius² × 25 → g × 5/25 = g ÷ 5.
g = 10 ÷ 5 = 2 m/s².

Why not the others:
- **C:** The radius factor is SQUARED, so it does not cancel the mass factor.
- **B:** You forgot that g ∝ 1/R².
- **D:** You forgot that g ∝ M.

> Write the formula as a proportion (v_e ∝ √(M/R), g ∝ M/R²) and scale each factor.$q$, 1, $q$csca-prep · P1.14.t018$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A space tourist has a mass of 70 kg. On a planet where g = 8 N/kg, what is the weight?$q$, $q$[{"key": "a", "text": "700 N"}, {"key": "b", "text": "8.75 N"}, {"key": "c", "text": "560 N"}, {"key": "d", "text": "70 N"}]$q$, 'c', $q$F10: weight W = mg, with the g of the place where the object is.
W = 70 × 8.
W = 560 N (the mass is still 70 kg).

Why not the others:
- **A:** That uses the Earth’s g = 10 N/kg; on this planet g = 8 N/kg.
- **D:** That is the mass in kg; weight is a force: W = mg.
- **B:** Multiply by g, do not divide: W = mg.

> Mass stays the same everywhere; weight W = mg changes with g.$q$, 1, $q$csca-prep · P1.14.t019$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$On a planet, a 60 kg object weighs 480 N. What is the gravitational field strength there?$q$, $q$[{"key": "a", "text": "16 N/kg"}, {"key": "b", "text": "48 N/kg"}, {"key": "c", "text": "8 N/kg"}, {"key": "d", "text": "$\\frac{1}{8}$ N/kg"}]$q$, 'c', $q$F10: W = mg → g = W ÷ m.
g = 480 ÷ 60.
g = 8 N/kg.

Why not the others:
- **D:** Upside down: g = W ÷ m.
- **B:** That is what the mass would be on the Earth; here g = W ÷ m.

> Mass stays the same everywhere; weight W = mg changes with g.$q$, 1, $q$csca-prep · P1.14.t019$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$An astronaut has a mass of 60 kg. What does she weigh on the Moon, where g is 1/6 of the Earth’s 10 m/s²?$q$, $q$[{"key": "a", "text": "600 N"}, {"key": "b", "text": "100 N"}, {"key": "c", "text": "3600 N"}, {"key": "d", "text": "10 N"}]$q$, 'b', $q$g on the Moon = 10 ÷ 6 = $\frac{5}{3}$ N/kg (her mass is still 60 kg).
W = mg = 60 × 10/6.
W = 100 N.

Why not the others:
- **A:** That is her weight on the Earth.
- **D:** Weight = m × g_Moon = 60 × 10/6.
- **C:** The Moon’s g is SMALLER, not bigger.

> Mass stays the same; on the Moon g is 1/6 of the Earth’s.$q$, 1, $q$csca-prep · P1.14.t034$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A satellite just above the Earth’s surface takes about 84 minutes per orbit. How long does a satellite take at 4R from the Earth’s centre?$q$, $q$[{"key": "a", "text": "672 min"}, {"key": "b", "text": "1344 min"}, {"key": "c", "text": "168 min"}, {"key": "d", "text": "336 min"}]$q$, 'a', $q$T² ∝ r³ → T ∝ r^(3/2).
r × 4 → T × √(4³) = × 8.
T = 84 × 8 = 672 min.

Why not the others:
- **D:** T ∝ r^(3/2), not r.
- **B:** T² ∝ r³ → T ∝ r^(3/2): × √4³ = × 8.
- **C:** T ∝ r^(3/2): cube the radius factor, then take the root.

> T ∝ r^(3/2): 4× the radius → 8× the period; 9× → 27×.$q$, 1, $q$csca-prep · P1.14.t037$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$On a planet a spring balance reads 20 N for a 5 kg mass. What does it read for a 6 kg mass?$q$, $q$[{"key": "a", "text": "60 N"}, {"key": "b", "text": "24 N"}, {"key": "c", "text": "120 N"}, {"key": "d", "text": "4.8 N"}]$q$, 'b', $q$g = W ÷ m = 20 ÷ 5 = 4 N/kg.
New weight = 6 × 4.
= 24 N.

Why not the others:
- **A:** That uses the Earth’s g; on this planet g = 4 N/kg.
- **C:** Find g first (W ÷ m), then multiply by the new mass.
- **D:** g = 20 ÷ 5 = 4 N/kg; W = m × g.

> A spring balance measures weight: find g from one mass, then use it for another.$q$, 1, $q$csca-prep · P1.14.t038$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet of radius 6000 km has g = 16 N/kg at its surface. What is g at a height of 2000 km above its surface?$q$, $q$[{"key": "a", "text": "12 N/kg"}, {"key": "b", "text": "$\\frac{32}{3}$ N/kg"}, {"key": "c", "text": "144 N/kg"}, {"key": "d", "text": "9 N/kg"}]$q$, 'd', $q$r = R + h = 6000 + 2000 = 8000 km; R/r = 3/4.
g′ = 16 × (3/4)².
g′ = 9 N/kg.

Why not the others:
- **A:** Square the ratio: (3/4)² = 9/16.
- **B:** That is the rule for DEPTH; for a height use (R/(R + h))².
- **C:** r is measured from the CENTRE: R + h.

> g′ = g(R/(R + h))², here R/(R + R/3) = 3/4.$q$, 1, $q$csca-prep · P1.14.t039$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A moon orbits planet X at 2 km/s. Another moon orbits planet Y at the same radius; Y has 4 times the mass of X. How fast is the second moon?$q$, $q$[{"key": "a", "text": "8 km/s"}, {"key": "b", "text": "2 km/s"}, {"key": "c", "text": "4 km/s"}, {"key": "d", "text": "1 km/s"}]$q$, 'c', $q$v = √(GM/r), same r.
M × 4 → v × √4 = × 2.
v = 4 km/s.

Why not the others:
- **A:** v ∝ √M: × √4.
- **D:** A heavier planet pulls harder: the moon must go FASTER.
- **B:** The planet’s mass changes the speed.

> Same orbit radius: v = √(GM/r) ∝ √M.$q$, 1, $q$csca-prep · P1.14.t054$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A moon orbits planet X once every 12 h. Another moon orbits planet Y at the same radius; Y has 4 times the mass of X. What is the second moon’s period?$q$, $q$[{"key": "a", "text": "24 h"}, {"key": "b", "text": "3 h"}, {"key": "c", "text": "12 h"}, {"key": "d", "text": "6 h"}]$q$, 'd', $q$T = 2π√(r³/GM), same r.
M × 4 → T ÷ √4.
T = 6 h.

Why not the others:
- **B:** T ∝ 1/√M: divide by √4.
- **A:** A heavier planet → faster moon → SHORTER period.
- **C:** The planet’s mass changes the period.

> Same radius: T = 2π√(r³/GM) ∝ 1/√M.$q$, 1, $q$csca-prep · P1.14.t055$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$If the Earth shrank to 1/4 of its radius while keeping all its mass, what would g be at its new surface? (now g = 10 m/s²)$q$, $q$[{"key": "a", "text": "160 m/s²"}, {"key": "b", "text": "40 m/s²"}, {"key": "c", "text": "$\\frac{5}{8}$ m/s²"}, {"key": "d", "text": "10 m/s²"}]$q$, 'a', $q$g = GM/R², same M.
R ÷ 4 → g × 16.
g = 160 m/s².

Why not the others:
- **B:** g = GM/R²: radius ÷ 4 → g × 16.
- **C:** A smaller radius with the same mass gives STRONGER gravity.
- **D:** R changes, so g changes.

> Same mass, radius ÷ k → g = GM/R² × k².$q$, 1, $q$csca-prep · P1.14.t075$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s first cosmic velocity √(gR) is 4 km/s. What is the orbital speed of a satellite at 9R from its centre?$q$, $q$[{"key": "a", "text": "4 km/s"}, {"key": "b", "text": "$\\frac{4}{3}$ km/s"}, {"key": "c", "text": "12 km/s"}, {"key": "d", "text": "$\\frac{4}{9}$ km/s"}]$q$, 'b', $q$v = √(GM/r) and GM = gR² → v = √(gR²/r).
r = 9R → v = √(gR)/√9.
v = 4 ÷ 3 = $\frac{4}{3}$ km/s.

Why not the others:
- **C:** √(g × kR) wrongly uses the SURFACE g at 9R; v = √(GM/r) gets smaller.
- **D:** v ∝ 1/√r.
- **A:** A wider orbit is slower.

> v = √(GM/r) = √(gR²/r): v = √(g × r) only works at the surface.$q$, 1, $q$csca-prep · P1.14.t068$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The Moon is 60R from the Earth’s centre (R = the Earth’s radius). How many times smaller is the Earth’s gravitational field there than at the Earth’s surface?$q$, $q$[{"key": "a", "text": "3481"}, {"key": "b", "text": "3721"}, {"key": "c", "text": "3600"}, {"key": "d", "text": "60"}]$q$, 'c', $q$g ∝ 1/r².
r × 60 → g ÷ 60².
= 3600 times smaller.

Why not the others:
- **D:** g ∝ 1/r²: 60² = 3600.
- **A:** 60R is already from the CENTRE.
- **B:** Use 60, the distance from the centre in Earth radii.

> At 60R from the centre g falls by 60² = 3600.$q$, 1, $q$csca-prep · P1.14.t092$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$What is the weight of an object of mass 50 kg placed at the exact centre of the Earth?$q$, $q$[{"key": "a", "text": "500 N"}, {"key": "b", "text": "0 N"}, {"key": "c", "text": "50 N"}, {"key": "d", "text": "250 N"}]$q$, 'b', $q$Inside the Earth $g_d = g(1 - d/R)$.
At the centre d = R, so g = 0.
Weight = mg = 50 × 0 = 0 N, although the mass is still 50 kg.

Why not the others:
- **A:** 500 N is its weight on the SURFACE (50 × 10).
- **D:** Halving would be right half-way down (g ∝ r inside), not at the centre.
- **C:** 50 is the mass in kg, not a weight in newtons — and the mass never changes.$q$, 4, $q$csca-prep · P1.14.q009$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$How does a planet's escape velocity compare with its first cosmic velocity (the speed for a circular orbit just above the surface)?$q$, $q$[{"key": "a", "text": "half the first cosmic velocity"}, {"key": "b", "text": "√2 times the first cosmic velocity"}, {"key": "c", "text": "equal to the first cosmic velocity"}, {"key": "d", "text": "2 times the first cosmic velocity"}]$q$, 'b', $q$$v_1 = \sqrt{gR}$ (orbit just above the surface).
$v_e = \sqrt{2gR}$ (escape).
So $v_e = \sqrt{2}\,v_1$: 7.9 × 1.41 ≈ 11.2 km/s for the Earth.

Why not the others:
- **D:** Escaping needs twice the kinetic energy of a low orbit, and KE ∝ v², so the speed is only √2 times bigger.
- **C:** Escaping needs more speed than just orbiting.
- **A:** It is larger, not smaller.$q$, 4, $q$csca-prep · P1.14.q010$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$As a miner goes down a very deep shaft towards the centre of the Earth (treat the Earth as a uniform ball), the value of g:$q$, $q$[{"key": "a", "text": "stays the same all the way down"}, {"key": "b", "text": "decreases steadily and becomes zero at the centre"}, {"key": "c", "text": "decreases as 1/r², like above the surface"}, {"key": "d", "text": "increases, because the miner is closer to the centre"}]$q$, 'b', $q$Only the mass inside your radius pulls you.
That gives g ∝ r below the surface: $g_d = g(1 - d/R)$.
At the centre r = 0, so g = 0.

Why not the others:
- **D:** Closer to the centre, but the rock above pulls upwards and cancels; only the mass below counts, and that shrinks.
- **A:** g changes: $g_d = g(1 - d/R)$.
- **C:** The 1/r² rule is for OUTSIDE the Earth; inside, g ∝ r.$q$, 4, $q$csca-prep · P1.14.q011$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Ignoring air resistance, a satellite is launched horizontally just above the Earth's surface at 9 km/s. It will:$q$, $q$[{"key": "a", "text": "escape from the Earth for ever"}, {"key": "b", "text": "move in a circular orbit just above the surface"}, {"key": "c", "text": "fall back to the ground"}, {"key": "d", "text": "orbit the Earth in an ellipse"}]$q$, 'd', $q$7.9 km/s → circular orbit just above the surface.
11.2 km/s or more → escapes.
In between the satellite stays bound but its path stretches into an ellipse.

Why not the others:
- **C:** It is faster than 7.9 km/s, so it does not fall back.
- **A:** Escaping needs at least 11.2 km/s.
- **B:** A circle just above the surface needs exactly 7.9 km/s.$q$, 4, $q$csca-prep · P1.14.q012$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$For all the planets going around the Sun, the value of T²/r³ (period squared over orbit radius cubed) is:$q$, $q$[{"key": "a", "text": "larger for heavier planets"}, {"key": "b", "text": "equal to 1 for every planet"}, {"key": "c", "text": "larger for planets farther from the Sun"}, {"key": "d", "text": "the same for every planet; it depends only on the Sun's mass"}]$q$, 'd', $q$From $T = 2\pi\sqrt{r^3/GM}$: $T^2/r^3 = 4\pi^2/GM$.
M is the mass of the central body (the Sun).
So every planet of the Sun has the same T²/r³.

Why not the others:
- **A:** The planet's own mass cancels in GMm/r² = mv²/r.
- **C:** Farther planets have longer periods, but T²/r³ stays constant: that is the law.
- **B:** It is a constant, $4\pi^2/GM$, not 1.$q$, 4, $q$csca-prep · P1.14.q013$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$The escape velocity from a planet's surface depends on:$q$, $q$[{"key": "a", "text": "the mass of the object and the planet's mass"}, {"key": "b", "text": "the planet's mass and radius only"}, {"key": "c", "text": "the mass of the object being launched"}, {"key": "d", "text": "the direction in which the object is launched"}]$q$, 'b', $q$Escape: ½mv² = GMm/R.
m cancels, so $v_e = \sqrt{2GM/R}$.
Only M and R of the planet matter.

Why not the others:
- **C:** The object's mass m cancels: ½mv² = GMm/R.
- **D:** Escape is about energy, which has no direction (ignoring the air).
- **A:** The object's mass cancels out.$q$, 4, $q$csca-prep · P1.14.q014$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$On a planet, an object’s weight is 1/6 of its weight on Earth. What does a 4.8 kg object weigh there? (g = 10 m/s² on Earth)$q$, $q$[{"key": "a", "text": "0.8 N"}, {"key": "b", "text": "48 N"}, {"key": "c", "text": "8 N"}, {"key": "d", "text": "288 N"}]$q$, 'c', $q$Weight on Earth: mg = 4.8 × 10 = 48 N.
On the planet: 1/6 of that.
= 8 N.

Why not the others:
- **B:** That is its weight on EARTH.
- **D:** On the planet it is LIGHTER: divide by 6.
- **A:** Weight = mass × g: work out 4.8 × 10 first.

> Mass never changes; weight = mg changes with g.$q$, 4, $q$csca-prep · P1.14.t116$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$On a planet, an object’s weight is 1/6 of its weight on Earth. A 3 kg object is taken there. What is its MASS on that planet?$q$, $q$[{"key": "a", "text": "3 kg"}, {"key": "b", "text": "0.5 kg"}, {"key": "c", "text": "18 kg"}, {"key": "d", "text": "5 kg"}]$q$, 'a', $q$Mass is the amount of matter in the object.
Moving it to another planet changes g (and so the weight), not the mass.
Mass = 3 kg.

Why not the others:
- **B:** Mass does not change; only weight does.
- **D:** That is its weight there (in N), not its mass.
- **C:** Mass is the amount of matter: it stays 3 kg.

> Mass never changes; weight = mg changes with g.$q$, 4, $q$csca-prep · P1.14.t116$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A satellite’s distance from the Earth’s centre becomes 2 times as large. The gravitational force on it becomes how many times the original?$q$, $q$[{"key": "a", "text": "4"}, {"key": "b", "text": "2"}, {"key": "c", "text": "$\\frac{1}{2}$"}, {"key": "d", "text": "$\\frac{1}{4}$"}]$q$, 'd', $q$F = GMm ÷ r², so F ∝ 1/r².
r × 2 → F ÷ 2² = F ÷ 4.
The new force is $\frac{1}{4}$ of the original.

Why not the others:
- **C:** Inverse SQUARE: divide by 2², not 2.
- **A:** The force gets SMALLER as the distance grows.
- **B:** The force gets SMALLER as the distance grows, and with the square: 1/2².

> Gravity follows an inverse-square law: distance × k → force ÷ k².$q$, 4, $q$csca-prep · P1.14.t117$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Treat the Earth as a uniform ball with g = 10 m/s² at its surface. What is g at a depth of 1/5 of the Earth’s radius?$q$, $q$[{"key": "a", "text": "8 m/s²"}, {"key": "b", "text": "2 m/s²"}, {"key": "c", "text": "6.4 m/s²"}, {"key": "d", "text": "10 m/s²"}]$q$, 'a', $q$Inside a uniform Earth: g_d = g(1 − d/R).
d/R = 1/5, so 1 − d/R = 4/5.
g_d = 10 × 4/5 = 8 m/s².

Why not the others:
- **B:** Inside the Earth g falls in a straight line: g × (1 − d/R), not g × d/R.
- **C:** Inside the Earth there is no square: g_d = g(1 − d/R).
- **D:** g gets smaller below the surface.

> Inside a uniform Earth g falls in a straight line to 0 at the centre: g_d = g(1 − d/R).$q$, 1, $q$csca-prep · P1.14.t118$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$Treat the Earth as a uniform ball with g = 10 m/s² at its surface. At what depth is g = 5 m/s²? Give the depth as a fraction of the Earth’s radius R.$q$, $q$[{"key": "a", "text": "1 R"}, {"key": "b", "text": "$\\frac{1}{2}$ R"}, {"key": "c", "text": "$\\frac{1}{4}$ R"}, {"key": "d", "text": "$\\frac{3}{4}$ R"}]$q$, 'b', $q$g_d = g(1 − d/R), so 1 − d/R = g_d ÷ g = 5/10.
d/R = 1 − 5/10 = 5/10.
d = 1/2 of R.

Why not the others:
- **D:** g_d = g(1 − d/R), so d/R = 1 − 5/10 = 1/2.
- **A:** d/R = 1 − 5/10 = 1/2.
- **C:** No square inside the Earth: g_d = g(1 − d/R), so d/R = 1 − 5/10.

> Inside a uniform Earth g falls in a straight line to 0 at the centre: g_d = g(1 − d/R).$q$, 1, $q$csca-prep · P1.14.t118$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s surface g is 2 times the Earth’s and its radius is 3 times the Earth’s. How many times the Earth’s mass is its mass?$q$, $q$[{"key": "a", "text": "$\\frac{2}{9}$"}, {"key": "b", "text": "6"}, {"key": "c", "text": "9"}, {"key": "d", "text": "18"}]$q$, 'd', $q$GM = gR², so M ∝ g × R².
g × 2 and R × 3 → M × 2 × 3².
M = 18 × the Earth’s mass.

Why not the others:
- **B:** GM = gR²: the radius is SQUARED.
- **A:** GM = gR², so M ∝ g × R² (multiply, do not divide).
- **C:** Include the g factor too: M ∝ g × R².

> GM = gR²: a planet’s mass grows with its surface g and with the SQUARE of its radius.$q$, 1, $q$csca-prep · P1.14.t119$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s surface g is 4 times the Earth’s and its radius is 4 times the Earth’s. Its first cosmic velocity is how many times the Earth’s?$q$, $q$[{"key": "a", "text": "16"}, {"key": "b", "text": "1"}, {"key": "c", "text": "8"}, {"key": "d", "text": "4"}]$q$, 'd', $q$v₁ = √(gR), so v₁ ∝ √(g × R).
g × 4 and R × 4 → g × R × 16.
v₁ × √16 = × 4.

Why not the others:
- **A:** v₁ = √(gR): take the square root of 4 × 4.
- **B:** v₁ = √(gR): multiply g and R, then take the root.

> First cosmic velocity v₁ = √(gR): compare planets with ratios.$q$, 1, $q$csca-prep · P1.14.t120$q$);
select pg_temp.addq('csca_phy', 1, 14, $q$A planet’s first cosmic velocity is 4 times the Earth’s and its radius is 2 times the Earth’s. Its surface g is how many times the Earth’s?$q$, $q$[{"key": "a", "text": "2"}, {"key": "b", "text": "16"}, {"key": "c", "text": "8"}, {"key": "d", "text": "32"}]$q$, 'c', $q$v₁ = √(gR), so g = v₁² ÷ R.
v₁ × 4 → v₁² × 16; R × 2.
g × 16 ÷ 2 = × 8.

Why not the others:
- **A:** v₁² = gR: square the speed ratio first.
- **D:** g = v₁² ÷ R: divide by the radius ratio.

> First cosmic velocity v₁ = √(gR): compare planets with ratios.$q$, 1, $q$csca-prep · P1.14.t120$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A particle in simple harmonic motion has a period of 0.1 s. What is its frequency?$q$, $q$[{"key": "a", "text": "$20\\pi$ Hz"}, {"key": "b", "text": "$\\frac{\\pi}{5}$ Hz"}, {"key": "c", "text": "10 Hz"}, {"key": "d", "text": "0.1 Hz"}]$q$, 'c', $q$f = 1/T.
f = 1 / 0.1.
f = 10 Hz.

Why not the others:
- **D:** Frequency and period are RECIPROCALS: f = 1/T.
- **A:** That is the angular frequency ω (rad/s), not f (Hz).
- **B:** f = 1/T; no 2π.

> T (seconds per cycle) and f (cycles per second) are reciprocals; ω = 2πf converts cycles to radians.$q$, 1, $q$csca-prep · P1.15.t001$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$An oscillator has a period of 0.5 s. What is its angular frequency ω?$q$, $q$[{"key": "a", "text": "2 rad/s"}, {"key": "b", "text": "$\\pi$ rad/s"}, {"key": "c", "text": "$4\\pi$ rad/s"}, {"key": "d", "text": "$2\\pi$ rad/s"}]$q$, 'c', $q$ω = 2π/T (one cycle = 2π rad).
ω = 2π / 0.5.
ω = $4\pi$ rad/s.

Why not the others:
- **A:** That is the frequency f in Hz; ω = 2πf.
- **B:** ω = 2π/T: divide by the period.
- **D:** One cycle is 2π rad, not π.

> T (seconds per cycle) and f (cycles per second) are reciprocals; ω = 2πf converts cycles to radians.$q$, 1, $q$csca-prep · P1.15.t001$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A 4 kg mass hangs on a spring of spring constant 400 N/m and oscillates. What is the period?$q$, $q$[{"key": "a", "text": "$\\frac{\\pi}{10}$ s"}, {"key": "b", "text": "0.1 s"}, {"key": "c", "text": "$\\frac{\\pi}{5}$ s"}, {"key": "d", "text": "$20\\pi$ s"}]$q$, 'c', $q$T = 2π√(m/k).
m/k = 4 ÷ 400 = $\frac{1}{100}$ → √(m/k) = $\frac{1}{10}$.
T = 2π × $\frac{1}{10}$ = $\frac{\pi}{5}$ s.

Why not the others:
- **D:** Mass goes on TOP: T = 2π√(m/k).
- **A:** You forgot the 2 in 2π.
- **B:** You forgot the 2π: √(m/k) alone is not the period.

> A spring–mass oscillator: T = 2π√(m/k) (heavier → slower, stiffer → faster).$q$, 1, $q$csca-prep · P1.15.t006$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A mass on a spring with k = 400 N/m oscillates with a period of $\frac{\pi}{5}$ s. What is the mass?$q$, $q$[{"key": "a", "text": "4 kg"}, {"key": "b", "text": "$8\\pi$ kg"}, {"key": "c", "text": "40 kg"}, {"key": "d", "text": "0.25 kg"}]$q$, 'a', $q$T = 2π√(m/k) → m = k × (T ÷ 2π)².
T ÷ 2π = $\frac{1}{10}$, so m = 400 × ($\frac{1}{10}$)².
m = 4 kg.

Why not the others:
- **C:** Square both sides first: m = kT²/(4π²).
- **D:** Upside down: m = kT²/(4π²).
- **B:** Square the 2π too: divide by 4π².

> A spring–mass oscillator: T = 2π√(m/k) (heavier → slower, stiffer → faster).$q$, 1, $q$csca-prep · P1.15.t006$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$Find the period of a 10 m long pendulum (g = 10 m/s²).$q$, $q$[{"key": "a", "text": "$\\pi$ s"}, {"key": "b", "text": "$4\\pi$ s"}, {"key": "c", "text": "$2\\pi$ s"}, {"key": "d", "text": "1 s"}]$q$, 'c', $q$T = 2π√(L/g).
L/g = 10 ÷ 10 = 1 → √(L/g) = 1.
T = 2π × 1 = $2\pi$ s.

Why not the others:
- **A:** You forgot the 2 in 2π.
- **D:** You forgot the 2π: √(L/g) alone is not the period.

> A simple pendulum: T = 2π√(L/g); the mass and (small) amplitude do not matter.$q$, 1, $q$csca-prep · P1.15.t007$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A simple pendulum has a period of $2\pi$ s. Taking g = 10 m/s², how long is it?$q$, $q$[{"key": "a", "text": "$20\\pi$ m"}, {"key": "b", "text": "10 m"}, {"key": "c", "text": "1 m"}, {"key": "d", "text": "0.1 m"}]$q$, 'b', $q$T = 2π√(L/g) → L = g × (T ÷ 2π)².
T ÷ 2π = 1, so L = 10 × (1)².
L = 10 m.

Why not the others:
- **C:** You forgot to multiply by g.
- **D:** Upside down: L = gT²/(4π²).
- **A:** That is g × T. Divide T by 2π and square it: L = g(T ÷ 2π)².

> A simple pendulum: T = 2π√(L/g); the mass and (small) amplitude do not matter.$q$, 1, $q$csca-prep · P1.15.t007$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$An object oscillates in SHM with amplitude 0.05 m and angular frequency 20 rad/s. What is its maximum speed?$q$, $q$[{"key": "a", "text": "$2.5\\times10^{-3}$ m/s"}, {"key": "b", "text": "1 m/s"}, {"key": "c", "text": "400 m/s"}, {"key": "d", "text": "20 m/s"}]$q$, 'b', $q$v_max = Aω (at the centre).
v_max = 0.05 × 20.
v_max = 1 m/s.

Why not the others:
- **D:** That is the maximum acceleration Aω².
- **A:** v_max = Aω, not A/ω.
- **C:** Upside down: v_max = Aω.

> SHM: fastest at the centre (v_max = Aω), biggest acceleration at the ends (a_max = Aω²).$q$, 1, $q$csca-prep · P1.15.t008$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$An object oscillates in SHM with amplitude 0.5 m and angular frequency 2 rad/s. What is its maximum acceleration?$q$, $q$[{"key": "a", "text": "0.5 m/s²"}, {"key": "b", "text": "2 m/s²"}, {"key": "c", "text": "1 m/s²"}, {"key": "d", "text": "4 m/s²"}]$q$, 'b', $q$a_max = Aω² (at the ends).
a_max = 0.5 × 2².
a_max = 2 m/s².

Why not the others:
- **C:** That is the maximum SPEED Aω.
- **A:** Square ω, not A: a_max = Aω².

> SHM: fastest at the centre (v_max = Aω), biggest acceleration at the ends (a_max = Aω²).$q$, 1, $q$csca-prep · P1.15.t008$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$In simple harmonic motion, at the equilibrium (centre) position the object has:$q$, $q$[{"key": "a", "text": "zero speed and zero acceleration"}, {"key": "b", "text": "zero speed and maximum acceleration"}, {"key": "c", "text": "maximum speed and zero acceleration"}, {"key": "d", "text": "maximum speed and maximum acceleration"}]$q$, 'c', $q$F = −kx: at x = 0 there is no force → a = 0.
All the energy is kinetic there.
So the speed is maximum.

Why not the others:
- **B:** That describes the ENDS of the motion.
- **D:** At x = 0 the restoring force (and so a) is zero.
- **A:** It is moving fastest at the centre.$q$, 4, $q$csca-prep · P1.15.q001$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$The restoring force in simple harmonic motion is:$q$, $q$[{"key": "a", "text": "constant in size"}, {"key": "b", "text": "proportional to the displacement and directed away from equilibrium"}, {"key": "c", "text": "proportional to the velocity"}, {"key": "d", "text": "proportional to the displacement and directed towards the equilibrium position"}]$q$, 'd', $q$F = −kx.
Bigger displacement → bigger force.
The minus sign: always back towards x = 0.

Why not the others:
- **A:** It grows the farther the object is from the centre.
- **B:** It always pulls BACK towards the centre (the minus sign in F = −kx).
- **C:** It depends on position, not speed.$q$, 4, $q$csca-prep · P1.15.q002$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A pendulum's bob is replaced by one with twice the mass (same length). Its period:$q$, $q$[{"key": "a", "text": "doubles"}, {"key": "b", "text": "increases by √2"}, {"key": "c", "text": "stays the same"}, {"key": "d", "text": "halves"}]$q$, 'c', $q$T = 2π√(L/g).
Only L and g matter.
A heavier bob feels more gravity but also has more inertia — they cancel.

Why not the others:
- **A:** T = 2π√(L/g) has no mass in it.
- **D:** Mass doesn't appear in the pendulum formula.
- **B:** That would be for a SPRING with doubled mass.$q$, 4, $q$csca-prep · P1.15.q003$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$The mass hanging on a spring is made 4 times larger. The period of oscillation:$q$, $q$[{"key": "a", "text": "doubles"}, {"key": "b", "text": "becomes 4 times as long"}, {"key": "c", "text": "stays the same"}, {"key": "d", "text": "halves"}]$q$, 'a', $q$T = 2π√(m/k).
m × 4 → √m × 2.
So T doubles.

Why not the others:
- **B:** T ∝ √m: √4 = 2, not 4.
- **D:** More mass → slower, not faster.
- **C:** For a spring the mass matters: T = 2π√(m/k).$q$, 4, $q$csca-prep · P1.15.q004$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A pendulum clock is taken to the Moon, where g is about 1/6 of Earth's. Its period:$q$, $q$[{"key": "a", "text": "increases (it swings more slowly)"}, {"key": "b", "text": "stays the same"}, {"key": "c", "text": "becomes zero"}, {"key": "d", "text": "decreases"}]$q$, 'a', $q$T = 2π√(L/g).
g smaller → L/g larger → T larger.
The clock would run slow.

Why not the others:
- **D:** T = 2π√(L/g): smaller g → bigger T.
- **B:** g appears in the formula.
- **C:** There is still some gravity on the Moon.$q$, 4, $q$csca-prep · P1.15.q005$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$For a mass on a spring in SHM (no friction), which statement about energy is correct?$q$, $q$[{"key": "a", "text": "kinetic energy is constant"}, {"key": "b", "text": "potential energy is greatest at the centre"}, {"key": "c", "text": "kinetic + elastic potential energy stays constant"}, {"key": "d", "text": "the total energy is greatest at the centre"}]$q$, 'c', $q$Energy swaps between KE and elastic PE.
At the ends: all PE; at the centre: all KE.
Total = ½kA² stays constant.

Why not the others:
- **A:** KE rises and falls during each cycle.
- **B:** Elastic PE is greatest at the ENDS (biggest stretch).
- **D:** The total is the same everywhere.$q$, 4, $q$csca-prep · P1.15.q006$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$Which statement about simple harmonic motion is correct?$q$, $q$[{"key": "a", "text": "A larger amplitude gives a longer period."}, {"key": "b", "text": "A period of 0.5 s means a frequency of 2 Hz."}, {"key": "c", "text": "ω and f are the same thing."}, {"key": "d", "text": "The speed is zero at the centre."}]$q$, 'b', $q$- **A** (false): The period is independent of amplitude.
- **B** (true): f = 1/T.
- **C** (false): ω = 2πf.
- **D** (false): It is zero at the ends.$q$, 4, $q$csca-prep · P1.15.sp001$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$Which statement about simple harmonic motion is incorrect?$q$, $q$[{"key": "a", "text": "The period does not depend on the amplitude."}, {"key": "b", "text": "A larger amplitude gives a longer period."}, {"key": "c", "text": "A period of 0.5 s means a frequency of 2 Hz."}, {"key": "d", "text": "The speed is greatest at the equilibrium position."}]$q$, 'b', $q$- **A** (true): T = 2π√(m/k) or 2π√(L/g).
- **B** (false): The period is independent of amplitude.
- **C** (true): f = 1/T.
- **D** (true): All energy is KE there.$q$, 4, $q$csca-prep · P1.15.sp001$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$Which statement about the periods of springs and pendulums is correct?$q$, $q$[{"key": "a", "text": "A stiffer spring gives a longer period."}, {"key": "b", "text": "A heavier pendulum bob swings faster."}, {"key": "c", "text": "Quadrupling a pendulum's length quadruples its period."}, {"key": "d", "text": "A stiffer spring makes a mass oscillate faster."}]$q$, 'd', $q$- **A** (false): Shorter period.
- **B** (false): Mass doesn't matter.
- **C** (false): It doubles it.
- **D** (true): T ∝ 1/√k.$q$, 4, $q$csca-prep · P1.15.sp002$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$Which statement about the periods of springs and pendulums is incorrect?$q$, $q$[{"key": "a", "text": "A stiffer spring makes a mass oscillate faster."}, {"key": "b", "text": "A stiffer spring gives a longer period."}, {"key": "c", "text": "A pendulum's period doesn't depend on the bob's mass."}, {"key": "d", "text": "Quadrupling a pendulum's length doubles its period."}]$q$, 'b', $q$- **A** (true): T ∝ 1/√k.
- **B** (false): Shorter period.
- **C** (true): Mass cancels.
- **D** (true): T ∝ √L.$q$, 4, $q$csca-prep · P1.15.sp002$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A block on a spring (k = 50 N/m) is pulled 0.2 m from its rest position and let go. How hard does the spring pull it back at that moment?$q$, $q$[{"key": "a", "text": "2 N"}, {"key": "b", "text": "10 N"}, {"key": "c", "text": "5 N"}, {"key": "d", "text": "250 N"}]$q$, 'b', $q$The restoring force is F = kx, back towards the rest position.
k = 50 N/m, x = 0.2 m.
F = 50 × 0.2 = 10 N.

Why not the others:
- **D:** F = kx: multiply by the distance, do not divide.
- **C:** No ½: F = kx. (½ belongs to the energy ½kx².)
- **A:** F = kx, not kx².

> The restoring force grows with the distance from the rest position and points back towards it: F = −kx (size kx).$q$, 1, $q$csca-prep · P1.15.t025$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A spring pulls a block back with 80 N when the block is 0.2 m from its rest position. What is the spring constant?$q$, $q$[{"key": "a", "text": "80 N/m"}, {"key": "b", "text": "800 N/m"}, {"key": "c", "text": "400 N/m"}, {"key": "d", "text": "16 N/m"}]$q$, 'c', $q$F = kx, so k = F ÷ x.
F = 80 N, x = 0.2 m.
k = 80 ÷ 0.2 = 400 N/m.

Why not the others:
- **D:** k = F ÷ x.
- **B:** No 2: k = F ÷ x.
- **A:** Divide by the distance, 0.2 m.

> The restoring force grows with the distance from the rest position and points back towards it: F = −kx (size kx).$q$, 1, $q$csca-prep · P1.15.t025$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A spring oscillator has a period of 4 s. What is its frequency?$q$, $q$[{"key": "a", "text": "4 Hz"}, {"key": "b", "text": "0.25 Hz"}, {"key": "c", "text": "$\\frac{\\pi}{2}$ Hz"}, {"key": "d", "text": "$\\frac{1}{8}$ Hz"}]$q$, 'b', $q$Frequency = oscillations per second = 1 ÷ period.
f = 1 ÷ 4.
= 0.25 Hz.

Why not the others:
- **A:** f = 1/T, not T.
- **C:** That is ω = 2π/T (rad/s); the frequency is 1/T.
- **D:** f = 1/T: no 2.

> f = 1/T (Hz); ω = 2πf (rad/s).$q$, 4, $q$csca-prep · P1.15.t026$q$);
select pg_temp.addq('csca_phy', 1, 15, $q$A mass on a spring oscillates with a period of 3 s. It is replaced by a mass 4 times as heavy on the same spring. What is the new period?$q$, $q$[{"key": "a", "text": "1.5 s"}, {"key": "b", "text": "6 s"}, {"key": "c", "text": "12 s"}, {"key": "d", "text": "3 s"}]$q$, 'b', $q$T = 2π√(m/k), so T ∝ √m.
Mass × 4 → period × √4 = × 2.
New period = 3 × 2 = 6 s.

Why not the others:
- **C:** T ∝ √m: mass × 4 → period × √4 = × 2.
- **D:** The period DOES depend on the mass (it is the amplitude that does not matter).
- **A:** A heavier mass oscillates more SLOWLY: the period gets longer.

> Spring oscillator: T = 2π√(m/k), so the period grows with √m and does not depend on the amplitude.$q$, 4, $q$csca-prep · P1.15.t027$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A wave has a frequency of 100 Hz and a wavelength of 2 m. What is its speed?$q$, $q$[{"key": "a", "text": "0.02 m/s"}, {"key": "b", "text": "200 m/s"}, {"key": "c", "text": "102 m/s"}, {"key": "d", "text": "50 m/s"}]$q$, 'b', $q$v = fλ.
v = 100 × 2.
v = 200 m/s.

Why not the others:
- **D:** v = f × λ, not f ÷ λ.
- **A:** λ/f has the wrong units — v = fλ.
- **C:** Speed = frequency × wavelength.

> In one period the wave moves forward one wavelength, so v = λ/T = fλ.$q$, 1, $q$csca-prep · P1.16.t001$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A travelling wave travels at 200 m/s with a frequency of 100 Hz. What is its wavelength?$q$, $q$[{"key": "a", "text": "2 m"}, {"key": "b", "text": "100 m"}, {"key": "c", "text": "0.5 m"}, {"key": "d", "text": "$2\\times10^{4}$ m"}]$q$, 'a', $q$v = fλ → λ = v/f.
λ = 200 / 100.
λ = 2 m.

Why not the others:
- **D:** λ = v/f: divide.
- **C:** Upside down: λ = v/f.
- **B:** From v = fλ, λ = v ÷ f.

> In one period the wave moves forward one wavelength, so v = λ/T = fλ.$q$, 1, $q$csca-prep · P1.16.t001$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Sound travels in air at 340 m/s. What is the wavelength of a 170 Hz note?$q$, $q$[{"key": "a", "text": "2 m"}, {"key": "b", "text": "0.5 m"}, {"key": "c", "text": "4 m"}, {"key": "d", "text": "1 m"}]$q$, 'a', $q$λ = v/f.
λ = 340 / 170.
λ = 2 m.

Why not the others:
- **B:** Upside down: λ = v/f = 340/f.
- **D:** No factor 2: λ = v/f.

> Higher pitch (higher f) → shorter wavelength, because the speed of sound in air is fixed (≈ 340 m/s).$q$, 1, $q$csca-prep · P1.16.t002$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A wave on a rope has a wavelength of 2 m and a period of 4 s. What is its speed?$q$, $q$[{"key": "a", "text": "8 m/s"}, {"key": "b", "text": "0.5 m/s"}, {"key": "c", "text": "2 m/s"}, {"key": "d", "text": "1 m/s"}]$q$, 'b', $q$In one period the wave moves forward one wavelength.
v = λ ÷ T = 2 ÷ 4.
v = 0.5 m/s.

Why not the others:
- **A:** Speed = λ ÷ T (one wavelength per period).
- **C:** Upside down: v = λ/T.

> A wave moves one wavelength each period: v = λ/T = fλ.$q$, 1, $q$csca-prep · P1.16.t006$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A wave on a slinky travels at 0.5 m/s with a period of 4 s. What is its wavelength?$q$, $q$[{"key": "a", "text": "2 m"}, {"key": "b", "text": "$\\frac{1}{8}$ m"}, {"key": "c", "text": "8 m"}, {"key": "d", "text": "0.5 m"}]$q$, 'a', $q$v = λ/T → λ = vT.
λ = 0.5 × 4.
λ = 2 m.

Why not the others:
- **B:** λ = v × T, not v ÷ T.
- **C:** λ = v × T.
- **D:** That is the speed, not the wavelength.

> A wave moves one wavelength each period: v = λ/T = fλ.$q$, 1, $q$csca-prep · P1.16.t006$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Two loudspeakers driven in phase emit sound of wavelength 1 m. Point P is 8 m from one speaker and 9 m from the other. Is the sound at P loud or quiet?$q$, $q$[{"key": "a", "text": "Loud: the path difference 1 m = 1 whole wavelengths"}, {"key": "b", "text": "Quiet: the two sounds travel different distances"}, {"key": "c", "text": "Quiet: the path difference 1 m is not zero"}, {"key": "d", "text": "Loud only if P is exactly halfway between the speakers"}]$q$, 'a', $q$Path difference Δr = 9 − 8 = 1 m.
Δr ÷ λ = 1 ÷ 1 = 1: a whole number of wavelengths.
Crest meets crest → constructive → loud.

Why not the others:
- **C:** Any WHOLE number of wavelengths (0, λ, 2λ …) puts crest on crest: loud.
- **B:** Different distances are fine; what matters is how many wavelengths the difference is.
- **D:** Halfway (Δr = 0) is one loud point, but every Δr = nλ is loud too.

> In-phase sources: Δr = nλ → loud, Δr = (n + ½)λ → quiet.$q$, 1, $q$csca-prep · P1.16.t007$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Two loudspeakers driven in phase emit sound of wavelength 2 m. Point P is 10 m from one speaker and 17 m from the other. Is the sound at P loud or quiet?$q$, $q$[{"key": "a", "text": "Loud: the speakers are in phase"}, {"key": "b", "text": "Loud: the path difference 7 m is a nice number"}, {"key": "c", "text": "Quiet: the path difference 7 m = 3.5 wavelengths"}, {"key": "d", "text": "Quiet only if the path difference is exactly ½λ"}]$q$, 'c', $q$Path difference Δr = 17 − 10 = 7 m.
Δr ÷ λ = 7 ÷ 2 = 3.5: a whole number plus a half.
Crest meets trough → destructive → quiet.

Why not the others:
- **B:** It is the number of WAVELENGTHS that matters: 3.5 has a half.
- **A:** In phase at the speakers, but the extra half wavelength puts crest on trough at P.
- **D:** Every (n + ½)λ is quiet, not only ½λ.

> In-phase sources: Δr = nλ → loud, Δr = (n + ½)λ → quiet.$q$, 1, $q$csca-prep · P1.16.t007$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A sound in air has a wavelength of 0.85 m. Taking the speed of sound as 340 m/s, what is its frequency?$q$, $q$[{"key": "a", "text": "$2.5\\times10^{-3}$ Hz"}, {"key": "b", "text": "289 Hz"}, {"key": "c", "text": "800 Hz"}, {"key": "d", "text": "400 Hz"}]$q$, 'd', $q$v = fλ → f = v ÷ λ.
f = 340 ÷ 0.85.
f = 400 Hz.

Why not the others:
- **B:** f = v ÷ λ, not v × λ.
- **A:** Upside down: f = v/λ.

> Sound in air travels at about 340 m/s; an echo covers the distance twice.$q$, 1, $q$csca-prep · P1.16.t010$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A boy shouts towards a cliff and hears the echo 1 s later. Taking the speed of sound as 340 m/s, how far away is it?$q$, $q$[{"key": "a", "text": "340 m"}, {"key": "b", "text": "85 m"}, {"key": "c", "text": "680 m"}, {"key": "d", "text": "170 m"}]$q$, 'd', $q$In 1 s the sound travels 340 × 1 = 340 m.
That is the way there AND back.
Distance = 340 ÷ 2 = 170 m.

Why not the others:
- **A:** The sound goes there AND back in 1 s: halve the distance.
- **C:** Halve the trip, do not double it.

> Sound in air travels at about 340 m/s; an echo covers the distance twice.$q$, 1, $q$csca-prep · P1.16.t010$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$You see a flash of lightning and hear the thunder 6 s later. Taking the speed of sound as 340 m/s, how far away is the lightning?$q$, $q$[{"key": "a", "text": "2040 m"}, {"key": "b", "text": "$\\frac{170}{3}$ m"}, {"key": "c", "text": "1020 m"}, {"key": "d", "text": "4080 m"}]$q$, 'a', $q$Light (3 × 10⁸ m/s) arrives almost at once, so the 6 s delay is the sound’s travel time.
Distance = speed × time = 340 × 6.
d = 2040 m.

Why not the others:
- **C:** Halving is for an echo (there and back). Thunder comes ONE way to you.
- **D:** The sound comes straight to you: distance = 340 × 6, no doubling.
- **B:** Distance = speed × time, not speed ÷ time.

> Light arrives almost at once; the sound needs time. The delay × 340 m/s gives the distance, one way only (it is not an echo).$q$, 1, $q$csca-prep · P1.16.t011$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Lightning strikes 510 m away. Taking the speed of sound as 340 m/s, how long after the flash do you hear the thunder?$q$, $q$[{"key": "a", "text": "3 s"}, {"key": "b", "text": "$\\frac{2}{3}$ s"}, {"key": "c", "text": "1.5 s"}, {"key": "d", "text": "0.75 s"}]$q$, 'c', $q$The flash arrives almost at once; the sound takes time.
Time = distance ÷ speed = 510 ÷ 340.
t = 1.5 s.

Why not the others:
- **A:** The sound comes straight to you; there is no there-and-back.
- **D:** The sound travels the whole 510 m to you; nothing is halved.
- **B:** Time = distance ÷ speed: 510 ÷ 340.

> Light arrives almost at once; the sound needs time. The delay × 340 m/s gives the distance, one way only (it is not an echo).$q$, 1, $q$csca-prep · P1.16.t011$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Sound waves in air are:$q$, $q$[{"key": "a", "text": "transverse"}, {"key": "b", "text": "electromagnetic"}, {"key": "c", "text": "longitudinal"}, {"key": "d", "text": "standing only"}]$q$, 'c', $q$Sound is a series of compressions and rarefactions.
The air moves parallel to the wave direction.
That is a longitudinal wave.

Why not the others:
- **A:** Air particles move back and forth ALONG the direction the sound travels.
- **B:** Sound needs a material medium; electromagnetic waves (light) don't.
- **D:** Sound normally travels; standing waves are a special case.$q$, 4, $q$csca-prep · P1.16.q001$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$As a wave travels along a rope, the pieces of rope:$q$, $q$[{"key": "a", "text": "oscillate about fixed positions; energy moves along, not the rope"}, {"key": "b", "text": "move only in the direction of the wave"}, {"key": "c", "text": "stay perfectly still"}, {"key": "d", "text": "travel along with the wave to the end of the rope"}]$q$, 'a', $q$A wave transfers energy, not matter.
Each particle moves back and forth around its rest position.
The pattern (and energy) moves along.

Why not the others:
- **D:** The rope doesn't flow to the end; only the disturbance moves.
- **C:** They must move — that is the wave.
- **B:** On a rope (transverse) they move up and down, not along.$q$, 4, $q$csca-prep · P1.16.q002$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Sound cannot travel through:$q$, $q$[{"key": "a", "text": "a vacuum"}, {"key": "b", "text": "air"}, {"key": "c", "text": "steel"}, {"key": "d", "text": "water"}]$q$, 'a', $q$Sound is a mechanical wave.
It needs particles to pass the vibration along.
A vacuum has no particles, so no sound.

Why not the others:
- **D:** Sound travels well in water (≈ 1500 m/s).
- **C:** Sound travels very fast in steel.
- **B:** Air carries sound at ≈ 340 m/s.$q$, 4, $q$csca-prep · P1.16.q003$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$When a sound wave passes from air into water, which quantity stays the same?$q$, $q$[{"key": "a", "text": "speed"}, {"key": "b", "text": "wavelength"}, {"key": "c", "text": "both speed and wavelength"}, {"key": "d", "text": "frequency"}]$q$, 'd', $q$The frequency is set by the source.
The medium sets the speed.
So λ = v/f adjusts.

Why not the others:
- **A:** The speed depends on the medium (faster in water).
- **B:** λ = v/f changes because v changes.
- **C:** Both of those change; only f stays.$q$, 4, $q$csca-prep · P1.16.q004$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Two loudspeakers emit the same note in phase. At a point where the path difference is exactly one wavelength, you hear:$q$, $q$[{"key": "a", "text": "a sound of half frequency"}, {"key": "b", "text": "silence (destructive interference)"}, {"key": "c", "text": "a sound of double frequency"}, {"key": "d", "text": "a loud sound (constructive interference)"}]$q$, 'd', $q$A whole wavelength difference means crest meets crest.
The waves add up.
Loud: constructive interference.

Why not the others:
- **B:** Destructive needs a half-wavelength difference.
- **C:** Interference changes the loudness, not the frequency.
- **A:** The frequency is unchanged.$q$, 4, $q$csca-prep · P1.16.q005$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A wave has a period of 0.25 s. Its frequency is:$q$, $q$[{"key": "a", "text": "2.5 Hz"}, {"key": "b", "text": "25 Hz"}, {"key": "c", "text": "0.25 Hz"}, {"key": "d", "text": "4 Hz"}]$q$, 'd', $q$f = 1/T.
1/0.25 = 4.
4 oscillations every second.

Why not the others:
- **C:** That is the period itself; f = 1/T.
- **B:** 1/0.25 = 4, not 25.
- **A:** 1/0.25 = 4.$q$, 4, $q$csca-prep · P1.16.q006$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Which statement about mechanical waves is correct?$q$, $q$[{"key": "a", "text": "A period of 0.5 s means a frequency of 0.5 Hz."}, {"key": "b", "text": "Waves on a rope are longitudinal."}, {"key": "c", "text": "The particles of a rope travel along with the wave."}, {"key": "d", "text": "Sound in air is a longitudinal wave."}]$q$, 'd', $q$- **A** (false): f = 1/T = 2 Hz.
- **B** (false): They are transverse.
- **C** (false): They oscillate in place.
- **D** (true): Compressions and rarefactions.$q$, 4, $q$csca-prep · P1.16.sp001$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$Which statement about mechanical waves is incorrect?$q$, $q$[{"key": "a", "text": "Sound in air is a longitudinal wave."}, {"key": "b", "text": "Sound cannot travel through a vacuum."}, {"key": "c", "text": "The particles of a rope travel along with the wave."}, {"key": "d", "text": "Crest to the next crest is one wavelength."}]$q$, 'c', $q$- **A** (true): Compressions and rarefactions.
- **B** (true): No particles.
- **C** (false): They oscillate in place.
- **D** (true): Definition.$q$, 4, $q$csca-prep · P1.16.sp001$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A 680 Hz sound passes from air (340 m/s) into water (1360 m/s). Which statement is correct?$q$, $q$[{"key": "a", "text": "Its wavelength becomes 4 times shorter in water."}, {"key": "b", "text": "Its wavelength in air is 2 m."}, {"key": "c", "text": "Its frequency in water is 2720 Hz."}, {"key": "d", "text": "Its frequency in water is still 680 Hz."}]$q$, 'd', $q$- **A** (false): Faster medium → longer λ.
- **B** (false): 340/680 = 0.5 m.
- **C** (false): Frequency doesn't change.
- **D** (true): Set by the source.$q$, 4, $q$csca-prep · P1.16.sp002$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A 680 Hz sound passes from air (340 m/s) into water (1360 m/s). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "Its frequency in water is still 680 Hz."}, {"key": "b", "text": "Its wavelength in air is 0.5 m."}, {"key": "c", "text": "Its wavelength in water is 2 m."}, {"key": "d", "text": "Its wavelength becomes 4 times shorter in water."}]$q$, 'd', $q$- **A** (true): Set by the source.
- **B** (true): 340/680.
- **C** (true): 1360/680.
- **D** (false): Faster medium → longer λ.$q$, 4, $q$csca-prep · P1.16.sp002$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A sound of frequency 170 Hz travels in air at 340 m/s. What is its wavelength?$q$, $q$[{"key": "a", "text": "4 m"}, {"key": "b", "text": "1 m"}, {"key": "c", "text": "0.5 m"}, {"key": "d", "text": "2 m"}]$q$, 'd', $q$v = fλ, so λ = v ÷ f.
λ = 340 ÷ 170.
= 2 m.

Why not the others:
- **A:** No 2: λ = v ÷ f.
- **C:** Upside down: λ = v ÷ f.

> Wave speed = frequency × wavelength: v = fλ (sound in air ≈ 340 m/s).$q$, 4, $q$csca-prep · P1.16.t019$q$);
select pg_temp.addq('csca_phy', 1, 16, $q$A wave travels at 120 m/s and its wavelength is 6 m. What is its frequency?$q$, $q$[{"key": "a", "text": "0.05 Hz"}, {"key": "b", "text": "20 Hz"}, {"key": "c", "text": "720 Hz"}, {"key": "d", "text": "10 Hz"}]$q$, 'b', $q$v = fλ, so f = v ÷ λ.
f = 120 ÷ 6.
= 20 Hz.

Why not the others:
- **C:** f = v ÷ λ, not v × λ.
- **A:** Upside down: f = v ÷ λ.
- **D:** No 2: f = v ÷ λ.

> Wave speed = frequency × wavelength: v = fλ (sound in air ≈ 340 m/s).$q$, 4, $q$csca-prep · P1.16.t019$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car on a straight road has a speed of 8 m/s and accelerates uniformly at 3 m/s² for 4 s. What is its final speed?$q$, $q$[{"key": "a", "text": "56 m/s"}, {"key": "b", "text": "11 m/s"}, {"key": "c", "text": "20 m/s"}, {"key": "d", "text": "12 m/s"}]$q$, 'c', $q$Known: u = 8 m/s, a = 3 m/s², t = 4 s. Unknown: v.
Acceleration is constant and we know u, a, t → use v = u + at.
Speed gained = a × t = 3 × 4 = 12 m/s.
v = 8 + 12 = 20 m/s.

Why not the others:
- **D:** You forgot to add the starting speed u.
- **A:** That is the displacement s (the AREA under the line), not the final speed (the HEIGHT of the line).
- **B:** You forgot to multiply the acceleration by the time: you only counted 1 second of speeding up.

> Constant acceleration means the speed changes by the same amount every second. After t seconds the speed has changed by a × t, so v = u + at.$q$, 1, $q$csca-prep · P1.2.t001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car on a straight road speeds up uniformly from 8 m/s to 24 m/s with an acceleration of 4 m/s². How long does this take?$q$, $q$[{"key": "a", "text": "8 s"}, {"key": "b", "text": "4 s"}, {"key": "c", "text": "6 s"}, {"key": "d", "text": "64 s"}]$q$, 'b', $q$Known: u = 8 m/s, v = 24 m/s, a = 4 m/s². Unknown: t.
Rearrange v = u + at → t = (v − u) / a.
t = (24 − 8) / 4 = 16 / 4 = 4 s.

Why not the others:
- **C:** You forgot to subtract the starting speed: t = (v − u)/a.
- **A:** You added u instead of subtracting it.
- **D:** You multiplied by a instead of dividing.

> Constant acceleration means the speed changes by the same amount every second. After t seconds the speed has changed by a × t, so v = u + at.$q$, 1, $q$csca-prep · P1.2.t001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A motorbike on a level track goes from 12 m/s to 24 m/s in 4 s with constant acceleration. What is the acceleration?$q$, $q$[{"key": "a", "text": "12 m/s²"}, {"key": "b", "text": "6 m/s²"}, {"key": "c", "text": "3 m/s²"}, {"key": "d", "text": "48 m/s²"}]$q$, 'c', $q$Known: u = 12 m/s, v = 24 m/s, t = 4 s. Unknown: a.
a = (v − u) / t.
a = (24 − 12) / 4 = 12 / 4 = 3 m/s².

Why not the others:
- **A:** That is the TOTAL change in speed. Acceleration is the change PER SECOND, so divide by t.
- **D:** You multiplied by t instead of dividing.
- **B:** You forgot to subtract the starting speed: a = (v − u)/t.

> Constant acceleration means the speed changes by the same amount every second. After t seconds the speed has changed by a × t, so v = u + at.$q$, 1, $q$csca-prep · P1.2.t001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$Starting at 0 m/s, a cyclist on a straight cycle path speeds up at 4 m/s². What distance does it cover in 2 s?$q$, $q$[{"key": "a", "text": "16 m"}, {"key": "b", "text": "8 m"}, {"key": "c", "text": "0 m"}, {"key": "d", "text": "4 m"}]$q$, 'b', $q$Known u = 0 m/s, a = 4 m/s², t = 2 s; v is neither given nor asked → s = ut + ½at².
ut = 0 × 2 = 0 m; ½at² = ½ × 4 × 2² = 8 m.
s = 0 + 8 = 8 m.

Why not the others:
- **A:** You forgot the ½ in ½at².
- **C:** You left out the extra distance from speeding up (½at²).

> Use s = ut + ½at² when the final speed is neither given nor asked.$q$, 1, $q$csca-prep · P1.2.t007$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A bus starts from rest on a straight street and accelerates uniformly. It covers 4 m in 2 s. What is its acceleration?$q$, $q$[{"key": "a", "text": "8 m/s²"}, {"key": "b", "text": "2 m/s²"}, {"key": "c", "text": "4 m/s²"}, {"key": "d", "text": "1 m/s²"}]$q$, 'b', $q$From rest: s = ½at² → a = 2s/t².
a = 2 × 4 ÷ 2² = 8 ÷ 4.
a = 2 m/s².

Why not the others:
- **D:** From rest s = ½at², so a = 2s/t²: keep the 2.
- **C:** Divide by t², not t.
- **A:** That is 2s; divide by t² too: a = 2s/t².

> Use s = ut + ½at² when the final speed is neither given nor asked.$q$, 1, $q$csca-prep · P1.2.t007$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$Over 2 m a train speeds up from 4 m/s with a constant acceleration of 5 m/s². How fast is it going at the end?$q$, $q$[{"key": "a", "text": "24 m/s"}, {"key": "b", "text": "6 m/s"}, {"key": "c", "text": "36 m/s"}, {"key": "d", "text": "$2\\sqrt{5}$ m/s"}]$q$, 'b', $q$Time is neither given nor asked → v² = u² + 2as.
v² = 4² + 2 × 5 × 2 = 36.
v = √36 = 6 m/s.

Why not the others:
- **C:** You forgot the square root: that is v², not v.
- **D:** You left out u²: the train did not start from rest.
- **A:** Square u and take the root at the end: v² = u² + 2as.

> v² = u² + 2as links speeds and distance when the time is unknown.$q$, 1, $q$csca-prep · P1.2.t008$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car speeds up uniformly from 10 m/s to 12 m/s with an acceleration of 2 m/s². How far does it travel while doing this?$q$, $q$[{"key": "a", "text": "1 m"}, {"key": "b", "text": "61 m"}, {"key": "c", "text": "22 m"}, {"key": "d", "text": "11 m"}]$q$, 'd', $q$v² = u² + 2as → s = (v² − u²) ÷ 2a.
v² − u² = 144 − 100 = 44.
s = 44 ÷ 4 = 11 m.

Why not the others:
- **C:** You forgot the 2: s = (v² − u²)/(2a).
- **A:** Square each speed first: v² − u², not (v − u)².
- **B:** It is v² MINUS u².

> v² = u² + 2as links speeds and distance when the time is unknown.$q$, 1, $q$csca-prep · P1.2.t008$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$In 6 s the speed of a lorry rises steadily from 7 m/s to 19 m/s. Find the distance travelled.$q$, $q$[{"key": "a", "text": "36 m"}, {"key": "b", "text": "156 m"}, {"key": "c", "text": "114 m"}, {"key": "d", "text": "78 m"}]$q$, 'd', $q$Uniform acceleration → average speed = (u + v)/2 = 13 m/s.
s = average speed × time = 13 × 6.
s = 78 m.

Why not the others:
- **B:** You forgot to halve: the AVERAGE speed is (u + v)/2.
- **C:** You used the final speed for the whole time.
- **A:** That is only the triangle part of the v–t area; add the rectangle u × t.

> For uniform acceleration the average speed is exactly halfway between u and v: (u + v)/2.$q$, 1, $q$csca-prep · P1.2.t009$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car speeds up uniformly from 7 m/s to 9 m/s while covering 16 m. How long does this take?$q$, $q$[{"key": "a", "text": "$\\frac{16}{9}$ s"}, {"key": "b", "text": "2 s"}, {"key": "c", "text": "1 s"}, {"key": "d", "text": "128 s"}]$q$, 'b', $q$Average speed = (7 + 9)/2 = 8 m/s.
t = distance ÷ average speed = 16 ÷ 8.
t = 2 s.

Why not the others:
- **C:** You forgot the 2: t = 2s/(u + v).
- **A:** You divided by the final speed; use the average speed (u + v)/2.
- **D:** time = distance ÷ average speed, not ×.

> For uniform acceleration the average speed is exactly halfway between u and v: (u + v)/2.$q$, 1, $q$csca-prep · P1.2.t009$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$On a velocity–time (v–t) graph, the area between the line and the time axis represents:$q$, $q$[{"key": "a", "text": "the average speed"}, {"key": "b", "text": "the acceleration"}, {"key": "c", "text": "the final velocity"}, {"key": "d", "text": "the displacement"}]$q$, 'd', $q$Area = height × width = velocity × time.
Velocity × time = displacement.
For a sloping line the area is a trapezium or triangle.

Why not the others:
- **B:** Acceleration is the SLOPE of the v–t graph, not the area.
- **C:** The final velocity is the HEIGHT of the line at the end.
- **A:** Average speed = distance ÷ time; the area alone is a distance.$q$, 4, $q$csca-prep · P1.2.q001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$The slope (gradient) of a v–t graph gives:$q$, $q$[{"key": "a", "text": "time taken"}, {"key": "b", "text": "speed"}, {"key": "c", "text": "displacement"}, {"key": "d", "text": "acceleration"}]$q$, 'd', $q$Slope = rise / run = change in velocity / change in time.
Change in velocity per unit time is the definition of acceleration.
A steeper line means a larger acceleration; a downward line means negative acceleration.

Why not the others:
- **C:** Displacement is the AREA under the v–t graph.
- **B:** Speed is read from the HEIGHT of the line.
- **A:** Time is read on the horizontal axis.$q$, 4, $q$csca-prep · P1.2.q002$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$An object's velocity is negative and its acceleration is also negative. The object is:$q$, $q$[{"key": "a", "text": "speeding up while moving in the negative direction"}, {"key": "b", "text": "at rest"}, {"key": "c", "text": "speeding up while moving in the positive direction"}, {"key": "d", "text": "slowing down while moving in the negative direction"}]$q$, 'a', $q$The sign tells you the direction, not whether something speeds up.
Same sign for v and a → the speed grows.
Opposite signs → the speed shrinks (braking).

Why not the others:
- **D:** It slows down only when v and a have OPPOSITE signs.
- **C:** A negative velocity means it moves in the negative direction.
- **B:** A non-zero velocity means it is moving.$q$, 4, $q$csca-prep · P1.2.q003$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A question gives u, a and s and asks for the final speed v. The time is not mentioned. Which equation is the most direct?$q$, $q$[{"key": "a", "text": "$v^2 = u^2 + 2as$"}, {"key": "b", "text": "$s = ut + \\frac{1}{2}at^2$"}, {"key": "c", "text": "$v = u + at$"}, {"key": "d", "text": "$s = vt$"}]$q$, 'a', $q$Each equation of motion leaves out one quantity.
v² = u² + 2as is the one without t.
Choose the equation that skips the quantity you are not given and not asked for.

Why not the others:
- **C:** This needs t, which you don't have.
- **B:** This needs t and doesn't contain v.
- **D:** s = vt is only for constant speed, and it needs t.$q$, 4, $q$csca-prep · P1.2.q004$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$An object starts from rest and moves with uniform acceleration. The distances it covers in the 1st, 2nd and 3rd seconds are in the ratio:$q$, $q$[{"key": "a", "text": "1 : 3 : 5"}, {"key": "b", "text": "1 : 2 : 3"}, {"key": "c", "text": "1 : 1 : 1"}, {"key": "d", "text": "1 : 4 : 9"}]$q$, 'a', $q$Total distance from rest: s = ½at², so after 1, 2, 3 s it is ½a × 1, 4, 9.
Distance in each separate second = differences: 1, 4 − 1 = 3, 9 − 4 = 5.
So 1 : 3 : 5 : 7 … (odd numbers).

Why not the others:
- **B:** That would be true for the SPEEDS at the end of each second, not the distances.
- **D:** 1 : 4 : 9 are the TOTAL distances after 1, 2, 3 s (s ∝ t²).
- **C:** Equal distances would mean constant speed.$q$, 4, $q$csca-prep · P1.2.q005$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$An object starts from rest with constant acceleration. If the time of travel is doubled, the distance travelled becomes:$q$, $q$[{"key": "a", "text": "2 times as large"}, {"key": "b", "text": "the same"}, {"key": "c", "text": "4 times as large"}, {"key": "d", "text": "half as large"}]$q$, 'c', $q$From rest: s = ½at².
Doubling t multiplies t² by 2² = 4.
So the distance is 4 times as large.

Why not the others:
- **A:** Distance is not proportional to t but to t² (s = ½at²).
- **B:** The object keeps moving, so the distance must grow.
- **D:** Longer time can't mean a shorter distance here.$q$, 4, $q$csca-prep · P1.2.q006$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car brakes uniformly from 20 m/s to rest. Its average velocity during braking is:$q$, $q$[{"key": "a", "text": "10 m/s"}, {"key": "b", "text": "0 m/s"}, {"key": "c", "text": "40 m/s"}, {"key": "d", "text": "20 m/s"}]$q$, 'a', $q$For constant acceleration, average velocity = (u + v)/2.
(20 + 0)/2 = 10 m/s.
This shortcut does NOT work if the acceleration changes.

Why not the others:
- **D:** 20 m/s is the starting speed only; the car keeps slowing.
- **B:** 0 is the final speed only.
- **C:** You added u and v but forgot to halve.$q$, 4, $q$csca-prep · P1.2.q007$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$Which of the following statements about uniformly accelerated motion is correct?$q$, $q$[{"key": "a", "text": "The distance covered in each second is the same."}, {"key": "b", "text": "v² = u² + 2as can be used when the time is not known."}, {"key": "c", "text": "s = vt can be used with the final velocity v."}, {"key": "d", "text": "If the time is doubled from rest, the distance doubles."}]$q$, 'b', $q$- **A** (false): The object speeds up, so it covers more each second (1 : 3 : 5 … from rest).
- **B** (true): It is the equation that contains no t.
- **C** (false): s = vt is only for constant speed.
- **D** (false): s ∝ t², so it becomes 4 times.$q$, 4, $q$csca-prep · P1.2.sp001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$Which of the following statements about uniformly accelerated motion is incorrect?$q$, $q$[{"key": "a", "text": "The velocity changes by the same amount in every second."}, {"key": "b", "text": "v² = u² + 2as can be used when the time is not known."}, {"key": "c", "text": "The average velocity equals (u + v)/2."}, {"key": "d", "text": "The x–t graph is a straight line."}]$q$, 'd', $q$- **A** (true): That is what 'uniform acceleration' means.
- **B** (true): It is the equation that contains no t.
- **C** (true): True only because the velocity changes linearly.
- **D** (false): x = ut + ½at² is a parabola; only constant velocity gives a straight x–t line.$q$, 4, $q$csca-prep · P1.2.sp001$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car brakes uniformly to a stop. Which statement is correct?$q$, $q$[{"key": "a", "text": "Doubling the initial speed doubles the stopping distance."}, {"key": "b", "text": "After stopping, it keeps moving backwards with the same deceleration."}, {"key": "c", "text": "The v–t graph is a line sloping upwards."}, {"key": "d", "text": "The stopping time is u/a."}]$q$, 'd', $q$- **A** (false): s = u²/(2a) ∝ u², so it is 4 times.
- **B** (false): Friction braking stops when the car stops; the equations no longer apply.
- **C** (false): The speed decreases, so the line slopes down.
- **D** (true): From 0 = u − at.$q$, 4, $q$csca-prep · P1.2.sp002$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car brakes uniformly to a stop. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "The stopping distance is u²/(2a), where a is the size of the deceleration."}, {"key": "b", "text": "The stopping time is u/a."}, {"key": "c", "text": "Its average velocity while braking equals its initial velocity."}, {"key": "d", "text": "Its acceleration points opposite to its velocity."}]$q$, 'c', $q$- **A** (true): From 0 = u² − 2as.
- **B** (true): From 0 = u − at.
- **C** (false): Average = (u + 0)/2 = u/2.
- **D** (true): That is why the speed decreases.$q$, 4, $q$csca-prep · P1.2.sp002$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$An object starts from rest and speeds up uniformly at 1 m/s². What is its speed after 6 s?$q$, $q$[{"key": "a", "text": "3 m/s"}, {"key": "b", "text": "1 m/s"}, {"key": "c", "text": "18 m/s"}, {"key": "d", "text": "6 m/s"}]$q$, 'd', $q$From rest: v = u + at with u = 0.
v = 1 × 6.
= 6 m/s.

Why not the others:
- **C:** That is the DISTANCE ½at² = 18 m, not the speed.
- **A:** No ½ here: v = at.
- **B:** 1 m/s² is the acceleration: the speed grows by 1 m/s EVERY second.

> From rest: v = at and s = ½at².$q$, 4, $q$csca-prep · P1.2.t030$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car starts from rest and accelerates uniformly at 4 m/s² for 6 s. How far does it travel?$q$, $q$[{"key": "a", "text": "144 m"}, {"key": "b", "text": "72 m"}, {"key": "c", "text": "24 m"}, {"key": "d", "text": "12 m"}]$q$, 'b', $q$From rest: s = ½at².
s = ½ × 4 × 6².
= 72 m.

Why not the others:
- **A:** Forgot the ½: s = ½at².
- **C:** 24 m/s is its final speed, not the distance.
- **D:** Square the time: s = ½at².

> From rest: v = at and s = ½at².$q$, 4, $q$csca-prep · P1.2.t030$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car speeding up uniformly in a straight line moves at 2 m/s at A, 6 m/s at B and 10 m/s at C. How many times as long as AB is BC?$q$, $q$[{"key": "a", "text": "2"}, {"key": "b", "text": "0.5"}, {"key": "c", "text": "$\\frac{25}{9}$"}, {"key": "d", "text": "1"}]$q$, 'a', $q$v² − u² = 2as, so each distance ∝ its change in v².
AB ∝ 6² − 2² = 32; BC ∝ 10² − 6² = 64.
BC ÷ AB = 64 ÷ 32 = 2.

Why not the others:
- **D:** Distance goes with v², not v: v² − u² = 2as.
- **B:** Upside down: that is AB ÷ BC.
- **C:** Use the CHANGE in v² for each stretch: BC ∝ w² − v², AB ∝ v² − u².

> With constant acceleration each distance is proportional to the change in v² over it (v² − u² = 2as).$q$, 4, $q$csca-prep · P1.2.t031$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car moving at 20 m/s brakes with a steady deceleration of 2 m/s². How far does it travel before it stops?$q$, $q$[{"key": "a", "text": "10 m"}, {"key": "b", "text": "50 m"}, {"key": "c", "text": "200 m"}, {"key": "d", "text": "100 m"}]$q$, 'd', $q$Braking to rest: 0 = u² − 2as.
s = u² ÷ (2a) = 400 ÷ 4.
= 100 m.

Why not the others:
- **C:** Forgot the 2: s = u² ÷ (2a).
- **A:** 10 s is the stopping TIME, not the distance.
- **B:** The average speed is u/2 for a time u/a, so s = u² ÷ (2a).

> Braking to rest: time u/a, distance u²/(2a).$q$, 4, $q$csca-prep · P1.2.t032$q$);
select pg_temp.addq('csca_phy', 1, 2, $q$A car moving at 30 m/s brakes with a steady deceleration of 5 m/s². How long does it take to stop?$q$, $q$[{"key": "a", "text": "150 s"}, {"key": "b", "text": "12 s"}, {"key": "c", "text": "6 s"}, {"key": "d", "text": "90 s"}]$q$, 'c', $q$Braking to rest: 0 = u − at.
t = u ÷ a = 30 ÷ 5.
= 6 s.

Why not the others:
- **A:** t = u ÷ a, not u × a.
- **D:** That is the stopping distance, 90 m.
- **B:** No 2: t = u ÷ a.

> Braking to rest: time u/a, distance u²/(2a).$q$, 4, $q$csca-prep · P1.2.t032$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is released from rest from a tall tower. With g = 10 m/s², how fast is it falling 6 s later?$q$, $q$[{"key": "a", "text": "60 m/s"}, {"key": "b", "text": "360 m/s"}, {"key": "c", "text": "180 m/s"}, {"key": "d", "text": "30 m/s"}]$q$, 'a', $q$Dropped from rest → u = 0, a = g = 10 m/s².
v = u + gt = 0 + 10 × 6.
v = 60 m/s.

Why not the others:
- **C:** That is how far it has FALLEN (h = ½gt²), not its speed.
- **D:** That is its AVERAGE speed over the 6 s. The speed at the end is v = gt.
- **B:** You squared t. The speed grows in step with time: v = gt, no square.

> Free fall from rest is uniformly accelerated motion with u = 0 and a = g, so v = gt and h = ½gt².$q$, 1, $q$csca-prep · P1.3.t001$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$Released from rest from a high bridge, a coin falls freely (g = 10 m/s²). What distance does it fall in 6 s?$q$, $q$[{"key": "a", "text": "60 m"}, {"key": "b", "text": "30 m"}, {"key": "c", "text": "180 m"}, {"key": "d", "text": "360 m"}]$q$, 'c', $q$Dropped from rest → u = 0, a = g = 10 m/s².
h = ½gt² = ½ × 10 × 6² = 5 × 36.
h = 180 m.

Why not the others:
- **D:** You forgot the ½ in h = ½gt².
- **A:** That is its SPEED after 6 s (v = gt), not the distance.
- **B:** That is the average speed. Distance = average speed × time = ½gt × t = ½gt².

> Free fall from rest is uniformly accelerated motion with u = 0 and a = g, so v = gt and h = ½gt².$q$, 1, $q$csca-prep · P1.3.t001$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A coconut is dropped from a height of 180 m. Taking g = 10 m/s², what is its speed just before it hits the ground?$q$, $q$[{"key": "a", "text": "120 m/s"}, {"key": "b", "text": "3600 m/s"}, {"key": "c", "text": "60 m/s"}, {"key": "d", "text": "1800 m/s"}]$q$, 'c', $q$Dropped → u = 0, and the time is not asked → v² = 2gh.
v² = 2 × 10 × 180 = 3600.
v = √3600 = 60 m/s.

Why not the others:
- **B:** That is v², not v: take the square root.
- **D:** You multiplied g by h; the rule is v² = 2gh.

> When time is not involved, v² = 2gh links the fall height and the landing speed.$q$, 1, $q$csca-prep · P1.3.t006$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball dropped from rest hits the ground at 60 m/s (g = 10 m/s²). From what height was it dropped?$q$, $q$[{"key": "a", "text": "360 m"}, {"key": "b", "text": "180 m"}, {"key": "c", "text": "1800 m"}, {"key": "d", "text": "3 m"}]$q$, 'b', $q$v² = 2gh → h = v² ÷ (2g).
v² = 60² = 3600.
h = 3600 ÷ 20 = 180 m.

Why not the others:
- **A:** You forgot the 2: h = v²/(2g).
- **D:** You forgot to square v.
- **C:** You forgot to divide by g.

> When time is not involved, v² = 2gh links the fall height and the landing speed.$q$, 1, $q$csca-prep · P1.3.t006$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A stone is thrown straight up at 20 m/s (g = 10 m/s², no air resistance). How fast is it moving 1 s later?$q$, $q$[{"key": "a", "text": "15 m/s"}, {"key": "b", "text": "10 m/s"}, {"key": "c", "text": "30 m/s"}, {"key": "d", "text": "20 m/s"}]$q$, 'b', $q$Take up as +: u = 20 m/s, a = −10 m/s².
v = u − gt = 20 − 10 × 1.
v = 10 m/s (still going up).

Why not the others:
- **C:** Gravity slows an upward throw: v = u − gt, not u + gt.
- **A:** That mixes in the height formula; the speed falls by g every second: v = u − gt.

> An upward throw is uniform acceleration with a = −g: v = u − gt and h = ut − ½gt².$q$, 1, $q$csca-prep · P1.3.t007$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A stone is thrown straight up at 30 m/s. Taking g = 10 m/s², how high above the launch point is it after 1 s?$q$, $q$[{"key": "a", "text": "35 m"}, {"key": "b", "text": "25 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "30 m"}]$q$, 'b', $q$h = ut − ½gt².
ut = 30 × 1 = 30 m; ½gt² = 5 × 1² = 5 m.
h = 30 − 5 = 25 m.

Why not the others:
- **D:** You left out gravity: subtract ½gt².
- **A:** Gravity pulls DOWN: subtract ½gt², do not add it.
- **C:** You forgot the ½ in ½gt².

> An upward throw is uniform acceleration with a = −g: v = u − gt and h = ut − ½gt².$q$, 1, $q$csca-prep · P1.3.t007$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A stone is launched straight up at 20 m/s (g = 10 m/s²). How long does it take to reach its highest point?$q$, $q$[{"key": "a", "text": "4 s"}, {"key": "b", "text": "2 s"}, {"key": "c", "text": "20 s"}, {"key": "d", "text": "200 s"}]$q$, 'b', $q$At the top v = 0, so 0 = u − gt.
t = u ÷ g = 20 ÷ 10.
t = 2 s.

Why not the others:
- **A:** That is the time to go up AND come back down.
- **D:** Divide by g: t = u/g.
- **C:** That is the maximum height in metres, not a time.

> At the highest point the vertical speed is 0: t = u/g and H = u²/(2g).$q$, 1, $q$csca-prep · P1.3.t009$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A water rocket is launched straight up at 30 m/s. Taking g = 10 m/s², what maximum height does it reach?$q$, $q$[{"key": "a", "text": "1.5 m"}, {"key": "b", "text": "45 m"}, {"key": "c", "text": "450 m"}, {"key": "d", "text": "90 m"}]$q$, 'b', $q$At the top v = 0: 0 = u² − 2gH.
H = u² ÷ (2g) = 900 ÷ 20.
H = 45 m.

Why not the others:
- **D:** You forgot the 2: H = u²/(2g).
- **C:** You forgot to divide by g.
- **A:** You forgot to square u.

> At the highest point the vertical speed is 0: t = u/g and H = u²/(2g).$q$, 1, $q$csca-prep · P1.3.t009$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A heavy iron ball and a light wooden ball of the same size are dropped together from the same height. Ignoring air resistance:$q$, $q$[{"key": "a", "text": "the light ball lands first"}, {"key": "b", "text": "the heavy ball lands with 5 times the speed"}, {"key": "c", "text": "the heavy ball lands first"}, {"key": "d", "text": "they reach the ground at the same time"}]$q$, 'd', $q$Free-fall acceleration is g for every object (no air resistance).
Same start, same acceleration → same motion.
h = ½gt² and v² = 2gh contain no mass.

Why not the others:
- **C:** Gravity pulls harder on the heavy ball, but it also needs more force to accelerate: a = F/m = g for both.
- **A:** Being light does not make it faster; without air both have a = g.
- **B:** Both reach the same speed v = √(2gh); mass is not in the formula.$q$, 4, $q$csca-prep · P1.3.q001$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up. At its highest point:$q$, $q$[{"key": "a", "text": "its velocity is zero and its acceleration is upwards"}, {"key": "b", "text": "its velocity is zero and its acceleration is g downwards"}, {"key": "c", "text": "its velocity is g and its acceleration is zero"}, {"key": "d", "text": "its velocity and its acceleration are both zero"}]$q$, 'b', $q$The velocity changes from up to down, so for an instant it is 0.
Gravity never switches off, so a = g downward the whole time.
Zero velocity does not mean zero acceleration.

Why not the others:
- **D:** If the acceleration were 0 it would stay at the top forever. Gravity still acts: a = g down.
- **A:** Gravity always points down; there is no upward acceleration after release.
- **C:** g is an acceleration (m/s²), not a speed. At the top the speed is 0.$q$, 4, $q$csca-prep · P1.3.q002$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A stone is thrown vertically upward. While it is moving UP, its acceleration is:$q$, $q$[{"key": "a", "text": "decreasing until it reaches zero at the top"}, {"key": "b", "text": "zero"}, {"key": "c", "text": "10 m/s² upwards"}, {"key": "d", "text": "10 m/s² downwards"}]$q$, 'd', $q$After release the only force is gravity (no air resistance).
So the acceleration is g = 10 m/s² downward, going up AND coming down.
Going up this acceleration is opposite to the velocity, so the stone slows down.

Why not the others:
- **C:** Nothing pushes it up after it leaves the hand; only gravity acts.
- **B:** Its speed changes every second, so it IS accelerating.
- **A:** g is constant near the Earth; it does not shrink on the way up.$q$, 4, $q$csca-prep · P1.3.q003$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up and caught at the same height. Taking UP as positive, its velocity–time graph is:$q$, $q$[{"key": "a", "text": "a straight line sloping up from zero"}, {"key": "b", "text": "a straight line sloping down that crosses the time axis"}, {"key": "c", "text": "a horizontal line"}, {"key": "d", "text": "a V shape touching zero at the top"}]$q$, 'b', $q$The acceleration is a constant −g, so the slope of the v–t line is constant: a straight line.
Velocity starts at +u, passes 0 at the top, ends at −u.
So the line slopes downward and crosses the time axis halfway.

Why not the others:
- **A:** That would be an object speeding up in the positive direction from rest.
- **D:** A V shape shows SPEED (size only). Velocity becomes negative on the way down.
- **C:** A horizontal line means constant velocity — no acceleration.$q$, 4, $q$csca-prep · P1.3.q004$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up and lands back at the same height (no air resistance). Compared with the time going up, the time coming down is:$q$, $q$[{"key": "a", "text": "shorter"}, {"key": "b", "text": "longer"}, {"key": "c", "text": "it depends on the mass of the ball"}, {"key": "d", "text": "equal"}]$q$, 'd', $q$Going up from u to 0 takes u/g.
Coming down from 0 back to u also takes u/g.
With air resistance the fall would take longer, but CSCA questions ignore it.

Why not the others:
- **B:** Same distance, same acceleration, starting from 0 at the top → same time.
- **A:** The fall mirrors the climb exactly.
- **C:** Mass doesn't appear in any of the equations.$q$, 4, $q$csca-prep · P1.3.q005$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$An object dropped from rest hits the ground at speed v. To hit the ground at speed 2v it must be dropped from a height:$q$, $q$[{"key": "a", "text": "√2 times as high"}, {"key": "b", "text": "8 times as high"}, {"key": "c", "text": "2 times as high"}, {"key": "d", "text": "4 times as high"}]$q$, 'd', $q$v² = 2gh, so h ∝ v².
Doubling v multiplies v² by 4.
So the height must be 4 times as large (e.g. 20 m → 20 m/s, 80 m → 40 m/s).

Why not the others:
- **C:** v² = 2gh: height goes with v SQUARED, so doubling v needs 2² = 4 times the height.
- **A:** That would raise the speed by only √2 times... and you have it backwards: speed ∝ √h.
- **B:** You cubed instead of squaring.$q$, 4, $q$csca-prep · P1.3.q006$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up at 15 m/s and caught at the same height. Ignoring air resistance, it reaches the hand moving at:$q$, $q$[{"key": "a", "text": "less than 15 m/s"}, {"key": "b", "text": "15 m/s downwards"}, {"key": "c", "text": "30 m/s downwards"}, {"key": "d", "text": "0 m/s"}]$q$, 'b', $q$Going up it loses 15 m/s of speed in 1.5 s.
Coming down it gains 15 m/s in another 1.5 s.
Same height → same speed, opposite direction (energy is conserved too).

Why not the others:
- **D:** It is only 0 at the top, not when it comes back.
- **C:** It gains back exactly what it lost: 15 m/s, not double.
- **A:** Only air resistance would make it slower; here there is none.$q$, 4, $q$csca-prep · P1.3.q007$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$At the same moment, stone A is dropped from a cliff and stone B is thrown straight down from the same cliff at 5 m/s. While they fall, which is true?$q$, $q$[{"key": "a", "text": "A catches up with B"}, {"key": "b", "text": "both have the same acceleration, and the distance between them grows by 5 m every second"}, {"key": "c", "text": "B has a larger acceleration"}, {"key": "d", "text": "the distance between them stays the same"}]$q$, 'b', $q$Both accelerate at g, so their speeds increase by the same amount every second.
B started 5 m/s faster and stays 5 m/s faster.
So relative to A, B moves away at a constant 5 m/s.

Why not the others:
- **C:** After release only gravity acts on both, so both have a = g.
- **D:** B always moves 5 m/s faster than A, so the gap grows.
- **A:** B is always faster, so A can never catch up.$q$, 4, $q$csca-prep · P1.3.q008$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$Which of the following statements about free fall is true?$q$, $q$[{"key": "a", "text": "Doubling the falling time makes the distance fallen 4 times as large."}, {"key": "b", "text": "An object dropped from rest falls the same distance every second."}, {"key": "c", "text": "The acceleration of a falling object increases as it speeds up."}, {"key": "d", "text": "A heavier object falls with a larger acceleration."}]$q$, 'a', $q$- **A** (true): h = ½gt² ∝ t².
- **B** (false): It speeds up: 5, 15, 25 … m in successive seconds.
- **C** (false): The SPEED increases; the acceleration stays g.
- **D** (false): Without air resistance every object has a = g.$q$, 4, $q$csca-prep · P1.3.sp001$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$Which statement about free fall (no air resistance) is incorrect?$q$, $q$[{"key": "a", "text": "An object dropped from rest falls 5 m in the first second (g = 10 m/s²)."}, {"key": "b", "text": "All objects fall with the same acceleration g."}, {"key": "c", "text": "The acceleration of a falling object increases as it speeds up."}, {"key": "d", "text": "Dropped from 45 m, an object takes 3 s to land."}]$q$, 'c', $q$- **A** (true): ½ × 10 × 1² = 5 m.
- **B** (true): a = F/m = mg/m = g for every mass.
- **C** (false): The SPEED increases; the acceleration stays g.
- **D** (true): 45 = 5t² → t = 3 s.$q$, 4, $q$csca-prep · P1.3.sp001$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown vertically upward at 20 m/s (g = 10 m/s², no air resistance). Which statement is correct?$q$, $q$[{"key": "a", "text": "Its maximum height is 40 m."}, {"key": "b", "text": "It is in the air for 2 s."}, {"key": "c", "text": "It returns to the launch point at 40 m/s."}, {"key": "d", "text": "Its acceleration at the top is 10 m/s² downwards."}]$q$, 'd', $q$- **A** (false): That forgets the 2: H = u²/(2g) = 20 m.
- **B** (false): 2 s is just the time up; total 4 s.
- **C** (false): It returns at 20 m/s, the launch speed.
- **D** (true): Gravity acts all the time.$q$, 4, $q$csca-prep · P1.3.sp002$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown vertically upward at 20 m/s (g = 10 m/s², no air resistance). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "It reaches its highest point after 2 s."}, {"key": "b", "text": "Its acceleration at the top is 10 m/s² downwards."}, {"key": "c", "text": "It is in the air for 2 s."}, {"key": "d", "text": "It is in the air for 4 s if caught at the launch height."}]$q$, 'c', $q$- **A** (true): 0 = 20 − 10t → t = 2 s.
- **B** (true): Gravity acts all the time.
- **C** (false): 2 s is just the time up; total 4 s.
- **D** (true): 2 s up + 2 s down.$q$, 4, $q$csca-prep · P1.3.sp002$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up at 23 m/s. How fast is it moving when it is 24 m above the launch point? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "49 m/s"}, {"key": "b", "text": "23 m/s"}, {"key": "c", "text": "17 m/s"}, {"key": "d", "text": "7 m/s"}]$q$, 'd', $q$v² = u² − 2gh = 23² − 2 × 10 × 24.
= 529 − 480 = 49.
v = √49 = 7 m/s.

Why not the others:
- **A:** That is v²; take the square root.
- **C:** 2gh = 2 × 10 × 24 = 480: the 2 was left out.
- **B:** The ball slows down on the way up: v² = u² − 2gh, so it is slower than 23 m/s.

> On the way up the ball loses speed: v² = u² − 2gh.$q$, 1, $q$csca-prep · P1.3.t019$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$An object is dropped from rest from a height of 100 m. How high above the ground is it after 1 s? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "95 m"}, {"key": "b", "text": "90 m"}, {"key": "c", "text": "5 m"}, {"key": "d", "text": "100 m"}]$q$, 'a', $q$Distance fallen: h = ½gt² = ½ × 10 × 1² = 5 m.
Height above the ground = 100 − 5.
= 95 m.

Why not the others:
- **C:** 5 m is how far it has FALLEN; the height above the ground is 100 − 5.
- **D:** That is after 0 s; after 1 s it has fallen ½ × 10 × 1².
- **B:** The distance fallen is ½gt², not gt.

> "Height above the ground" = starting height − distance fallen (½gt²).$q$, 4, $q$csca-prep · P1.3.t020$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A drop of water falls from rest through 20 m. How fast is it moving when it reaches the ground? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "400 m/s"}, {"key": "b", "text": "200 m/s"}, {"key": "c", "text": "20 m/s"}, {"key": "d", "text": "2 m/s"}]$q$, 'c', $q$v² = 2gh = 2 × 10 × 20 = 400.
v = √400.
= 20 m/s.

Why not the others:
- **B:** v² = 2gh: take the square root of 2 × 10 × 20.
- **A:** That is v²; take the square root.
- **D:** 2 s is the fall TIME; the speed is gt = 20 m/s.

> Free fall from rest: v = gt and v² = 2gh (g = 10 m/s²).$q$, 4, $q$csca-prep · P1.3.t021$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$An object falls freely from rest. How fast is it moving after 4 s? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "80 m/s"}, {"key": "b", "text": "20 m/s"}, {"key": "c", "text": "40 m/s"}, {"key": "d", "text": "160 m/s"}]$q$, 'c', $q$From rest: v = gt.
v = 10 × 4.
= 40 m/s.

Why not the others:
- **A:** That is the distance fallen, ½gt² = 80 m.
- **B:** No ½: v = gt.
- **D:** v = gt, not gt².

> Free fall from rest: v = gt and v² = 2gh (g = 10 m/s²).$q$, 4, $q$csca-prep · P1.3.t021$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up at 40 m/s. How high does it rise? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "20 m"}, {"key": "b", "text": "4 m"}, {"key": "c", "text": "160 m"}, {"key": "d", "text": "80 m"}]$q$, 'd', $q$At the top v = 0: 0 = u² − 2gH.
H = u² ÷ (2g) = 1600 ÷ 20.
= 80 m.

Why not the others:
- **C:** Forgot the 2: H = u² ÷ (2g).
- **B:** 4 s is the time to the top, not the height.
- **A:** The average speed on the way up is u/2, but height = (u/2) × time = u² ÷ (2g).

> Thrown up at u: time to the top u/g, highest point u²/(2g), total time 2u/g.$q$, 4, $q$csca-prep · P1.3.t022$q$);
select pg_temp.addq('csca_phy', 1, 3, $q$A ball is thrown straight up at 30 m/s and caught again at the same height. How long is it in the air? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "3 s"}, {"key": "b", "text": "45 s"}, {"key": "c", "text": "6 s"}, {"key": "d", "text": "12 s"}]$q$, 'c', $q$Time up: u ÷ g = 30 ÷ 10 = 3 s.
It takes as long to come back down.
Total = 2 × 3 = 6 s.

Why not the others:
- **A:** That is only the time UP; coming down takes as long again.
- **B:** 45 m is the height, not a time.
- **D:** Up and down: 2 × u ÷ g.

> Thrown up at u: time to the top u/g, highest point u²/(2g), total time 2u/g.$q$, 4, $q$csca-prep · P1.3.t022$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph is a straight line from 7 m/s at t = 0 to 19 m/s at t = 3 s. What is the acceleration?$q$, $q$[{"key": "a", "text": "36 m/s²"}, {"key": "b", "text": "4 m/s²"}, {"key": "c", "text": "$\\frac{19}{3}$ m/s²"}, {"key": "d", "text": "39 m/s²"}]$q$, 'b', $q$Acceleration = slope of the v–t line.
Slope = (19 − 7) / 3.
a = 4 m/s².

Why not the others:
- **C:** Slope = CHANGE in velocity ÷ time: (v − u)/t, not v/t.
- **A:** Slope = rise ÷ run: divide by the time.
- **D:** That is the AREA (displacement), not the slope.

> On a v–t graph: slope = acceleration, area = displacement.$q$, 1, $q$csca-prep · P1.4.t001$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph is a horizontal line at 10 m/s from t = 0 to t = 6 s. How far does the object travel?$q$, $q$[{"key": "a", "text": "30 m"}, {"key": "b", "text": "0 m"}, {"key": "c", "text": "$\\frac{5}{3}$ m"}, {"key": "d", "text": "60 m"}]$q$, 'd', $q$Distance = area under the v–t line.
Flat line → rectangle: height 10 m/s × width 6 s.
s = 60 m.

Why not the others:
- **C:** Area = height × width: multiply, do not divide.
- **A:** A horizontal line makes a RECTANGLE, not a triangle: no ½.
- **B:** A flat v–t line means a constant VELOCITY (it is moving), not standing still. (A flat x–t line means standing still.)

> On a v–t graph: slope = acceleration, area = displacement.$q$, 1, $q$csca-prep · P1.4.t001$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$On an x–t graph a straight line passes through x = 28 m at t = 4 s and x = 36 m at t = 8 s. What is the velocity?$q$, $q$[{"key": "a", "text": "8 m/s"}, {"key": "b", "text": "4.5 m/s"}, {"key": "c", "text": "1 m/s"}, {"key": "d", "text": "2 m/s"}]$q$, 'd', $q$Velocity = slope = Δx ÷ Δt.
Δx = 36 − 28 = 8 m; Δt = 8 − 4 = 4 s.
v = 8 ÷ 4 = 2 m/s.

Why not the others:
- **B:** Use the CHANGES: (x₂ − x₁) ÷ (t₂ − t₁), not one point’s x ÷ t.
- **C:** The time interval is 8 − 4 = 4 s, not 8 s.
- **A:** That is the displacement; divide by the time interval.

> A straight x–t line means constant velocity = its slope = Δx/Δt between ANY two points. A line going down has a negative slope: the object moves back.$q$, 1, $q$csca-prep · P1.4.t003$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$On an x–t graph a straight line goes DOWN from x = 6 m at t = 0 to x = 0 m at t = 2 s. What is the velocity?$q$, $q$[{"key": "a", "text": "−6 m/s"}, {"key": "b", "text": "−1.5 m/s"}, {"key": "c", "text": "3 m/s"}, {"key": "d", "text": "−3 m/s"}]$q$, 'd', $q$Velocity = slope = (final − start) ÷ time.
= (0 − 6) ÷ 2 = −6 ÷ 2.
v = −3 m/s (the minus means it moves back).

Why not the others:
- **C:** The line goes DOWN: x decreases, so the velocity is negative (moving back towards x = 0).

> A straight x–t line means constant velocity = its slope = Δx/Δt between ANY two points. A line going down has a negative slope: the object moves back.$q$, 1, $q$csca-prep · P1.4.t003$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$The position–time (x–t) graph of a trolley is a straight line from x = 3 m at t = 0 to x = 15 m at t = 4 s. What is its velocity?$q$, $q$[{"key": "a", "text": "3.75 m/s"}, {"key": "b", "text": "4.5 m/s"}, {"key": "c", "text": "3 m/s"}, {"key": "d", "text": "48 m/s"}]$q$, 'c', $q$Velocity = slope of the x–t line = rise ÷ run.
Rise = 15 − 3 = 12 m; run = 4 s.
v = 12 ÷ 4 = 3 m/s.

Why not the others:
- **A:** You read the end position, not the CHANGE in position (rise = 15 − 3).
- **D:** Slope = rise ÷ run, not rise × run.
- **B:** The rise is the DIFFERENCE of the two positions.

> The slope of an x–t graph is the velocity.$q$, 1, $q$csca-prep · P1.4.t006$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$An x–t graph is a straight line that starts at x = 4 m and has a slope of 1 m/s. What position does it show at t = 5 s?$q$, $q$[{"key": "a", "text": "18 m"}, {"key": "b", "text": "9 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "5 m"}]$q$, 'b', $q$A straight x–t line: x = x₀ + vt.
x = 4 + 1 × 5.
x = 9 m.

Why not the others:
- **D:** You forgot the starting position 4 m.
- **C:** Multiply only the slope by the time, then add the start.

> The slope of an x–t graph is the velocity.$q$, 1, $q$csca-prep · P1.4.t006$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph is a straight line from 3 m/s at t = 0 to 19 m/s at t = 2 s. How far does the object travel in this time? (Distance = area under the v–t line.)$q$, $q$[{"key": "a", "text": "22 m"}, {"key": "b", "text": "8 m"}, {"key": "c", "text": "16 m"}, {"key": "d", "text": "38 m"}]$q$, 'a', $q$The region under the line is a trapezium with parallel sides 3 and 19 and width 2.
Area = (a + b)/2 × h = (3 + 19)/2 × 2.
s = 22 m.

Why not the others:
- **D:** That is the rectangle up to the TOP speed; the region under the line is a trapezium.
- **C:** That is only the triangle on top; add the rectangle 3 × 2 underneath.
- **B:** That is the slope (the acceleration), not the area.

> Area under a v–t graph = distance. Triangle: ½ × base × height; trapezium: (a + b)/2 × width.$q$, 1, $q$csca-prep · P1.4.t007$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph rises in a straight line from 0 to 5 m/s in 4 s. What distance has been travelled?$q$, $q$[{"key": "a", "text": "10 m"}, {"key": "b", "text": "5 m"}, {"key": "c", "text": "1.25 m"}, {"key": "d", "text": "20 m"}]$q$, 'a', $q$From rest, the region under the line is a triangle.
Area = ½ × base × height = ½ × 4 × 5.
s = 10 m.

Why not the others:
- **D:** The region is a triangle: ½ × base × height.
- **C:** That is the slope (the acceleration).
- **B:** That is the height of the graph (a speed), not an area.

> Area under a v–t graph = distance. Triangle: ½ × base × height; trapezium: (a + b)/2 × width.$q$, 1, $q$csca-prep · P1.4.t007$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$On an x–t graph, a horizontal straight line means the object is:$q$, $q$[{"key": "a", "text": "moving at constant velocity"}, {"key": "b", "text": "at rest"}, {"key": "c", "text": "accelerating"}, {"key": "d", "text": "moving backwards"}]$q$, 'b', $q$Flat x–t line: position doesn't change.
Slope = velocity = 0.
So the object is at rest.

Why not the others:
- **A:** Constant velocity is a SLOPING straight line on an x–t graph.
- **C:** Acceleration would curve the x–t graph.
- **D:** Moving backwards is a line sloping DOWN.$q$, 4, $q$csca-prep · P1.4.q001$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$On a v–t graph, a horizontal line above the time axis means the object:$q$, $q$[{"key": "a", "text": "is slowing down"}, {"key": "b", "text": "is at rest"}, {"key": "c", "text": "moves at constant velocity"}, {"key": "d", "text": "has constant acceleration"}]$q$, 'c', $q$The velocity value doesn't change.
Slope = acceleration = 0.
Constant velocity — not at rest!

Why not the others:
- **B:** At rest would be the line v = 0 (on the axis).
- **D:** Constant (non-zero) acceleration is a SLOPING v–t line.
- **A:** Slowing down would slope towards the axis.$q$, 4, $q$csca-prep · P1.4.q002$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$The x–t graph of an object is a curve that gets steeper and steeper. The object is:$q$, $q$[{"key": "a", "text": "at rest"}, {"key": "b", "text": "slowing down"}, {"key": "c", "text": "speeding up"}, {"key": "d", "text": "moving at constant speed"}]$q$, 'c', $q$Slope of x–t = velocity.
Steeper and steeper → velocity increasing.
So it is accelerating (speeding up).

Why not the others:
- **B:** Slowing down makes the x–t curve flatten out.
- **D:** Constant speed gives a STRAIGHT x–t line.
- **A:** At rest is a flat x–t line.$q$, 4, $q$csca-prep · P1.4.q003$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t line crosses the time axis from positive to negative. At that moment the object:$q$, $q$[{"key": "a", "text": "has zero acceleration"}, {"key": "b", "text": "stops and stays at rest"}, {"key": "c", "text": "returns to its starting point"}, {"key": "d", "text": "stops for an instant and then moves the opposite way"}]$q$, 'd', $q$v changes sign → the direction of motion reverses.
At the crossing v = 0 for an instant.
The acceleration (slope) doesn't change there.

Why not the others:
- **B:** The line keeps going below the axis, so it moves again (backwards).
- **C:** It only returns to the start when the areas above and below are equal.
- **A:** The slope (acceleration) is the same as before; only v is 0.$q$, 4, $q$csca-prep · P1.4.q004$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$The area between a v–t graph and the time axis represents:$q$, $q$[{"key": "a", "text": "velocity"}, {"key": "b", "text": "acceleration"}, {"key": "c", "text": "force"}, {"key": "d", "text": "displacement"}]$q$, 'd', $q$Area = velocity × time.
Velocity × time = displacement.
Area below the axis counts as negative displacement.

Why not the others:
- **B:** Acceleration is the slope of the v–t graph.
- **A:** Velocity is read from the height of the line.
- **C:** A v–t graph alone doesn't give force.$q$, 4, $q$csca-prep · P1.4.q005$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$Two objects' x–t graphs are straight lines; A's line is steeper than B's. Then:$q$, $q$[{"key": "a", "text": "A has travelled farther than B"}, {"key": "b", "text": "A has a larger acceleration than B"}, {"key": "c", "text": "A moves faster than B"}, {"key": "d", "text": "A started earlier than B"}]$q$, 'c', $q$Slope of x–t = velocity.
Steeper = larger velocity.
Straight lines → constant velocities, no acceleration.

Why not the others:
- **B:** Straight x–t lines mean zero acceleration for both.
- **A:** Distance depends on where the lines start and end, not just steepness.
- **D:** The start time is where the line begins, not its slope.$q$, 4, $q$csca-prep · P1.4.q006$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$Which statement about motion graphs is correct?$q$, $q$[{"key": "a", "text": "A v–t line crossing the axis means the object has returned to its start."}, {"key": "b", "text": "A curved x–t graph means constant velocity."}, {"key": "c", "text": "The slope of an x–t graph is the velocity."}, {"key": "d", "text": "The slope of a v–t graph is the displacement."}]$q$, 'c', $q$- **A** (false): It only means it turned round.
- **B** (false): Constant velocity is a straight x–t line.
- **C** (true): Δx/Δt.
- **D** (false): It is the acceleration.$q$, 4, $q$csca-prep · P1.4.sp001$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$Which statement about motion graphs is incorrect?$q$, $q$[{"key": "a", "text": "A horizontal v–t line above the axis means constant velocity."}, {"key": "b", "text": "A horizontal v–t line means the object is at rest."}, {"key": "c", "text": "The slope of a v–t graph is the acceleration."}, {"key": "d", "text": "The area under a v–t graph is the displacement."}]$q$, 'b', $q$- **A** (true): Zero slope, non-zero value.
- **B** (false): It means constant velocity (rest only if it lies on v = 0).
- **C** (true): Δv/Δt.
- **D** (true): v × t.$q$, 4, $q$csca-prep · P1.4.sp001$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph is a straight line from +6 m/s at t = 0 to −6 m/s at t = 6 s. Which statement is correct?$q$, $q$[{"key": "a", "text": "The acceleration is zero at t = 3 s."}, {"key": "b", "text": "It travels a distance of 18 m."}, {"key": "c", "text": "It ends 9 m from where it started."}, {"key": "d", "text": "The acceleration changes sign at t = 3 s."}]$q$, 'b', $q$- **A** (false): Only the velocity is zero; a = −2 m/s².
- **B** (true): 9 + 9.
- **C** (false): It ends exactly at the start.
- **D** (false): The slope is constant.$q$, 4, $q$csca-prep · P1.4.sp002$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph is a straight line from +6 m/s at t = 0 to −6 m/s at t = 6 s. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "It travels 36 m."}, {"key": "b", "text": "Its displacement after 6 s is 0."}, {"key": "c", "text": "The object turns round at t = 3 s."}, {"key": "d", "text": "The acceleration is −2 m/s² the whole time."}]$q$, 'a', $q$- **A** (false): Two triangles: ½ × 3 × 6 each = 18 m total.
- **B** (true): +9 m − 9 m.
- **C** (true): v = 0 there.
- **D** (true): (−6 − 6)/6.$q$, 4, $q$csca-prep · P1.4.sp002$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A toy car’s x–t graph is a straight line from x = 0 at t = 0 to x = 12 m at t = 2 s, and then flat (horizontal) until t = 3 s. What is its speed from 0 to 2 s?$q$, $q$[{"key": "a", "text": "12 m/s"}, {"key": "b", "text": "0 m/s"}, {"key": "c", "text": "6 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'c', $q$Speed = slope of the x–t line.
From 0 to 2 s: 12 m ÷ 2 s.
= 6 m/s.

Why not the others:
- **D:** 4 m/s is the average over all 3 s; from 0 to 2 s the line is steeper.
- **A:** 12 m is the distance, not the speed.
- **B:** The flat part (speed 0) comes later; the first part slopes up.

> On an x–t graph the slope is the speed; a flat line means standing still.$q$, 4, $q$csca-prep · P1.4.t014$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A toy car’s x–t graph is a straight line from x = 0 at t = 0 to x = 6 m at t = 4 s, and then flat (horizontal) until t = 6 s. What is its average speed over the whole 6 s?$q$, $q$[{"key": "a", "text": "1.5 m/s"}, {"key": "b", "text": "1 m/s"}, {"key": "c", "text": "0.75 m/s"}, {"key": "d", "text": "0 m/s"}]$q$, 'b', $q$Average speed = total distance ÷ total time.
Distance 6 m (it stays put on the flat part), time 6 s.
6 ÷ 6 = 1 m/s.

Why not the others:
- **A:** That is only the first part; over 6 s the distance is still 6 m.
- **D:** It is at rest on the flat part, but the average over the whole time is not 0.
- **C:** Do not average the two speeds; use total distance ÷ total time.

> On an x–t graph the slope is the speed; a flat line means standing still.$q$, 4, $q$csca-prep · P1.4.t014$q$);
select pg_temp.addq('csca_phy', 1, 4, $q$A v–t graph rises in a straight line from 0 to 6 m/s in 4 s, then stays at 6 m/s for another 2 s. What is the total displacement?$q$, $q$[{"key": "a", "text": "24 m"}, {"key": "b", "text": "12 m"}, {"key": "c", "text": "36 m"}, {"key": "d", "text": "18 m"}]$q$, 'a', $q$Displacement = area under the v–t graph.
Triangle ½ × 4 × 6 = 12 m; rectangle 6 × 2 = 12 m.
Total = 24 m.

Why not the others:
- **C:** The first part is a triangle: ½ × 4 × 6.
- **B:** Add the rectangle as well: 6 × 2.
- **D:** Only the first part is a triangle; the second part is a rectangle.

> Displacement = area under the v–t graph: triangles (½ × base × height) and rectangles.$q$, 4, $q$csca-prep · P1.4.t015$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 5 m/s from a cliff top 5 m above the ground. Taking g = 10 m/s², how long is it in the air?$q$, $q$[{"key": "a", "text": "$\\frac{\\sqrt{2}}{2}$ s"}, {"key": "b", "text": "1 s"}, {"key": "c", "text": "2 s"}, {"key": "d", "text": "$\\sqrt{10}$ s"}]$q$, 'b', $q$Vertically it starts with v_y = 0 and falls freely: h = ½gt².
t = √(2 × 5 / 10).
t = 1 s (the same as if it were simply dropped).

Why not the others:
- **A:** You forgot the 2: h = ½gt² → t = √(2h/g).
- **D:** You forgot to divide by g: t = √(2h/g).

> Horizontal and vertical motions are independent; the height alone sets the time, the horizontal speed then sets the distance.$q$, 1, $q$csca-prep · P1.5.t001$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 5 m/s from a cliff top 5 m above the ground. Taking g = 10 m/s², how far from the launch point (horizontally) does it land?$q$, $q$[{"key": "a", "text": "1 m"}, {"key": "b", "text": "$\\frac{5\\sqrt{2}}{2}$ m"}, {"key": "c", "text": "10 m"}, {"key": "d", "text": "5 m"}]$q$, 'd', $q$Fall time: t = √(2h/g) = √(2 × 5/10) = 1 s.
Horizontally the speed stays 5 m/s.
x = 5 × 1 = 5 m.

Why not the others:
- **B:** Fall time is √(2h/g) — you forgot the 2.
- **A:** That is the TIME in the air (s). Multiply by the horizontal speed for the distance.

> Horizontal and vertical motions are independent; the height alone sets the time, the horizontal speed then sets the distance.$q$, 1, $q$csca-prep · P1.5.t001$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A water jet is sprayed at 30 m/s at 37° above the horizontal (sin 37° = 0.6, cos 37° = 0.8, g = 10 m/s²). What is the horizontal component of its velocity?$q$, $q$[{"key": "a", "text": "18 m/s"}, {"key": "b", "text": "24 m/s"}, {"key": "c", "text": "30 m/s"}, {"key": "d", "text": "42 m/s"}]$q$, 'b', $q$The horizontal side is next to the 37° angle → cos.
v_x = v₀ cos 37° = 30 × cos 37°.
v_x = 24 m/s.

Why not the others:
- **A:** You swapped sin and cos: the side NEXT to the angle (horizontal) uses cos.
- **C:** That is the whole speed; the component is smaller.
- **D:** Components are not added together.

> Split a launch velocity into v₀cos θ (horizontal) and v₀sin θ (vertical); sin 37° = cos 53° = 0.6.$q$, 1, $q$csca-prep · P1.5.t006$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A javelin is thrown at 20 m/s at 37° above the horizontal (sin 37° = 0.6, cos 37° = 0.8, g = 10 m/s²). What is the vertical component of its velocity at the start?$q$, $q$[{"key": "a", "text": "16 m/s"}, {"key": "b", "text": "28 m/s"}, {"key": "c", "text": "20 m/s"}, {"key": "d", "text": "12 m/s"}]$q$, 'd', $q$The vertical side is opposite the 37° angle → sin.
v_y = v₀ sin 37° = 20 × sin 37°.
v_y = 12 m/s.

Why not the others:
- **A:** You swapped sin and cos: the side OPPOSITE the angle (vertical) uses sin.
- **C:** That is the whole speed; the component is smaller.
- **B:** Components are not added together.

> Split a launch velocity into v₀cos θ (horizontal) and v₀sin θ (vertical); sin 37° = cos 53° = 0.6.$q$, 1, $q$csca-prep · P1.5.t006$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A golf ball is hit from level ground at 50 m/s at 53° above the horizontal (sin 37° = 0.6, cos 37° = 0.8, g = 10 m/s²). How long is it in the air?$q$, $q$[{"key": "a", "text": "8 s"}, {"key": "b", "text": "4 s"}, {"key": "c", "text": "10 s"}, {"key": "d", "text": "80 s"}]$q$, 'a', $q$Vertical part: v_y = 50 × sin 53° = 40 m/s.
Up and down take the same time: T = 2v_y/g = 2 × 40 ÷ 10.
T = 8 s.

Why not the others:
- **B:** That is only the time to the TOP; the flight is up and back down.
- **C:** Use the vertical part v₀ sin θ = 40 m/s, not the whole speed.
- **D:** That is the maximum height in metres.

> Time of flight comes from the vertical part, the range from horizontal speed × that time.$q$, 1, $q$csca-prep · P1.5.t007$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A golf ball is hit at 25 m/s at 53° above the horizontal (sin 37° = 0.6, cos 37° = 0.8, g = 10 m/s²). What is its maximum height?$q$, $q$[{"key": "a", "text": "31.25 m"}, {"key": "b", "text": "40 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "4 m"}]$q$, 'c', $q$Vertical part: v_y = 25 × sin 53° = 20 m/s.
H = v_y² ÷ (2g) = 400 ÷ 20.
H = 20 m.

Why not the others:
- **A:** Only the VERTICAL part 20 m/s carries it upwards.
- **B:** You forgot the 2: H = v_y²/(2g).
- **D:** That is the time of flight in seconds.

> Time of flight comes from the vertical part, the range from horizontal speed × that time.$q$, 1, $q$csca-prep · P1.5.t007$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A golf ball is hit from level ground at 25 m/s at 53° above the horizontal (sin 37° = 0.6, cos 37° = 0.8, g = 10 m/s²). How far away does it land?$q$, $q$[{"key": "a", "text": "30 m"}, {"key": "b", "text": "62.5 m"}, {"key": "c", "text": "100 m"}, {"key": "d", "text": "60 m"}]$q$, 'd', $q$Time of flight T = 2 × 20 ÷ 10 = 4 s.
Horizontal speed stays v_x = 25 × cos 53° = 15 m/s.
R = v_x × T = 15 × 4 = 60 m.

Why not the others:
- **A:** That is half the range: you used the time to the top instead of the whole flight time.
- **C:** Use the HORIZONTAL speed 15 m/s for the sideways distance.
- **B:** v₀²/g is the range at 45° only.

> Time of flight comes from the vertical part, the range from horizontal speed × that time.$q$, 1, $q$csca-prep · P1.5.t007$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$From the same height, ball A is dropped and ball B is thrown horizontally at the same moment. Ignoring air resistance:$q$, $q$[{"key": "a", "text": "B lands first"}, {"key": "b", "text": "it depends on how fast B is thrown"}, {"key": "c", "text": "they land at the same time"}, {"key": "d", "text": "A lands first"}]$q$, 'c', $q$Vertical and horizontal motions are independent.
Both have v_y = 0 at the start and a = g down.
So they fall the height in the same time t = √(2h/g).

Why not the others:
- **D:** Both start with zero vertical velocity and fall with the same g.
- **A:** B's sideways motion doesn't slow its fall.
- **B:** The horizontal speed changes WHERE B lands, not WHEN.$q$, 4, $q$csca-prep · P1.5.q001$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$At the highest point of a projectile launched at 45°, its velocity is:$q$, $q$[{"key": "a", "text": "vertical and downward"}, {"key": "b", "text": "zero"}, {"key": "c", "text": "horizontal and not zero"}, {"key": "d", "text": "pointing upward at 45°"}]$q$, 'c', $q$vₓ = v₀ cos θ never changes.
v_y drops to 0 at the top.
So the velocity at the top is purely horizontal.

Why not the others:
- **B:** Only the vertical part is zero; the horizontal part v₀ cos θ remains.
- **A:** At the top v_y = 0, so there is no vertical part.
- **D:** The upward part has gone to zero.$q$, 4, $q$csca-prep · P1.5.q002$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$During a projectile's flight (no air resistance), its horizontal velocity:$q$, $q$[{"key": "a", "text": "becomes zero at the top"}, {"key": "b", "text": "increases"}, {"key": "c", "text": "stays constant"}, {"key": "d", "text": "decreases"}]$q$, 'c', $q$The only force is gravity, which is vertical.
So the horizontal acceleration is zero.
vₓ stays the same for the whole flight.

Why not the others:
- **B:** No horizontal force acts, so nothing speeds it up sideways.
- **D:** Without air resistance nothing slows it sideways.
- **A:** That is the VERTICAL part.$q$, 4, $q$csca-prep · P1.5.q003$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$On level ground, which launch angle gives the greatest range (same launch speed)?$q$, $q$[{"key": "a", "text": "45°"}, {"key": "b", "text": "60°"}, {"key": "c", "text": "30°"}, {"key": "d", "text": "90°"}]$q$, 'a', $q$R = v₀² sin 2θ / g.
sin 2θ is biggest (= 1) when 2θ = 90°.
So θ = 45°.

Why not the others:
- **C:** At 30°, sin 2θ = sin 60° ≈ 0.87 < 1.
- **B:** At 60°, sin 120° ≈ 0.87 — same as 30°.
- **D:** Straight up: range zero.$q$, 4, $q$csca-prep · P1.5.q004$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$Two balls are kicked from level ground at the same speed, one at 30° and one at 60°. Compared with the 30° ball, the 60° ball:$q$, $q$[{"key": "a", "text": "lands at the same distance and at the same time"}, {"key": "b", "text": "lands at the same distance but flies higher and longer"}, {"key": "c", "text": "lands closer and lower"}, {"key": "d", "text": "lands twice as far"}]$q$, 'b', $q$R ∝ sin 2θ: sin 60° = sin 120°.
Complementary angles give equal ranges.
The steeper launch goes higher and takes longer.

Why not the others:
- **D:** sin 60° = sin 120°, so the ranges are equal.
- **A:** The 60° ball has a bigger vertical speed, so it stays up longer.
- **C:** Equal range; higher, not lower.$q$, 4, $q$csca-prep · P1.5.q005$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$Ignoring air resistance, the path of a projectile is:$q$, $q$[{"key": "a", "text": "a parabola"}, {"key": "b", "text": "a straight line"}, {"key": "c", "text": "a circle"}, {"key": "d", "text": "a hyperbola"}]$q$, 'a', $q$x = vₓt (linear in t).
y = v_y t − ½gt² (quadratic in t).
Eliminating t gives y as a quadratic in x: a parabola.

Why not the others:
- **B:** Gravity bends the path downward.
- **C:** A circle needs a force towards a centre; gravity always points down.
- **D:** x grows linearly while y has a t² term: y is a quadratic in x.$q$, 4, $q$csca-prep · P1.5.q006$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 10 m/s from a height of 20 m (g = 10 m/s²). Which statement is correct?$q$, $q$[{"key": "a", "text": "Its horizontal speed decreases during the fall."}, {"key": "b", "text": "Throwing it faster would make it land sooner."}, {"key": "c", "text": "Its impact speed is 10√5 m/s."}, {"key": "d", "text": "Its impact speed is 30 m/s."}]$q$, 'c', $q$- **A** (false): It stays 10 m/s.
- **B** (false): The time depends only on the height.
- **C** (true): √(10² + 20²) = √500.
- **D** (false): Use Pythagoras, not 10 + 20.$q$, 4, $q$csca-prep · P1.5.sp001$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 10 m/s from a height of 20 m (g = 10 m/s²). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "It is in the air for 2 s."}, {"key": "b", "text": "It lands 20 m from the foot of the launch point."}, {"key": "c", "text": "Its vertical speed at impact is 20 m/s."}, {"key": "d", "text": "Throwing it faster would make it land sooner."}]$q$, 'd', $q$- **A** (true): 20 = 5t².
- **B** (true): 10 × 2.
- **C** (true): gt = 10 × 2.
- **D** (false): The time depends only on the height.$q$, 4, $q$csca-prep · P1.5.sp001$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is kicked from level ground at 20 m/s at 30° above the horizontal (g = 10 m/s²). Which statement is correct?$q$, $q$[{"key": "a", "text": "Its acceleration at the top is zero."}, {"key": "b", "text": "Its speed at the top is 10√3 m/s."}, {"key": "c", "text": "Kicking it at 45° would make it land closer."}, {"key": "d", "text": "It is in the air for 1 s."}]$q$, 'b', $q$- **A** (false): g = 10 m/s² down throughout.
- **B** (true): Only vₓ = 20 cos 30° remains.
- **C** (false): 45° gives the greatest range.
- **D** (false): 1 s is only the time to the top.$q$, 4, $q$csca-prep · P1.5.sp002$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is kicked from level ground at 20 m/s at 30° above the horizontal (g = 10 m/s²). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "Its speed at the top is 10√3 m/s."}, {"key": "b", "text": "Its initial vertical speed is 10 m/s."}, {"key": "c", "text": "Its maximum height is 5 m."}, {"key": "d", "text": "Kicking it at 45° would make it land closer."}]$q$, 'd', $q$- **A** (true): Only vₓ = 20 cos 30° remains.
- **B** (true): 20 sin 30°.
- **C** (true): 10² / 20.
- **D** (false): 45° gives the greatest range.$q$, 4, $q$csca-prep · P1.5.sp002$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$At one moment a stone flying through the air is moving 8 m/s sideways and 6 m/s downward. How fast is it moving?$q$, $q$[{"key": "a", "text": "14 m/s"}, {"key": "b", "text": "100 m/s"}, {"key": "c", "text": "6 m/s"}, {"key": "d", "text": "10 m/s"}]$q$, 'd', $q$The two parts are at right angles, so v = √(v_x² + v_y²).
v_x² + v_y² = 64 + 36 = 100.
v = √100 = 10 m/s.

Why not the others:
- **A:** Speeds at right angles do not add: v = √(v_x² + v_y²).
- **B:** That is v²; take the square root.
- **C:** That is only the downward part; the sideways 8 m/s counts too.

> Sideways speed stays the same; downward speed grows as v_y = gt. The speed is √(v_x² + v_y²).$q$, 1, $q$csca-prep · P1.5.t020$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A stone is thrown horizontally from the top of a high cliff. How fast is it moving DOWNWARD 0.6 s later? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "6 m/s"}, {"key": "b", "text": "$\\frac{50}{3}$ m/s"}, {"key": "c", "text": "3.6 m/s"}, {"key": "d", "text": "1.8 m/s"}]$q$, 'a', $q$The sideways motion does not change the fall: downwards it falls freely from rest.
v_y = gt.
v_y = 10 × 0.6 = 6 m/s.

Why not the others:
- **D:** That is how far it has fallen (½gt²), not its downward speed.
- **B:** v_y = g × t: multiply.
- **C:** v_y = gt, not gt².

> Sideways speed stays the same; downward speed grows as v_y = gt. The speed is √(v_x² + v_y²).$q$, 1, $q$csca-prep · P1.5.t020$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 40 m/s from a height of 45 m. How fast is it moving just before it lands? (g = 10 m/s², no air resistance)$q$, $q$[{"key": "a", "text": "70 m/s"}, {"key": "b", "text": "50 m/s"}, {"key": "c", "text": "80 m/s"}, {"key": "d", "text": "30 m/s"}]$q$, 'b', $q$Falling 45 m: v_y² = 2gh = 900, so v_y = 30 m/s.
The sideways speed stays 40 m/s.
v = √(40² + 30²) = 50 m/s.

Why not the others:
- **A:** Speeds at right angles do not add: v = √(v₀² + v_y²).
- **D:** 30 m/s is only the downward part.
- **C:** Work out the downward speed from the height: v_y² = 2gh.

> A horizontal throw keeps its sideways speed; the downward speed comes from the height. Combine them with Pythagoras.$q$, 4, $q$csca-prep · P1.5.t021$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 20 m/s from a height of 5 m. How far from the point below the launch does it land? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "5 m"}, {"key": "b", "text": "40 m"}, {"key": "c", "text": "20 m"}, {"key": "d", "text": "100 m"}]$q$, 'c', $q$Fall time: h = ½gt² → t = √(2 × 5 ÷ 10) = 1 s.
Sideways it moves at a steady 20 m/s.
x = 20 × 1 = 20 m.

Why not the others:
- **A:** 5 m is the height, not the horizontal distance.
- **D:** x = v₀t, with t = √(2h/g) = 1 s (not h).

> Horizontal throw: fall time t = √(2h/g) from the height alone; landing distance x = v₀t.$q$, 4, $q$csca-prep · P1.5.t022$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A ball is thrown horizontally at 8 m/s from a height of 80 m. How long does it take to land? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "0.8 s"}, {"key": "b", "text": "8 s"}, {"key": "c", "text": "16 s"}, {"key": "d", "text": "4 s"}]$q$, 'd', $q$Only the height sets the fall time.
h = ½gt² → t² = 2 × 80 ÷ 10 = 16.
t = 4 s.

Why not the others:
- **C:** t² = 2h/g: take the square root.
- **A:** The fall time depends only on the height, not on the throw speed.
- **B:** h = ½gt² → t = √(2h/g) = 4 s.

> Horizontal throw: fall time t = √(2h/g) from the height alone; landing distance x = v₀t.$q$, 4, $q$csca-prep · P1.5.t022$q$);
select pg_temp.addq('csca_phy', 1, 5, $q$A small block slides across a rough platform (μ = 0.5). It passes A at 6 m/s, slides 2 m to the edge B and flies off. The platform is 0.45 m high. How far from the foot of the platform does it land? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "1.2 m"}, {"key": "b", "text": "1.8 m"}, {"key": "c", "text": "4 m"}, {"key": "d", "text": "2.4 m"}]$q$, 'a', $q$On the platform friction gives a = μg = 5 m/s²: v² = 6² − 2 × 5 × 2 = 16, so v = 4 m/s at the edge.
Fall time: t = √(2 × 0.45 ÷ 10) = 0.3 s.
x = 4 × 0.3 = 1.2 m.

Why not the others:
- **B:** Friction slows it on the platform first: at the edge v² = v₀² − 2μgd, so v = 4 m/s.
- **C:** 4 m/s is the speed at the edge; multiply by the fall time 0.3 s.

> Two stages: friction slows the block on the platform (v² = u² − 2μgd), then it falls like a horizontal throw (x = vt).$q$, 4, $q$csca-prep · P1.5.t023$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Two forces, each of 6 N, act on an object at right angles to each other. What is the size of the resultant force?$q$, $q$[{"key": "a", "text": "72 N"}, {"key": "b", "text": "12 N"}, {"key": "c", "text": "$6\\sqrt{2}$ N"}, {"key": "d", "text": "6 N"}]$q$, 'c', $q$Perpendicular forces: R = √(F₁² + F₂²).
R = √(6² + 6²) = √(2 × 36).
R = $6\sqrt{2}$ N.

Why not the others:
- **B:** That is only true if both point the SAME way. At 90° use Pythagoras: √(F² + F²).
- **D:** Two forces together give more than one of them: √2 × 6 N.
- **A:** You forgot the square root: √(2 × 6²).

> Perpendicular forces combine with Pythagoras; in equilibrium the last force equals that resultant, pointing the opposite way.$q$, 1, $q$csca-prep · P1.6.t004$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$An object is in equilibrium under three forces. Two of them are 30 N due east and 40 N due north. What is the size of the third force?$q$, $q$[{"key": "a", "text": "50 N"}, {"key": "b", "text": "10 N"}, {"key": "c", "text": "0 N"}, {"key": "d", "text": "70 N"}]$q$, 'a', $q$In equilibrium the third force cancels the resultant of the other two.
Resultant of 30 N east and 40 N north = √(30² + 40²).
Third force = 50 N, pointing south-west.

Why not the others:
- **D:** The first two are perpendicular: their resultant is √(F₁² + F₂²), and the third must cancel it.
- **C:** Equilibrium means the NET force is zero — the third force must cancel the other two.
- **B:** Perpendicular forces combine with Pythagoras.

> Perpendicular forces combine with Pythagoras; in equilibrium the last force equals that resultant, pointing the opposite way.$q$, 1, $q$csca-prep · P1.6.t004$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$What is the weight of a 2 kg bag of rice on Earth? (g = 10 N/kg)$q$, $q$[{"key": "a", "text": "20 N"}, {"key": "b", "text": "0.2 N"}, {"key": "c", "text": "19.6 N"}, {"key": "d", "text": "2 N"}]$q$, 'a', $q$Weight = mass × g.
W = 2 × 10.
W = 20 N.

Why not the others:
- **D:** That is the mass in kg; weight is a force in newtons: W = mg.
- **B:** Multiply by g, do not divide.
- **C:** The question says g = 10 N/kg; use it.

> Mass (kg) is how much stuff; weight (N) is the pull of gravity on it: W = mg.$q$, 1, $q$csca-prep · P1.6.t006$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A bag of rice weighs 200 N on Earth (g = 10 N/kg). What is its mass?$q$, $q$[{"key": "a", "text": "20 kg"}, {"key": "b", "text": "200 kg"}, {"key": "c", "text": "0.05 kg"}, {"key": "d", "text": "2000 kg"}]$q$, 'a', $q$W = mg, so m = W ÷ g.
m = 200 ÷ 10.
m = 20 kg.

Why not the others:
- **B:** Weight (N) and mass (kg) are different: m = W/g.
- **D:** Divide by g, do not multiply.
- **C:** Upside down: m = W ÷ g.

> Mass (kg) is how much stuff; weight (N) is the pull of gravity on it: W = mg.$q$, 1, $q$csca-prep · P1.6.t006$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 5 kg box slides along a horizontal floor. The coefficient of friction is 0.1. What friction force acts on it? (g = 10 m/s²)$q$, $q$[{"key": "a", "text": "5 N"}, {"key": "b", "text": "0.5 N"}, {"key": "c", "text": "500 N"}, {"key": "d", "text": "50 N"}]$q$, 'a', $q$On a horizontal floor N = mg = 5 × 10 = 50 N.
Sliding friction f = μN = 0.1 × 50.
f = 5 N.

Why not the others:
- **B:** Friction uses the normal force N = mg = 50 N, not the mass.
- **D:** That is the normal force; multiply by μ.
- **C:** Multiply by μ, do not divide.

> Sliding friction f = μN; on a level floor N = mg.$q$, 1, $q$csca-prep · P1.6.t007$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A wooden block slides across a horizontal floor (coefficient of friction 0.3, g = 10 m/s²) and the friction force on it is 60 N. What is its mass?$q$, $q$[{"key": "a", "text": "200 kg"}, {"key": "b", "text": "6 kg"}, {"key": "c", "text": "1.8 kg"}, {"key": "d", "text": "20 kg"}]$q$, 'd', $q$Sliding friction f = μN with N = mg, so f = μmg.
m = f ÷ (μg) = 60 ÷ (0.3 × 10).
m = 20 kg.

Why not the others:
- **A:** You forgot g: friction = μ × N and N = mg, so m = f ÷ (μg).
- **B:** You forgot μ: friction is only μ × the normal force.
- **C:** Divide by μ, do not multiply: m = f ÷ (μg).

> Sliding friction f = μN; on a level floor N = mg.$q$, 1, $q$csca-prep · P1.6.t007$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Two people push a cart forwards, one with 10 N and one with 4 N. What is the resultant force?$q$, $q$[{"key": "a", "text": "6 N"}, {"key": "b", "text": "7 N"}, {"key": "c", "text": "40 N"}, {"key": "d", "text": "14 N"}]$q$, 'd', $q$Same direction → the forces add.
R = 10 + 4.
R = 14 N.

Why not the others:
- **A:** That is for opposite directions.
- **B:** Forces in the same direction add up; they are not averaged.
- **C:** Forces are added, never multiplied.

> Along one line: same direction → add, opposite → subtract. Any other angle gives a value in between.$q$, 1, $q$csca-prep · P1.6.t008$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$In a tug-of-war one team pulls with 5 N and the other with 4 N. What is the resultant force on the rope?$q$, $q$[{"key": "a", "text": "0.5 N"}, {"key": "b", "text": "0 N"}, {"key": "c", "text": "9 N"}, {"key": "d", "text": "1 N"}]$q$, 'd', $q$Opposite directions → subtract (the bigger one wins).
R = 5 − 4.
R = 1 N, in the direction of the 5 N force.

Why not the others:
- **C:** Opposite forces partly cancel: subtract.
- **A:** Do not halve the difference.
- **B:** They only cancel completely when they are equal.

> Along one line: same direction → add, opposite → subtract. Any other angle gives a value in between.$q$, 1, $q$csca-prep · P1.6.t008$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 9 N force pulls east and a 12 N force pulls north on the same object. Find the size of the resultant force.$q$, $q$[{"key": "a", "text": "15 N"}, {"key": "b", "text": "21 N"}, {"key": "c", "text": "3 N"}, {"key": "d", "text": "225 N"}]$q$, 'a', $q$At right angles → Pythagoras: R = √(F₁² + F₂²).
R = √(81 + 144) = √225.
R = 15 N.

Why not the others:
- **B:** Forces at right angles do not simply add (that is for the same direction).
- **D:** You forgot the square root.
- **C:** That is for opposite directions.

> Perpendicular forces combine like the sides of a right triangle: R = √(F₁² + F₂²).$q$, 1, $q$csca-prep · P1.6.t009$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Two forces at right angles have a resultant of 13 N. One of them is 5 N. What is the other?$q$, $q$[{"key": "a", "text": "8 N"}, {"key": "b", "text": "12 N"}, {"key": "c", "text": "24 N"}, {"key": "d", "text": "144 N"}]$q$, 'b', $q$R² = F₁² + F₂² → F₂² = R² − F₁².
F₂² = 169 − 25 = 144.
F₂ = 12 N.

Why not the others:
- **A:** Not a simple subtraction: use Pythagoras, F₂² = R² − F₁².
- **D:** You forgot the square root.

> Perpendicular forces combine like the sides of a right triangle: R = √(F₁² + F₂²).$q$, 1, $q$csca-prep · P1.6.t009$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 2 kg ball hangs on a light rope. A horizontal force holds it so that the rope makes 37° with the vertical (g = 10 m/s², tan 37° = 0.75, tan 53° = 4/3). What is the horizontal force?$q$, $q$[{"key": "a", "text": "12 N"}, {"key": "b", "text": "20 N"}, {"key": "c", "text": "15 N"}, {"key": "d", "text": "$\\frac{80}{3}$ N"}]$q$, 'c', $q$F6: the rope’s pull T has an upward part T cos θ and a sideways part T sin θ.
Up: T cos θ = mg = 20 N. Sideways: T sin θ = F. Divide: F = mg tan θ.
F = 20 × tan 37° = 15 N.

Why not the others:
- **A:** Use tan: F = mg tan θ (sin gives a different side of the triangle).
- **D:** Upside down: F = mg tan θ.
- **B:** That is the weight; the sideways force is mg tan θ.

> A slanted rope pulls both up and sideways: up part T cos θ, sideways part T sin θ.$q$, 1, $q$csca-prep · P1.6.t012$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 3 kg ball hangs on a light rope that is held aside so it makes 53° with the vertical (g = 10 m/s², cos 37° = 0.8, cos 53° = 0.6). What is the tension in the rope?$q$, $q$[{"key": "a", "text": "18 N"}, {"key": "b", "text": "37.5 N"}, {"key": "c", "text": "50 N"}, {"key": "d", "text": "30 N"}]$q$, 'c', $q$F6, up direction: T cos θ = mg.
T = mg ÷ cos 53° = 30 ÷ cos 53°.
T = 50 N.

Why not the others:
- **A:** The upward part of T balances mg: T cos θ = mg, so T = mg ÷ cos θ (bigger than mg).
- **D:** The rope is slanted, so it must pull harder than mg.
- **B:** θ is from the VERTICAL, so the upward part is T cos θ.

> A slanted rope pulls both up and sideways: up part T cos θ, sideways part T sin θ.$q$, 1, $q$csca-prep · P1.6.t012$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 5 kg block rests on a slope inclined at 53° to the horizontal (sin 37° = 0.6, cos 37° = 0.8; cos 30° = √3/2, cos 60° = ½; g = 10 m/s²). How hard does the slope push on it at right angles to the surface (the normal force)?$q$, $q$[{"key": "a", "text": "40 N"}, {"key": "b", "text": "50 N"}, {"key": "c", "text": "$\\frac{250}{3}$ N"}, {"key": "d", "text": "30 N"}]$q$, 'd', $q$Split the weight: along the slope mg sin θ, into the slope mg cos θ.
The slope pushes back with N = mg cos θ = 50 × cos 53°.
N = 30 N.

Why not the others:
- **A:** That is the part of the weight ALONG the slope. Into the slope it is mg cos θ.
- **B:** On a slope the surface takes only part of the weight: N = mg cos θ.
- **C:** Multiply by cos θ: N = mg cos θ is SMALLER than mg.

> Split a slanted force into two parts at right angles: next to the angle → cos, opposite → sin. On a slope the weight splits into mg sin θ (down the slope) and mg cos θ (into it, balanced by N).$q$, 1, $q$csca-prep · P1.6.t014$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A rope pulls a sledge with a force of 10 N at 53° above the horizontal (sin 37° = 0.6, cos 37° = 0.8; cos 30° = √3/2, cos 60° = ½). What is the horizontal part of the pull?$q$, $q$[{"key": "a", "text": "10 N"}, {"key": "b", "text": "8 N"}, {"key": "c", "text": "6 N"}, {"key": "d", "text": "$\\frac{50}{3}$ N"}]$q$, 'c', $q$Split the pull: horizontal F cos θ, vertical F sin θ.
Horizontal = 10 × cos 53°.
= 6 N.

Why not the others:
- **B:** The side NEXT to the angle (horizontal) uses cos θ; sin θ gives the upward part.
- **A:** Only part of a slanted pull acts horizontally: F cos θ.
- **D:** The part is smaller than the whole: multiply by cos θ.

> Split a slanted force into two parts at right angles: next to the angle → cos, opposite → sin. On a slope the weight splits into mg sin θ (down the slope) and mg cos θ (into it, balanced by N).$q$, 1, $q$csca-prep · P1.6.t014$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A box of equipment has a mass of 15 kg on Earth. What does it weigh on the Moon, where g = 1.6 N/kg?$q$, $q$[{"key": "a", "text": "150 N"}, {"key": "b", "text": "24 N"}, {"key": "c", "text": "$\\frac{75}{8}$ N"}, {"key": "d", "text": "15 N"}]$q$, 'b', $q$The mass stays 15 kg everywhere.
W = mg = 15 × 1.6.
W = 24 N.

Why not the others:
- **A:** That is its weight on EARTH (g = 10 N/kg).
- **C:** W = mg: multiply by g, do not divide.
- **D:** That is the MASS (kg), which stays the same. Weight = mg, in newtons.

> Mass stays the same everywhere; weight W = mg changes with g (the Moon’s g = 1.6 N/kg, about a sixth of Earth’s).$q$, 1, $q$csca-prep · P1.6.t017$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A rock weighs 32 N on the Moon (g = 1.6 N/kg). What does it weigh on Earth (g = 10 N/kg)?$q$, $q$[{"key": "a", "text": "32 N"}, {"key": "b", "text": "200 N"}, {"key": "c", "text": "51.2 N"}, {"key": "d", "text": "3.2 N"}]$q$, 'b', $q$Mass: m = W ÷ g = 32 ÷ 1.6 = 20 kg (the same everywhere).
On Earth: W = mg = 20 × 10.
W = 200 N.

Why not the others:
- **A:** Weight depends on g: on Earth the rock is heavier.
- **D:** First find the mass: m = 32 ÷ 1.6 = 20 kg; then multiply by 10.
- **C:** Divide by the Moon’s g to get the mass, then multiply by Earth’s g.

> Mass stays the same everywhere; weight W = mg changes with g (the Moon’s g = 1.6 N/kg, about a sixth of Earth’s).$q$, 1, $q$csca-prep · P1.6.t017$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Which statement about mass and weight is correct?$q$, $q$[{"key": "a", "text": "mass is a force that pulls objects down"}, {"key": "b", "text": "mass is measured in kg and doesn't change with place; weight is a force in N"}, {"key": "c", "text": "mass and weight are the same thing"}, {"key": "d", "text": "weight is measured in kg"}]$q$, 'b', $q$Mass (kg): amount of matter, same everywhere.
Weight (N) = mg, depends on g.
A 60 kg person weighs 600 N on Earth.

Why not the others:
- **C:** Weight = mg is a force; mass is the amount of matter.
- **D:** Weight is a force, measured in newtons.
- **A:** Mass doesn't pull — gravity acting on mass gives the weight.$q$, 4, $q$csca-prep · P1.6.q001$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A box is pushed with 10 N but does not move. The coefficient of static friction would allow up to 30 N. The friction force is:$q$, $q$[{"key": "a", "text": "30 N"}, {"key": "b", "text": "0 N"}, {"key": "c", "text": "10 N"}, {"key": "d", "text": "40 N"}]$q$, 'c', $q$At rest → net force zero.
So friction exactly balances the 10 N push.
Static friction adjusts itself up to its maximum μₛN.

Why not the others:
- **A:** 30 N is only the maximum; friction only needs to cancel the push.
- **B:** Without friction the 10 N push would make it accelerate.
- **D:** Friction doesn't add to the push; it opposes it.$q$, 4, $q$csca-prep · P1.6.q002$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$The friction force on a sliding box points:$q$, $q$[{"key": "a", "text": "straight up"}, {"key": "b", "text": "opposite to the direction of sliding"}, {"key": "c", "text": "in the direction of sliding"}, {"key": "d", "text": "straight down"}]$q$, 'b', $q$Friction acts along the surface.
It opposes the relative motion.
Box slides right → friction points left.

Why not the others:
- **C:** Friction opposes the sliding; it never pushes the box along.
- **D:** Down is the weight.
- **A:** Up is the normal force.$q$, 4, $q$csca-prep · P1.6.q003$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A graph of spring force F against extension x (within the elastic limit) is:$q$, $q$[{"key": "a", "text": "a horizontal line"}, {"key": "b", "text": "a straight line whose slope is 1/k"}, {"key": "c", "text": "a straight line through the origin; its slope is k"}, {"key": "d", "text": "a curve that gets steeper"}]$q$, 'c', $q$F = kx means F is proportional to x.
Proportional → straight line through (0, 0).
Slope = k (stiffer spring → steeper line).

Why not the others:
- **D:** F ∝ x gives a straight line, not a curve (until the elastic limit).
- **A:** The force grows with the extension.
- **B:** F = kx: slope F/x = k.$q$, 4, $q$csca-prep · P1.6.q004$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$An object is in equilibrium. Which must be true?$q$, $q$[{"key": "a", "text": "it is either at rest or moving at constant velocity"}, {"key": "b", "text": "it must be at rest"}, {"key": "c", "text": "no forces act on it"}, {"key": "d", "text": "it must be slowing down"}]$q$, 'a', $q$Equilibrium: ΣF = 0.
Then a = 0, so the velocity doesn't change.
Constant velocity includes v = 0 (at rest).

Why not the others:
- **B:** Constant velocity is also equilibrium (Newton's first law).
- **C:** Several forces can act as long as they cancel.
- **D:** Slowing down needs a net force.$q$, 4, $q$csca-prep · P1.6.q005$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A block rests on a slope of angle θ. Compared with its weight mg, the normal force on it is:$q$, $q$[{"key": "a", "text": "mg cos θ (smaller than mg)"}, {"key": "b", "text": "mg sin θ"}, {"key": "c", "text": "mg"}, {"key": "d", "text": "mg / cos θ (larger than mg)"}]$q$, 'a', $q$Split mg into along-slope (mg sin θ) and into-slope (mg cos θ).
N balances the into-slope part.
N = mg cos θ < mg.

Why not the others:
- **C:** Only on a flat surface does N = mg.
- **B:** mg sin θ is the component along the slope.
- **D:** N balances only the PERPENDICULAR part of the weight.$q$, 4, $q$csca-prep · P1.6.q006$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Which statement about forces is correct?$q$, $q$[{"key": "a", "text": "Two perpendicular forces of 3 N and 4 N give 7 N."}, {"key": "b", "text": "An object in equilibrium must be at rest."}, {"key": "c", "text": "Forces of 6 N and 8 N can have a resultant of 15 N."}, {"key": "d", "text": "Forces of 3 N and 4 N can have a resultant of 5 N."}]$q$, 'd', $q$- **A** (false): 5 N (Pythagoras).
- **B** (false): It may move at constant velocity.
- **C** (false): The maximum is 14 N.
- **D** (true): At 90°: √(9 + 16).$q$, 4, $q$csca-prep · P1.6.sp001$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Which statement about forces is incorrect?$q$, $q$[{"key": "a", "text": "A spring's force depends on its extension, not its total length."}, {"key": "b", "text": "The normal force on a slope equals the weight."}, {"key": "c", "text": "Forces of 6 N and 8 N can never have a resultant of 1 N."}, {"key": "d", "text": "An object moving at constant velocity has zero net force."}]$q$, 'b', $q$- **A** (true): F = kx.
- **B** (false): N = mg cos θ.
- **C** (true): Range is 2 N to 14 N.
- **D** (true): Newton's first law.$q$, 4, $q$csca-prep · P1.6.sp001$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 5 kg box on a floor has μ = 0.4 (g = 10 m/s²). Which statement is correct?$q$, $q$[{"key": "a", "text": "The normal force is 5 N."}, {"key": "b", "text": "Pushed with 30 N, the box slides and friction is 20 N."}, {"key": "c", "text": "The maximum friction is 2 N."}, {"key": "d", "text": "Pushed with 30 N, friction is 30 N."}]$q$, 'b', $q$- **A** (false): N = mg = 50 N.
- **B** (true): Sliding: μN.
- **C** (false): μmg = 0.4 × 5 × 10 = 20 N.
- **D** (false): Sliding friction is μN = 20 N; the box accelerates.$q$, 4, $q$csca-prep · P1.6.sp002$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 5 kg box on a floor has μ = 0.4 (g = 10 m/s²). Which statement is incorrect?$q$, $q$[{"key": "a", "text": "Pushed with 30 N, the box slides and friction is 20 N."}, {"key": "b", "text": "Pushed with 15 N, the box stays still and friction is 15 N."}, {"key": "c", "text": "The normal force is 5 N."}, {"key": "d", "text": "The largest friction force the floor can give is 20 N."}]$q$, 'c', $q$- **A** (true): Sliding: μN.
- **B** (true): 15 < 20, so static friction balances it.
- **C** (false): N = mg = 50 N.
- **D** (true): 0.4 × 50.$q$, 4, $q$csca-prep · P1.6.sp002$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A spring with spring constant 100 N/m is stretched by 0.2 m. What force is stretching it?$q$, $q$[{"key": "a", "text": "100 N"}, {"key": "b", "text": "500 N"}, {"key": "c", "text": "20 N"}, {"key": "d", "text": "10 N"}]$q$, 'c', $q$Hooke’s law: F = kx (x in metres).
k = 100 N/m, x = 0.2 m.
F = 100 × 0.2 = 20 N.

Why not the others:
- **B:** F = kx: multiply by the stretch, do not divide.
- **D:** No ½: F = kx. (½ belongs to the energy ½kx².)
- **A:** Multiply by the stretch, 0.2 m.

> Hooke’s law: the force is proportional to the stretch, F = kx (x in metres).$q$, 1, $q$csca-prep · P1.6.t024$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A force of 40 N stretches a spring by 0.2 m. What is its spring constant?$q$, $q$[{"key": "a", "text": "400 N/m"}, {"key": "b", "text": "200 N/m"}, {"key": "c", "text": "8 N/m"}, {"key": "d", "text": "40 N/m"}]$q$, 'b', $q$F = kx, so k = F ÷ x.
F = 40 N, x = 0.2 m.
k = 40 ÷ 0.2 = 200 N/m.

Why not the others:
- **C:** k = F ÷ x.
- **A:** No 2: k = F ÷ x.
- **D:** Divide by the stretch, 0.2 m.

> Hooke’s law: the force is proportional to the stretch, F = kx (x in metres).$q$, 1, $q$csca-prep · P1.6.t024$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A spring with k = 100 N/m is stretched from its natural length of 12 cm to 18 cm. What force is needed?$q$, $q$[{"key": "a", "text": "12 N"}, {"key": "b", "text": "600 N"}, {"key": "c", "text": "6 N"}, {"key": "d", "text": "18 N"}]$q$, 'c', $q$Extension x = 18 − 12 = 6 cm = 0.06 m.
F = kx = 100 × 0.06.
= 6 N.

Why not the others:
- **D:** Use the EXTENSION, 18 − 12 = 6 cm, not the whole length.
- **B:** Change cm to m first: 6 cm = 0.06 m.
- **A:** The natural length is not the stretch; x = 6 cm.

> Hooke’s law uses the EXTENSION (new length − natural length), in metres: F = kx.$q$, 4, $q$csca-prep · P1.6.t025$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A spring with k = 400 N/m and a natural length of 10 cm is pulled by a force of 16 N. How long is it now?$q$, $q$[{"key": "a", "text": "6 cm"}, {"key": "b", "text": "14 cm"}, {"key": "c", "text": "4 cm"}, {"key": "d", "text": "26 cm"}]$q$, 'b', $q$Stretch x = F ÷ k = 16 ÷ 400 = 0.04 m = 4 cm.
New length = natural length + stretch.
10 + 4 = 14 cm.

Why not the others:
- **C:** 4 cm is the stretch; add the natural length 10 cm.
- **A:** Pulling makes the spring LONGER.
- **D:** Work out the stretch first: x = F ÷ k = 0.04 m = 4 cm.

> Hooke’s law uses the EXTENSION (new length − natural length), in metres: F = kx.$q$, 4, $q$csca-prep · P1.6.t025$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 4 kg block rests on a rough horizontal floor (μ = 0.3, g = 10 m/s²). A horizontal pull of 5 N does not move it. What is the friction force on the block?$q$, $q$[{"key": "a", "text": "12 N"}, {"key": "b", "text": "40 N"}, {"key": "c", "text": "7 N"}, {"key": "d", "text": "5 N"}]$q$, 'd', $q$The most friction can give: μmg = 0.3 × 4 × 10 = 12 N.
The pull (5 N) is smaller, so the block stays at rest.
At rest the forces balance: friction = pull = 5 N.

Why not the others:
- **A:** μmg = 12 N is the MOST static friction can give; at rest friction just matches the pull.
- **B:** That is the weight; friction here equals the pull.
- **C:** Friction is not the "left over" grip: at rest it equals the pull.

> A block that does not move has static friction EQUAL to the pull (up to μmg). Only sliding friction is μmg.$q$, 4, $q$csca-prep · P1.6.t026$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 2 kg block rests on a rough horizontal floor (μ = 0.5, g = 10 m/s²). It is pulled horizontally with 5 N. What is the resultant (net) force on the block?$q$, $q$[{"key": "a", "text": "10 N"}, {"key": "b", "text": "1 N"}, {"key": "c", "text": "0 N"}, {"key": "d", "text": "5 N"}]$q$, 'c', $q$The most friction can give: μmg = 10 N, more than the pull (5 N).
So the block stays at rest and friction balances the pull.
Resultant force = 0 N.

Why not the others:
- **D:** 5 N is the pull; friction cancels it while the block stays at rest.
- **A:** μmg = 10 N is only the LARGEST friction possible.

> A block that does not move has static friction EQUAL to the pull (up to μmg). Only sliding friction is μmg.$q$, 4, $q$csca-prep · P1.6.t026$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Three forces of 2 N, 6 N and 12 N act on one object in any directions. What is the largest possible resultant?$q$, $q$[{"key": "a", "text": "4 N"}, {"key": "b", "text": "20 N"}, {"key": "c", "text": "40 N"}, {"key": "d", "text": "18 N"}]$q$, 'b', $q$The resultant is largest when all three point the same way.
Add them: 2 + 6 + 12.
= 20 N.

Why not the others:
- **A:** 4 N is the SMALLEST possible resultant.
- **D:** All three can point the same way: add all of them.
- **C:** The largest is just the sum, 20 N.

> Largest resultant = sum. Smallest = 0 if the biggest force is not more than the others together; otherwise biggest − others.$q$, 4, $q$csca-prep · P1.6.t027$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$Three forces of 5 N, 6 N and 12 N act on one object in any directions. What is the smallest possible resultant?$q$, $q$[{"key": "a", "text": "7 N"}, {"key": "b", "text": "23 N"}, {"key": "c", "text": "1 N"}, {"key": "d", "text": "6 N"}]$q$, 'c', $q$The biggest force is 12 N; the other two together can give anything up to 11 N.
If 12 ≤ 11, the three can form a closed triangle and cancel; otherwise the minimum is 12 − 11.
Smallest resultant = 1 N.

Why not the others:
- **B:** 23 N is the largest.
- **D:** Three forces can cancel more than two: 12 N can be balanced by 5 N and 6 N together.
- **A:** Not just biggest − smallest: if 5 + 6 can reach 12, the three close into a triangle and cancel completely.

> Largest resultant = sum. Smallest = 0 if the biggest force is not more than the others together; otherwise biggest − others.$q$, 4, $q$csca-prep · P1.6.t027$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 3 kg ball hangs on a light rope. A horizontal force holds it still with the rope at 30° to the vertical (g = 10 m/s²). How big is the horizontal force?$q$, $q$[{"key": "a", "text": "$10\\sqrt{3}$ N"}, {"key": "b", "text": "15 N"}, {"key": "c", "text": "$20\\sqrt{3}$ N"}, {"key": "d", "text": "30 N"}]$q$, 'a', $q$Vertical: T cos θ = mg. Horizontal: T sin θ = F.
Divide: F = mg tan 30° = 30 × tan 30°.
= $10\sqrt{3}$ N.

Why not the others:
- **B:** F = mg tan θ, not mg sin θ.
- **D:** The horizontal force is not the weight: F = mg tan θ.
- **C:** That is the rope tension, not the horizontal force.

> A ball held aside: T cos θ = mg (up–down) and T sin θ = F (sideways), so F = mg tan θ and T = mg ÷ cos θ.$q$, 4, $q$csca-prep · P1.6.t028$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 3 kg ball hangs on a light rope. A horizontal force holds it still with the rope at 30° to the vertical (g = 10 m/s²). What is the tension in the rope?$q$, $q$[{"key": "a", "text": "$15\\sqrt{3}$ N"}, {"key": "b", "text": "30 N"}, {"key": "c", "text": "$10\\sqrt{3}$ N"}, {"key": "d", "text": "$20\\sqrt{3}$ N"}]$q$, 'd', $q$Vertical balance: T cos θ = mg.
T = mg ÷ cos 30° = 30 ÷ cos 30°.
= $20\sqrt{3}$ N.

Why not the others:
- **C:** That is the horizontal force, not the tension.
- **B:** The tension is more than the weight: T cos θ = mg.
- **A:** T = mg ÷ cos θ, not × cos θ.

> A ball held aside: T cos θ = mg (up–down) and T sin θ = F (sideways), so F = mg tan θ and T = mg ÷ cos θ.$q$, 4, $q$csca-prep · P1.6.t028$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 4 kg box rests on a horizontal floor. The coefficient of static friction is μₛ = 0.4 (g = 10 m/s²). What is the largest friction force the floor can give before the box slides?$q$, $q$[{"key": "a", "text": "24 N"}, {"key": "b", "text": "1.6 N"}, {"key": "c", "text": "16 N"}, {"key": "d", "text": "40 N"}]$q$, 'c', $q$On a flat floor N = mg = 4 × 10 = 40 N.
The most static friction: μₛN = 0.4 × 40.
= 16 N.

Why not the others:
- **B:** Use the normal force N = mg = 40 N, not the mass.
- **D:** That is the weight (and N); friction is only μₛ × N.
- **A:** Friction is not "what is left of the weight": it is μₛ × N = 0.4 × 40.

> Static friction matches the push while the object is at rest, up to its maximum μₛN.$q$, 1, $q$csca-prep · P1.6.t029$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 4 kg box rests on a horizontal floor (g = 10 m/s²). It just starts to slide when the horizontal push reaches 10 N. What is the coefficient of static friction μₛ?$q$, $q$[{"key": "a", "text": "2.5"}, {"key": "b", "text": "0.1"}, {"key": "c", "text": "0.25"}, {"key": "d", "text": "4"}]$q$, 'c', $q$It just starts to slide, so the push equals the most static friction: μₛN = 10 N.
N = mg = 40 N.
μₛ = 10 ÷ 40 = 0.25.

Why not the others:
- **A:** Divide by the normal force N = mg = 40 N, not by the mass.
- **D:** Upside down: μₛ = friction ÷ N.
- **B:** μₛ = 10 ÷ 40.

> Static friction matches the push while the object is at rest, up to its maximum μₛN.$q$, 1, $q$csca-prep · P1.6.t029$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 5 kg box rests on a horizontal floor (μₛ = 0.5, g = 10 m/s²). A horizontal push of 22 N does not move it. What is the friction force on the box?$q$, $q$[{"key": "a", "text": "22 N"}, {"key": "b", "text": "25 N"}, {"key": "c", "text": "50 N"}, {"key": "d", "text": "3 N"}]$q$, 'a', $q$The most static friction is μₛN = 0.5 × 50 = 25 N.
The push (22 N) is smaller, so the box stays still.
At rest the forces balance: friction = push = 22 N.

Why not the others:
- **B:** μₛN = 25 N is only the MOST static friction can give; at rest friction just matches the push.
- **C:** That is the weight.
- **D:** Friction is not the "left over" grip: at rest it equals the push.

> Static friction matches the push while the object is at rest, up to its maximum μₛN.$q$, 1, $q$csca-prep · P1.6.t029$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 10 kg block rests on a horizontal table with a coefficient of static friction μₛ = 0.5. If a horizontal force of 4 N is applied to the block, what is the frictional force acting on it? (Take g = 10 m/s²)$q$, $q$[{"key": "a", "text": "100 N"}, {"key": "b", "text": "46 N"}, {"key": "c", "text": "50 N"}, {"key": "d", "text": "4 N"}]$q$, 'd', $q$Most static friction: μₛmg = 0.5 × 10 × 10 = 50 N.
The push (4 N) is smaller than 50 N, so the block does not move.
At rest friction balances the push: friction = 4 N.

Why not the others:
- **C:** μₛmg = 50 N is the MOST static friction can give. 4 N is less, so the block stays still and friction only matches the push.
- **A:** That is the weight mg.
- **B:** Friction is not the grip "left over": at rest it equals the push.

> Compare the push with μₛmg first: smaller → it stays still and friction = the push; bigger → it slides and friction = μₖmg.$q$, 4, $q$csca-prep · P1.6.t030$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 2 kg block rests on a horizontal table. μₛ = 0.4 and μₖ = 0.3. A horizontal force of 15 N is applied to it. What is the frictional force on the block? (Take g = 10 m/s²)$q$, $q$[{"key": "a", "text": "8 N"}, {"key": "b", "text": "9 N"}, {"key": "c", "text": "15 N"}, {"key": "d", "text": "6 N"}]$q$, 'd', $q$Most static friction: μₛmg = 8 N. The push 15 N is bigger, so the block slides.
A sliding block feels kinetic friction μₖmg = 0.3 × 2 × 10.
= 6 N.

Why not the others:
- **C:** The push is bigger than μₛmg = 8 N, so the block SLIDES: friction no longer matches the push.
- **A:** μₛmg is only the limit for starting to slide; once it slides friction is μₖmg.
- **B:** That is the net (resultant) force, not the friction.

> Compare the push with μₛmg first: smaller → it stays still and friction = the push; bigger → it slides and friction = μₖmg.$q$, 4, $q$csca-prep · P1.6.t030$q$);
select pg_temp.addq('csca_phy', 1, 6, $q$A 4 kg block rests on a horizontal table (μₛ = 0.3, μₖ = 0.15, g = 10 m/s²). What is the smallest horizontal force that will start it moving?$q$, $q$[{"key": "a", "text": "1.2 N"}, {"key": "b", "text": "40 N"}, {"key": "c", "text": "6 N"}, {"key": "d", "text": "12 N"}]$q$, 'd', $q$To start it the push must reach the most static friction.
μₛmg = 0.3 × 4 × 10.
= 12 N.

Why not the others:
- **C:** μₖmg keeps it sliding once it moves; to START it the push must reach μₛmg.
- **B:** That is the weight; the push only has to beat the friction.
- **A:** Use N = mg = 40 N, not the mass.

> Compare the push with μₛmg first: smaller → it stays still and friction = the push; bigger → it slides and friction = μₖmg.$q$, 4, $q$csca-prep · P1.6.t030$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg sledge accelerates at 4 m/s². What net force acts on it?$q$, $q$[{"key": "a", "text": "16 N"}, {"key": "b", "text": "8 N"}, {"key": "c", "text": "1 N"}, {"key": "d", "text": "160 N"}]$q$, 'a', $q$Newton's 2nd law: F = ma.
F = 4 × 4.
F = 16 N.

Why not the others:
- **C:** F = m × a: multiply, don't divide.
- **B:** F = m × a.
- **D:** No g here: F = ma uses the given acceleration.

> F = ma: a bigger force gives more acceleration; a bigger mass gives less.$q$, 1, $q$csca-prep · P1.7.t001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A net force of 20 N acts on a 4 kg trolley. What is its acceleration?$q$, $q$[{"key": "a", "text": "80 m/s²"}, {"key": "b", "text": "16 m/s²"}, {"key": "c", "text": "0.2 m/s²"}, {"key": "d", "text": "5 m/s²"}]$q$, 'd', $q$a = F/m.
a = 20 / 4.
a = 5 m/s².

Why not the others:
- **A:** a = F/m: divide by the mass.
- **C:** Upside down: a = F/m.
- **B:** a = F ÷ m.

> F = ma: a bigger force gives more acceleration; a bigger mass gives less.$q$, 1, $q$csca-prep · P1.7.t001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A net force of 40 N gives a sledge an acceleration of 4 m/s². What is its mass?$q$, $q$[{"key": "a", "text": "4 kg"}, {"key": "b", "text": "10 kg"}, {"key": "c", "text": "160 kg"}, {"key": "d", "text": "0.1 kg"}]$q$, 'b', $q$m = F/a.
m = 40 / 4.
m = 10 kg.

Why not the others:
- **C:** m = F/a: divide.
- **D:** Upside down: m = F/a.
- **A:** That treats F as a weight; use the given acceleration: m = F/a.

> F = ma: a bigger force gives more acceleration; a bigger mass gives less.$q$, 1, $q$csca-prep · P1.7.t001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A sledge slides from rest down a frictionless 30° hill (g = 10 m/s², sin 37° = 0.6, sin 53° = 0.8). Find its acceleration.$q$, $q$[{"key": "a", "text": "$\\frac{10\\sqrt{3}}{3}$ m/s²"}, {"key": "b", "text": "10 m/s²"}, {"key": "c", "text": "5 m/s²"}, {"key": "d", "text": "$5\\sqrt{3}$ m/s²"}]$q$, 'c', $q$On a smooth slope only the part of gravity along the slope accelerates the block.
a = g sin θ = 10 × sin 30°.
a = 5 m/s² (the mass does not matter).

Why not the others:
- **D:** cos θ gives the part of gravity INTO the slope; along the slope it is sin θ.
- **B:** The full g is only for a vertical fall.
- **A:** Along the slope it is g sin θ, not g tan θ.

> On a slope, gravity splits into mg sin θ (along) and mg cos θ (into the slope).$q$, 1, $q$csca-prep · P1.7.t006$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 1 kg block rests on a slope inclined at 53° (g = 10 m/s², sin 37° = 0.6, sin 53° = 0.8). What is the part of its weight that acts down the slope?$q$, $q$[{"key": "a", "text": "8 N"}, {"key": "b", "text": "0.8 N"}, {"key": "c", "text": "6 N"}, {"key": "d", "text": "10 N"}]$q$, 'a', $q$Weight = mg = 10 N.
Along the slope: mg sin θ = 10 × sin 53°.
= 8 N.

Why not the others:
- **C:** That is the part pressing INTO the slope.
- **D:** That is the whole weight.
- **B:** You forgot g: weight = mg.

> On a slope, gravity splits into mg sin θ (along) and mg cos θ (into the slope).$q$, 1, $q$csca-prep · P1.7.t006$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Two blocks of 5 kg and 6 kg touch each other on a smooth floor. A 44 N horizontal push on the 5 kg block moves both together. What is their acceleration?$q$, $q$[{"key": "a", "text": "4 m/s²"}, {"key": "b", "text": "484 m/s²"}, {"key": "c", "text": "$\\frac{22}{3}$ m/s²"}, {"key": "d", "text": "8.8 m/s²"}]$q$, 'a', $q$Treat the two blocks as one object of mass 5 + 6 = 11 kg.
a = F ÷ total mass = 44 ÷ 11.
a = 4 m/s².

Why not the others:
- **D:** Both blocks accelerate together: divide by the TOTAL mass.
- **C:** Both blocks accelerate together: divide by the TOTAL mass.
- **B:** a = F ÷ m, not F × m.

> Objects that move together can be treated as one mass: a = F/(m₁ + m₂).$q$, 1, $q$csca-prep · P1.7.t008$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Two blocks of 2 kg and 2 kg are tied together on a smooth floor. What horizontal pull on the first block gives them both an acceleration of 4 m/s²?$q$, $q$[{"key": "a", "text": "1 N"}, {"key": "b", "text": "16 N"}, {"key": "c", "text": "32 N"}, {"key": "d", "text": "8 N"}]$q$, 'b', $q$Total mass = 2 + 2 = 4 kg.
F = (total mass) × a = 4 × 4.
F = 16 N.

Why not the others:
- **D:** The pull has to accelerate BOTH blocks.
- **A:** F = ma, not a ÷ m.

> Objects that move together can be treated as one mass: a = F/(m₁ + m₂).$q$, 1, $q$csca-prep · P1.7.t008$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 50 kg person stands on scales in a lift that accelerates UPWARD at 1 m/s² (g = 10 m/s²). What do the scales read, in newtons?$q$, $q$[{"key": "a", "text": "550 N"}, {"key": "b", "text": "50 N"}, {"key": "c", "text": "450 N"}, {"key": "d", "text": "500 N"}]$q$, 'a', $q$Up as +: N − mg = ma.
N = m(g + a) = 50 × (10 + 1).
N = 550 N (more than the weight).

Why not the others:
- **D:** That is the weight; the floor must also push extra to give the upward acceleration.
- **C:** That is for accelerating DOWNWARD.
- **B:** That is only the extra part; add the weight.

> Scales show the normal force: N = m(g + a) accelerating up, m(g − a) accelerating down.$q$, 1, $q$csca-prep · P1.7.t009$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 50 kg person stands on scales in a lift that accelerates DOWNWARD at 1 m/s² (g = 10 m/s²). What do the scales read, in newtons?$q$, $q$[{"key": "a", "text": "500 N"}, {"key": "b", "text": "50 N"}, {"key": "c", "text": "450 N"}, {"key": "d", "text": "550 N"}]$q$, 'c', $q$Down as +: mg − N = ma.
N = m(g − a) = 50 × (10 − 1).
N = 450 N (less than the weight).

Why not the others:
- **A:** That is the weight; accelerating down, the floor pushes less.
- **D:** That is for accelerating UPWARD.
- **B:** That is not the reading; N = m(g − a).

> Scales show the normal force: N = m(g + a) accelerating up, m(g − a) accelerating down.$q$, 1, $q$csca-prep · P1.7.t009$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A hockey puck slides on perfectly smooth ice with no forces along the ice. It will:$q$, $q$[{"key": "a", "text": "speed up"}, {"key": "b", "text": "move in a circle"}, {"key": "c", "text": "slow down and stop"}, {"key": "d", "text": "keep moving in a straight line at constant speed"}]$q$, 'd', $q$Newton's 1st law: no net force → no change in velocity.
Velocity stays the same: same speed, same direction.
That is inertia.

Why not the others:
- **C:** Slowing down needs a force (friction) — there is none here.
- **A:** Speeding up needs a net force forward.
- **B:** Turning needs a sideways force.$q$, 4, $q$csca-prep · P1.7.q001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A book rests on a table. The reaction to the Earth's gravitational pull on the book is:$q$, $q$[{"key": "a", "text": "the book's gravitational pull on the Earth"}, {"key": "b", "text": "the table's normal force on the book"}, {"key": "c", "text": "the book's push on the table"}, {"key": "d", "text": "friction on the book"}]$q$, 'a', $q$Third-law pairs: same type of force, on DIFFERENT objects.
Earth pulls book (gravity) ⇄ book pulls Earth (gravity).
Equal size, opposite direction.

Why not the others:
- **B:** The normal force acts on the SAME object (the book) and is a contact force, not gravity.
- **C:** That pairs with the table's normal force.
- **D:** There is no friction on a book resting on a flat table.$q$, 4, $q$csca-prep · P1.7.q002$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A person stands on scales in a lift that is accelerating UPWARD. The scales read:$q$, $q$[{"key": "a", "text": "less than their weight"}, {"key": "b", "text": "exactly their weight"}, {"key": "c", "text": "more than their weight"}, {"key": "d", "text": "zero"}]$q$, 'c', $q$N − mg = ma (up positive).
N = m(g + a) > mg.
So the person feels heavier.

Why not the others:
- **A:** Less is for accelerating DOWNWARD.
- **B:** Equal only at rest or constant velocity.
- **D:** Zero only in free fall.$q$, 4, $q$csca-prep · P1.7.q003$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$The same net force acts on a 2 kg cart and on a 4 kg cart. The 4 kg cart's acceleration is:$q$, $q$[{"key": "a", "text": "twice as large"}, {"key": "b", "text": "four times as large"}, {"key": "c", "text": "half as large"}, {"key": "d", "text": "the same"}]$q$, 'c', $q$a = F/m.
F is the same, m doubles.
a halves.

Why not the others:
- **A:** a = F/m: bigger mass → smaller acceleration.
- **D:** a depends on m.
- **B:** There is no square in a = F/m.$q$, 4, $q$csca-prep · P1.7.q004$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 2 kg block and a 10 kg block are released together on the same smooth 30° incline. Compared with the light block, the heavy block's acceleration is:$q$, $q$[{"key": "a", "text": "zero, because it is heavier"}, {"key": "b", "text": "the same (a = g sin θ for both)"}, {"key": "c", "text": "5 times smaller"}, {"key": "d", "text": "5 times as large"}]$q$, 'b', $q$Force along the slope = mg sin θ.
a = mg sin θ / m = g sin θ.
Same acceleration for every mass (like free fall).

Why not the others:
- **D:** The bigger force mg sin θ is cancelled by the bigger mass.
- **C:** a = mg sin θ / m — the mass cancels.
- **A:** A smooth slope always accelerates the block.$q$, 4, $q$csca-prep · P1.7.q005$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A car moves at a constant 20 m/s on a straight road. The net force on it is:$q$, $q$[{"key": "a", "text": "equal to its weight"}, {"key": "b", "text": "backwards"}, {"key": "c", "text": "zero: the driving force equals the resistive forces"}, {"key": "d", "text": "in the direction of motion, larger than the resistance"}]$q$, 'c', $q$Constant velocity → a = 0.
F_net = ma = 0.
Driving force = air resistance + friction.

Why not the others:
- **D:** If forward were bigger, the car would accelerate.
- **A:** Weight is vertical and is balanced by the normal force.
- **B:** A backward net force would slow it down.$q$, 4, $q$csca-prep · P1.7.q006$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Which statement about Newton's laws is correct?$q$, $q$[{"key": "a", "text": "A heavier block slides faster down a smooth incline."}, {"key": "b", "text": "In a lift accelerating down, the scales read more than your weight."}, {"key": "c", "text": "The reaction to a book's weight is the table's normal force."}, {"key": "d", "text": "An object can move without a net force acting on it."}]$q$, 'd', $q$- **A** (false): a = g sin θ for any mass.
- **B** (false): They read less: N = m(g − a).
- **C** (false): It is the book's pull on the Earth.
- **D** (true): Constant velocity needs no net force.$q$, 4, $q$csca-prep · P1.7.sp001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Which statement about Newton's laws is incorrect?$q$, $q$[{"key": "a", "text": "Mass is a measure of inertia."}, {"key": "b", "text": "The reaction to a book's weight is the table's normal force."}, {"key": "c", "text": "An object can move without a net force acting on it."}, {"key": "d", "text": "Doubling the net force on an object doubles its acceleration."}]$q$, 'b', $q$- **A** (true): More mass → harder to accelerate.
- **B** (false): It is the book's pull on the Earth.
- **C** (true): Constant velocity needs no net force.
- **D** (true): a ∝ F.$q$, 4, $q$csca-prep · P1.7.sp001$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg block on a rough floor (μ = 0.25, g = 10 m/s²) is pulled horizontally by 30 N. Which statement is correct?$q$, $q$[{"key": "a", "text": "The net force is 40 N."}, {"key": "b", "text": "The friction force is 10 N."}, {"key": "c", "text": "The friction force is 1 N."}, {"key": "d", "text": "The friction force is 30 N."}]$q$, 'b', $q$- **A** (false): Friction subtracts: 30 − 10.
- **B** (true): 0.25 × 4 × 10.
- **C** (false): You forgot g: μmg = 10 N.
- **D** (false): Sliding friction is μmg = 10 N.$q$, 4, $q$csca-prep · P1.7.sp002$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg block on a rough floor (μ = 0.25, g = 10 m/s²) is pulled horizontally by 30 N. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "The friction force is 10 N."}, {"key": "b", "text": "The friction force is 30 N."}, {"key": "c", "text": "The net force is 20 N."}, {"key": "d", "text": "Without friction the acceleration would be 7.5 m/s²."}]$q$, 'b', $q$- **A** (true): 0.25 × 4 × 10.
- **B** (false): Sliding friction is μmg = 10 N.
- **C** (true): 30 − 10.
- **D** (true): 30 / 4.$q$, 4, $q$csca-prep · P1.7.sp002$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg box is pulled along a rough floor by a horizontal force of 30 N. The friction force on it is 10 N. What is its acceleration?$q$, $q$[{"key": "a", "text": "10 m/s²"}, {"key": "b", "text": "5 m/s²"}, {"key": "c", "text": "7.5 m/s²"}, {"key": "d", "text": "20 m/s²"}]$q$, 'b', $q$Friction works against the pull.
Net force = 30 − 10 = 20 N.
a = 20 ÷ 4 = 5 m/s².

Why not the others:
- **C:** Friction acts against the pull: use the NET force, 30 − 10 = 20 N.
- **A:** Friction acts AGAINST the motion: subtract it.
- **D:** 20 N is the net force; divide by the mass, 4 kg.

> a = (pull − friction) ÷ m: friction always works against the motion.$q$, 1, $q$csca-prep · P1.7.t021$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg box is pulled along a rough floor by a horizontal force of 50 N and speeds up at 10 m/s². How big is the friction force on it?$q$, $q$[{"key": "a", "text": "40 N"}, {"key": "b", "text": "90 N"}, {"key": "c", "text": "20 N"}, {"key": "d", "text": "10 N"}]$q$, 'd', $q$F − f = ma, so f = F − ma.
ma = 4 × 10 = 40 N.
f = 50 − 40 = 10 N.

Why not the others:
- **A:** 40 N is the NET force; friction is the rest of the pull.
- **B:** Friction = pull − ma, not pull + ma.

> a = (pull − friction) ÷ m: friction always works against the motion.$q$, 1, $q$csca-prep · P1.7.t021$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 3 kg object on a smooth floor starts from rest and is pulled horizontally. It covers 18 m in 3 s. What is the pull?$q$, $q$[{"key": "a", "text": "18 N"}, {"key": "b", "text": "4 N"}, {"key": "c", "text": "6 N"}, {"key": "d", "text": "12 N"}]$q$, 'd', $q$From rest: s = ½at², so a = 2s ÷ t² = 2 × 18 ÷ 3² = 4 m/s².
F = ma = 3 × 4.
= 12 N.

Why not the others:
- **C:** Forgot the ½: s = ½at², so a = 2s ÷ t².
- **A:** s ÷ t is the average speed, not the acceleration.
- **B:** 4 m/s² is the acceleration; multiply by the mass, 3 kg.

> From distance and time: a = 2s ÷ t² (from rest), then F = ma.$q$, 4, $q$csca-prep · P1.7.t022$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 4 kg block is released from rest on a smooth slope inclined at 30° (g = 10 m/s²). How far does it slide in the first 1 s?$q$, $q$[{"key": "a", "text": "1.25 m"}, {"key": "b", "text": "3.5 m"}, {"key": "c", "text": "5 m"}, {"key": "d", "text": "2.5 m"}]$q$, 'd', $q$Smooth slope: a = g sin 30° = 10 × ½ = 5 m/s² (the mass cancels).
s = ½at² = ½ × 5 × 1².
= 2.5 m.

Why not the others:
- **C:** Forgot the ½: s = ½at² with a = g sin 30° = 5 m/s².

> On a smooth slope a = g sin θ: the mass cancels (30° → 5 m/s²).$q$, 4, $q$csca-prep · P1.7.t023$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 10 kg block is released from rest on a smooth slope inclined at 30° (g = 10 m/s²). How fast is it moving after 4 s?$q$, $q$[{"key": "a", "text": "40 m/s"}, {"key": "b", "text": "$20\\sqrt{3}$ m/s"}, {"key": "c", "text": "20 m/s"}, {"key": "d", "text": "10 m/s"}]$q$, 'c', $q$Smooth slope: a = g sin 30° = 5 m/s² (the mass cancels).
v = at = 5 × 4.
= 20 m/s.

Why not the others:
- **A:** On the slope a = g sin 30° = 5 m/s², not g.
- **D:** No ½: v = at.
- **B:** That uses g cos 30°, which pushes INTO the slope. Along the slope a = g sin 30° = 5 m/s².

> On a smooth slope a = g sin θ: the mass cancels (30° → 5 m/s²).$q$, 4, $q$csca-prep · P1.7.t023$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Two forces of 2 N and 10 N act on a 2 kg object, in any directions. What is the largest possible acceleration?$q$, $q$[{"key": "a", "text": "4 m/s²"}, {"key": "b", "text": "3 m/s²"}, {"key": "c", "text": "12 m/s²"}, {"key": "d", "text": "6 m/s²"}]$q$, 'd', $q$Largest net force when both point the same way: 2 + 10 = 12 N.
a = F ÷ m = 12 ÷ 2.
= 6 m/s².

Why not the others:
- **A:** That is the smallest (forces in opposite directions).
- **C:** 12 N is the net force; a = F ÷ m.

> Two forces: the net force lies between their difference and their sum; a = F ÷ m.$q$, 4, $q$csca-prep · P1.7.t024$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$Two forces of 4 N and 8 N act on a 1 kg object, in any directions. What is the smallest possible acceleration?$q$, $q$[{"key": "a", "text": "12 m/s²"}, {"key": "b", "text": "8 m/s²"}, {"key": "c", "text": "2 m/s²"}, {"key": "d", "text": "4 m/s²"}]$q$, 'd', $q$Smallest net force when they point opposite ways: 8 − 4 = 4 N.
a = 4 ÷ 1.
= 4 m/s².

Why not the others:
- **A:** That is the largest (both forces the same way).
- **B:** The other force can pull the opposite way: (8 − 4) ÷ m.

> Two forces: the net force lies between their difference and their sum; a = F ÷ m.$q$, 4, $q$csca-prep · P1.7.t024$q$);
select pg_temp.addq('csca_phy', 1, 7, $q$A 2 kg box is pulled along a rough horizontal floor by a horizontal force of 10 N. The coefficient of friction is 0.1 (g = 10 m/s²). What is its acceleration?$q$, $q$[{"key": "a", "text": "5 m/s²"}, {"key": "b", "text": "6 m/s²"}, {"key": "c", "text": "8 m/s²"}, {"key": "d", "text": "4 m/s²"}]$q$, 'd', $q$Friction: μmg = 0.1 × 2 × 10 = 2 N.
Net force: 10 − 2 = 8 N.
a = 8 ÷ 2 = 4 m/s².

Why not the others:
- **A:** Friction μmg = 2 N acts against the pull.
- **B:** Friction acts AGAINST the motion: subtract it.
- **C:** 8 N is the net force; divide by 2 kg.

> Friction μmg acts against the pull: a = (F − μmg) ÷ m.$q$, 4, $q$csca-prep · P1.7.t025$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$What momentum does a 20 kg box sliding on ice have when it moves at 16 m/s?$q$, $q$[{"key": "a", "text": "5120 kg·m/s"}, {"key": "b", "text": "320 kg·m/s"}, {"key": "c", "text": "1.25 kg·m/s"}, {"key": "d", "text": "2560 kg·m/s"}]$q$, 'b', $q$Momentum p = mv.
p = 20 × 16.
p = 320 kg·m/s.

Why not the others:
- **D:** That is the kinetic energy ½mv² (in J), not the momentum.
- **A:** Momentum is mv — v is not squared.
- **C:** Multiply, don't divide: p = mv.

> Momentum combines mass and velocity: a slow heavy object can have as much momentum as a fast light one.$q$, 1, $q$csca-prep · P1.8.t001$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 20 kg ball has a momentum of 340 kg·m/s. What is its speed?$q$, $q$[{"key": "a", "text": "320 m/s"}, {"key": "b", "text": "34 m/s"}, {"key": "c", "text": "6800 m/s"}, {"key": "d", "text": "17 m/s"}]$q$, 'd', $q$p = mv → v = p/m.
v = 340 / 20.
v = 17 m/s.

Why not the others:
- **C:** From p = mv, v = p/m: divide by the mass.
- **A:** p = m × v, so undo the multiplication with a division.

> Momentum combines mass and velocity: a slow heavy object can have as much momentum as a fast light one.$q$, 1, $q$csca-prep · P1.8.t001$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A constant force of 4 N pushes a cart for 4 s. What impulse does it give?$q$, $q$[{"key": "a", "text": "16 N·s"}, {"key": "b", "text": "8 N·s"}, {"key": "c", "text": "4 N·s"}, {"key": "d", "text": "1 N·s"}]$q$, 'a', $q$Impulse = F × t (area under the force–time graph).
J = 4 × 4.
J = 16 N·s.

Why not the others:
- **D:** Impulse = force × time, not force ÷ time.
- **B:** Halving is for a triangular force–time graph; this force is constant.
- **C:** That is the force; multiply by the time it acts.

> Impulse is force × time: the area under a force–time graph.$q$, 1, $q$csca-prep · P1.8.t006$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A constant 50 N force gives a puck an impulse of 100 N·s. For how long does the force act?$q$, $q$[{"key": "a", "text": "2 s"}, {"key": "b", "text": "5000 s"}, {"key": "c", "text": "0.5 s"}, {"key": "d", "text": "100 s"}]$q$, 'a', $q$J = Ft → t = J ÷ F.
t = 100 ÷ 50.
t = 2 s.

Why not the others:
- **B:** t = J ÷ F, not J × F.
- **C:** Upside down: t = J ÷ F.
- **D:** That is the impulse; divide by the force.

> Impulse is force × time: the area under a force–time graph.$q$, 1, $q$csca-prep · P1.8.t006$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 4 kg cart speeds up from 1 m/s to 18 m/s in a straight line. What is the change in its momentum?$q$, $q$[{"key": "a", "text": "68 kg·m/s"}, {"key": "b", "text": "76 kg·m/s"}, {"key": "c", "text": "4.25 kg·m/s"}, {"key": "d", "text": "72 kg·m/s"}]$q$, 'a', $q$Δp = mv − mu = m(v − u).
Δp = 4 × (18 − 1).
Δp = 68 kg·m/s.

Why not the others:
- **D:** That is the final momentum; subtract the starting momentum m u.
- **B:** Same direction: the change is mv − mu, not the sum.
- **C:** Momentum is mass × velocity, not ÷.

> Impulse = change in momentum: Ft = mv − mu.$q$, 1, $q$csca-prep · P1.8.t007$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 0.2 kg trolley moving at 3 m/s receives an impulse of 3 N·s in its direction of motion. What is its new speed?$q$, $q$[{"key": "a", "text": "3.6 m/s"}, {"key": "b", "text": "12 m/s"}, {"key": "c", "text": "18 m/s"}, {"key": "d", "text": "15 m/s"}]$q$, 'c', $q$Impulse = change in momentum: J = m(v − u).
v − u = J ÷ m = 3 ÷ 0.2 = 15 m/s.
v = 3 + 15 = 18 m/s.

Why not the others:
- **D:** You forgot the speed it already had: v = u + J/m.
- **A:** Divide the impulse by the mass.
- **B:** The impulse is in the direction of motion: add, do not subtract.

> Impulse = change in momentum: Ft = mv − mu.$q$, 1, $q$csca-prep · P1.8.t007$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$In 0.5 s a force changes the momentum of a 0.5 kg object by 1 kg·m/s. Find the average force.$q$, $q$[{"key": "a", "text": "4 N"}, {"key": "b", "text": "0.5 N"}, {"key": "c", "text": "1 N"}, {"key": "d", "text": "2 N"}]$q$, 'd', $q$Average force = rate of change of momentum: F = Δp ÷ Δt.
F = 1 ÷ 0.5.
F = 2 N.

Why not the others:
- **B:** Force = change in momentum ÷ time, not ×.
- **C:** That is the change in momentum; divide by the time.

> Newton 2 in momentum form: F = Δp/Δt.$q$, 1, $q$csca-prep · P1.8.t008$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$An average force of 30 N changes the momentum of a 5 kg object by 15 kg·m/s. How long does the force act?$q$, $q$[{"key": "a", "text": "15 s"}, {"key": "b", "text": "0.5 s"}, {"key": "c", "text": "2 s"}, {"key": "d", "text": "450 s"}]$q$, 'b', $q$F = Δp/Δt → Δt = Δp ÷ F.
Δt = 15 ÷ 30.
Δt = 0.5 s.

Why not the others:
- **D:** Δt = Δp ÷ F, not Δp × F.
- **C:** Upside down: Δt = Δp ÷ F.
- **A:** That is the change in momentum, not a time.

> Newton 2 in momentum form: F = Δp/Δt.$q$, 1, $q$csca-prep · P1.8.t008$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A trolley moving at 11 m/s has a momentum of 33 kg·m/s. What is its mass?$q$, $q$[{"key": "a", "text": "6 kg"}, {"key": "b", "text": "22 kg"}, {"key": "c", "text": "3 kg"}, {"key": "d", "text": "363 kg"}]$q$, 'c', $q$p = mv → m = p ÷ v.
m = 33 ÷ 11.
m = 3 kg.

Why not the others:
- **D:** m = p ÷ v: divide, do not multiply.
- **B:** m = p ÷ v, not p − v.
- **A:** p = mv has no ½ (that is kinetic energy).

> p = mv → m = p/v.$q$, 1, $q$csca-prep · P1.8.t011$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A constant force gives a box an impulse of 32 N·s in 8 s. What is the size of the force?$q$, $q$[{"key": "a", "text": "8 N"}, {"key": "b", "text": "4 N"}, {"key": "c", "text": "256 N"}, {"key": "d", "text": "24 N"}]$q$, 'b', $q$J = Ft → F = J ÷ t.
F = 32 ÷ 8.
F = 4 N.

Why not the others:
- **C:** F = J ÷ t.
- **D:** Divide, do not subtract.
- **A:** J = Ft has no ½.

> J = Ft → F = J/t.$q$, 1, $q$csca-prep · P1.8.t012$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 5 kg trolley receives an impulse of 6 N·s. By how much does its momentum change?$q$, $q$[{"key": "a", "text": "1.2 kg·m/s"}, {"key": "b", "text": "6 kg·m/s"}, {"key": "c", "text": "30 kg·m/s"}, {"key": "d", "text": "3 kg·m/s"}]$q$, 'b', $q$Impulse = change in momentum (Ft = Δp).
So Δp = 6 kg·m/s; the mass is not needed.
Δp = 6 kg·m/s.

Why not the others:
- **A:** That is the change in SPEED; the impulse IS the change in momentum.
- **C:** Impulse = Δp already; nothing to multiply.
- **D:** Ft = Δp exactly, with no ½.

> The impulse IS the change in momentum.$q$, 1, $q$csca-prep · P1.8.t025$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$The momentum of a trolley rises steadily from 10 kg·m/s to 16 kg·m/s in 2 s. What net force acts on it?$q$, $q$[{"key": "a", "text": "6.5 N"}, {"key": "b", "text": "12 N"}, {"key": "c", "text": "3 N"}, {"key": "d", "text": "8 N"}]$q$, 'c', $q$Δp = 16 − 10 = 6 kg·m/s.
F = Δp ÷ t = 6 ÷ 2.
F = 3 N.

Why not the others:
- **D:** Use the CHANGE in momentum, 16 − 10.
- **B:** F = Δp ÷ Δt, not × Δt.
- **A:** That uses the average momentum; force = rate of CHANGE.

> Force = rate of CHANGE of momentum.$q$, 1, $q$csca-prep · P1.8.t030$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$The SI unit of momentum is:$q$, $q$[{"key": "a", "text": "N/s"}, {"key": "b", "text": "kg·m/s²"}, {"key": "c", "text": "kg·m/s"}, {"key": "d", "text": "J"}]$q$, 'c', $q$p = mv: kilograms × metres per second.
Impulse F·t has unit N·s, and 1 N·s = 1 kg·m/s.
So momentum and impulse share the same unit.

Why not the others:
- **B:** kg·m/s² is the newton (a unit of force).
- **D:** The joule is the unit of energy/work.
- **A:** Momentum = force × time = N·s, not N/s.$q$, 4, $q$csca-prep · P1.8.q001$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$Two identical 2 kg balls move at 3 m/s, one east and one west. Their momenta are:$q$, $q$[{"key": "a", "text": "equal, so the total momentum is 12 kg·m/s"}, {"key": "b", "text": "different in size because the directions are different"}, {"key": "c", "text": "both zero because they move in opposite directions"}, {"key": "d", "text": "equal in size and opposite in direction, so the total momentum is zero"}]$q$, 'd', $q$p = mv, and velocity has a direction.
Take east as +: +6 and −6 kg·m/s.
Total = 0, even though each ball is moving.

Why not the others:
- **A:** Momentum is a vector; opposite directions cancel when you add them.
- **B:** Each has size 2 × 3 = 6 kg·m/s; only the direction differs.
- **C:** Each ball on its own has 6 kg·m/s; only their SUM is zero.$q$, 4, $q$csca-prep · P1.8.q002$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$Car airbags reduce injuries mainly because they:$q$, $q$[{"key": "a", "text": "increase the stopping time, so the same change in momentum needs a smaller force"}, {"key": "b", "text": "reduce the change in momentum"}, {"key": "c", "text": "increase the change in momentum"}, {"key": "d", "text": "reduce the time of the collision"}]$q$, 'a', $q$F = Δp/Δt.
Δp is fixed (from your speed to zero).
A longer Δt makes the average force smaller.

Why not the others:
- **B:** You still go from moving to stopped: Δp is the same.
- **C:** Δp is set by your mass and speed; it doesn't grow.
- **D:** Shorter time would make the force BIGGER.$q$, 4, $q$csca-prep · P1.8.q003$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$The impulse of the net force acting on an object is equal to:$q$, $q$[{"key": "a", "text": "its final momentum"}, {"key": "b", "text": "its acceleration"}, {"key": "c", "text": "the change in its kinetic energy"}, {"key": "d", "text": "the change in the object's momentum"}]$q$, 'd', $q$F = ma = m(v − u)/t.
Multiply by t: Ft = mv − mu.
So impulse = Δp.

Why not the others:
- **C:** A change in kinetic energy equals the WORK done (F × distance).
- **A:** Only if it started from rest; in general it is the CHANGE.
- **B:** Acceleration is F/m, not F·t.$q$, 4, $q$csca-prep · P1.8.q004$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$On a force–time graph, the area under the curve represents:$q$, $q$[{"key": "a", "text": "the work done"}, {"key": "b", "text": "the power"}, {"key": "c", "text": "the acceleration"}, {"key": "d", "text": "the impulse"}]$q$, 'd', $q$Area = force × time.
Force × time = impulse.
So the area = impulse = change in momentum.

Why not the others:
- **A:** Work is the area under a force–DISTANCE graph.
- **B:** Power is work per unit time; it isn't an area on an F–t graph.
- **C:** Acceleration is F/m at one instant, not an area.$q$, 4, $q$csca-prep · P1.8.q005$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A light object and a heavy object have the same momentum. Which has more kinetic energy?$q$, $q$[{"key": "a", "text": "the heavier object"}, {"key": "b", "text": "the lighter object (more kinetic energy)"}, {"key": "c", "text": "they have the same kinetic energy"}, {"key": "d", "text": "you can't tell without the speeds"}]$q$, 'b', $q$KE = ½mv² and p = mv, so KE = p²/(2m).
Same p: KE ∝ 1/m.
The lighter object moves faster and carries more kinetic energy.

Why not the others:
- **A:** KE = p²/(2m): bigger m means SMALLER KE for the same p.
- **C:** Equal p does not mean equal KE.
- **D:** You can tell: KE = p²/(2m) uses only p and m.$q$, 4, $q$csca-prep · P1.8.q006$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$Two identical balls hit a wall at the same speed. Ball A sticks to the wall; ball B bounces straight back. Which receives the larger impulse from the wall?$q$, $q$[{"key": "a", "text": "A (the one that sticks)"}, {"key": "b", "text": "neither — walls exert no impulse"}, {"key": "c", "text": "B (the one that bounces back)"}, {"key": "d", "text": "both the same"}]$q$, 'c', $q$Sticking: Δp = mu.
Bouncing back at v: Δp = m(u + v), which is larger.
Impulse = Δp, so the bouncing ball gets the larger impulse.

Why not the others:
- **A:** Stopping removes mu; bouncing removes mu AND gives mv back the other way.
- **D:** Their changes in momentum differ, so their impulses differ.
- **B:** The wall clearly changes each ball's momentum, so it gives an impulse.$q$, 4, $q$csca-prep · P1.8.q007$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$Which statement about momentum and impulse is correct?$q$, $q$[{"key": "a", "text": "Momentum is a vector quantity."}, {"key": "b", "text": "Momentum is a scalar, so direction does not matter."}, {"key": "c", "text": "Impulse is force divided by time."}, {"key": "d", "text": "Momentum is measured in joules."}]$q$, 'a', $q$- **A** (true): p = mv has the direction of v.
- **B** (false): It is a vector.
- **C** (false): Impulse = force × time.
- **D** (false): kg·m/s; joules are for energy.$q$, 4, $q$csca-prep · P1.8.sp001$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$Which statement about momentum and impulse is incorrect?$q$, $q$[{"key": "a", "text": "An object at rest can have momentum."}, {"key": "b", "text": "1 N·s is the same as 1 kg·m/s."}, {"key": "c", "text": "The area under a force–time graph is the impulse."}, {"key": "d", "text": "The impulse of the net force equals the change in momentum."}]$q$, 'a', $q$- **A** (false): v = 0 → p = 0.
- **B** (true): N = kg·m/s², times s.
- **C** (true): Area = force × time.
- **D** (true): Ft = mv − mu.$q$, 4, $q$csca-prep · P1.8.sp001$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A ball is caught in two ways: (1) with stiff hands, stopping it in 0.05 s; (2) with hands moving back, stopping it in 0.5 s. Which statement is correct?$q$, $q$[{"key": "a", "text": "Catch (1) gives a smaller force because it is quicker."}, {"key": "b", "text": "The impulse is larger in catch (2) because the force acts for longer."}, {"key": "c", "text": "Catch (2) changes the ball's momentum less."}, {"key": "d", "text": "The impulse on the ball is the same in both cases."}]$q$, 'd', $q$- **A** (false): Quicker means a LARGER force.
- **B** (false): The force is smaller; F·Δt (= Δp) is the same.
- **C** (false): Both stop the ball: same Δp.
- **D** (true): Impulse = Δp.$q$, 4, $q$csca-prep · P1.8.sp002$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A ball is caught in two ways: (1) with stiff hands, stopping it in 0.05 s; (2) with hands moving back, stopping it in 0.5 s. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "The change in the ball's momentum is the same in both cases."}, {"key": "b", "text": "Moving the hands back is safer because it lengthens the stopping time."}, {"key": "c", "text": "The impulse on the ball is the same in both cases."}, {"key": "d", "text": "The average force is the same in both catches."}]$q$, 'd', $q$- **A** (true): It goes from the same speed to zero.
- **B** (true): Longer Δt → smaller F.
- **C** (true): Impulse = Δp.
- **D** (false): Same Δp over different times → different forces.$q$, 4, $q$csca-prep · P1.8.sp002$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 0.2 kg object moves at 40 m/s. What is its momentum?$q$, $q$[{"key": "a", "text": "320 kg·m/s"}, {"key": "b", "text": "8 kg·m/s"}, {"key": "c", "text": "160 kg·m/s"}, {"key": "d", "text": "4 kg·m/s"}]$q$, 'b', $q$Momentum p = mv.
p = 0.2 × 40.
= 8 kg·m/s.

Why not the others:
- **C:** That is its kinetic energy, ½mv² (in J), not momentum.
- **D:** No ½: p = mv.
- **A:** p = mv, not mv².

> Momentum p = mv (kg·m/s). Do not mix it up with kinetic energy ½mv² (J).$q$, 4, $q$csca-prep · P1.8.t049$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 10 kg block slides from rest down a smooth slope inclined at 30° for 2 s (g = 10 m/s²). What is the impulse of GRAVITY on the block in that time?$q$, $q$[{"key": "a", "text": "400 N·s"}, {"key": "b", "text": "20 N·s"}, {"key": "c", "text": "200 N·s"}, {"key": "d", "text": "100 N·s"}]$q$, 'c', $q$Impulse of a constant force = force × time.
Gravity is the whole weight, mg = 100 N (the slope does not change it).
J = 100 × 2 = 200 N·s.

Why not the others:
- **D:** Gravity’s impulse uses the WHOLE weight: mg × t, not mg sin θ × t.
- **B:** Use the weight mg = 100 N, not the mass.

> The impulse of ONE force = that force × time. For gravity that is mg × t, whatever the slope.$q$, 4, $q$csca-prep · P1.8.t050$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 4 kg object starts at rest on a smooth floor. A horizontal force on it rises steadily from 0 to 4 N and then falls steadily back to 0, taking 2 s in all (a triangle on the F–t graph). What is its kinetic energy at the end?$q$, $q$[{"key": "a", "text": "4 J"}, {"key": "b", "text": "8 J"}, {"key": "c", "text": "2 J"}, {"key": "d", "text": "1 J"}]$q$, 'c', $q$Impulse = area under the F–t graph = ½ × 4 × 2 = 4 N·s.
From rest: mv = 4, so v = 4 ÷ 4 = 1 m/s.
KE = ½mv² = ½ × 4 × 1² = 2 J.

Why not the others:
- **A:** KE = p² ÷ (2m): the 2 was left out.
- **B:** The area of the triangle is ½ × base × height: impulse = ½ × 4 × 2 = 4 N·s.

> Area under an F–t graph = impulse = change of momentum. Then v = Δp ÷ m and KE = ½mv².$q$, 4, $q$csca-prep · P1.8.t051$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 1 kg object starts at rest on a smooth floor. A horizontal force on it rises steadily from 0 to 4 N and then falls steadily back to 0, taking 2 s in all (a triangle on the F–t graph). How fast is it moving at the end?$q$, $q$[{"key": "a", "text": "5 m/s"}, {"key": "b", "text": "8 m/s"}, {"key": "c", "text": "2 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'd', $q$Impulse = area under the F–t graph = ½ × 4 × 2 = 4 N·s.
Impulse = change of momentum: 1 × v = 4.
v = 4 ÷ 1 = 4 m/s.

Why not the others:
- **B:** The area of the triangle is ½ × base × height: ½ × 4 × 2.
- **C:** v = Δp ÷ m = 4 ÷ 1; the ½ belongs to KE = ½mv², not to v.

> Area under an F–t graph = impulse = change of momentum. Then v = Δp ÷ m and KE = ½mv².$q$, 4, $q$csca-prep · P1.8.t051$q$);
select pg_temp.addq('csca_phy', 1, 8, $q$A 0.5 kg ball moving at 10 m/s hits a wall and is brought to rest in 0.5 s. What is the average force on it?$q$, $q$[{"key": "a", "text": "2.5 N"}, {"key": "b", "text": "10 N"}, {"key": "c", "text": "5 N"}, {"key": "d", "text": "25 N"}]$q$, 'b', $q$Change of momentum: Δp = mu = 0.5 × 10 = 5 kg·m/s.
F = Δp ÷ Δt = 5 ÷ 0.5.
= 10 N.

Why not the others:
- **C:** 5 kg·m/s is the change of momentum; divide by the time, 0.5 s.
- **A:** F = Δp ÷ t, not × t.
- **D:** That is the kinetic energy (J), not a force.

> Average force = change of momentum ÷ time (FΔt = Δp).$q$, 4, $q$csca-prep · P1.8.t052$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 3 kg ice puck moving at 3 m/s on smooth ice hits a stationary 6 kg ice puck. They stick together. What is their common speed just after the collision?$q$, $q$[{"key": "a", "text": "1 m/s"}, {"key": "b", "text": "1.5 m/s"}, {"key": "c", "text": "2 m/s"}, {"key": "d", "text": "3 m/s"}]$q$, 'a', $q$Momentum before = 3 × 3 + 6 × 0 = 9 kg·m/s.
After sticking: (3 + 6) × v = 9.
v = 9 / 9 = 1 m/s.

Why not the others:
- **B:** Halving the speed only works for EQUAL masses. Use m₁u = (m₁ + m₂)v.
- **C:** Wrong mass on top: the MOVING ice puck (3 kg) carries the momentum.
- **D:** The speed must drop: the same momentum is now shared by more mass.

> With no outside force the total momentum is the same before and after; sticking together just means one shared velocity afterwards.$q$, 1, $q$csca-prep · P1.9.t001$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 1 kg ice puck on smooth ice hits a stationary 5 kg ice puck and they stick together, moving off at 1 m/s. How fast was the first ice puck moving before the collision?$q$, $q$[{"key": "a", "text": "6 m/s"}, {"key": "b", "text": "1.2 m/s"}, {"key": "c", "text": "$\\frac{1}{6}$ m/s"}, {"key": "d", "text": "2 m/s"}]$q$, 'a', $q$Momentum after = (1 + 5) × 1 = 6 kg·m/s.
Momentum before = 1 × u (the other one is at rest).
u = 6 / 1 = 6 m/s.

Why not the others:
- **C:** That shrinks the speed again. Before the collision the SAME momentum was carried by 1 kg only, so u is bigger than v.
- **D:** Doubling only works for equal masses.
- **B:** The momentum before belongs to the MOVING ice puck (1 kg): u = (m₁ + m₂)v/m₁.

> With no outside force the total momentum is the same before and after; sticking together just means one shared velocity afterwards.$q$, 1, $q$csca-prep · P1.9.t001$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Trolley A (6 kg) moving at 10 m/s hits trolley B (6 kg), which is at rest. After the collision A moves on at 2 m/s in the same direction. How fast does B move?$q$, $q$[{"key": "a", "text": "8 m/s"}, {"key": "b", "text": "16 m/s"}, {"key": "c", "text": "12 m/s"}, {"key": "d", "text": "10 m/s"}]$q$, 'a', $q$Momentum before = 6 × 10 = 60 kg·m/s (B is at rest).
After: 6 × 2 + 6 × v₂ = 60.
v₂ = (60 − 12) ÷ 6 = 8 m/s.

Why not the others:
- **D:** A still has momentum after the collision: subtract m₁v₁.
- **C:** Subtract A's momentum after, do not add it.

> Total momentum before = total momentum after: m₁u₁ + m₂u₂ = m₁v₁ + m₂v₂.$q$, 1, $q$csca-prep · P1.9.t006$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Trolley A (2 kg) moving at 9 m/s hits trolley B (1 kg) at rest. After the collision B moves at 10 m/s. What is the speed of A after the collision (same direction as before)?$q$, $q$[{"key": "a", "text": "−1 m/s"}, {"key": "b", "text": "5 m/s"}, {"key": "c", "text": "4 m/s"}, {"key": "d", "text": "14 m/s"}]$q$, 'c', $q$Before: 2 × 9 = 18 kg·m/s.
After: 2 v₁ + 1 × 10 = 18 → 2 v₁ = 18 − 10.
v₁ = 8 ÷ 2 = 4 m/s.

Why not the others:
- **A:** Momentum is conserved, not speed.
- **D:** Subtract B's momentum after the collision.
- **B:** You forgot A's momentum before the collision.

> Total momentum before = total momentum after: m₁u₁ + m₂u₂ = m₁v₁ + m₂v₂.$q$, 1, $q$csca-prep · P1.9.t006$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Two skaters stand still on ice and push each other apart. Skater A (40 kg) moves off at 3 m/s. How fast does skater B (80 kg) move?$q$, $q$[{"key": "a", "text": "0 m/s"}, {"key": "b", "text": "1.5 m/s"}, {"key": "c", "text": "3 m/s"}, {"key": "d", "text": "6 m/s"}]$q$, 'b', $q$They start at rest: total momentum 0, so m₁v₁ = m₂v₂ (opposite directions).
v₂ = 40 × 3 ÷ 80.
v₂ = 1.5 m/s, the other way.

Why not the others:
- **C:** Equal and opposite MOMENTA, not speeds: the lighter skater moves faster.
- **D:** Upside down: v₂ = m₁v₁ ÷ m₂.
- **A:** The TOTAL momentum is 0, but each skater still moves.

> Recoil: from rest, the two momenta are equal and opposite (m₁v₁ = m₂v₂).$q$, 1, $q$csca-prep · P1.9.t007$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Two skaters at rest push apart. Skater A (50 kg) moves off at 3 m/s and skater B moves the other way at 5 m/s. What is the mass of B?$q$, $q$[{"key": "a", "text": "$\\frac{250}{3}$ kg"}, {"key": "b", "text": "30 kg"}, {"key": "c", "text": "50 kg"}, {"key": "d", "text": "750 kg"}]$q$, 'b', $q$m₁v₁ = m₂v₂.
m₂ = 50 × 3 ÷ 5.
m₂ = 30 kg.

Why not the others:
- **C:** Equal masses would mean equal speeds.
- **A:** Upside down: m₂ = m₁v₁ ÷ v₂.
- **D:** Divide by v₂, do not multiply.

> Recoil: from rest, the two momenta are equal and opposite (m₁v₁ = m₂v₂).$q$, 1, $q$csca-prep · P1.9.t007$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A cart of mass 2 kg moves at 4 m/s. Find its kinetic energy.$q$, $q$[{"key": "a", "text": "16 J"}, {"key": "b", "text": "4 J"}, {"key": "c", "text": "32 J"}, {"key": "d", "text": "8 J"}]$q$, 'a', $q$E_k = ½mv².
E_k = ½ × 2 × 4².
E_k = 16 J.

Why not the others:
- **C:** You forgot the ½.
- **B:** You forgot to square v.
- **D:** That is the momentum (kg·m/s), not the energy.

> Kinetic energy E_k = ½mv² (a number in joules, no direction).$q$, 1, $q$csca-prep · P1.9.t008$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 2 kg trolley has 100 J of kinetic energy. How fast is it moving?$q$, $q$[{"key": "a", "text": "$5\\sqrt{2}$ m/s"}, {"key": "b", "text": "100 m/s"}, {"key": "c", "text": "10 m/s"}, {"key": "d", "text": "50 m/s"}]$q$, 'c', $q$E_k = ½mv² → v² = 2E_k ÷ m.
v² = 2 × 100 ÷ 2 = 100.
v = 10 m/s.

Why not the others:
- **B:** That is v²; take the square root.
- **A:** You forgot the 2: v = √(2E_k/m).
- **D:** Rearrange ½mv² properly: v² = 2E_k/m.

> Kinetic energy E_k = ½mv² (a number in joules, no direction).$q$, 1, $q$csca-prep · P1.9.t008$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Trolley A (2 kg) moves right at 2 m/s and trolley B (2 kg) moves right at 2 m/s. What is their total momentum?$q$, $q$[{"key": "a", "text": "16 kg·m/s"}, {"key": "b", "text": "0 kg·m/s"}, {"key": "c", "text": "8 kg·m/s"}, {"key": "d", "text": "4 kg·m/s"}]$q$, 'c', $q$p = m₁u₁ + m₂u₂.
= 2 × 2 + 2 × 2 = 4 + 4.
= 8 kg·m/s.

Why not the others:
- **B:** Both move right: add the momenta.
- **A:** Multiply each mass by its OWN speed, then add.
- **D:** Include B’s momentum too.

> Total momentum = sum of each mass × its own velocity.$q$, 1, $q$csca-prep · P1.9.t011$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 2 kg rifle recoils at 4 m/s when it fires a 0.01 kg bullet. How fast does the bullet leave?$q$, $q$[{"key": "a", "text": "0.02 m/s"}, {"key": "b", "text": "8 m/s"}, {"key": "c", "text": "800 m/s"}, {"key": "d", "text": "4 m/s"}]$q$, 'c', $q$mv = MV.
v = 2 × 4 ÷ 0.01.
v = 800 m/s.

Why not the others:
- **A:** Upside down: the light bullet is much FASTER.
- **D:** The speeds are not equal; the MOMENTA are.
- **B:** That is the momentum; divide by the bullet’s mass.

> Equal and opposite momenta: mv = MV → v = MV/m.$q$, 1, $q$csca-prep · P1.9.t018$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$The total momentum of a system of objects stays constant when:$q$, $q$[{"key": "a", "text": "kinetic energy is conserved"}, {"key": "b", "text": "no external net force acts on the system"}, {"key": "c", "text": "the objects stick together"}, {"key": "d", "text": "the objects move at constant speed"}]$q$, 'b', $q$Internal forces come in equal and opposite pairs (Newton 3).
Their impulses cancel inside the system.
Only an EXTERNAL net force can change the total momentum.

Why not the others:
- **C:** Sticking is one type of collision; momentum is conserved in ALL collisions without external force.
- **A:** Kinetic energy and momentum are separate; momentum can be conserved while KE is lost.
- **D:** In a collision the speeds change; that doesn't stop momentum being conserved.$q$, 4, $q$csca-prep · P1.9.q001$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$In a collision where the two objects stick together:$q$, $q$[{"key": "a", "text": "both momentum and kinetic energy are conserved"}, {"key": "b", "text": "neither is conserved"}, {"key": "c", "text": "momentum is conserved but kinetic energy is not"}, {"key": "d", "text": "kinetic energy is conserved but momentum is not"}]$q$, 'c', $q$Momentum: conserved in every isolated collision.
Sticking = perfectly inelastic: some KE becomes heat, sound, deformation.
It loses the MOST kinetic energy of any collision type.

Why not the others:
- **D:** Momentum is always conserved (no external force); KE is the one lost.
- **A:** Both are conserved only in an ELASTIC collision.
- **B:** Momentum is still conserved.$q$, 4, $q$csca-prep · P1.9.q002$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Ball A hits an identical ball B (at rest) head-on in a perfectly elastic collision. Afterwards:$q$, $q$[{"key": "a", "text": "both move off together at half the speed"}, {"key": "b", "text": "A bounces back at the same speed and B stays still"}, {"key": "c", "text": "A stops and B moves off with A's original velocity"}, {"key": "d", "text": "both move forward at A's original speed"}]$q$, 'c', $q$Momentum: mu = mv₁ + mv₂.
Elastic (KE kept): ½mu² = ½mv₁² + ½mv₂².
The only solution with v₁ ≠ u is v₁ = 0, v₂ = u: the balls swap velocities (Newton's cradle).

Why not the others:
- **A:** That is the STICKING (inelastic) result; it loses KE.
- **B:** Then B would have no momentum and total momentum would flip sign — not conserved.
- **D:** That would double the momentum and the energy.$q$, 4, $q$csca-prep · P1.9.q003$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A gun recoils when it fires a bullet because:$q$, $q$[{"key": "a", "text": "the total momentum must stay zero, so the gun gets momentum opposite to the bullet's"}, {"key": "b", "text": "the bullet's kinetic energy is shared with the gun equally"}, {"key": "c", "text": "the gun has more mass than the bullet"}, {"key": "d", "text": "the exploding gas pushes the air, and the air pushes the gun"}]$q$, 'a', $q$Before firing everything is at rest: total momentum 0.
After firing: bullet p forward, so the gun needs p backward.
MV = mv: heavy gun, small V.

Why not the others:
- **C:** The mass difference explains why the recoil is SLOW, not why it happens.
- **B:** The KE is NOT shared equally: the light bullet gets almost all of it.
- **D:** It works in a vacuum too; the push is between the gas/bullet and the gun.$q$, 4, $q$csca-prep · P1.9.q004$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A bomb at rest explodes into two pieces. The total momentum of the pieces just after the explosion is:$q$, $q$[{"key": "a", "text": "zero"}, {"key": "b", "text": "equal to the momentum of the bigger piece"}, {"key": "c", "text": "larger than zero, because the pieces move fast"}, {"key": "d", "text": "equal to the bomb's kinetic energy"}]$q$, 'a', $q$The explosion forces are internal.
So the total momentum stays at its starting value: 0.
The pieces fly apart with equal and opposite momenta.

Why not the others:
- **D:** Momentum and energy are different quantities with different units.
- **C:** Each piece has momentum, but they point in opposite directions and cancel.
- **B:** The bigger piece's momentum is cancelled by the smaller piece's.$q$, 4, $q$csca-prep · P1.9.q005$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$After a recoil from rest, the two pieces have equal-size momenta. Which piece has more kinetic energy?$q$, $q$[{"key": "a", "text": "the lighter piece"}, {"key": "b", "text": "the heavier piece"}, {"key": "c", "text": "they have equal kinetic energy"}, {"key": "d", "text": "neither — kinetic energy is zero because the total momentum is zero"}]$q$, 'a', $q$Same size of p for both pieces.
KE = p²/(2m), so KE ∝ 1/m.
That is why a bullet is deadly while the gun's recoil is gentle.

Why not the others:
- **B:** KE = p²/(2m): same p, bigger m → smaller KE.
- **C:** Equal momenta don't give equal energies.
- **D:** Total momentum is 0 but both pieces move, so both have KE.$q$, 4, $q$csca-prep · P1.9.q006$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A heavy truck collides head-on with a small car. During the collision, the force of the truck on the car is:$q$, $q$[{"key": "a", "text": "larger than the force of the car on the truck"}, {"key": "b", "text": "equal in size and opposite in direction to the force of the car on the truck"}, {"key": "c", "text": "zero, because the truck hardly slows down"}, {"key": "d", "text": "smaller than the force of the car on the truck"}]$q$, 'b', $q$Action–reaction pairs are equal and opposite (Newton 3).
They act for the same time, so the impulses are equal and opposite.
The car changes velocity more because its mass is smaller (a = F/m).

Why not the others:
- **A:** Newton's third law: the forces are always equal and opposite, whatever the masses.
- **D:** The car pushes the truck exactly as hard as the truck pushes the car.
- **C:** The truck does slow (a little) — a force acts on it.$q$, 4, $q$csca-prep · P1.9.q007$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A rocket in space (no air) speeds up by:$q$, $q$[{"key": "a", "text": "using its kinetic energy to make momentum"}, {"key": "b", "text": "gravity pulling it forward"}, {"key": "c", "text": "pushing against the air behind it"}, {"key": "d", "text": "pushing hot gas backwards, so the rocket gains equal and opposite momentum"}]$q$, 'd', $q$The rocket and its exhaust gas form one system.
The gas is thrown backwards with momentum p.
So the rocket gains momentum p forwards — like a recoil, continuously.

Why not the others:
- **C:** There is no air in space to push against.
- **A:** Energy can't be turned into net momentum; momentum is conserved.
- **B:** Gravity in deep space is tiny and doesn't point along the rocket's path.$q$, 4, $q$csca-prep · P1.9.q008$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Which statement about collisions is correct?$q$, $q$[{"key": "a", "text": "After two objects stick, divide the total momentum by the mass of the moving one."}, {"key": "b", "text": "Momentum is lost when objects stick together."}, {"key": "c", "text": "In an elastic collision kinetic energy is also conserved."}, {"key": "d", "text": "Kinetic energy is conserved in every collision."}]$q$, 'c', $q$- **A** (false): Divide by the TOTAL mass.
- **B** (false): Momentum is conserved; kinetic energy is lost.
- **C** (true): That is the definition of elastic.
- **D** (false): Only in elastic collisions.$q$, 4, $q$csca-prep · P1.9.sp001$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$Which statement about collisions is incorrect?$q$, $q$[{"key": "a", "text": "When two objects stick together, kinetic energy is lost."}, {"key": "b", "text": "A 2 kg cart at 3 m/s sticking to a 1 kg cart at rest moves off at 1.5 m/s."}, {"key": "c", "text": "In an elastic collision kinetic energy is also conserved."}, {"key": "d", "text": "A 2 kg cart at 3 m/s sticking to a 1 kg cart at rest moves off at 2 m/s."}]$q$, 'b', $q$- **A** (true): Some becomes heat, sound and deformation.
- **B** (false): That halves the speed; with these masses v = 6/3 = 2 m/s.
- **C** (true): That is the definition of elastic.
- **D** (true): 6 = 3v → v = 2 m/s.$q$, 4, $q$csca-prep · P1.9.sp001$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 50 kg skater at rest on smooth ice throws a 2 kg ball forward at 10 m/s. Which statement is correct?$q$, $q$[{"key": "a", "text": "The skater's momentum is 50 × 10 = 500 kg·m/s."}, {"key": "b", "text": "The skater moves backwards at 0.4 m/s."}, {"key": "c", "text": "The skater moves backwards at 10 m/s."}, {"key": "d", "text": "The skater and the ball have equal kinetic energies."}]$q$, 'b', $q$- **A** (false): Her speed is 0.4 m/s, not 10 m/s: p = 20 kg·m/s.
- **B** (true): 50V = 2 × 10 → V = 0.4 m/s.
- **C** (false): Equal momenta, not equal speeds: V = 0.4 m/s.
- **D** (false): Ball 100 J, skater 4 J.$q$, 4, $q$csca-prep · P1.9.sp002$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 50 kg skater at rest on smooth ice throws a 2 kg ball forward at 10 m/s. Which statement is incorrect?$q$, $q$[{"key": "a", "text": "The total momentum after the throw is 20 kg·m/s forward."}, {"key": "b", "text": "The total momentum after the throw is zero."}, {"key": "c", "text": "The ball has more kinetic energy than the skater."}, {"key": "d", "text": "The skater moves backwards at 0.4 m/s."}]$q$, 'a', $q$- **A** (false): +20 (ball) − 20 (skater) = 0.
- **B** (true): It was zero before and no external horizontal force acts.
- **C** (true): 100 J vs 4 J: KE = p²/(2m).
- **D** (true): 50V = 2 × 10 → V = 0.4 m/s.$q$, 4, $q$csca-prep · P1.9.sp002$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 20 kg ball moving at 12 m/s hits a 40 kg cart at rest, and they move off together. What is their common speed?$q$, $q$[{"key": "a", "text": "6 m/s"}, {"key": "b", "text": "4 m/s"}, {"key": "c", "text": "8 m/s"}, {"key": "d", "text": "12 m/s"}]$q$, 'b', $q$Momentum before = 20 × 12 = 240 kg·m/s (the cart is at rest).
After: (20 + 40) × v = 240.
v = 240 ÷ 60 = 4 m/s.

Why not the others:
- **A:** Do not just halve the speed: momentum m₁u = (m₁ + m₂)v.
- **D:** The speed must drop: the same momentum is now shared by 60 kg.

> When bodies stick together, momentum is kept: m₁u = (m₁ + m₂)v. (Kinetic energy is NOT kept.)$q$, 4, $q$csca-prep · P1.9.t049$q$);
select pg_temp.addq('csca_phy', 1, 9, $q$A 60 kg skater standing still on smooth ice throws a 1 kg ball forwards at 12 m/s. How fast does the skater move backwards?$q$, $q$[{"key": "a", "text": "720 m/s"}, {"key": "b", "text": "0.2 m/s"}, {"key": "c", "text": "12 m/s"}, {"key": "d", "text": "0.4 m/s"}]$q$, 'b', $q$Before: everything at rest, total momentum 0.
After: MV = mv → 60 × V = 1 × 12 = 12.
V = 12 ÷ 60 = 0.2 m/s.

Why not the others:
- **C:** The skater is much heavier, so moves much more slowly: MV = mv.
- **A:** Upside down: V = mv ÷ M.

> Starting from rest, total momentum stays 0: the two parts move apart with MV = mv.$q$, 4, $q$csca-prep · P1.9.t050$q$);
