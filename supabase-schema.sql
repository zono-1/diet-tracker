-- Diet Tracker: execute this entire file in Supabase SQL Editor.
-- Every record belongs to the authenticated user who created it.
create table if not exists public.tracker_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('meal', 'weight', 'exercise', 'todo', 'shopping')),
  entry_date date not null default current_date,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists tracker_records_user_date_idx
  on public.tracker_records (user_id, entry_date desc);

alter table public.tracker_records enable row level security;

drop policy if exists "Users can read their own tracker records" on public.tracker_records;
create policy "Users can read their own tracker records"
  on public.tracker_records for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own tracker records" on public.tracker_records;
create policy "Users can insert their own tracker records"
  on public.tracker_records for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own tracker records" on public.tracker_records;
create policy "Users can update their own tracker records"
  on public.tracker_records for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own tracker records" on public.tracker_records;
create policy "Users can delete their own tracker records"
  on public.tracker_records for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.tracker_records to authenticated;