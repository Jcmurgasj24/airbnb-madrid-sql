-- Consultas analíticas del proyecto Airbnb Madrid (MySQL 8.0+).
-- Ejecutar después de crear el esquema y cargar los datos.


-- 1. ¿Qué distritos concentran más alojamientos y cuáles tienen precios medios más altos?

SELECT neighbourhood_group_cleansed AS distrito,
       COUNT(*) AS alojamientos,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_del_total,
       ROUND(AVG(price), 2) AS precio_medio
FROM listings
GROUP BY neighbourhood_group_cleansed
ORDER BY alojamientos DESC;

-- 2. Precio según el tipo de alojamiento 

SELECT room_type,
       COUNT(*) AS alojamientos,
       ROUND(AVG(price), 2) AS precio_medio,
       ROUND(AVG(accommodates), 1) AS capacidad_media
FROM listings
GROUP BY room_type
ORDER BY precio_medio DESC;

-- 2.1 Precio según el número de dormitorios 

SELECT bedrooms AS dormitorios,
       COUNT(*) AS alojamientos,
       ROUND(AVG(price), 2) AS precio_medio
FROM listings
WHERE bedrooms IS NOT NULL AND bedrooms <= 5
GROUP BY bedrooms
ORDER BY bedrooms;

-- 3. ¿Qué proporción de anfitriones gestiona varias propiedades?

WITH por_anfitrion AS (
    SELECT host_id, COUNT(*) AS n_alojamientos
    FROM listings
    GROUP BY host_id
)
SELECT CASE
           WHEN n_alojamientos = 1  THEN '1 alojamiento'
           WHEN n_alojamientos <= 5 THEN '2 a 5'
           WHEN n_alojamientos <= 20 THEN '6 a 20'
           ELSE 'Más de 20'
       END AS tipo_anfitrion,
       COUNT(*) AS anfitriones,
       SUM(n_alojamientos) AS alojamientos,
       ROUND(100 * SUM(n_alojamientos) / SUM(SUM(n_alojamientos)) OVER (), 1) AS pct_de_la_oferta
FROM por_anfitrion
GROUP BY tipo_anfitrion
ORDER BY MIN(n_alojamientos);

-- 4. ¿Cómo varía la ocupación estimada a lo largo del año?

SELECT DATE_FORMAT(`date`, '%Y-%m') AS mes,
       COUNT(*) AS dias_registrados,
       ROUND(100 * (1 - AVG(available)), 1) AS ocupacion_estimada_pct
FROM calendar
GROUP BY mes
ORDER BY mes;

-- 5. Estacionalidad según las reseñas 

SELECT MONTH(`date`) AS mes,
       COUNT(*) AS resenas
FROM reviews
WHERE `date` >= '2024-01-01' AND `date` < '2026-01-01'
GROUP BY mes
ORDER BY mes;

-- 6. Ingreso anual estimado por barrio 

WITH ocupacion AS (
    SELECT listing_id,
           SUM(available = 0) AS dias_ocupados
    FROM calendar
    GROUP BY listing_id
)
SELECT l.neighbourhood_cleansed AS barrio,
       COUNT(*) AS alojamientos,
       ROUND(AVG(l.price), 2) AS precio_medio,
       ROUND(100 * AVG(o.dias_ocupados) / 365, 1) AS ocupacion_pct,
       ROUND(AVG(l.price * o.dias_ocupados), 0) AS ingreso_anual_estimado
FROM listings l
JOIN ocupacion o ON o.listing_id = l.id
WHERE l.room_type = 'Entire home/apt'
GROUP BY l.neighbourhood_cleansed
HAVING COUNT(*) >= 30
ORDER BY ingreso_anual_estimado DESC
LIMIT 10;
