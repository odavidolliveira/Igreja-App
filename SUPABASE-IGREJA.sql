-- Igreja APP — tabelas e segurança (RLS)
-- Rodar UMA VEZ no Supabase SQL Editor (mesmo projeto da Rede/Jarvis).
-- Começa do zero: apaga as 6 tabelas antigas e cria tudo de novo.
-- Os dados do app ficam na conta, não no aparelho: cada conta só vê
-- os seus dados (diário, leituras marcadas, perfil) e as igrejas que
-- ela criou ou entrou. Nada fica no localStorage do aparelho.

-- 0. Limpar tudo antes de criar de novo
drop table if exists public.igreja_diario cascade;
drop table if exists public.igreja_lidas cascade;
drop table if exists public.igreja_membros cascade;
drop table if exists public.igreja_posts cascade;
drop table if exists public.igreja_igrejas cascade;
drop table if exists public.igreja_perfis cascade;

-- 1. Perfil de cada conta (nome, e-mail e data de início da leitura)
create table public.igreja_perfis (
  usuario_id uuid primary key references auth.users(id) on delete cascade,
  nome text not null,
  email text not null,
  inicio date not null default current_date
);

-- 2. Igrejas (o id é o nome em formato de link, ex: adebras)
create table public.igreja_igrejas (
  id text primary key,
  nome text not null,
  ministerio text not null default '',
  cidade text not null,
  endereco text not null,
  pastor text not null,
  cargo text not null default 'Pastor',
  dono_id uuid references auth.users(id) on delete set null,
  dono_email text not null default '',
  foto text not null default '',
  link text not null,
  tema text not null default 'Ciano',
  criado_em timestamptz not null default now()
);

-- 3. Membros de cada igreja (pendente até o pastor aprovar)
create table public.igreja_membros (
  id uuid primary key default gen_random_uuid(),
  igreja_id text not null references public.igreja_igrejas(id) on delete cascade,
  usuario_id uuid references auth.users(id) on delete set null,
  nome text not null,
  papel text not null default 'Ovelha',
  status text not null default 'pendente',
  email text not null,
  unique (igreja_id, email)
);

-- 4. Mural (avisos, cultos, eventos, pedidos de oração)
create table public.igreja_posts (
  id uuid primary key default gen_random_uuid(),
  igreja_id text not null references public.igreja_igrejas(id) on delete cascade,
  cat text not null,
  texto text not null,
  quem text not null,
  quando text not null default 'Agora',
  criado_em timestamptz not null default now()
);

-- 5. Diário: só o dono da conta vê o que escreveu (um por dia, por igreja)
create table public.igreja_diario (
  usuario_id uuid not null references auth.users(id) on delete cascade,
  igreja_id text not null references public.igreja_igrejas(id) on delete cascade,
  dia int not null,
  texto text not null default '',
  primary key (usuario_id, igreja_id, dia)
);

-- 6. Dias marcados como lidos: um por dia, por conta
create table public.igreja_lidas (
  usuario_id uuid not null references auth.users(id) on delete cascade,
  dia int not null,
  primary key (usuario_id, dia)
);

-- Permissão de uso para contas logadas
grant select, insert, update, delete on public.igreja_perfis to authenticated;
grant select, insert, update, delete on public.igreja_igrejas to authenticated;
grant select, insert, update, delete on public.igreja_membros to authenticated;
grant select, insert, update, delete on public.igreja_posts to authenticated;
grant select, insert, update, delete on public.igreja_diario to authenticated;
grant select, insert, update, delete on public.igreja_lidas to authenticated;

-- Segurança por linha (RLS) ligada em todas
alter table public.igreja_perfis enable row level security;
alter table public.igreja_igrejas enable row level security;
alter table public.igreja_membros enable row level security;
alter table public.igreja_posts enable row level security;
alter table public.igreja_diario enable row level security;
alter table public.igreja_lidas enable row level security;

-- PERFIS: cada conta só vê e mexe no seu
create policy "perfil proprio leitura" on public.igreja_perfis
  for select using (auth.uid() = usuario_id);
create policy "perfil proprio cria" on public.igreja_perfis
  for insert with check (auth.uid() = usuario_id);
create policy "perfil proprio muda" on public.igreja_perfis
  for update using (auth.uid() = usuario_id);

-- IGREJAS: qualquer conta logada vê e busca; só o dono edita ou apaga
create policy "igrejas leitura" on public.igreja_igrejas
  for select using (auth.role() = 'authenticated');
create policy "igrejas cria" on public.igreja_igrejas
  for insert with check (auth.uid() = dono_id);
create policy "igrejas dono muda" on public.igreja_igrejas
  for update using (auth.uid() = dono_id);
create policy "igrejas dono apaga" on public.igreja_igrejas
  for delete using (auth.uid() = dono_id);

-- MEMBROS: qualquer conta logada vê; entrar cria o pedido pendente;
-- só o dono da igreja aprova ou exclui
create policy "membros leitura" on public.igreja_membros
  for select using (auth.role() = 'authenticated');
create policy "membros entra" on public.igreja_membros
  for insert with check (auth.role() = 'authenticated');
create policy "membros dono muda" on public.igreja_membros
  for update using (exists (
    select 1 from public.igreja_igrejas g
    where g.id = igreja_membros.igreja_id and g.dono_id = auth.uid()
  ));
create policy "membros dono apaga" on public.igreja_membros
  for delete using (exists (
    select 1 from public.igreja_igrejas g
    where g.id = igreja_membros.igreja_id and g.dono_id = auth.uid()
  ));

-- MURAL: qualquer conta logada vê e publica; só o dono da igreja apaga
create policy "posts leitura" on public.igreja_posts
  for select using (auth.role() = 'authenticated');
create policy "posts publica" on public.igreja_posts
  for insert with check (auth.role() = 'authenticated');
create policy "posts dono muda" on public.igreja_posts
  for update using (exists (
    select 1 from public.igreja_igrejas g
    where g.id = igreja_posts.igreja_id and g.dono_id = auth.uid()
  ));
create policy "posts dono apaga" on public.igreja_posts
  for delete using (exists (
    select 1 from public.igreja_igrejas g
    where g.id = igreja_posts.igreja_id and g.dono_id = auth.uid()
  ));

-- DIÁRIO: só a própria conta
create policy "diario proprio leitura" on public.igreja_diario
  for select using (auth.uid() = usuario_id);
create policy "diario proprio cria" on public.igreja_diario
  for insert with check (auth.uid() = usuario_id);
create policy "diario proprio muda" on public.igreja_diario
  for update using (auth.uid() = usuario_id);
create policy "diario proprio apaga" on public.igreja_diario
  for delete using (auth.uid() = usuario_id);

-- LEITURAS MARCADAS: só a própria conta
create policy "lidas proprio leitura" on public.igreja_lidas
  for select using (auth.uid() = usuario_id);
create policy "lidas proprio cria" on public.igreja_lidas
  for insert with check (auth.uid() = usuario_id);
create policy "lidas proprio muda" on public.igreja_lidas
  for update using (auth.uid() = usuario_id);
create policy "lidas proprio apaga" on public.igreja_lidas
  for delete using (auth.uid() = usuario_id);
