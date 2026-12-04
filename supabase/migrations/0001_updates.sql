-- Matches what is live in the Supabase project (applied as create_updates_and_staff).
create table public.updates (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null default '',
  photo_url text,
  kind text not null default 'news' check (kind in ('news','event')),
  event_date date,
  published boolean not null default true,
  created_at timestamptz not null default now(),
  check (kind <> 'event' or event_date is not null)
);
create index updates_created_at_idx on public.updates (created_at desc);
alter table public.updates enable row level security;

create table public.staff (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.staff enable row level security;

create policy "public reads published updates" on public.updates for select using (published);
create policy "staff manage updates" on public.updates for all to authenticated
  using (exists (select 1 from public.staff s where s.user_id = (select auth.uid())))
  with check (exists (select 1 from public.staff s where s.user_id = (select auth.uid())));
