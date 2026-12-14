-- Base de datos del kiosco en Supabase.
-- Pegar todo en SQL Editor → New query → Run.

create table if not exists public.kiosco_datos (
  user_id     uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  clave       text        not null,              -- 'catalogo', 'ventas-2026-12', 'compras-2026-12', ...
  datos       jsonb       not null,
  version     integer     not null default 1,    -- para no pisar cambios hechos desde otro dispositivo
  actualizado timestamptz not null default now(),
  primary key (user_id, clave)
);

-- Cada usuario solo ve y modifica sus propios datos.
alter table public.kiosco_datos enable row level security;

drop policy if exists "ver lo propio" on public.kiosco_datos;
drop policy if exists "crear lo propio" on public.kiosco_datos;
drop policy if exists "editar lo propio" on public.kiosco_datos;
drop policy if exists "borrar lo propio" on public.kiosco_datos;

create policy "ver lo propio" on public.kiosco_datos
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "crear lo propio" on public.kiosco_datos
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "editar lo propio" on public.kiosco_datos
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "borrar lo propio" on public.kiosco_datos
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Las tablas nuevas no quedan accesibles desde la app si no se habilitan explícitamente.
-- Solo usuarios con sesión iniciada (nunca visitantes anónimos).
revoke all on public.kiosco_datos from anon;
grant select, insert, update, delete on public.kiosco_datos to authenticated;
