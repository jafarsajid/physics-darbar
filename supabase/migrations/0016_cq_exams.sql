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
