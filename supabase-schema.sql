create table if not exists public.portfolio_state (
    id text primary key,
    state_json jsonb not null,
    updated_at timestamptz not null default now()
);

alter table public.portfolio_state enable row level security;

drop policy if exists "Public read portfolio" on public.portfolio_state;
create policy "Public read portfolio"
on public.portfolio_state
for select
to anon, authenticated
using (true);

drop policy if exists "Authenticated insert portfolio" on public.portfolio_state;
create policy "Authenticated insert portfolio"
on public.portfolio_state
for insert
to authenticated
with check (true);

drop policy if exists "Authenticated update portfolio" on public.portfolio_state;
create policy "Authenticated update portfolio"
on public.portfolio_state
for update
to authenticated
using (true)
with check (true);

drop policy if exists "Authenticated delete portfolio" on public.portfolio_state;
create policy "Authenticated delete portfolio"
on public.portfolio_state
for delete
to authenticated
using (true);

insert into storage.buckets (id, name, public)
values ('portfolio-media', 'portfolio-media', true)
on conflict (id) do update set public = true;

drop policy if exists "Public view portfolio media" on storage.objects;
create policy "Public view portfolio media"
on storage.objects
for select
to anon, authenticated
using (bucket_id = 'portfolio-media');

drop policy if exists "Authenticated upload portfolio media" on storage.objects;
create policy "Authenticated upload portfolio media"
on storage.objects
for insert
to authenticated
with check (bucket_id = 'portfolio-media');

drop policy if exists "Authenticated update portfolio media" on storage.objects;
create policy "Authenticated update portfolio media"
on storage.objects
for update
to authenticated
using (bucket_id = 'portfolio-media');

drop policy if exists "Authenticated delete portfolio media" on storage.objects;
create policy "Authenticated delete portfolio media"
on storage.objects
for delete
to authenticated
using (bucket_id = 'portfolio-media');
