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

---

## 🗂️ Estructura del Repositorio

```text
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
