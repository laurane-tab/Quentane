-- À coller dans Supabase > SQL Editor > New query, puis « Run ».
-- On peut le relancer sans risque : rien n'est effacé.
--
-- Chaque ligne appartient à un « couple » : le code secret qu'on tape dans l'app,
-- une fois sur chacun de nos téléphones. L'app l'envoie à chaque requête
-- (en-tête « x-couple ») et la base ne montre que les lignes de ce code.
-- Le code n'est écrit nulle part dans le site : sans lui, on ne voit rien.

create or replace function public.code_couple() returns text
language sql stable as $$
  select coalesce(current_setting('request.headers', true)::json ->> 'x-couple', '')
$$;

-- Les titres cochés « On l'a vu »
create table if not exists public.vus (
  couple text not null,
  id     text not null,
  vu_le  timestamptz default now(),
  primary key (couple, id)
);

-- Le carnet « Vus » : nos ajouts, notes et avis
create table if not exists public.carnet (
  couple text not null,
  id     text not null,
  data   jsonb not null,
  maj    timestamptz default now(),
  primary key (couple, id)
);

alter table public.vus    enable row level security;
alter table public.carnet enable row level security;

-- (anciennes règles, trop ouvertes, si une version précédente a été installée)
drop policy if exists "lecture"         on public.vus;
drop policy if exists "ajout"           on public.vus;
drop policy if exists "maj"             on public.vus;
drop policy if exists "retrait"         on public.vus;
drop policy if exists "carnet lecture"  on public.carnet;
drop policy if exists "carnet ajout"    on public.carnet;
drop policy if exists "carnet maj"      on public.carnet;
drop policy if exists "vus du couple"    on public.vus;
drop policy if exists "carnet du couple" on public.carnet;

create policy "vus du couple" on public.vus for all
  using (couple = public.code_couple())
  with check (couple = public.code_couple() and length(couple) >= 16);

create policy "carnet du couple" on public.carnet for all
  using (couple = public.code_couple())
  with check (couple = public.code_couple() and length(couple) >= 16);

grant select, insert, update, delete on public.vus, public.carnet to anon;
