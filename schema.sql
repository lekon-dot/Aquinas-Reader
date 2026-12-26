create table public.places (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  book text not null check (book in ('st','cg')),
  page text not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, book)
);
create table public.notes (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  page text not null,
  body text not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, page)
);
alter table public.places enable row level security;
alter table public.notes enable row level security;
create policy own_places on public.places for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy own_notes on public.notes for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.places, public.notes from anon;
grant select, insert, update, delete on public.places, public.notes to authenticated;
