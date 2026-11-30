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
