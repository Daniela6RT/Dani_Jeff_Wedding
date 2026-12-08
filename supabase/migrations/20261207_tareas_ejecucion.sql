-- Categoría de ejecución de cada tarea: cuándo se puede hacer (no el tema, que es la "fase").
--   ya               → no depende de nada, se puede hacer ahora
--   post_rsvp        → depende de la lista final (el RSVP cierra el 15 ene 2027)
--   post_proveedores → depende de tener los proveedores contratados
--   fecha_fija       → tiene una ventana fija (ni antes ni después)
--   semana_boda      → se hace la semana de la boda o el mismo día
--   por_definir      → aún no se sabe si se hará
-- Nula = sin categoría (p. ej. tareas ya listas).
alter table public.tareas
  add column if not exists ejecucion text
  check (ejecucion in ('ya', 'post_rsvp', 'post_proveedores', 'fecha_fija', 'semana_boda', 'por_definir'));
