-- Secret link so the mentor's phone calendar (Google/Apple) can subscribe to his routines and dated to-dos.
create table if not exists mentor_feeds (
  owner_id    uuid primary key default auth.uid() references profiles(id) on delete cascade,
  token       text not null unique default replace(gen_random_uuid()::text, '-', '') || replace(gen_random_uuid()::text, '-', ''),
  created_at  timestamptz not null default now()
);
alter table mentor_feeds enable row level security;
drop policy if exists own_rows on mentor_feeds;
create policy own_rows on mentor_feeds for all
  using (owner_id = auth.uid() and private.is_teacher())
  with check (owner_id = auth.uid() and private.is_teacher());
