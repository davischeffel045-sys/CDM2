-- Execute este script no SQL Editor do seu projeto Supabase
create table if not exists public.painel_store (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.painel_store enable row level security;

drop policy if exists "Acesso anonimo painel_store" on public.painel_store;
create policy "Acesso anonimo painel_store"
  on public.painel_store
  for all
  to anon
  using (true)
  with check (true);

GRANT SELECT, INSERT, UPDATE ON public.painel_store TO anon;
