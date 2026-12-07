# Airbnb Madrid: análisis del mercado con SQL

Proyecto personal de análisis del mercado de alojamientos de corta estancia en Madrid. El flujo prepara datos con Python, los almacena en MySQL y los estudia con SQL y notebooks.

## Fuente de datos

Los datos se descargan desde [Inside Airbnb - Get the Data](https://insideairbnb.com/get-the-data/), seleccionando Madrid, Comunidad de Madrid, Spain. Descarga los CSV listings, calendar y reviews de un mismo snapshot, descomprímelos si es necesario y guárdalos como `listings.csv`, `calendar.csv` y `reviews.csv` en `data/raw/`. Anota la fecha de captura: los resultados dependen del snapshot. Inside Airbnb solicita atribución y publica los conjuntos descargables bajo [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); consulta también sus [políticas de datos](https://insideairbnb.com/data-policies/). Los archivos originales no se redistribuyen aquí.

## Pipeline reproducible

### 1. Entorno

Requisitos: Python 3.10+, MySQL 8.0+. Desde la raíz del proyecto (macOS/Linux):

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
jupyter notebook
```

En Windows, activa el entorno con `.venv\Scripts\activate`.

### 2. Inspección y limpieza

1. Descarga los tres archivos de Madrid a `data/raw/`; no los subas a GitHub.
2. Ejecuta `notebooks/00_prueba.ipynb` para revisar dependencias.
3. Ejecuta `notebooks/01_exploracion.ipynb`. Lee listings, solo listing_id del calendario y campos de identificación/fecha de reviews; no carga el texto de reseñas.
4. Ejecuta `notebooks/02_limpieza.ipynb`. Limpia precios, fechas y valores seleccionados de listings; elimina IDs duplicados y precios inválidos. Salida: `data/clean/listings_clean.csv`.
5. Ejecuta `notebooks/03_limpieza_calendar_reviews.ipynb`. Procesa calendar en bloques de un millón de filas, limita filas a alojamientos válidos y convierte available t/f a 1/0. Filtra y deduplica reviews, conservando IDs y fecha. Salidas: calendar_clean.csv y reviews_clean.csv en data/clean/. La vista previa del calendario no es una salida final.

### 3. MySQL y carga

6. Inicia MySQL y crea una base dedicada al proyecto. Copia `.env.example` a `.env` y completa DB_USER, DB_PASSWORD, DB_HOST y DB_NAME. No publiques .env.
7. Ejecuta `sql/01_esquema.sql` para crear hosts, listings, calendar y reviews, con relaciones y claves foráneas. **El script elimina las tablas existentes antes de recrearlas; usa una base dedicada.**
8. Ejecuta `notebooks/04_carga_mysql.ipynb`. Inserta anfitriones y alojamientos antes de reviews y calendar. La carga vacía las tablas primero; repetirla reemplaza los datos.

### 4. Validación y análisis

9. Ejecuta `sql/03_validacion.sql` para comprobar conteos y relaciones huérfanas.
10. Ejecuta `sql/02_analisis.sql` para explorar precios y oferta por zona/tipo, anfitriones, ocupación aproximada, reseñas e ingresos indicativos.
11. Ejecuta `notebooks/05_analisis_modelos.ipynb` para gráficos, estimaciones, modelo de precio y tablas agregadas. Los gráficos se guardan en docs/ y las exportaciones en data/clean/bi/.

En Git solo se incluyen tres exportaciones BI pequeñas y agregadas: ocupación mensual, reseñas mensuales y segmentos de anfitriones. Sus columnas y cálculos se explican en [data/clean/bi/README.md](data/clean/bi/README.md). Los datos por alojamiento/reseña (incluidos IDs o coordenadas) y los archivos originales permanecen locales; no se publican en el repositorio.

La ocupación e ingresos son aproximaciones derivadas de disponibilidad y precio publicado, no reservas ni ingresos reales. La disponibilidad puede incluir bloqueos del anfitrión.

## Estructura

```text
.
├── data/
│   ├── raw/       # CSV originales, locales y excluidos de Git
│   └── clean/     # Datos detallados locales; bi/ conserva solo tres agregados públicos
├── docs/          # Gráficos, diagrama ER y modelo editable de Workbench
├── notebooks/     # Inspección, limpieza, carga y análisis
├── sql/           # Esquema, validación y consultas analíticas
├── .env.example
├── requirements.txt
└── README.md
```

`.env`, los CSV raw y clean de detalle, `listings_bi.csv`, el PDF del informe y los entornos locales venv/ y source/ se mantienen fuera del repositorio. También quedan excluidos .vscode/, .DS_Store y las carpetas vacías dashboards/ y src/, que no forman parte del pipeline actual. El modelo conecta hosts 1:N listings; listings 1:N calendar y reviews. Diagrama: docs/Diagrama_Er.png; modelo editable: docs/MODELO_ER.PNG.mwb.

## Limitaciones

Los resultados dependen de la captura y la limpieza. El precio publicado no es el pagado; la disponibilidad no confirma reservas y las reseñas son una señal parcial de actividad.
