-- Wintersport Hirschegg: plak dit in Supabase > SQL Editor > New query en klik Run.
-- Heb je de vorige versie al gedraaid? Dan ruimt het eerste blok die oude tabellen op.

-- 0. Oude versie opruimen (niet erg als ze niet bestaan)
drop table if exists public.vinkjes, public.items, public.personen, public.reis cascade;

-- 1. Eén tabel: elke regel van een lijstje
create table if not exists public.regels (
  id uuid primary key default gen_random_uuid(),
  lijst text not null check (lijst in ('hulman','de-vries','van-staverden','samen')),
  tekst text not null default '' check (char_length(tekst) <= 200),
  klaar boolean not null default false,
  positie double precision not null default 0,
  door text check (char_length(door) <= 30),
  afgevinkt_door text check (char_length(afgevinkt_door) <= 30),
  created_at timestamptz not null default now()
);
create index if not exists regels_lijst_idx on public.regels (lijst, positie);

-- 2. Toegang zonder wachtwoord: iedereen met de link mag lezen en schrijven,
--    maar alleen in deze tabel en alleen binnen de regels hierboven.
alter table public.regels enable row level security;
drop policy if exists "iedereen met de link" on public.regels;
create policy "iedereen met de link" on public.regels for all to anon, authenticated using (true) with check (true);
grant select, insert, update, delete on public.regels to anon, authenticated;

-- 3. Live bijwerken aanzetten
alter publication supabase_realtime add table public.regels;

-- 4. Startje voor het gezamenlijke lijstje (mag je weghalen)
insert into public.regels (lijst, tekst, positie, door) values
  ('samen','EHBO-doos',1,'Suus'),
  ('samen','Gourmet- of racletteset',2,'Suus'),
  ('samen','Spelletjes',3,'Suus'),
  ('samen','Speaker',4,'Suus'),
  ('samen','Boodschappen eerste dag',5,'Suus'),
  ('samen','Sneeuwkettingen',6,'Suus');
