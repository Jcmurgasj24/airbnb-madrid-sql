-- Comprobaciones básicas posteriores a la carga.
USE airbnb_madrid;

SELECT 'hosts' AS tabla, COUNT(*) AS filas FROM hosts
UNION ALL SELECT 'listings', COUNT(*) FROM listings
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL SELECT 'calendar', COUNT(*) FROM calendar;

SELECT COUNT(*) AS filas_calendar_sin_alojamiento
FROM calendar AS c
LEFT JOIN listings AS l ON l.id = c.listing_id
WHERE l.id IS NULL;
