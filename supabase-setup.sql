-- À coller dans Supabase > SQL Editor > New query, puis "Run".
create table if not exists public.reports (
  id bigint generated always as identity primary key,
  kind text not null check (kind in ('police','accident','travaux','danger','bouchon','controle')),
  lat double precision not null check (lat between -90 and 90),
  lon double precision not null check (lon between -180 and 180),
  created_at timestamptz not null default now()
);
create index if not exists reports_geo_time on public.reports (created_at, lat, lon);
alter table public.reports enable row level security;
-- Tout le monde peut lire les signalements de moins de 2 heures et en ajouter ; personne ne peut modifier ni supprimer.
create policy "lecture recente" on public.reports for select using (created_at > now() - interval '2 hours');
create policy "ajout" on public.reports for insert with check (created_at > now() - interval '1 minute');
-- Autoriser l'appli (rôle public "anon") à lire et ajouter, rien d'autre.
grant usage on schema public to anon;
grant select, insert on public.reports to anon;
grant usage on sequence public.reports_id_seq to anon;
