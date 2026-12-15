-- 003: in Samen kun je een regel claimen ("ik neem dit mee").
-- Plak dit in Supabase > SQL Editor > New query en klik Run.
alter table public.regels add column if not exists neemt_mee text check (char_length(neemt_mee) <= 30);
notify pgrst, 'reload schema';
