-- Run once in the Supabase SQL Editor to enable articles.
create table if not exists public.articles (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  title text not null check (length(trim(title)) > 0),
  summary text not null check (length(trim(summary)) > 0),
  content text not null check (length(trim(content)) > 0),
  image_url text,
  is_published boolean not null default false
);

alter table public.articles enable row level security;

drop policy if exists "Public can read published articles" on public.articles;
create policy "Public can read published articles"
  on public.articles for select
  using (is_published = true);

drop policy if exists "Owner manages articles" on public.articles;
create policy "Owner manages articles"
  on public.articles for all to authenticated
  using (public.is_owner())
  with check (public.is_owner());

grant select on public.articles to anon;
grant select, insert, update, delete on public.articles to authenticated;
