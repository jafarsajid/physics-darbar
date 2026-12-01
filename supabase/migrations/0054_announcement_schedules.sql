-- Scheduled announcements: "once" (send at a set date-time, like a scheduled message)
-- and "weekly" (an alarm-like reminder on chosen weekdays at a set time, Asia/Dhaka).
-- A pg_cron job pings the site every minute, but only when something is due;
-- the site route sends it as a normal announcement (+ phone push) and moves next_run_at.

create table if not exists announcement_schedules (
  id                 uuid primary key default gen_random_uuid(),
  kind               text not null check (kind in ('once', 'weekly')),
  title              text not null,
  body               text,
  pinned             boolean not null default false,
  target_program_id  uuid references programs(id) on delete cascade,
  target_batch_id    uuid references batches(id) on delete cascade,
  target_student_id  uuid references profiles(id) on delete cascade,  -- all null = everyone
  send_at            timestamptz,                 -- once
  days               smallint[],                  -- weekly: 0 = Sunday … 6 = Saturday
  at_time            time,                        -- weekly: Dhaka local time
  next_run_at        timestamptz,
  active             boolean not null default true,
  runs               int not null default 0,
  last_run_at        timestamptz,
  created_at         timestamptz not null default now(),
  check (kind <> 'once' or send_at is not null),
  check (kind <> 'weekly' or (at_time is not null and coalesce(array_length(days, 1), 0) > 0))
);
create index if not exists announcement_schedules_due on announcement_schedules (next_run_at) where active;
alter table announcement_schedules enable row level security;
drop policy if exists teacher_all on announcement_schedules;
create policy teacher_all on announcement_schedules for all using (private.is_teacher()) with check (private.is_teacher());

-- Shared secret between the cron job and the site route (service role only, like the VAPID keys).
insert into app_secrets (key, value)
values ('cron_secret', replace(gen_random_uuid()::text, '-', '') || replace(gen_random_uuid()::text, '-', ''))
on conflict (key) do nothing;

create extension if not exists pg_net;
create extension if not exists pg_cron;

do $$ begin
  perform cron.unschedule('pd-announcements') where exists (select 1 from cron.job where jobname = 'pd-announcements');
end $$;

select cron.schedule('pd-announcements', '* * * * *', $cron$
  select net.http_post(
    url := 'https://physics-darbar.vercel.app/api/cron/announcements',
    headers := jsonb_build_object('content-type', 'application/json',
                                  'x-cron-secret', (select value from public.app_secrets where key = 'cron_secret')),
    body := '{}'::jsonb,
    timeout_milliseconds := 30000)
  where exists (select 1 from public.announcement_schedules where active and next_run_at <= now());
$cron$);
