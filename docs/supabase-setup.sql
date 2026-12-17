-- DV Manager - Supabase SECURE setup (multi-user, global access)
-- Run this in Supabase SQL Editor.

create table if not exists public.dv_records (
  id bigint generated always as identity primary key,
  user_id uuid references auth.users(id) on delete cascade,
  dv_no text not null,
  dv_date date,
  payee text,
  purpose text,
  mode text,
  check_no text,
  check_date date,
  total_amount numeric(14,2) default 0,
  status text,
  remarks text,
  prepared_by text,
  checked_by text,
  approved_by text,
  received_by text,
  cleared_date date,
  payload jsonb,
  updated_at timestamptz default now(),
  unique (user_id, dv_no)
);

create index if not exists idx_dv_records_user_id on public.dv_records(user_id);
create index if not exists idx_dv_records_status on public.dv_records(status);
create index if not exists idx_dv_records_check_no on public.dv_records(check_no);
create index if not exists idx_dv_records_dv_date on public.dv_records(dv_date);

alter table public.dv_records enable row level security;

-- Secure policies: each logged-in user can access only their own records
drop policy if exists "Users can read own dv_records" on public.dv_records;
create policy "Users can read own dv_records" on public.dv_records
  for select using (auth.uid() = user_id);

drop policy if exists "Users can insert own dv_records" on public.dv_records;
create policy "Users can insert own dv_records" on public.dv_records
  for insert with check (auth.uid() = user_id);

drop policy if exists "Users can update own dv_records" on public.dv_records;
create policy "Users can update own dv_records" on public.dv_records
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can delete own dv_records" on public.dv_records;
create policy "Users can delete own dv_records" on public.dv_records
  for delete using (auth.uid() = user_id);

-- OPTIONAL (NOT recommended for production): allow anon access for quick demo only
-- create policy "Anon demo read" on public.dv_records for select using (auth.role() = 'anon');
-- create policy "Anon demo insert" on public.dv_records for insert with check (auth.role() = 'anon');
-- create policy "Anon demo update" on public.dv_records for update using (auth.role() = 'anon');
-- create policy "Anon demo delete" on public.dv_records for delete using (auth.role() = 'anon');

-- After running:
-- 1) In Supabase Auth settings, enable Email provider.
-- 2) (Optional) disable email confirmation for quick testing, or keep it on for security.
-- 3) In DV Manager > Settings/Database: paste Project URL + anon key.
-- 4) Use "Secure Cloud Login (Email + Password)" on login screen.