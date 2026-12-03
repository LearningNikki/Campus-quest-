-- Campus Quest: per-player cloud progress
-- Run this entire script in Supabase SQL Editor for your project.

create table if not exists public.player_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  player_name text not null default '',
  explorer_gender text check (explorer_gender in ('female', 'male') or explorer_gender is null),
  points integer not null default 0 check (points >= 0),
  explored_places text[] not null default '{}',
  arrivals text[] not null default '{}',
  badges text[] not null default '{}',
  quiz_wins integer not null default 0 check (quiz_wins >= 0),
  updated_at timestamptz not null default now()
);

alter table public.player_progress enable row level security;

drop policy if exists "Players can read their own progress" on public.player_progress;
create policy "Players can read their own progress"
  on public.player_progress for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Players can create their own progress" on public.player_progress;
create policy "Players can create their own progress"
  on public.player_progress for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Players can update their own progress" on public.player_progress;
create policy "Players can update their own progress"
  on public.player_progress for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players can delete their own progress" on public.player_progress;
create policy "Players can delete their own progress"
  on public.player_progress for delete
  to authenticated
  using (auth.uid() = user_id);

grant select, insert, update, delete on public.player_progress to authenticated;

create or replace function public.set_player_progress_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_player_progress_updated_at on public.player_progress;
create trigger set_player_progress_updated_at
before update on public.player_progress
for each row execute function public.set_player_progress_updated_at();
