-- Run this entire script in Supabase: SQL Editor > New query > Run.
create table if not exists public.food_logs (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  log_date date not null,
  meal text not null check (meal in ('Breakfast','Lunch','Evening snack','Dinner')),
  food_name text not null,
  amount numeric not null check (amount > 0),
  unit text not null,
  calories numeric not null default 0,
  total_carbs numeric not null default 0,
  fiber numeric not null default 0,
  protein numeric not null default 0,
  fat numeric not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists food_logs_user_date_idx
  on public.food_logs(user_id, log_date);
alter table public.food_logs enable row level security;
drop policy if exists "Users can read their own food logs" on public.food_logs;
drop policy if exists "Users can insert their own food logs" on public.food_logs;
drop policy if exists "Users can delete their own food logs" on public.food_logs;
create policy "Users can read their own food logs"
  on public.food_logs for select using (auth.uid() = user_id);
create policy "Users can insert their own food logs"
  on public.food_logs for insert with check (auth.uid() = user_id);
create policy "Users can delete their own food logs"
  on public.food_logs for delete using (auth.uid() = user_id);

create table if not exists public.user_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  targets jsonb not null default '{"carb":50,"protein":110,"fiber":28,"fat":null,"kcal":null}'::jsonb,
  custom_foods jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.user_preferences enable row level security;
drop policy if exists "Users can read their own preferences" on public.user_preferences;
drop policy if exists "Users can insert their own preferences" on public.user_preferences;
drop policy if exists "Users can update their own preferences" on public.user_preferences;
create policy "Users can read their own preferences"
  on public.user_preferences for select using (auth.uid() = user_id);
create policy "Users can insert their own preferences"
  on public.user_preferences for insert with check (auth.uid() = user_id);
create policy "Users can update their own preferences"
  on public.user_preferences for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Let signed-in users reach these tables through the Data API.
-- Row Level Security above still limits each person to their own rows.
grant usage on schema public to authenticated;
grant select, insert, delete on public.food_logs to authenticated;
grant select, insert, update on public.user_preferences to authenticated;
