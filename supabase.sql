-- À coller dans Supabase > SQL Editor > New query, puis Run.
create table if not exists public.vus (
  couple text not null,
  id     text not null,
  vu_le  timestamptz default now(),
  primary key (couple, id)
);
alter table public.vus enable row level security;
-- Accès avec la clé publique de l'app. Le « coupleCode » secret sert de mot de passe partagé :
-- choisissez-le long et impossible à deviner.
create policy "lecture" on public.vus for select using (true);
create policy "ajout"   on public.vus for insert with check (length(couple) >= 16);
create policy "maj"     on public.vus for update using (true) with check (length(couple) >= 16);
create policy "retrait" on public.vus for delete using (true);
-- Mises à jour en direct entre les deux téléphones
alter publication supabase_realtime add table public.vus;

-- Le carnet « Vus » : nos ajouts, notes et avis, partagés entre nos deux téléphones.
create table if not exists public.carnet (
  couple text not null,
  id     text not null,
  data   jsonb not null,
  maj    timestamptz default now(),
  primary key (couple, id)
);
alter table public.carnet enable row level security;
create policy "carnet lecture" on public.carnet for select using (true);
create policy "carnet ajout"   on public.carnet for insert with check (length(couple) >= 16);
create policy "carnet maj"     on public.carnet for update using (true) with check (length(couple) >= 16);
alter publication supabase_realtime add table public.carnet;
