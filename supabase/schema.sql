-- Reference baseline for the already provisioned Team Voting project.
create extension if not exists pgcrypto;
create table if not exists public.teams(id uuid primary key default gen_random_uuid(),name text not null check(char_length(trim(name)) between 2 and 60),sort_order integer not null default 0,active boolean not null default true,created_at timestamptz not null default now());
create table if not exists public.admins(user_id uuid primary key references auth.users(id) on delete cascade,created_at timestamptz not null default now());
create table if not exists public.event_settings(id integer primary key default 1 check(id=1),voting_open boolean not null default false,winning_team_id uuid references public.teams(id),draw_completed boolean not null default false,updated_at timestamptz not null default now());
create table if not exists public.votes(id uuid primary key default gen_random_uuid(),voter_name text not null check(char_length(trim(voter_name)) between 2 and 70),team_id uuid not null references public.teams(id),device_hash text not null unique check(char_length(device_hash)=64),created_at timestamptz not null default now());
create table if not exists public.draw_results(id integer primary key default 1 check(id=1),vote_id uuid not null references public.votes(id),winner_name text not null,team_name text not null,created_at timestamptz not null default now());
alter table public.teams enable row level security;alter table public.admins enable row level security;alter table public.event_settings enable row level security;alter table public.votes enable row level security;alter table public.draw_results enable row level security;
create policy "Public can view active teams" on public.teams for select to anon,authenticated using(active=true);
create policy "Admins manage teams" on public.teams for all to authenticated using(exists(select 1 from public.admins a where a.user_id=(select auth.uid()))) with check(exists(select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy "Admins can view own admin record" on public.admins for select to authenticated using(user_id=(select auth.uid()));
create policy "Admins read event settings" on public.event_settings for select to authenticated using(exists(select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy "Admins update event settings" on public.event_settings for update to authenticated using(exists(select 1 from public.admins a where a.user_id=(select auth.uid()))) with check(exists(select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy "Admins read votes" on public.votes for select to authenticated using(exists(select 1 from public.admins a where a.user_id=(select auth.uid())));
create policy "Admins read draw result" on public.draw_results for select to authenticated using(exists(select 1 from public.admins a where a.user_id=(select auth.uid())));
create or replace view public.public_event_status with(security_invoker=false) as select id,voting_open from public.event_settings where id=1;
grant select on public.teams,public.public_event_status to anon,authenticated;grant select,update on public.event_settings to authenticated;grant select on public.admins,public.votes,public.draw_results to authenticated;grant insert,update,delete on public.teams to authenticated;
