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
