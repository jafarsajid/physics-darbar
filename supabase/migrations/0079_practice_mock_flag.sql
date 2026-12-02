-- Mark answers given inside a timed mock test so reports can show practice and mock separately.
alter table practice_attempts add column if not exists is_mock boolean not null default false;
