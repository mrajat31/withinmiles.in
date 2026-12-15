-- Run once in the Supabase SQL Editor before deploying the sold-out feature.
alter table public.trips
  add column if not exists is_sold_out boolean not null default false;
