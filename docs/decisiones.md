# Decisiones de diseño (hasta ahora)

- Comparación 2024 frente a 2025, solo M ≥ 4.
- Una sola pantalla, sin scroll; tema claro; paleta: gris (2024), azul oscuro (2025), naranja para resaltar.
- Mapa (equal earth) porque los datos son ubicaciones; tamaño = magnitud.
- Energía como nº de terremotos de M 7 equivalentes: E ≈ 10^(1,5·M + 4,8) J.
- Filtro cruzado por mes, zona del mapa y tramos de histograma; sin selectores que fragmenten la vista (Few).
- Secuencia de Kamchatka marcada (no eliminada): sismos de 2025 desde el 20-07 en el recuadro lat 49–54, lon 155–165 (3.665). Explica el 89 % de la diferencia entre años: sin ella, +3,3 % de sismos y +3,2 puntos de superficiales. Los KPIs la muestran como segunda línea y la tendencia como línea punteada.
- KPI de energía con la parte que aporta el mayor sismo (83 % en 2025).
- Profundidad en 3 clases (superficial < 70, intermedia 70–300, profunda ≥ 300 km) en lugar de tramos de 50 km.
- Histograma de magnitud con los recuentos de M ≥ 6 y M ≥ 7 en el subtítulo.
- Lugares traducidos al castellano (países con `public.country.admin` → `name_es`, regiones frecuentes con diccionario).
- Caja de filtros junto a los KPIs (año, mes, país, magnitud, profundidad, zona), sincronizada con los clics en los gráficos. Los KPIs pierden los minigráficos, que repetían la evolución mensual.
- Sin gráficos circulares ni 3D.

## Cambios tras leer la rúbrica (hechos en la v3)
- Evolución mensual en líneas (una por año) con etiquetas directas.
- Ranking de países en barras ordenadas; "Sin país asignado" como nota y filtro, no como barra. No lo llamo "En el mar": no todos los sin país están en el mar (p. ej. Noto y Aomori, en la costa de Japón).
- Filtro por país o por "sin país".
- KPI de nº de sismos con media mensual como contexto.
- Profundidad con decimales (el redondeo a enteros movía el % de superficiales).

## Decisión que se aparta de la rúbrica (documentada en el cuaderno)
- El histograma de magnitud usa escala logarítmica: con escala lineal los sismos grandes serían invisibles. Es el único eje que no arranca en una escala lineal desde cero.

## Base de datos
- El cuaderno consulta la base PostgreSQL del observatorio (copia alojada en Supabase para poder acceder desde otro equipo, con un usuario de solo lectura). Esquema real: `live.current_event` y `public.country`.
- La rúbrica menciona `reference.country`; en el observatorio la tabla de países es `public.country`, y las coordenadas son las columnas `lon` y `lat` de `live.current_event` (no hace falta extraerlas de un JSON).
- La consulta acota a 2024-2025, magnitud ≥ 4 y `NOT is_synthetic`, para que las cifras coincidan con los controles (14.175 y 18.302).
- Credenciales solo por variables de entorno; conexión cifrada (`sslmode=require`).
