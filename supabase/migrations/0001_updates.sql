create table if not exists public.updates (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null default '',
  photo_url text,
  kind text not null default 'news' check (kind in ('news','event')),
  event_date date,
  published boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.updates enable row level security;
create policy "public reads published updates" on public.updates for select using (published);
create policy "signed-in staff manage updates" on public.updates for all to authenticated using (true) with check (true);
