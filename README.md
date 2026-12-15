# Humanitarni futsal turnir za Barič

Kompletan Next.js + Supabase projekat: javna stranica, admin prijava, upravljanje ekipama, grupna faza, tabele, raspored, rezultati i generisanje kostura završnice.

## Besplatno objavljivanje

### 1. Supabase
1. Napravite projekat na https://supabase.com (Free).
2. Otvorite SQL Editor i pokrenite ceo `supabase/schema.sql`.
3. U Authentication > Users izaberite Add user i napravite svoj admin email/lozinku.
4. Kopirajte UUID tog korisnika.
5. Na kraj SQL editora dodajte komandu ispod, zamenite UUID i pokrenite je:
   `insert into public.tournament_admins(user_id) values('UUID-ADMIN-KORISNIKA');`
6. U Project Settings > API kopirajte Project URL i anon/publishable key.

### 2. GitHub
1. Napravite novi prazan repository `humanitarni-futsal-turnir-baric`.
2. Raspakujte ZIP i dodajte sadržaj u repository (ne samo ZIP).
3. Commit na granu `main`.

### 3. Vercel
1. Otvorite https://vercel.com i prijavite se preko GitHub naloga.
2. Importujte repository.
3. Dodajte Environment Variables:
   - `NEXT_PUBLIC_SUPABASE_URL` = Supabase Project URL
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` = Supabase anon/publishable key
4. Kliknite Deploy. Dobijate besplatnu adresu `*.vercel.app`.
5. Javni sajt je osnovna adresa; admin panel je osnovna adresa + `/admin`.

## Bezbednost
- Nikada ne stavljajte `service_role` ili secret key u frontend, `.env.example` ili GitHub.
- Samo korisnici čiji UUID postoji u `tournament_admins` mogu menjati podatke.
- Ne uključujte javnu registraciju u Supabase Auth.
- Admin UUID je dozvoljen kroz tabelu `tournament_admins`; anon posetioci ne mogu čitati tu tabelu.

## Korišćenje
1. U admin panelu dodajte ekipe (6–16).
2. Izaberite broj ekipa koje prolaze iz svake grupe.
3. Generišite grupe i round-robin raspored.
4. U „Utakmice i rezultati” unesite ekipe, golove, termine i teren.
5. U „Završnica” generišite kostur na osnovu trenutnog plasmana. Za parove narednih rundi unesite timove ručno prema pobednicima prethodnih utakmica.
6. Javna stranica prikazuje podatke i ažurira se nakon promena.

## Formati grupa
- 6: 2 grupe po 3
- 7: grupe 4+3
- 8: 2 grupe po 4
- 9: 3 grupe po 3
- 10: 2 grupe po 5
- 11: grupe 4+4+3
- 12: 3 grupe po 4
- 13: grupe 4+3+3+3
- 14: grupe 4+4+3+3
- 15: 5 grupa po 3
- 16: 4 grupe po 4

## Napomena o završnici
Generisanje završnice pravi preliminarnu rundu i sledeće runde kao kostur, ali ne prenosi automatski pobednike u naredne parove. Organizator upisuje ekipe u sledećim rundama ručno. Kriterijumi plasmana su bodovi, gol-razlika, dati golovi, pa naziv ekipe; međusobni duel treba proveriti u slučaju izjednačenja. Testirajte ceo tok sa probnim ekipama pre objave turnira.
