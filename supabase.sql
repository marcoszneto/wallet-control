-- Wallet Control: banco de dados com uma conta por pessoa.
-- Como usar: no painel do Supabase, abra "SQL Editor", cole este arquivo inteiro e clique em "Run".
-- Pode rodar mais de uma vez sem problema.

-- Cada pedaço dos dados de uma pessoa vira uma linha:
--   key = 'config'        -> orçamento, metas, categorias criadas, categorias aprendidas
--   key = 'm-AAAA-MM'     -> lançamentos de um mês
--   key = 'f-<id>'        -> uma fatura do cartão importada
create table if not exists public.docs (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  key        text        not null check (char_length(key) between 1 and 120),
  body       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

-- Segurança: cada pessoa só lê e grava as próprias linhas.
alter table public.docs enable row level security;

drop policy if exists "docs: ler os proprios"    on public.docs;
drop policy if exists "docs: criar os proprios"  on public.docs;
drop policy if exists "docs: alterar os proprios" on public.docs;
drop policy if exists "docs: apagar os proprios" on public.docs;

create policy "docs: ler os proprios" on public.docs
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "docs: criar os proprios" on public.docs
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "docs: alterar os proprios" on public.docs
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "docs: apagar os proprios" on public.docs
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Só quem está logado acessa a tabela; visitantes sem login não acessam nada.
revoke all on public.docs from anon;
grant select, insert, update, delete on public.docs to authenticated;
