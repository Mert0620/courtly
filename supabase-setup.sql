create table if not exists public.courtly_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"foods":[],"water":[],"training":[],"matches":[]}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.courtly_data enable row level security;
drop policy if exists "Users can read their own COURTLY data" on public.courtly_data;
drop policy if exists "Users can insert their own COURTLY data" on public.courtly_data;
drop policy if exists "Users can update their own COURTLY data" on public.courtly_data;
create policy "Users can read their own COURTLY data"
  on public.courtly_data for select to authenticated
  using (auth.uid() = user_id);
create policy "Users can insert their own COURTLY data"
  on public.courtly_data for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Users can update their own COURTLY data"
  on public.courtly_data for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
