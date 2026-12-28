create table public.planner (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null
);
alter table public.planner enable row level security;
grant select, insert, update on public.planner to authenticated;
create policy "own planner only" on public.planner
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
