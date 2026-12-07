-- Avisos push en el teléfono (panel instalado en la pantalla de inicio).
-- Cada teléfono que activa los avisos guarda aquí su suscripción. Solo funciones:
-- el panel la guarda a través de rsvp-admin. Las claves VAPID viven en config_privada.
create table public.suscripciones_push (
  id uuid primary key default gen_random_uuid(),
  endpoint text not null unique check (char_length(endpoint) <= 1000),
  p256dh text not null check (char_length(p256dh) <= 200),
  auth text not null check (char_length(auth) <= 100),
  quien text check (char_length(quien) <= 80),
  dispositivo text check (char_length(dispositivo) <= 120),
  creado_en timestamptz not null default now()
);
comment on table public.suscripciones_push is 'Teléfonos con avisos push activos. Solo funciones.';
alter table public.suscripciones_push enable row level security;

-- Aviso diario 7:00 a. m. hora Colombia (12:00 UTC) con lo urgente, a todos los teléfonos
select cron.schedule('alertas-boda-push-diario', '0 12 * * *', $$
  select net.http_post(
    url := 'https://ejuwrotykcyuuofklvqc.supabase.co/functions/v1/alertas-boda',
    headers := jsonb_build_object('Content-Type', 'application/json',
      'x-alertas-token', (select valor from public.config_privada where clave = 'alertas_token')),
    body := '{"modo":"push"}'::jsonb
  );
$$);
