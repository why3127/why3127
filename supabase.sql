-- Supabase SQL Editor 執行
create table if not exists public.project_snapshots (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null,
 updated_at timestamptz not null default now()
);
alter table public.project_snapshots enable row level security;
create policy "read own snapshot" on public.project_snapshots for select using (auth.uid() = user_id);
create policy "insert own snapshot" on public.project_snapshots for insert with check (auth.uid() = user_id);
create policy "update own snapshot" on public.project_snapshots for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
