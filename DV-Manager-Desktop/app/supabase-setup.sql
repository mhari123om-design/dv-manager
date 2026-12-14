-- DV Manager - Supabase table setup (run in Supabase SQL Editor)
-- This creates a free cloud table for storing disbursement voucher records.

create table if not exists public.dv_records (
  id bigint generated always as identity primary key,
  dv_no text unique not null,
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
  updated_at timestamptz default now()
);

-- Helpful index for searching/monitoring
create index if not exists idx_dv_records_status on public.dv_records(status);
create index if not exists idx_dv_records_check_no on public.dv_records(check_no);
create index if not exists idx_dv_records_dv_date on public.dv_records(dv_date);

-- SIMPLE DEMO POLICIES (for quick setup)
-- For production, tighten these policies to authenticated users only.
alter table public.dv_records enable row level security;

drop policy if exists "Allow anon read dv_records" on public.dv_records;
create policy "Allow anon read dv_records" on public.dv_records
  for select using (true);

drop policy if exists "Allow anon insert dv_records" on public.dv_records;
create policy "Allow anon insert dv_records" on public.dv_records
  for insert with check (true);

drop policy if exists "Allow anon update dv_records" on public.dv_records;
create policy "Allow anon update dv_records" on public.dv_records
  for update using (true) with check (true);

drop policy if exists "Allow anon delete dv_records" on public.dv_records;
create policy "Allow anon delete dv_records" on public.dv_records
  for delete using (true);

-- Done.
-- Next: in DV Manager app > Settings / Database, choose "Supabase Cloud", paste your Project URL and anon key, and click Test Connection.