-- PROYECTO: Análisis de Rentabilidad Logística

-- =========================================================================
-- PROYECTO: Portafolio de Análisis de Datos Logísticos
-- MOTOR: MySQL
-- DESCRIPCIÓN: Script integral con consultas analíticas avanzadas para 
--              optimización de flotas, finanzas y operaciones.
-- =========================================================================

USE logistics_db;


-- =========================================================================
-- PREGUNTA 1: ¿Qué rutas generan el mayor margen de beneficio después de los costos de combustible?
-- TABLAS IMPLICADAS: routes, loads, trips, fuel_purchases
-- =========================================================================

WITH RouteFinancials AS (
    SELECT 
        r.route_id,
        r.origin_city,
        r.destination_city,
        COUNT(t.trip_id) AS total_trips,
        SUM(l.revenue) AS total_revenue,
        -- Sumamos el costo de combustible agrupado previamente por viaje para evitar el Fan Trap
        SUM(COALESCE(f.total_fuel_cost, 0)) AS total_fuel_cost,
        (SUM(l.revenue) - SUM(COALESCE(f.total_fuel_cost, 0))) AS total_profit
    FROM routes r
    INNER JOIN loads l ON r.route_id = l.route_id
    INNER JOIN trips t ON l.load_id = t.load_id
    LEFT JOIN (
        SELECT trip_id, SUM(total_cost) AS total_fuel_cost
        FROM fuel_purchases
        GROUP BY trip_id
    ) f ON t.trip_id = f.trip_id
    GROUP BY r.route_id, r.origin_city, r.destination_city
)
SELECT 
    route_id,
    origin_city,
    destination_city,
    total_trips,
    total_revenue,
    total_fuel_cost,
    total_profit,
    -- Margen porcentual con protección contra división por cero
    ROUND((total_profit / NULLIF(total_revenue, 0)) * 100, 2) AS profit_margin_pct
FROM RouteFinancials
ORDER BY total_profit DESC
LIMIT 10;

-- =========================================================================
-- PREGUNTA 2: ¿Cómo se correlaciona la antigüedad del conductor con la eficiencia 
--              de combustible y el cumplimiento de entregas a tiempo?
-- DESCRIPCIÓN: Calcula la antigüedad en años, la eficiencia en MPG (Millas por Galón)
--              y el porcentaje de entregas completadas por cada conductor.
-- =========================================================================



-- 1. CTE para consolidar las métricas operativas por cada conductor
WITH DriverMetrics AS (
    SELECT 
        d.driver_id,
        CONCAT(d.first_name, ' ', d.last_name) AS driver_name,
        
        -- Calculamos la antigüedad en años desde la fecha de contratación
        ROUND(DATEDIFF(CURRENT_DATE(), d.hire_date) / 365.25, 1) AS tenure_years,
        
        COUNT(t.trip_id) AS total_trips,
        
        -- Eficiencia de combustible: Millas totales recorridas divididas entre galones consumidos
        ROUND(SUM(t.actual_distance_miles) / NULLIF(SUM(t.fuel_gallons_used), 0), 2) AS fuel_efficiency_mpg,
        
        -- Porcentaje de entregas completadas ('Completed')
        ROUND(
            (SUM(CASE WHEN t.trip_status = 'Completed' THEN 1 ELSE 0 END) / COUNT(t.trip_id)) * 100, 
            2
        ) AS on_time_percentage
    FROM drivers d
    INNER JOIN trips t ON d.driver_id = t.driver_id
    GROUP BY d.driver_id, d.first_name, d.last_name, d.hire_date
)
-- 2. Consulta final para mostrar los resultados ordenados por antigüedad
SELECT 
    driver_id,
    driver_name,
    tenure_years,
    total_trips,
    fuel_efficiency_mpg,
    on_time_percentage
FROM DriverMetrics
ORDER BY tenure_years DESC;


-- =========================================================================
-- PROYECTO: Análisis de Rendimiento Logístico
-- PREGUNTA 3: ¿Cuál es el intervalo óptimo de mantenimiento preventivo 
--              para minimizar el costo total de propiedad (TCO)?
-- DESCRIPCIÓN: Agrupa los costos de mantenimiento (mano de obra + piezas) 
--              y el tiempo de inactividad por el año del modelo del camión.
-- =========================================================================

-- 1. CTE para calcular los costos y tiempos de inactividad acumulados por cada camión individual
WITH TruckMaintenanceSummary AS (
    SELECT 
        tr.truck_id,
        tr.model_year,
        COUNT(m.maintenance_id) AS total_maintenance_events,
        
        -- Sumamos el costo de mano de obra y de piezas. COALESCE evita nulos si no hubo gastos.
        SUM(COALESCE(m.labor_cost, 0) + COALESCE(m.parts_cost, 0)) AS total_maint_cost,
        
        -- Sumamos las horas totales que el camión estuvo fuera de servicio por mantenimiento
        SUM(COALESCE(m.downtime_hours, 0)) AS total_downtime_hours
    FROM trucks tr
    -- Usamos LEFT JOIN para incluir a todos los camiones, incluso los más nuevos que quizás no tengan fallas registradas
    LEFT JOIN maintenance_records m ON tr.truck_id = m.truck_id
    GROUP BY tr.truck_id, tr.model_year
)
-- 2. Consulta principal: Promediamos los costos y el tiempo detenido agrupando por año del modelo
SELECT 
    model_year,
    COUNT(truck_id) AS total_trucks_in_cohort,
    ROUND(AVG(total_maint_cost), 2) AS avg_maintenance_cost_per_truck,
    ROUND(AVG(total_downtime_hours), 2) AS avg_downtime_hours_per_truck
FROM TruckMaintenanceSummary
GROUP BY model_year
ORDER BY model_year ASC;

-- =========================================================================
-- PREGUNTA 4: ¿Qué clientes tienen el mayor ingreso por carga 
--              (revenue-per-load) y mejores términos de pago?
-- DESCRIPCIÓN: Consolida la facturación total y el promedio por envío por cliente,
--              evaluando sus políticas de crédito/pago.
-- =========================================================================



-- 1. CTE para consolidar las cargas y los ingresos totales por cada cliente
WITH CustomerFinancials AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        c.customer_type, -- Términos de pago del cliente
        COUNT(l.load_id) AS total_loads_shipped, -- Cantidad de cargas enviadas
        SUM(l.revenue) AS total_revenue_generated -- Ingresos totales generados
    FROM customers c
    INNER JOIN loads l ON c.customer_id = l.customer_id
    GROUP BY c.customer_id, c.customer_name,  c.customer_type
)
-- 2. Consulta principal: Calculamos el promedio por carga y ordenamos
SELECT 
    customer_id,
    customer_name,
	customer_type,
    total_loads_shipped,
    total_revenue_generated,
    
    -- Ingreso promedio por carga (Ingreso total dividido entre el número de cargas)
    -- Usamos NULLIF para evitar divisiones entre cero por seguridad
    ROUND(total_revenue_generated / NULLIF(total_loads_shipped, 0), 2) AS avg_revenue_per_load
FROM CustomerFinancials
ORDER BY avg_revenue_per_load DESC;




-- =========================================================================
-- PREGUNTA 5: ¿Cómo afectan los patrones estacionales a la utilización 
--              de equipos y a los ingresos?
-- DESCRIPCIÓN: Agrupa la actividad de viajes por mes/año para detectar 
--              temporadas altas de demanda, camiones activos e ingresos.
-- =========================================================================


-- 1. CTE para agrupar la actividad y facturación mes a mes
WITH MonthlySeasonality AS (
    SELECT 
        -- Extraemos el año y mes de la fecha de despacho (ej. '2026-05')
        DATE_FORMAT(t.dispatch_date, '%Y-%m') AS trip_month,
        
        -- Contamos cuántos camiones únicos salieron a trabajar en ese mes
        COUNT(DISTINCT t.truck_id) AS active_trucks_count,
        
        -- Total de viajes realizados en el mes
        COUNT(t.trip_id) AS total_trips,
        
        -- Suma total de los ingresos generados por las cargas en ese mes
        SUM(l.revenue) AS total_monthly_revenue
    FROM trips t
    INNER JOIN loads l ON t.load_id = l.load_id
    WHERE t.dispatch_date IS NOT NULL -- Filtramos por seguridad si hay fechas vacías
    GROUP BY DATE_FORMAT(t.dispatch_date, '%Y-%m')
)
-- 2. Consulta principal: Calculamos el promedio de ingreso por camión activo y ordenamos
SELECT 
    trip_month,
    active_trucks_count,
    total_trips,
    total_monthly_revenue,
    
    -- Ingreso promedio generado por cada camión activo en el mes
    ROUND(total_monthly_revenue / NULLIF(active_trucks_count, 0), 2) AS avg_revenue_per_active_truck
FROM MonthlySeasonality
ORDER BY trip_month ASC;


-- =========================================================================
-- PREGUNTA 6: ¿Qué patrones de incidentes de seguridad existen según 
--              el nivel de experiencia del conductor?
-- DESCRIPCIÓN: Agrupa a los conductores en categorías según su antigüedad 
--              y calcula el promedio de incidentes de seguridad por grupo.
-- =========================================================================



-- 1. CTE para calcular la antigüedad de cada conductor y contar sus incidentes
WITH DriverSafetyExperience AS (
    SELECT 
        d.driver_id,
        -- Calculamos la antigüedad en años
        ROUND(DATEDIFF(CURRENT_DATE(), d.hire_date) / 365.25, 1) AS tenure_years,
        
        -- Contamos cuántos incidentes de seguridad tiene registrados
        COUNT(s.incident_id) AS incident_count,
        
        -- Clasificamos al conductor en un rango (bracket) según su experiencia
        CASE 
            WHEN (DATEDIFF(CURRENT_DATE(), d.hire_date) / 365.25) < 2 THEN '1. Junior (< 2 años)'
            WHEN (DATEDIFF(CURRENT_DATE(), d.hire_date) / 365.25) BETWEEN 2 AND 5 THEN '2. Mid-Level (2-5 años)'
            ELSE '3. Senior (> 5 años)'
        END AS experience_bracket
    FROM drivers d
    -- Usamos LEFT JOIN para que aparezcan todos los conductores, incluso los que tienen 0 incidentes limpios
    LEFT JOIN safety_incidents s ON d.driver_id = s.driver_id
    GROUP BY d.driver_id, d.hire_date
)
-- 2. Consulta principal: Agrupamos por categoría de experiencia y promediamos incidentes
SELECT 
    experience_bracket,
    COUNT(driver_id) AS total_drivers_in_bracket,
    SUM(incident_count) AS total_incidents,
    
    -- Promedio de incidentes por cada conductor dentro de ese rango de experiencia
    ROUND(SUM(incident_count) / NULLIF(COUNT(driver_id), 0), 2) AS avg_incidents_per_driver
FROM DriverSafetyExperience
GROUP BY experience_bracket
ORDER BY experience_bracket ASC;


-- =========================================================================
-- PREGUNTA 7: ¿Qué pares de ciudades tienen el rendimiento de entrega 
--              a tiempo más confiable?
-- DESCRIPCIÓN: Calcula el porcentaje de entregas exitosas ('Completed') por 
--              cada par de ciudades (origen-destino), filtrando rutas con al menos 5 viajes.
-- =========================================================================



-- 1. CTE para consolidar los viajes totales y los exitosos por par de ciudades
WITH RouteReliability AS (
    SELECT 
        r.origin_city,
        r.destination_city,
        -- Total de viajes realizados en esta ruta
        COUNT(t.trip_id) AS total_trips,
        -- Contamos cuántos viajes llegaron con estado 'Completed'
        SUM(CASE WHEN t.trip_status = 'Completed' THEN 1 ELSE 0 END) AS on_time_trips
    FROM trips t
    -- Unimos trips con loads para conectar con la ruta, y luego con routes para las ciudades
    INNER JOIN loads l ON t.load_id = l.load_id
    INNER JOIN routes r ON l.route_id = r.route_id
    GROUP BY r.origin_city, r.destination_city
)
-- 2. Consulta principal: Calculamos el porcentaje de confiabilidad y filtramos
SELECT 
    origin_city,
    destination_city,
    total_trips,
    on_time_trips,
    -- Porcentaje de éxito de la ruta con dos decimales
    ROUND((on_time_trips / NULLIF(total_trips, 0)) * 100, 2) AS on_time_reliability_pct
FROM RouteReliability
-- Filtramos para que solo muestre rutas con un historial de al menos 5 viajes (evita distorsiones estadísticas)
HAVING total_trips >= 5
ORDER BY on_time_reliability_pct DESC;




-- =========================================================================
-- PREGUNTA 8: ¿Cómo impacta la antigüedad del camión en los costos 
--              de mantenimiento y el tiempo de inactividad (downtime)?
-- DESCRIPCIÓN: Calcula la edad del camión y promedia sus costos de mantenimiento 
--              y horas de inactividad agrupados por años de antigüedad.
-- =========================================================================


-- 1. CTE para calcular la edad exacta de cada camión y sumar sus costos/tiempos en el taller
WITH TruckAgePerformance AS (
    SELECT 
        tr.truck_id,
        -- Calculamos la edad del camión restando el año actual menos su año de modelo
        (YEAR(CURRENT_DATE()) - tr.model_year) AS truck_age_years,
        
        -- Sumamos los costos de mano de obra y piezas (usando COALESCE por seguridad)
        SUM(COALESCE(m.labor_cost, 0) + COALESCE(m.parts_cost, 0)) AS total_maintenance_cost,
        
        -- Sumamos las horas totales que el camión estuvo inactivo por mantenimiento
        SUM(COALESCE(m.downtime_hours, 0)) AS total_downtime_hours
    FROM trucks tr
    -- Usamos LEFT JOIN para incluir a los camiones nuevos que no han tenido reparaciones
    LEFT JOIN maintenance_records m ON tr.truck_id = m.truck_id
    GROUP BY tr.truck_id, tr.model_year
)
-- 2. Consulta principal: Agrupamos por la edad del camión y sacamos promedios
SELECT 
    truck_age_years,
    COUNT(truck_id) AS total_trucks,
    ROUND(AVG(total_maintenance_cost), 2) AS avg_maintenance_cost_per_truck,
    ROUND(AVG(total_downtime_hours), 2) AS avg_downtime_hours_per_truck
FROM TruckAgePerformance
GROUP BY truck_age_years
ORDER BY truck_age_years ASC;