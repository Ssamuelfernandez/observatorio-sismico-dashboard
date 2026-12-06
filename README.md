# Observatorio sísmico · Cuadro de mando 2024 frente a 2025

Trabajo de la sesión 10 (cuadros de mando), Sistemas de Big Data. Sismos de magnitud 4 o más (USGS) de 2024 y 2025, consultados en PostgreSQL y mostrados en un panel de una sola pantalla.

**Entregables:** `notebooks/Dashboard_Sismico_Observatorio.ipynb` (ejecutado, con todo el proceso explicado) y `salida/dashboard.html` (el panel, un único archivo que funciona sin internet).

## Cómo ejecutarlo

```bash
cp .env.example .env          # pon una contraseña en DB_PASSWORD
docker compose up -d          # levanta PostgreSQL y carga los datos la primera vez
pip install -r requirements.txt
jupyter notebook notebooks/Dashboard_Sismico_Observatorio.ipynb    # Run All
```

El cuaderno lee las credenciales de las variables `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` y `DB_PASSWORD` (o del archivo `.env`, que no se sube al repositorio) y vuelve a generar `salida/dashboard.html`.

## Estructura

| Ruta | Contenido |
|---|---|
| `notebooks/` | Cuaderno: extracción SQL, calidad, preparación, decisiones de diseño, panel y conclusiones |
| `compose.yaml`, `sql/` | PostgreSQL 16 con el esquema (`public.country`, `live.current_event`) y la carga inicial |
| `data/eventos_panel.csv` | Origen de la carga inicial: 14.175 sismos de 2024 y 18.302 de 2025 |
| `panel/assets/` | Librerías del panel (d3, topojson, Plotly y mapa del mundo), guardadas para no depender de internet |
| `salida/dashboard.html` | Panel generado por el cuaderno |
| `docs/` | Checklist de la rúbrica y decisiones de diseño |
