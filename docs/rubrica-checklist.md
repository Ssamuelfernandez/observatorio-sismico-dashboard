# Checklist de la rúbrica del profesor (10 puntos)

## 1. Extracción de datos (1,5)
- [x] psycopg2 o SQLAlchemy con credenciales en variables de entorno — SQLAlchemy + psycopg; `DB_*` en variables de entorno o `.env`, conexión cifrada
- [x] Solo las columnas necesarias (sin `SELECT *`)
- [x] `LEFT JOIN` con la tabla de países (no se pierden los eventos sin país) — `live.current_event LEFT JOIN public.country` (la tabla de países del observatorio es `public.country`), comprobado con los totales (14.175 + 18.302)
- [x] Coordenadas: `lon` y `lat` son columnas de `live.current_event` (la rúbrica habla de extraerlas de un JSON y de `reference.country`; en el observatorio la tabla de países es `public.country` y las coordenadas ya vienen como columnas)
- [x] Cerrar conexión / `engine.dispose()`

## 2. Limpieza y preparación (2)
- [x] Calidad ANTES de limpiar: tipos, nulos, rangos, duplicados (dejarlo reflejado)
- [x] Sin país = "En el mar / sin país", con decisión justificada
- [x] Fechas a tipo fecha; variables derivadas: mes, tramo de magnitud, clase de profundidad, secuencia de Kamchatka
- [x] Un DataFrame agregado por cada visualización

## 3. Objetivo, audiencia y KPIs (1,5)
- [x] Objetivo y audiencia por escrito
- [x] 3 a 5 KPIs, todos con contexto (media mensual, mes anterior, umbral o año anterior)

## 4. Visualizaciones (1,5)
- [x] Línea para la evolución temporal
- [x] Barras ordenadas por valor para países
- [x] Histograma de magnitud y/o profundidad
- [x] Mapa
- [x] Sin 3D, sin sectores de más de 2 categorías, barras desde cero

## 5. Diseño y jerarquía (1,5)
- [x] KPIs arriba, gráfico principal en el centro, detalle abajo (lectura en Z)
- [x] Máximo 5-7 visualizaciones, paleta de 3 a 5 colores con significado
- [x] Etiquetas directas, títulos claros, sin ruido visual

## 6. Interactividad (1)
- [x] Filtros útiles: periodo, rango de magnitud, país o mar; actualizan todo el panel
- [x] Tooltips con lugar, fecha, magnitud y profundidad

## 7. Documentación y conclusiones (1)
- [x] Se ejecuta de principio a fin sin errores (cuaderno guardado con las salidas, ejecutado contra la base alojada: 32.477 filas, controles 14.175 y 18.302 correctos)
- [x] Markdown por fase (extracción, limpieza, cuadro de mando) y por decisión de diseño
- [x] 3 o más conclusiones, calculadas desde los datos reales

> Marcado según `notebooks/Dashboard_Sismico_Observatorio.ipynb`. Diferencias con la rúbrica al pie de la letra: la tabla de países es `public.country` (no `reference.country`), las coordenadas son columnas y no un JSON, y el histograma de magnitud va en escala logarítmica.
