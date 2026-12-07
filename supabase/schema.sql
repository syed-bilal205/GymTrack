-- Planned cloud schema for the next integration step.
-- Apply only after creating/configuring a Supabase project and reviewing the schema.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  goal_weight_kg numeric(5,2),
  calorie_goal integer default 2200,
  protein_goal_g integer default 150,
  created_at timestamptz not null default now()
);
create table if not exists public.workout_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  session_date date not null default current_date,
  routine_name text not null,
  duration_minutes integer,
  created_at timestamptz not null default now()
);
create table if not exists public.workout_exercises (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.workout_sessions(id) on delete cascade,
  exercise_name text not null,
  sort_order integer not null default 0
);
create table if not exists public.workout_sets (
  id uuid primary key default gen_random_uuid(),
  exercise_id uuid not null references public.workout_exercises(id) on delete cascade,
  set_number integer not null,
  weight_kg numeric(7,2) not null default 0,
  reps integer not null default 0,
  completed boolean not null default false
);
create table if not exists public.body_checkins (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  checkin_date date not null default current_date,
  weight_kg numeric(5,2) not null,
  waist_cm numeric(5,2),
  created_at timestamptz not null default now()
);
create table if not exists public.food_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  entry_date date not null default current_date,
  food_name text not null,
  calories integer not null default 0,
  protein_g numeric(6,2) not null default 0,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.workout_sessions enable row level security;
alter table public.workout_exercises enable row level security;
alter table public.workout_sets enable row level security;
alter table public.body_checkins enable row level security;
alter table public.food_entries enable row level security;
create policy "profile owner" on public.profiles for all using (id = auth.uid()) with check (id = auth.uid());
create policy "session owner" on public.workout_sessions for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "exercise owner" on public.workout_exercises for all using (exists (select 1 from public.workout_sessions s where s.id = session_id and s.user_id = auth.uid())) with check (exists (select 1 from public.workout_sessions s where s.id = session_id and s.user_id = auth.uid()));
create policy "set owner" on public.workout_sets for all using (exists (select 1 from public.workout_exercises e join public.workout_sessions s on s.id=e.session_id where e.id=exercise_id and s.user_id=auth.uid())) with check (exists (select 1 from public.workout_exercises e join public.workout_sessions s on s.id=e.session_id where e.id=exercise_id and s.user_id=auth.uid()));
create policy "body owner" on public.body_checkins for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "food owner" on public.food_entries for all using (user_id = auth.uid()) with check (user_id = auth.uid());