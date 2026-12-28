-- Silvania Unhas: cadastro sincronizado de clientes
-- Execute uma única vez no Supabase > SQL Editor > New query > Run.

create table if not exists public.clients (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  phone text not null,
  normalized_phone text not null,
  created_at timestamptz not null default now()
);

alter table public.clients enable row level security;

drop policy if exists clients_owner_all on public.clients;
create policy clients_owner_all
on public.clients
for all
to authenticated
using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.clients to authenticated;
