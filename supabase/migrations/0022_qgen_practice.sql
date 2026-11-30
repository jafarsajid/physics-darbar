-- Question engine (templates that generate fresh questions), self-practice tracking,
-- mistake notebook (spaced review) and memorize cards.

create table qgen_items (
  id text primary key,                         -- e.g. "P1.2.t003"
  topic_id uuid references topics on delete set null,
  kind text not null check (kind in ('template', 'theory', 'statement_pool')),
  level smallint not null default 1,
  standard q_standard not null default 'csca',
  lang medium not null default 'en',
  data jsonb not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);
create index on qgen_items (topic_id) where active;

create table practice_attempts (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references profiles on delete cascade,
  topic_id uuid references topics on delete set null,
  item_id text not null,
  seed integer not null,
  level smallint not null default 1,
  chosen smallint,
  is_correct boolean not null,
  time_ms integer not null default 0,
  confidence text check (confidence in ('sure', 'unsure', 'guess')),
  from_review boolean not null default false,
  created_at timestamptz not null default now()
);
create index on practice_attempts (student_id, topic_id, created_at desc);

-- Leitner boxes: 1 → 1 day, 2 → 3, 3 → 7, 4 → 14, 5 → 30, then retired
create table mistake_cards (
  student_id uuid not null references profiles on delete cascade,
  item_id text not null,
  topic_id uuid references topics on delete set null,
  box smallint not null default 1,
  due_at timestamptz not null default now(),
  retired boolean not null default false,
  last_seed integer,
  updated_at timestamptz not null default now(),
  primary key (student_id, item_id)
);
create index on mistake_cards (student_id, due_at) where not retired;

create table memorize_groups (
  id text primary key,
  exam text not null default 'csca',
  position integer not null default 0,
  title text not null,
  why text,
  items jsonb not null
);
create table memorize_marks (
  student_id uuid not null references profiles on delete cascade,
  item_id text not null,
  known boolean not null,
  updated_at timestamptz not null default now(),
  primary key (student_id, item_id)
);

alter table qgen_items enable row level security;
alter table practice_attempts enable row level security;
alter table mistake_cards enable row level security;
alter table memorize_groups enable row level security;
alter table memorize_marks enable row level security;

create policy teacher_all on qgen_items for all using (private.is_teacher()) with check (private.is_teacher());
create policy teacher_all on practice_attempts for all using (private.is_teacher()) with check (private.is_teacher());
create policy mine on practice_attempts for select using (student_id = auth.uid());
create policy teacher_all on mistake_cards for all using (private.is_teacher()) with check (private.is_teacher());
create policy mine on mistake_cards for select using (student_id = auth.uid());
create policy teacher_all on memorize_groups for all using (private.is_teacher()) with check (private.is_teacher());
create policy signed_in_read on memorize_groups for select using (auth.uid() is not null);
create policy teacher_all on memorize_marks for all using (private.is_teacher()) with check (private.is_teacher());
create policy mine on memorize_marks for all using (student_id = auth.uid()) with check (student_id = auth.uid());

-- how many practisable items each topic has (engine items + bank MCQs)
create or replace function public.practice_counts(p_topics uuid[]) returns table (topic_id uuid, n bigint)
language sql stable security definer set search_path = public as $$
  select topic_id, count(*) from (
    select topic_id from qgen_items where active and topic_id = any(p_topics)
    union all
    select topic_id from questions where format = 'mcq' and review_status = 'approved' and topic_id = any(p_topics)
      and coalesce(source_note, '') not like 'csca-prep%' and coalesce(source_note, '') not like 'engine:%'
  ) x group by topic_id
$$;
revoke execute on function public.practice_counts(uuid[]) from public, anon;
grant execute on function public.practice_counts(uuid[]) to authenticated, service_role;
