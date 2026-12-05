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

-- =====================================================================
-- Perfis: nome de usuário, nome de exibição e foto (40×40) de cada conta
-- =====================================================================
create table if not exists public.perfis (
  user_id    uuid        primary key references auth.users (id) on delete cascade,
  usuario    text        not null unique check (usuario ~ '^[a-z0-9._]{3,20}$'),
  nome       text        check (nome is null or char_length(nome) <= 40),
  avatar     text        check (avatar is null or (char_length(avatar) < 20000 and avatar ~ '^data:image/(png|jpeg|webp);base64,')),
  atualizado timestamptz not null default now()
);

-- Foto grande (até 512×512) para o painel do perfil e o cartão do login.
alter table public.perfis add column if not exists foto_grande text;
alter table public.perfis drop constraint if exists perfis_foto_grande_check;
alter table public.perfis add constraint perfis_foto_grande_check
  check (foto_grande is null or (char_length(foto_grande) < 300000 and foto_grande ~ '^data:image/(png|jpeg|webp);base64,'));

alter table public.perfis enable row level security;

drop policy if exists "perfis: ler o proprio"    on public.perfis;
drop policy if exists "perfis: criar o proprio"  on public.perfis;
drop policy if exists "perfis: alterar o proprio" on public.perfis;

create policy "perfis: ler o proprio" on public.perfis
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "perfis: criar o proprio" on public.perfis
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "perfis: alterar o proprio" on public.perfis
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- O nome de usuário é fixo: a conta só pode alterar o nome de exibição e a foto.
-- (Quem administra o projeto ainda pode trocar um nome de usuário pelo
--  Table Editor ou pelo SQL Editor do Supabase, se for realmente necessário.)
revoke all on public.perfis from anon;
revoke update on public.perfis from authenticated;
grant select, insert on public.perfis to authenticated;
grant update (nome, avatar, foto_grande, atualizado) on public.perfis to authenticated;

-- Cria o perfil automaticamente quando uma conta nova é criada,
-- com o nome de usuário escolhido no cadastro.
create or replace function public.criar_perfil()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.perfis (user_id, usuario)
  values (new.id, lower(coalesce(nullif(new.raw_user_meta_data ->> 'usuario', ''),
                                 'user' || substr(replace(new.id::text, '-', ''), 1, 10))));
  return new;
end $$;

drop trigger if exists ao_criar_conta on auth.users;
create trigger ao_criar_conta after insert on auth.users
  for each row execute function public.criar_perfil();

-- Cadastro: confere se o nome de usuário está livre.
create or replace function public.usuario_disponivel(nome text)
returns boolean language sql stable security definer set search_path = '' as $$
  -- $1 = nome digitado (a tabela também tem uma coluna "nome", por isso não usar o nome do parâmetro)
  select not exists (select 1 from public.perfis p where p.usuario = lower(trim(ltrim($1, '@'))));
$$;

-- Login por nome de usuário: devolve o e-mail da conta para o app entrar com a senha.
create or replace function public.email_por_usuario(nome text)
returns text language sql stable security definer set search_path = '' as $$
  -- $1 = nome digitado (a tabela também tem uma coluna "nome", por isso não usar o nome do parâmetro)
  select u.email from auth.users u join public.perfis p on p.user_id = u.id
  where p.usuario = lower(trim(ltrim($1, '@')));
$$;

revoke all on function public.usuario_disponivel(text) from public;
revoke all on function public.email_por_usuario(text)  from public;
grant execute on function public.usuario_disponivel(text) to anon, authenticated;
grant execute on function public.email_por_usuario(text)  to anon, authenticated;
