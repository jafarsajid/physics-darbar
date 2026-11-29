-- ALL-IN-ONE setup for a NEW Supabase project: paste once into SQL Editor and Run.

-- ===== supabase/migrations/0001_schema.sql =====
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

-- ===== supabase/migrations/0002_seed_syllabus.sql =====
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

-- ===== supabase/migrations/0003_multi_subject.sql =====
-- Multi-subject support: Physics now, Higher Math & ICT next, Chemistry (or anything) later.
-- Everything else (questions, coverage, reports) already hangs off subject → chapter,
-- so a new subject is just new rows here — no code or schema change.

alter table subjects
  add column discipline text not null default 'physics',  -- physics | math | ict | chemistry | ...
  add column level      text not null default 'hsc',      -- hsc | admission | csca
  add column is_active  boolean not null default true;

update subjects set discipline = 'physics' where code in ('phy1','phy2');

-- Which subjects a batch studies (a batch can take several)
create table batch_subjects (
  batch_id   uuid not null references batches(id) on delete cascade,
  subject_id uuid not null references subjects(id) on delete cascade,
  primary key (batch_id, subject_id)
);
alter table batch_subjects enable row level security;
create policy teacher_all on batch_subjects for all using (is_teacher()) with check (is_teacher());
create policy my_batch_subjects on batch_subjects for select using (batch_id in (select my_batch_ids()));

-- Higher Math and ICT — chapters only (DRAFT); topics are added from the panel.
insert into subjects (code, name_bn, name_en, position, discipline) values
  ('hmath1', 'উচ্চতর গণিত ১ম পত্র', 'Higher Mathematics 1st Paper', 3, 'math'),
  ('hmath2', 'উচ্চতর গণিত ২য় পত্র', 'Higher Mathematics 2nd Paper', 4, 'math'),
  ('ict',    'তথ্য ও যোগাযোগ প্রযুক্তি', 'Information and Communication Technology', 5, 'ict');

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
  ('ict', 1, 'তথ্য ও যোগাযোগ প্রযুক্তি: বিশ্ব ও বাংলাদেশ প্রেক্ষিত', 'ICT: Global and Bangladesh Perspective'),
  ('ict', 2, 'কমিউনিকেশন সিস্টেমস ও নেটওয়ার্কিং', 'Communication Systems and Networking'),
  ('ict', 3, 'সংখ্যা পদ্ধতি ও ডিজিটাল ডিভাইস', 'Number Systems and Digital Devices'),
  ('ict', 4, 'ওয়েব ডিজাইন পরিচিতি ও HTML', 'Introduction to Web Design and HTML'),
  ('ict', 5, 'প্রোগ্রামিং ভাষা', 'Programming Languages'),
  ('ict', 6, 'ডেটাবেজ ম্যানেজমেন্ট সিস্টেম', 'Database Management Systems')
) as c(code, number, name_bn, name_en)
join subjects s on s.code = c.code;

-- ===== supabase/migrations/0003_subjects.sql =====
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

-- ===== supabase/migrations/0004_private_helpers.sql =====
-- Keep RLS helper functions out of the public API (not callable via /rest/v1/rpc)
create schema if not exists private;
alter function public.is_teacher() set schema private;
alter function public.my_batch_ids() set schema private;
revoke all on function private.is_teacher() from public, anon;
revoke all on function private.my_batch_ids() from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.is_teacher() to authenticated;
grant execute on function private.my_batch_ids() to authenticated;
