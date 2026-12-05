begin;

create table if not exists public.acak_kegiatan_state (
  user_id bigint primary key references public.karyawan(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.acak_kegiatan_state enable row level security;
grant select, insert, update on table public.acak_kegiatan_state to anon;

drop policy if exists "Anon can read acak kegiatan state" on public.acak_kegiatan_state;
create policy "Anon can read acak kegiatan state"
on public.acak_kegiatan_state for select
to anon
using (true);

drop policy if exists "Anon can insert acak kegiatan state" on public.acak_kegiatan_state;
create policy "Anon can insert acak kegiatan state"
on public.acak_kegiatan_state for insert
to anon
with check (true);

drop policy if exists "Anon can update acak kegiatan state" on public.acak_kegiatan_state;
create policy "Anon can update acak kegiatan state"
on public.acak_kegiatan_state for update
to anon
using (true)
with check (true);

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime')
    and not exists (
      select 1
      from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = 'acak_kegiatan_state'
    ) then
    alter publication supabase_realtime add table public.acak_kegiatan_state;
  end if;
end $$;

commit;
