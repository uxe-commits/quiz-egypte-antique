-- À coller dans Supabase > SQL Editor, puis Run.
create table if not exists public.quiz_rooms (
  code text primary key check (code ~ '^[0-9]{6}$'),
  status text not null default 'lobby' check (status in ('lobby','playing','finished')),
  question_index integer not null default -1,
  deadline timestamptz,\n  revealed boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.quiz_players (
  id uuid primary key,
  room_code text not null references public.quiz_rooms(code) on delete cascade,
  nickname text not null check (char_length(nickname) between 1 and 18),
  score integer not null default 0,
  joined_at timestamptz not null default now()
);
create table if not exists public.quiz_answers (
  id bigint generated always as identity primary key,
  room_code text not null references public.quiz_rooms(code) on delete cascade,
  player_id uuid not null references public.quiz_players(id) on delete cascade,
  question_index integer not null,
  choice integer not null check (choice between 0 and 3),
  answered_at timestamptz not null default now(),
  unique(player_id, question_index)
);
alter table public.quiz_rooms enable row level security;
alter table public.quiz_players enable row level security;
alter table public.quiz_answers enable row level security;
-- MVP privé entre amis : politiques ouvertes à la clé publique anon.
-- Ne pas utiliser cette configuration pour un jeu avec enjeux ou des données personnelles.
create policy "anon rooms read" on public.quiz_rooms for select to anon using (true);
create policy "anon rooms insert" on public.quiz_rooms for insert to anon with check (true);
create policy "anon rooms update" on public.quiz_rooms for update to anon using (true) with check (true);
create policy "anon players read" on public.quiz_players for select to anon using (true);
create policy "anon players insert" on public.quiz_players for insert to anon with check (true);
create policy "anon players update" on public.quiz_players for update to anon using (true) with check (true);
create policy "anon answers read" on public.quiz_answers for select to anon using (true);
create policy "anon answers insert" on public.quiz_answers for insert to anon with check (true);
alter publication supabase_realtime add table public.quiz_rooms;
alter publication supabase_realtime add table public.quiz_players;
alter publication supabase_realtime add table public.quiz_answers;
