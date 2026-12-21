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
