-- =====================================================================
--  Sistema Web: "Tipo de cliente" en Llamadas (primer contacto / repesca)
--  Las opciones se editan en Configuración > Listas desplegables.
--  Pegá TODO este archivo en Supabase > SQL Editor > New query > Run.
--  Se puede ejecutar más de una vez.
-- =====================================================================

-- Nueva columna en llamadas
alter table public.calls add column if not exists client_type text;

-- Permitir la lista "tipo_cliente" en las listas desplegables
alter table public.option_lists drop constraint if exists option_lists_list_key_check;
alter table public.option_lists add constraint option_lists_list_key_check
  check (list_key in ('via', 'cierre', 'tipo_pago', 'tipo_cliente'));

-- Opciones iniciales (solo si todavía no hay ninguna de esta lista)
insert into public.option_lists (list_key, value, color, sort_order, is_won)
select v.* from (values
  ('tipo_cliente', 'Nuevo',    '#2a78d6', 1, false),
  ('tipo_cliente', 'Repesca',  '#eb6834', 2, false)
) v(list_key, value, color, sort_order, is_won)
where not exists (select 1 from public.option_lists where list_key = 'tipo_cliente');
