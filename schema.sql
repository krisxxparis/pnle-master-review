-- Run this in the Supabase SQL Editor.
create table if not exists public.attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  np text not null check (np in ('NP I','NP II','NP III','NP IV','NP V')),
  mode text not null check (mode in ('study','exam')),
  score integer not null,
  total integer not null,
  percentage numeric(5,2) not null,
  seconds_used integer not null default 0,
  weak_topics text[] not null default '{}',
  created_at timestamptz not null default now()
);
alter table public.attempts enable row level security;
create policy "Users can read their own attempts" on public.attempts
  for select using (auth.uid() = user_id);
create policy "Users can insert their own attempts" on public.attempts
  for insert with check (auth.uid() = user_id);
create policy "Users can delete their own attempts" on public.attempts
  for delete using (auth.uid() = user_id);
