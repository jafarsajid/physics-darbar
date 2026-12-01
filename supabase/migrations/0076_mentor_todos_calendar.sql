-- Mentor's own to-do list (phone-widget style, date optional) and calendar routines
-- (weekly classes like "Sat/Mon/Wed 5 pm — Rafi"). Private to the mentor who owns them.

create table if not exists mentor_todos (
  id          uuid primary key default gen_random_uuid(),
  owner_id    uuid not null default auth.uid() references profiles(id) on delete cascade,
  text        text not null check (char_length(text) between 1 and 500),
  due_date    date,                       -- optional (Dhaka date)
  due_time    time,                       -- optional, only with a date
  done_at     timestamptz,                -- ticked; hidden, auto-cleared after 7 days
  remind_at   timestamptz,                -- for phone reminders (sent once the cron is on)
  reminded_at timestamptz,
  created_at  timestamptz not null default now(),
  check (due_time is null or due_date is not null)
);
create index if not exists mentor_todos_owner on mentor_todos (owner_id, done_at, due_date);
create index if not exists mentor_todos_remind on mentor_todos (remind_at) where done_at is null and reminded_at is null;
alter table mentor_todos enable row level security;
drop policy if exists own_rows on mentor_todos;
create policy own_rows on mentor_todos for all
  using (owner_id = auth.uid() and private.is_teacher())
  with check (owner_id = auth.uid() and private.is_teacher());

create table if not exists mentor_routines (
  id           uuid primary key default gen_random_uuid(),
  owner_id     uuid not null default auth.uid() references profiles(id) on delete cascade,
  title        text not null check (char_length(title) between 1 and 200),
  days         smallint[] not null check (coalesce(array_length(days, 1), 0) > 0),  -- 0 = Sunday … 6 = Saturday
  at_time      time,                       -- Dhaka local; null = no fixed time
  student_id   uuid references profiles(id) on delete set null,
  batch_id     uuid references batches(id) on delete set null,
  remind_min   smallint not null default 60,   -- minutes before; 0 = no reminder
  starts_on    date not null default (now() at time zone 'Asia/Dhaka')::date,
  active       boolean not null default true,
  created_at   timestamptz not null default now()
);
alter table mentor_routines enable row level security;
drop policy if exists own_rows on mentor_routines;
create policy own_rows on mentor_routines for all
  using (owner_id = auth.uid() and private.is_teacher())
  with check (owner_id = auth.uid() and private.is_teacher());

-- One day off (or a note) for a routine without changing the whole routine.
create table if not exists mentor_routine_days (
  routine_id  uuid not null references mentor_routines(id) on delete cascade,
  on_date     date not null,
  skipped     boolean not null default false,
  done        boolean not null default false,
  note        text,                          -- "what was taught" (class log)
  primary key (routine_id, on_date)
);
alter table mentor_routine_days enable row level security;
drop policy if exists own_rows on mentor_routine_days;
create policy own_rows on mentor_routine_days for all
  using (exists (select 1 from mentor_routines r where r.id = routine_id and r.owner_id = auth.uid()) and private.is_teacher())
  with check (exists (select 1 from mentor_routines r where r.id = routine_id and r.owner_id = auth.uid()) and private.is_teacher());
