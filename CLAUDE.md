# Wintersport-paklijst

## Project
Wintersport-paklijst voor de families Hulman, De Vries en Van Staverden. Reis naar Hirschegg (Kleinwalsertal, Oostenrijk), vertrek 26-12-2026.

## Techniek
- Statische site: één `index.html`, geen build-stap.
- Hosting: GitHub Pages (openbare repo suzannedevries5/wintersport, branch `main`, root), live op https://suzannedevries5.github.io/wintersport/. Deployen = committen en pushen naar `main` (live na ~1 min).
- Login: geen wachtwoord. Gebruiker vult één keer voornaam + familie in, opgeslagen in localStorage (sleutel `ws-me`).
- Data: Supabase (EU). Tabs = groepen (`'hulman' | 'de-vries' | 'van-staverden' | 'samen'`). Per groep meerdere lijsten in `public.lijsten` (id, groep, naam, positie, door, created_at), zelf aan te maken/verwijderen in de site (bijv. Spullen, Boodschappen). Regels in `public.regels` (id, lijst → lijsten.id on delete cascade, tekst, klaar, positie, door, afgevinkt_door, created_at). RLS staat open voor anon (iedereen met de link mag lezen/schrijven). Realtime staat aan.
- Lijsten met "boodschap" in de naam: altijd gegroepeerd per afdeling (kopje met + om direct iets in die afdeling toe te voegen; ⠿-greep per regel = slepen (pointer events, ook volgorde binnen gewone lijsten), knop "+ Nieuwe afdeling" onderaan). Kolom regels.afdeling (leeg = raden via woordenlijst REGELS in index.html tussen AFDELINGEN-START/EINDE, eerste match wint). Eigen afdelingen bestaan zolang er een regel in staat.
- Tab Samen: 🙋-knop per regel = claimen (kolom regels.neemt_mee, voornaam). Alleen eigen claim loslaten.
- Viewport heeft maximum-scale=1: niet inzoomen bij typen (wens Suus).
- Lijstjes werken als een lopende notitie: typen, Enter = nieuwe regel, lege regel verdwijnt, afvinken toont "ingepakt door <naam>".
- Schemawijziging? Voeg een nieuw genummerd `.sql`-bestand toe in `/migrations` en zeg erbij dat het in de Supabase SQL Editor gerund moet worden.

## Regels
- Nooit een secret- of service_role-key in de code (alleen de publishable key).
- Alle tekst in de site in het Nederlands, aanspreekvorm "je".
- Mobiel eerst: knoppen minimaal 44px. Werkt op iPhone (Safari) én Android (Chrome).
- Commitberichten in het Nederlands, kort.
- Na elke wijziging: syntax-check van het script (`node --check` op het script uit index.html), daarna push.
