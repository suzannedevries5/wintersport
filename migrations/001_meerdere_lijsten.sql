-- 001: meerdere lijsten per familie (bijv. Spullen en Boodschappen).
-- Plak dit in Supabase > SQL Editor > New query en klik Run.

create table if not exists public.lijsten (
  id text primary key default gen_random_uuid()::text,
  groep text not null check (groep in ('hulman','de-vries','van-staverden','samen')),
  naam text not null check (char_length(naam) between 1 and 40),
  positie double precision not null default 0,
  door text check (char_length(door) <= 30),
  created_at timestamptz not null default now()
);

-- De bestaande lijstjes worden "Spullen"; Samen krijgt er "Boodschappen" bij.
insert into public.lijsten (id, groep, naam, positie) values
  ('hulman','hulman','Spullen',1),
  ('de-vries','de-vries','Spullen',1),
  ('van-staverden','van-staverden','Spullen',1),
  ('samen','samen','Spullen',1),
  ('samen-boodschappen','samen','Boodschappen',2)
on conflict (id) do nothing;

-- regels.lijst verwijst nu naar een lijst; lijst weg = regels weg.
alter table public.regels drop constraint if exists regels_lijst_check;
alter table public.regels drop constraint if exists regels_lijst_fkey;
alter table public.regels add constraint regels_lijst_fkey
  foreign key (lijst) references public.lijsten(id) on delete cascade;

alter table public.lijsten enable row level security;
drop policy if exists "iedereen met de link" on public.lijsten;
create policy "iedereen met de link" on public.lijsten for all to anon, authenticated using (true) with check (true);
grant select, insert, update, delete on public.lijsten to anon, authenticated;

alter publication supabase_realtime add table public.lijsten;
