-- Prima Mitra Pools lead capture
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 2 and 100),
  phone text not null check (char_length(phone) between 8 and 30),
  service text not null check (char_length(service) between 2 and 120),
  message text check (message is null or char_length(message) <= 2000),
  created_at timestamptz not null default now()
);

alter table public.leads enable row level security;
revoke all on table public.leads from anon, authenticated;
grant insert on table public.leads to anon;

create policy "Public can submit lead requests"
on public.leads for insert to anon
with check (
  char_length(name) between 2 and 100
  and char_length(phone) between 8 and 30
  and char_length(service) between 2 and 120
  and (message is null or char_length(message) <= 2000)
);
