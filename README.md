# 🚚 Logistics & Transport Operations — End-to-End Data Analytics & BI

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)

## 📋 Descripción del Proyecto
Proyecto integral de análisis de datos e inteligencia de negocios enfocado en la optimización operativa y financiera de una empresa de transporte y logística (`logistics_db`). El flujo cubre el ciclo completo del dato: limpieza y validación en **Python**, modelado relacional y consultas analíticas en **MySQL**, y desarrollo de un cuadro de mando ejecutivo en **Power BI** bajo un **Esquema Constelación (Galaxy Schema)** con medidas DAX personalizadas.

---

## 🎯 Objetivos de Negocio
* **Rentabilidad por Corredor y Carga:** Evaluar ingresos, recargos y márgenes operativos (`Margen_Operativo`, `Margen_%`) identificando las rutas más rentables y las desviaciones entre distancia real y teórica.
* **Control de Costos de Flota:** Analizar el impacto de la antigüedad de los camiones (`model_year`) sobre los costos de mantenimiento (`parts_cost`, `labor_cost`), horas inactivas en taller (`downtime_hours`) y gasto mensual en combustible.
* **Eficiencia Operativa de Conductores:** Monitorear el rendimiento de combustible (`average_mpg`) y las horas de inactividad en ralentí (`idle_time_hours`) para detectar oportunidades de ahorro operativo.

### 🗺️ Rentabilidad por Ruta y Operaciones (2022–2024)
- **Ingresos y Margen:** Sobre **58 rutas activas**, los ingresos totales oscilaron entre **$98.908 mill.** (2023) y **$99.922 mill.** (2022), cerrando en **$99.791 mill.** en 2024 con un resultado tras costos directos de **$97.34 mill.** y margen de **2.46%** (frente a **2.68%** en 2022).
- **Eficiencia por Milla y Distancia:** El ingreso por milla se mantuvo estable entre **$2.442** y **$2.447**, mientras el costo por milla descendió de **$0.0182** (2022) a **$0.0155** (2024), con una distancia promedio por envío de **1.423–1.438 mil** millas.
- **Rutas de Mayor Ingreso:** Destacan `Charlotte → Portland` (**$3.69 mill.** en 2022 y **$3.83 mill.** en 2024) y `Seattle → Charlotte` (**$3.79 mill.** en 2023), confirmando que los trayectos de mayor distancia concentran los mayores ingresos y volúmenes de envío.

### 👨‍✈️ Desempeño de Conductores y Cumplimiento (2022–2024)
- **Cumplimiento y Volumen de Envíos:** Se sostiene una tasa de cumplimiento del **100.00%** (**0 envíos no completados**) sobre **28,589** envíos en 2022, **28,165** en 2023 y **28,656** en 2024.
- **Ingreso y Millaje Promedio:** Cada conductor registra en promedio entre **$659.39 mil** y **$666.15 mil** en ingresos y entre **269.98 mil** y **272.58 mil** millas por año.
- **Ingresos Totales vs. Eficiencia por Milla:** Encabezan los ingresos totales **Mary Williams** ($1,722,044.68 en 2022), **John Thomas** ($1,715,982.16 en 2023) y **Thomas Gonzalez** ($1,892,122.97 en 2024), mientras que el liderazgo en ingreso por milla recae en **John Davis** (2022), **Richard Miller** (2023) y **James Martin** (2024).
- 
### 🚛 Rentabilidad y Costos de Flota Activa (2022–2024)
- **Evolución de Costos (92 camiones activos):** El costo operativo total pasó de **$2.166 mill.** en 2022 y **$2.164 mill.** en 2023 a **$1.996 mill.** en 2024, apoyado en la reducción del gasto en combustible de **$727.94 mil** (2022) a **$617.03 mil** (2024).
- **Peso del Mantenimiento:** El costo de mantenimiento representa entre **66.4%** y **69.9%** del costo operativo total en el periodo (máximo de **$1.513 mill.** en 2023 y **$1.379 mill.** en 2024).
- **Margen Operativo y Unidades Líderes:** El margen operativo se mantiene sólido entre **$95.01 mill.** y **$95.70 mill.**, con los mayores costos operativos por camión encabezados por `TRK00041` ($42.35 mil en 2022), `TRK00108` ($43.34 mil en 2023) y `TRK00040` ($38.98 mil en 2024).
---

## 🗂️ Estructura del Repositorio

``` text
logistics-data-analytics-bi/
├── cleaned_data/                                       # Datasets procesados y listos para análisis y BI
├── docs/                                               # Documentación técnica y funcional
│   ├── Arquitectura_Metricas_Logistica_PowerBI.pdf     # Modelo constelación, diccionario de datos y catálogo DAX
│   └── Consultas_Sql.pdf                               # Reporte detallado de consultas SQL y hallazgos
├── notebooks/                                          # Procesamiento y análisis exploratorio en Python
│   ├── data_cleaning.ipynb                             # Pipeline de limpieza, imputación y validación
│   ├── Ruta_Mayor_Beneficio.ipynb                      # Análisis de rentabilidad por corredor logístico
│   └── Antiguedad_Camiones_Costos_Mantenimiento_Inactividad.ipynb
├── sql/                                                # Base de datos relacional y scripts analíticos
│   ├── DATABASE_SCHEMA.txt                             # Definición de tablas, llaves y tipos de datos
│   ├── Consultas.sql                                   # Consultas de negocio, agregaciones y KPIs
│   └── er_diagram.mmd                                  # Código fuente del diagrama Entidad-Relación
├── visualizations/                                     # Reporte interactivo y capturas de Power BI
│   └── Power_BI/
│       ├── Visualisaciones.pbix                        # Archivo fuente del informe en Power BI
│       ├── Strata Logistics Dashboard.png              # Vista de Resumen Ejecutivo
│       ├── Rutas_Operaciones.png                       # Vista de Rutas y Operaciones
│       ├── Conductores.png                             # Vista de Desempeño de Conductores
│       └── Flota.png                                   # Vista de Vehículos y Mantenimiento
├── .gitignore
└── README.md
```

## 🧩 Modelo de Datos y Diagrama Entidad-Relación (`logistics_db`)

El repositorio documenta las **14 entidades** del modelo relacional transaccional (`logistics_db`) y su integración analítica en Power BI mediante un **Esquema Constelación (Galaxy Schema)** compuesto por **4 tablas de hechos principales** (`loads`, `trips`, `fuel_purchases`, `maintenance_records`) y **4 tablas de dimensiones** (`Date_Table`, `trucks`, `drivers`, `routes`) bajo relaciones `1:*` de filtro único:

```mermaid
erDiagram
    %% Relaciones Principales
    CUSTOMERS ||--o{ LOADS : "places (customer_id)"
    ROUTES ||--o{ LOADS : "defines (route_id)"
    LOADS ||--|| TRIPS : "generates (load_id)"
    
    DRIVERS ||--o{ TRIPS : "operates (driver_id)"
    TRUCKS ||--o{ TRIPS : "assigned (truck_id)"
    TRAILERS ||--o{ TRIPS : "attached (trailer_id)"
    
    %% Relaciones Operativas y Transaccionales
    TRIPS ||--o{ FUEL_PURCHASES : "incurs (trip_id)"
    TRUCKS ||--o{ MAINTENANCE_RECORDS : "undergoes (truck_id)"
    TRIPS ||--o{ DELIVERY_EVENTS : "tracks (trip_id)"
    FACILITIES ||--o{ DELIVERY_EVENTS : "occurs_at (facility_id)"
    TRIPS ||--o{ SAFETY_INCIDENTS : "records (trip_id)"
    
    %% Relaciones de Métricas Agregadas
    DRIVERS ||--o{ DRIVER_MONTHLY_METRICS : "summarizes (driver_id)"
    TRUCKS ||--o{ TRUCK_UTILIZATION_METRICS : "summarizes (truck_id)"

    %% Definición de Entidades y Llaves
    CUSTOMERS {
        string customer_id PK
    }
    ROUTES {
        string route_id PK
    }
    LOADS {
        string load_id PK
        string customer_id FK
        string route_id FK
    }
    DRIVERS {
        string driver_id PK
    }
    TRUCKS {
        string truck_id PK
    }
    TRAILERS {
        string trailer_id PK
    }
    TRIPS {
        string trip_id PK
        string load_id FK
        string driver_id FK
        string truck_id FK
        string trailer_id FK
    }
    FUEL_PURCHASES {
        string fuel_purchase_id PK
        string trip_id FK
    }
    MAINTENANCE_RECORDS {
        string maintenance_id PK
        string truck_id FK
    }
    FACILITIES {
        string facility_id PK
    }
    DELIVERY_EVENTS {
        string event_id PK
        string load_id FK
        string trip_id FK
        string facility_id FK
    }
    SAFETY_INCIDENTS {
        string incident_id PK
        string trip_id FK
    }
    DRIVER_MONTHLY_METRICS {
        string driver_id PK
        string month FK
    }
    TRUCK_UTILIZATION_METRICS {
        string truck_id PK
        string month FK
    }
```
## 🛠️ Stack Tecnológico y Métricas Clave (DAX)
Procesamiento y Limpieza (Python / Pandas): Estandarización de fechas, control de valores nulos y validación de integridad referencial antes de la carga analítica.

Consultas Relacionales (MySQL): Extracción de KPIs operativos, rankings de rutas, consumo por unidad y tiempos de mantenimiento en sql/Consultas.sql.

Capa Semántica y Visualización (Power BI / DAX):

Rentabilidad: Margen_Operativo, Margen_%, Total Revenue, Costos_Operativos_Totales.

Eficiencia Unitaria: Ingreso_Por_Milla, Costo_Por_Milla, Total Distance.

Inteligencia de Tiempo (MoM): Costo_Mes_Anterior, Costo_Mes_Anterior %.

Disponibilidad de Flota: Cantidad_Flota, Camiones_Activos, Camiones_En_Mantenimiento, Camiones_Estado_Inactivo y subtítulos dinámicos (Subtitulo Flota).

Visualizaciones del Dashboard (Power BI)
1. Resumen Ejecutivo (General Overview)
2. Rutas y Operaciones (Routes Overview)
3. Desempeño de Conductores (Drivers Overview)
4. Vehículos y Mantenimiento de Flota (Vehicle Overview)


🚀 Cómo Reproducir este Proyecto
1.  Clonar el repositorio: 

git clone ``` [https://github.com/AdrianCamiloData/logistics-data-analytics-bi.git](https://github.com/AdrianCamiloData/logistics-data-analytics-bi.git) ```
cd logistics-data-analytics-bi


2. Explorar el modelo SQL: Consulta sql/DATABASE_SCHEMA.txt para revisar la estructura de logistics_db y ejecuta sql/Consultas.sql en tu entorno MySQL (puedes ver los resultados comentados en docs/Consultas_Sql.pdf).

3. Ejecutar los Notebooks: Abre los archivos en notebooks/ desde JupyterLab o VS Code para replicar la limpieza de datos y el análisis exploratorio.

4. Explorar el Dashboard: Abre visualizations/Power_BI/Visualisaciones.pbix en Power BI Desktop y consulta docs/Arquitectura_Metricas_Logistica_PowerBI.pdf para ver el diccionario completo de datos y medidas DAX.

👤 Autor
Adrián Camilo Jiménez Acevedo — Data Analyst (SQL | Python | Power BI | Excel)
