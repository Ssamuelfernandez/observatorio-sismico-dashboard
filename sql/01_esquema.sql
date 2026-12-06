-- Esquema de la base del cuadro de mando. Mismo diseño que la base del observatorio:
-- catálogo de países en public y eventos en el esquema live.
CREATE SCHEMA IF NOT EXISTS live;

CREATE TABLE public.country (
    country_id integer PRIMARY KEY,
    name_es    text NOT NULL UNIQUE
);

CREATE TABLE live.current_event (
    event_id   integer PRIMARY KEY,
    event_date date NOT NULL,                      -- solo día: el origen no trae hora
    mag        numeric(3,1),
    depth_km   numeric(7,3),
    lon        double precision NOT NULL,
    lat        double precision NOT NULL,
    place      text,
    country_id integer REFERENCES public.country (country_id)   -- NULL = sin país asignado
);

CREATE INDEX ON live.current_event (event_date);
CREATE INDEX ON live.current_event (country_id);
