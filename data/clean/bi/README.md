# Exportaciones agregadas para BI

Estos CSV son salidas del paso 11 de `notebooks/05_analisis_modelos.ipynb`. Se versionan porque son pequeños resúmenes para consulta y visualización; no contienen coordenadas ni identificadores de anfitriones, alojamientos o reseñadores.

| Archivo | Granularidad | Columnas | Definición |
|---|---|---|---|
| `ocupacion_mensual.csv` | Mes | `mes`, `ocupacion_estimada_pct` | Porcentaje estimado como `100 × (1 − promedio de available)` en el calendario del mes. Es una aproximación; disponibilidad no confirma reservas. |
| `resenas_mensuales.csv` | Mes calendario, 2024–2025 | `anio`, `mes`, `resenas` | Conteo de reseñas con fecha dentro del intervalo de años completos 2024 y 2025. |
| `anfitriones_segmentos.csv` | Segmento de anfitrión | `tipo_anfitrion`, `anfitriones`, `alojamientos`, `pct_oferta` | Agrupa anfitriones por 1, 2–5, 6–20 o más de 20 alojamientos; `pct_oferta` es su porcentaje del total de alojamientos. |

Los datos dependen del snapshot descargado de [Inside Airbnb - Get the Data](https://insideairbnb.com/get-the-data/); se debe registrar la fecha de captura al reutilizarlos. Para regenerarlos, completa primero los pasos del pipeline del README principal y ejecuta el notebook de análisis.

Los archivos `listings_bi.csv`, `listings_clean.csv`, `calendar_clean.csv` y `reviews_clean.csv` no se publican: tienen granularidad por alojamiento o reseña y pueden conservar IDs o localización precisa. Los CSV originales de `data/raw/` también permanecen locales.
