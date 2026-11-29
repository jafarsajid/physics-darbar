-- Keep RLS helper functions out of the public API (not callable via /rest/v1/rpc)
create schema if not exists private;
alter function public.is_teacher() set schema private;
alter function public.my_batch_ids() set schema private;
revoke all on function private.is_teacher() from public, anon;
revoke all on function private.my_batch_ids() from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.is_teacher() to authenticated;
grant execute on function private.my_batch_ids() to authenticated;
