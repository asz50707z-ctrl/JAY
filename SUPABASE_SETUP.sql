-- SITE CAM V3 private cloud setup
-- Run once in Supabase Dashboard > SQL Editor.
-- IMPORTANT: The photo bucket is private. Never make it public.
create extension if not exists pgcrypto;

create table if not exists public.sitecam_records (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  "createdAt" timestamptz not null default now(),
  created_at timestamptz not null default now(),
  project text,
  stage text,
  category text,
  position text,
  room text,
  trade text,
  condition_text text,
  description text,
  location text,
  note text,
  gps jsonb,
  photos jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

-- Migrate the earlier SITE CAM table without deleting existing rows.
alter table public.sitecam_records add column if not exists created_at timestamptz;
alter table public.sitecam_records add column if not exists stage text;
alter table public.sitecam_records add column if not exists position text;
alter table public.sitecam_records add column if not exists room text;
alter table public.sitecam_records add column if not exists trade text;
alter table public.sitecam_records add column if not exists condition_text text;
alter table public.sitecam_records add column if not exists description text;
alter table public.sitecam_records add column if not exists updated_at timestamptz not null default now();

update public.sitecam_records
set created_at = coalesce(created_at, "createdAt", now())
where created_at is null;

alter table public.sitecam_records alter column created_at set default now();
alter table public.sitecam_records alter column photos set default '[]'::jsonb;

alter table public.sitecam_records enable row level security;

drop policy if exists "Users can read own SITE CAM records" on public.sitecam_records;
create policy "Users can read own SITE CAM records"
on public.sitecam_records for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own SITE CAM records" on public.sitecam_records;
create policy "Users can insert own SITE CAM records"
on public.sitecam_records for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own SITE CAM records" on public.sitecam_records;
create policy "Users can update own SITE CAM records"
on public.sitecam_records for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own SITE CAM records" on public.sitecam_records;
create policy "Users can delete own SITE CAM records"
on public.sitecam_records for delete
to authenticated
using (auth.uid() = user_id);

create index if not exists sitecam_records_user_created_idx
on public.sitecam_records (user_id, created_at desc);

-- Create / enforce a PRIVATE bucket for engineering photos.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('sitecam-private', 'sitecam-private', false, 20971520, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update
set public = false,
    file_size_limit = 20971520,
    allowed_mime_types = array['image/jpeg','image/png','image/webp'];

-- Each user's files live under: <auth.uid()>/<record-id>/<photo-id>.jpg
drop policy if exists "SITE CAM users read own private photos" on storage.objects;
create policy "SITE CAM users read own private photos"
on storage.objects for select
to authenticated
using (bucket_id = 'sitecam-private' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "SITE CAM users upload own private photos" on storage.objects;
create policy "SITE CAM users upload own private photos"
on storage.objects for insert
to authenticated
with check (bucket_id = 'sitecam-private' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "SITE CAM users update own private photos" on storage.objects;
create policy "SITE CAM users update own private photos"
on storage.objects for update
to authenticated
using (bucket_id = 'sitecam-private' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'sitecam-private' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "SITE CAM users delete own private photos" on storage.objects;
create policy "SITE CAM users delete own private photos"
on storage.objects for delete
to authenticated
using (bucket_id = 'sitecam-private' and (storage.foldername(name))[1] = auth.uid()::text);

-- No public read policy is created. Public URLs must not be used for this bucket.
