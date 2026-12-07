# Airbnb Madrid: análisis del mercado con SQL

Proyecto personal de análisis del mercado de alojamientos de corta estancia en Madrid. El flujo combina preparación de datos con Python, almacenamiento relacional en MySQL y consultas SQL para estudiar precios, oferta, ocupación estimada y reseñas.

> Los datos y las credenciales no se incluyen en este repositorio. Los archivos descargados pueden contener identificadores y datos de terceros; obtén una copia local desde la fuente y revisa sus políticas antes de compartir resultados derivados.

## Preguntas analizadas

- ¿Cómo varían el precio y la concentración de alojamientos entre distritos y barrios?
- ¿Qué diferencias hay por tipo de alojamiento y número de dormitorios?
- ¿Qué proporción de la oferta corresponde a anfitriones con varias propiedades?
- ¿Cómo evoluciona la disponibilidad y qué ocupación aproximada sugiere el calendario?
- ¿Cómo se distribuyen las reseñas por mes y qué ingreso anual indicativo resulta de precio por noches ocupadas?

Las estimaciones de ocupación e ingresos son aproximaciones calculadas a partir del calendario observado y del precio publicado; no representan ingresos reales ni reservas confirmadas.

## Estructura

```text
.
├── data/                 # Datos locales; excluidos de Git
├── docs/                 # Gráficos y diagrama entidad-relación
├── notebooks/            # Exploración, limpieza, carga y análisis
├── sql/
│   ├── 01_esquema.sql    # Creación de base de datos y tablas
│   ├── 02_analisis.sql   # Consultas de análisis
│   └── 03_validacion.sql # Conteos y comprobación de relaciones
├── .env.example          # Variables de conexión de ejemplo
└── README.md
```

## Requisitos

- MySQL 8.0 o posterior (CTE y funciones de ventana).
- Python 3.10+ y Jupyter para ejecutar los notebooks.
- Paquetes usados en los notebooks: `pandas`, `numpy`, `sqlalchemy`, `pymysql`, `python-dotenv`, `matplotlib`, `seaborn` y `scikit-learn`.

## Preparación

1. Descarga los archivos de Madrid desde [Inside Airbnb - Get the Data](https://insideairbnb.com/get-the-data/) y guárdalos en `data/raw/` con los nombres `listings.csv`, `calendar.csv` y `reviews.csv`. Comprueba la fecha de captura: los resultados dependen del snapshot. La fuente solicita atribución y publica sus conjuntos bajo CC BY 4.0; consulta sus [políticas de datos](https://insideairbnb.com/data-policies/).
2. Ejecuta los notebooks `01_exploracion`, `02_limpieza` y `03_limpieza_calendar_reviews` en orden para generar los archivos limpios en `data/clean/`. `00_prueba` sirve para comprobar las dependencias.
3. Crea una base MySQL dedicada para este proyecto. Copia `.env.example` a `.env` y completa usuario, contraseña, host y nombre de base de datos. No publiques `.env`.
4. Ejecuta `sql/01_esquema.sql`. **Este script elimina y vuelve a crear las tablas del proyecto; úsalo solo en una base destinada a este análisis.**
5. Ejecuta `notebooks/04_carga_mysql.ipynb` para cargar los CSV limpios. La primera celda de carga vacía las tablas antes de insertar los datos.
6. Ejecuta `sql/03_validacion.sql` y luego `sql/02_analisis.sql`. También puedes continuar con `notebooks/05_analisis_modelos.ipynb`.

## Modelo de datos

`hosts` se relaciona uno a muchos con `listings`; cada alojamiento puede tener múltiples filas de calendario y reseñas. Las claves foráneas se definen en el esquema y las columnas de fecha usan el tipo `DATE`. El diagrama visual está en `docs/Diagrama_Er.png`.

## Datos y atribución

Los conjuntos de datos no se redistribuyen aquí. La fuente original es Inside Airbnb. Atribución sugerida: “Datos de Madrid de Inside Airbnb, [fecha de captura utilizada]”. Sustituye el marcador por la fecha real del snapshot cuando prepares una publicación o presentación.

## Alcance y limitaciones

El precio publicado no equivale al precio efectivamente pagado. La disponibilidad del calendario se usa como aproximación de ocupación y puede no distinguir reservas de bloqueos del anfitrión. Las reseñas son una señal parcial de actividad y no un conteo completo de estancias. Los resultados dependen del período descargado y de las decisiones de limpieza documentadas en los notebooks.
