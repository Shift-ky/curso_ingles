create table if not exists public.user_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"words":[],"points":0,"reviewed":{},"quiz":{"attempts":0,"correct":0}}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_progress enable row level security;
revoke all on table public.user_progress from anon, authenticated;
grant select, insert, update on table public.user_progress to authenticated;

create policy "Users read their own progress"
  on public.user_progress for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users create their own progress"
  on public.user_progress for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users update their own progress"
  on public.user_progress for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

