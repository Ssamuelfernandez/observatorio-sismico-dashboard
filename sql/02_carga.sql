-- Carga inicial desde data/eventos_panel.csv (montado en /seed). Se ejecuta solo la primera vez.
CREATE TEMP TABLE staging (
    time text, mag numeric, depth_km numeric, place text, lat double precision, lon double precision, country text
);
COPY staging FROM '/seed/eventos_panel.csv' WITH (FORMAT csv, HEADER true);

INSERT INTO public.country (country_id, name_es)
SELECT row_number() OVER (ORDER BY country), country
FROM (SELECT DISTINCT country FROM staging WHERE country IS NOT NULL) AS paises;

INSERT INTO live.current_event (event_id, event_date, mag, depth_km, lon, lat, place, country_id)
SELECT row_number() OVER (ORDER BY s.time, s.lat, s.lon, s.mag),
       s.time::date, s.mag, s.depth_km, s.lon, s.lat, s.place, c.country_id
FROM staging AS s
LEFT JOIN public.country AS c ON c.name_es = s.country;
