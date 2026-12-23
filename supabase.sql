-- VIBE: wklej całość w Supabase > SQL Editor > New query > Run
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  username text not null,
  content text not null check (char_length(content) between 1 and 1000),
  created_at timestamptz not null default now()
);

create table if not exists public.likes (
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

alter table public.posts enable row level security;
alter table public.likes enable row level security;

create policy "Signed-in users can read posts" on public.posts
for select to authenticated using (true);
create policy "Users can create their own posts" on public.posts
for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can delete their own posts" on public.posts
for delete to authenticated using (auth.uid() = user_id);

create policy "Signed-in users can read likes" on public.likes
for select to authenticated using (true);
create policy "Users can like as themselves" on public.likes
for insert to authenticated with check (auth.uid() = user_id);

-- Licznik polubień
alter table public.posts add column if not exists likes integer not null default 0;
create or replace function public.update_post_likes()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (tg_op = 'INSERT') then
    update public.posts set likes = likes + 1 where id = new.post_id;
    return new;
  elsif (tg_op = 'DELETE') then
    update public.posts set likes = greatest(0, likes - 1) where id = old.post_id;
    return old;
  end if;
  return null;
end; $$;
drop trigger if exists likes_count_insert on public.likes;
create trigger likes_count_insert after insert on public.likes
for each row execute function public.update_post_likes();
drop trigger if exists likes_count_delete on public.likes;
create trigger likes_count_delete after delete on public.likes
for each row execute function public.update_post_likes();

-- Włącz Realtime dla nowych postów
alter publication supabase_realtime add table public.posts;