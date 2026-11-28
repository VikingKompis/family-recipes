-- GymKompis account sync. Run once in the Supabase SQL editor for the project.
create table if not exists public.gymkompis_data (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.gymkompis_data enable row level security;

-- Each signed-in user can read and write only their own row.
create policy "own row can read"   on public.gymkompis_data for select using (auth.uid() = user_id);
create policy "own row can insert" on public.gymkompis_data for insert with check (auth.uid() = user_id);
create policy "own row can update" on public.gymkompis_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update on public.gymkompis_data to authenticated;
