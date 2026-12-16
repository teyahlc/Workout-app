-- Repstack: run this once in Supabase → SQL Editor.
-- Safe to run in the same project as My money (it only adds one new table).
create table if not exists public.repstack_data (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.repstack_data enable row level security;

drop policy if exists "repstack read own"   on public.repstack_data;
drop policy if exists "repstack insert own" on public.repstack_data;
drop policy if exists "repstack update own" on public.repstack_data;
drop policy if exists "repstack delete own" on public.repstack_data;

create policy "repstack read own"   on public.repstack_data for select to authenticated using (auth.uid() = user_id);
create policy "repstack insert own" on public.repstack_data for insert to authenticated with check (auth.uid() = user_id);
create policy "repstack update own" on public.repstack_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "repstack delete own" on public.repstack_data for delete to authenticated using (auth.uid() = user_id);

grant select, insert, update, delete on public.repstack_data to authenticated;
revoke all on public.repstack_data from anon;
