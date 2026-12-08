-- Weather Edge account storage. Paste into Supabase → SQL Editor → New query → Run.
-- One row per user. Row-level security means each signed-in user can only see and change their own row.
-- The Polymarket key is stored in enc_key already encrypted in the browser with the user's password.

create table if not exists public.weather_edge_data (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  enc_key    text,
  enc_salt   text,
  updated_at timestamptz not null default now()
);

alter table public.weather_edge_data enable row level security;

drop policy if exists "read own row" on public.weather_edge_data;
drop policy if exists "insert own row" on public.weather_edge_data;
drop policy if exists "update own row" on public.weather_edge_data;
drop policy if exists "delete own row" on public.weather_edge_data;

create policy "read own row" on public.weather_edge_data
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own row" on public.weather_edge_data
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own row" on public.weather_edge_data
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "delete own row" on public.weather_edge_data
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.weather_edge_data from anon;
grant select, insert, update, delete on public.weather_edge_data to authenticated;
