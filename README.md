# Observatorio sísmico · Cuadro de mando 2024 frente a 2025

Trabajo de la sesión 10 (cuadros de mando), Sistemas de Big Data. Sismos de magnitud 4 o más (USGS) de 2024 y 2025, consultados en la base PostgreSQL del proyecto "Observatorio de actividad sísmica" y mostrados en un panel de una sola pantalla.

**Entregables:** `notebooks/Dashboard_Sismico_Observatorio.ipynb` (ejecutado, con todo el proceso explicado) y `salida/dashboard.html` (el panel, un único archivo que funciona sin internet).

## Cómo ejecutarlo

```bash
pip install -r requirements.txt
cp .env.example .env      # ya trae el servidor y el usuario de solo lectura; falta la contraseña
jupyter notebook notebooks/Dashboard_Sismico_Observatorio.ipynb    # Run All
```

La contraseña se entrega por separado. Puedes escribirla en `.env` (`DB_PASSWORD=`) o dejarla en blanco: el cuaderno la pedirá al conectar. El cuaderno lee las variables `DB_*` del entorno (o de `.env`, que no se sube al repositorio) y vuelve a generar `salida/dashboard.html`. La conexión es cifrada y de solo lectura.

Si solo quieres ver el resultado, no hace falta ejecutar nada: el cuaderno del repositorio ya lleva las salidas guardadas y `salida/dashboard.html` se abre en cualquier navegador.

## Estructura

| Ruta | Contenido |
|---|---|
| `notebooks/` | Cuaderno: extracción SQL, calidad, preparación, decisiones de diseño, panel y conclusiones |
| `panel/assets/` | Librerías del panel (d3, topojson, Plotly y mapa del mundo), guardadas para no depender de internet |
| `salida/dashboard.html` | Panel generado por el cuaderno |
| `docs/` | Checklist de la rúbrica y decisiones de diseño |

## Origen de los datos
La consulta usa `live.current_event` (sismos) y `public.country` (países) del observatorio, unidos con `LEFT JOIN` para no perder los eventos sin país. Filtra 2024 y 2025, magnitud ≥ 4 y excluye los eventos sintéticos.
