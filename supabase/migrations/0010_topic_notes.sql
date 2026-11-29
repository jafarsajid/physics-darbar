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
