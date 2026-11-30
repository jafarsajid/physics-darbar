-- Physics Darbar: whole database in one file (all migrations in order). Generated 2026-11-30.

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
