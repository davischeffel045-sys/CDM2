-- Painel de Agendas: tabela de armazenamento (execute no SQL Editor do Supabase)
create table if not exists public.painel_store (
  key        text primary key,
  value      jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.painel_store enable row level security;

drop policy if exists "painel_select" on public.painel_store;
drop policy if exists "painel_insert" on public.painel_store;
drop policy if exists "painel_update" on public.painel_store;

create policy "painel_select" on public.painel_store
  for select to anon, authenticated using (true);

create policy "painel_insert" on public.painel_store
  for insert to anon, authenticated
  with check (key in ('painel_agendas_users_v2','painel_agendas_items_v2','painel_agendas_options_v2'));

create policy "painel_update" on public.painel_store
  for update to anon, authenticated
  using (key in ('painel_agendas_users_v2','painel_agendas_items_v2','painel_agendas_options_v2'))
  with check (key in ('painel_agendas_users_v2','painel_agendas_items_v2','painel_agendas_options_v2'));
-- Sem policy de DELETE: ninguém consegue apagar linhas pelo site.
