-- Pokrenuti ceo SQL u Supabase > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.tournament_settings (
 id integer primary key default 1 check(id=1),
 title text not null default 'HUMANITARNI FUTSAL TURNIR ZA BARIČ',
 event_date date not null default '2026-12-20',
 venue text not null default 'Kod Mikija',
 format integer not null default 8 check(format between 6 and 16),
 status text not null default 'Priprema',
 description text not null default 'Sav prihod od kotizacija i novac prikupljen u humanitarnoj kutiji biće namenjeni humanitarnoj akciji.',
 qualification_per_group integer not null default 2 check(qualification_per_group between 1 and 3),
 updated_at timestamptz not null default now()
);
insert into public.tournament_settings(id) values(1) on conflict(id) do nothing;
create table if not exists public.teams (
 id uuid primary key default gen_random_uuid(),
 name text not null,
 group_name text,
 points_adjustment integer not null default 0,
 created_at timestamptz not null default now()
);
create table if not exists public.matches (
 id uuid primary key default gen_random_uuid(),
 stage text not null default 'group',
 group_name text,
 home_team_id uuid references public.teams(id) on delete cascade,
 away_team_id uuid references public.teams(id) on delete cascade,
 home_score integer check(home_score is null or home_score>=0),
 away_score integer check(away_score is null or away_score>=0),
 match_date timestamptz,
 venue text,
 round_order integer not null default 0,
 created_at timestamptz not null default now(),
 check(home_team_id is null or away_team_id is null or home_team_id<>away_team_id)
);
create table if not exists public.tournament_admins (
 user_id uuid primary key references auth.users(id) on delete cascade,
 created_at timestamptz not null default now()
);
alter table public.tournament_settings enable row level security;
alter table public.teams enable row level security;
alter table public.matches enable row level security;
alter table public.tournament_admins enable row level security;
drop policy if exists "Public can read tournament settings" on public.tournament_settings;
create policy "Public can read tournament settings" on public.tournament_settings for select using(true);
drop policy if exists "Public can read teams" on public.teams;
create policy "Public can read teams" on public.teams for select using(true);
drop policy if exists "Public can read matches" on public.matches;
create policy "Public can read matches" on public.matches for select using(true);
drop policy if exists "Admins manage settings" on public.tournament_settings;
create policy "Admins manage settings" on public.tournament_settings for all to authenticated using(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid()));
drop policy if exists "Admins manage teams" on public.teams;
create policy "Admins manage teams" on public.teams for all to authenticated using(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid()));
drop policy if exists "Admins manage matches" on public.matches;
create policy "Admins manage matches" on public.matches for all to authenticated using(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid())) with check(exists(select 1 from public.tournament_admins a where a.user_id=auth.uid()));
-- Admin list is private to the account owner; no public SELECT policy.
grant select on public.tournament_settings,public.teams,public.matches to anon,authenticated;
grant insert,update,delete on public.tournament_settings,public.teams,public.matches to authenticated;
do $$ begin alter publication supabase_realtime add table public.teams; exception when duplicate_object then null; when undefined_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.matches; exception when duplicate_object then null; when undefined_object then null; end $$;
do $$ begin alter publication supabase_realtime add table public.tournament_settings; exception when duplicate_object then null; when undefined_object then null; end $$;

-- Nakon kreiranja korisnika u Authentication > Users, ubacite njegov UUID:
-- insert into public.tournament_admins(user_id) values('OVDE-UUID-ADMIN-KORISNIKA');
