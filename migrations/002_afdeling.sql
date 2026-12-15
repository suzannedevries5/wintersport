-- 002: zelf gekozen afdeling per regel (boodschappenlijsten).
-- Leeg = de site raadt de afdeling aan de hand van de tekst.
-- Plak dit in Supabase > SQL Editor > New query en klik Run.
alter table public.regels add column if not exists afdeling text check (char_length(afdeling) <= 40);
notify pgrst, 'reload schema';
