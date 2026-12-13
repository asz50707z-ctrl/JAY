-- SITE CAM Supabase setup
-- Run this once in Supabase Dashboard > SQL Editor.
create table if not exists public.sitecam_records (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  "createdAt" timestamptz not null,
  project text,
  category text,
  location text,
  note text,
  gps jsonb,
  photos jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.sitecam_records enable row level security;

drop policy if exists "Users can read own SITE CAM records" on public.sitecam_records;
create policy "Users can read own SITE CAM records"
on public.sitecam_records for select
using (auth.uid() = user_id);

drop policy if exists "Users can insert own SITE CAM records" on public.sitecam_records;
create policy "Users can insert own SITE CAM records"
on public.sitecam_records for insert
with check (auth.uid() = user_id);

drop policy if exists "Users can update own SITE CAM records" on public.sitecam_records;
create policy "Users can update own SITE CAM records"
on public.sitecam_records for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own SITE CAM records" on public.sitecam_records;
create policy "Users can delete own SITE CAM records"
on public.sitecam_records for delete
using (auth.uid() = user_id);

create index if not exists sitecam_records_user_created_idx
on public.sitecam_records (user_id, "createdAt" desc);
