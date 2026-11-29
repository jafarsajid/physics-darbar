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
