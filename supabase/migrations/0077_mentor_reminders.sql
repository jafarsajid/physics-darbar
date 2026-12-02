-- Phone reminders for the mentor's own to-dos and routine classes, plus an 8 am summary.
-- The every-minute job from 0054 now also fires when a mentor reminder is due.

alter table mentor_routines add column if not exists next_remind_at timestamptz;
create index if not exists mentor_routines_remind on mentor_routines (next_remind_at) where active;

do $$ begin
  perform cron.unschedule('pd-announcements') where exists (select 1 from cron.job where jobname = 'pd-announcements');
  perform cron.unschedule('pd-digest') where exists (select 1 from cron.job where jobname = 'pd-digest');
end $$;

select cron.schedule('pd-announcements', '* * * * *', $cron$
  select net.http_post(
    url := 'https://physics-darbar.vercel.app/api/cron/announcements',
    headers := jsonb_build_object('content-type', 'application/json',
                                  'x-cron-secret', (select value from public.app_secrets where key = 'cron_secret')),
    body := '{}'::jsonb,
    timeout_milliseconds := 30000)
  where exists (select 1 from public.announcement_schedules where active and next_run_at <= now())
     or exists (select 1 from public.mentor_todos where done_at is null and reminded_at is null and remind_at <= now())
     or exists (select 1 from public.mentor_routines where active and next_remind_at <= now());
$cron$);

-- 08:00 Asia/Dhaka = 02:00 UTC
select cron.schedule('pd-digest', '0 2 * * *', $cron$
  select net.http_post(
    url := 'https://physics-darbar.vercel.app/api/cron/digest',
    headers := jsonb_build_object('content-type', 'application/json',
                                  'x-cron-secret', (select value from public.app_secrets where key = 'cron_secret')),
    body := '{}'::jsonb,
    timeout_milliseconds := 30000);
$cron$);
