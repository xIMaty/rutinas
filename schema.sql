-- Rutinas de gimnasio: tabla única con los datos de cada usuario.
-- Pégalo en Supabase → SQL Editor → New query → Run.
create table if not exists public.items (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  kind       text        not null check (kind in ('routines','logs','custom','notes','body','settings')),
  id         text        not null,
  data       jsonb       not null default '{}'::jsonb,
  deleted    boolean     not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);

alter table public.items enable row level security;

drop policy if exists "ver mis datos" on public.items;
drop policy if exists "crear mis datos" on public.items;
drop policy if exists "editar mis datos" on public.items;
drop policy if exists "borrar mis datos" on public.items;

create policy "ver mis datos"    on public.items for select to authenticated using ((select auth.uid()) = user_id);
create policy "crear mis datos"  on public.items for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "editar mis datos" on public.items for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "borrar mis datos" on public.items for delete to authenticated using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.items to authenticated;

-- Actualización (dic 2026): si ya habías creado la tabla, corre solo estas dos líneas
-- para permitir peso corporal, medidas y ajustes.
alter table public.items drop constraint if exists items_kind_check;
alter table public.items add constraint items_kind_check check (kind in ('routines','logs','custom','notes','body','settings'));
