-- ============================================================
--  SALES DATABASE — Queries Analíticas
--  Ejecutar después de seed.sql
-- ============================================================

USE ventas_db;

-- ════════════════════════════════════════════════════════════
--  📊 SECCIÓN 1 — RESUMEN GENERAL
-- ════════════════════════════════════════════════════════════

-- Total de ventas realizadas (solo pagadas)
SELECT COUNT(*) AS total_ventas
FROM ventas
WHERE estado = 'pagada';

-- Total de ingresos generados
SELECT
    SUM(d.precio_unit * d.cantidad) AS ingresos_totales
FROM detalle_ventas d
JOIN ventas v ON d.venta_id = v.id
WHERE v.estado = 'pagada';

-- Ticket promedio por venta
SELECT
    ROUND(SUM(d.precio_unit * d.cantidad) / COUNT(DISTINCT v.id), 2) AS ticket_promedio
FROM detalle_ventas d
JOIN ventas v ON d.venta_id = v.id
WHERE v.estado = 'pagada';

-- Total de productos vendidos (unidades)
SELECT SUM(d.cantidad) AS unidades_vendidas
FROM detalle_ventas d
JOIN ventas v ON d.venta_id = v.id
WHERE v.estado = 'pagada';


-- ════════════════════════════════════════════════════════════
--  🏆 SECCIÓN 2 — RANKING DE PRODUCTOS
-- ════════════════════════════════════════════════════════════

-- Producto más vendido por unidades
SELECT
    p.nombre,
    SUM(d.cantidad)                        AS unidades_vendidas,
    SUM(d.precio_unit * d.cantidad)        AS ingresos_generados
FROM detalle_ventas d
JOIN productos p ON d.producto_id = p.id
JOIN ventas v     ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY p.id, p.nombre
ORDER BY unidades_vendidas DESC
LIMIT 5;

-- Producto que más ingresos genera
SELECT
    p.nombre,
    SUM(d.precio_unit * d.cantidad) AS ingresos
FROM detalle_ventas d
JOIN productos p ON d.producto_id = p.id
JOIN ventas v     ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY p.id, p.nombre
ORDER BY ingresos DESC
LIMIT 5;

-- Productos sin ventas (stock parado)
SELECT p.nombre, p.stock
FROM productos p
WHERE p.id NOT IN (SELECT DISTINCT producto_id FROM detalle_ventas)
ORDER BY p.nombre;


-- ════════════════════════════════════════════════════════════
--  👥 SECCIÓN 3 — ANÁLISIS DE CLIENTES
-- ════════════════════════════════════════════════════════════

-- Cliente que más compras realizó
SELECT
    c.nombre,
    c.ciudad,
    COUNT(v.id)                                   AS num_compras,
    SUM(d.precio_unit * d.cantidad)               AS total_gastado
FROM ventas v
JOIN clientes c        ON v.cliente_id = c.id
JOIN detalle_ventas d  ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY c.id, c.nombre, c.ciudad
ORDER BY num_compras DESC
LIMIT 1;

-- Top 5 clientes por dinero gastado
SELECT
    c.nombre,
    c.ciudad,
    COUNT(DISTINCT v.id)                          AS compras,
    SUM(d.precio_unit * d.cantidad)               AS total_gastado,
    ROUND(AVG(d.precio_unit * d.cantidad), 2)     AS promedio_por_linea
FROM ventas v
JOIN clientes c        ON v.cliente_id = c.id
JOIN detalle_ventas d  ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY c.id, c.nombre, c.ciudad
ORDER BY total_gastado DESC
LIMIT 5;

-- Clientes que nunca han comprado
SELECT c.nombre, c.correo, c.ciudad
FROM clientes c
WHERE c.id NOT IN (SELECT DISTINCT cliente_id FROM ventas WHERE estado = 'pagada');


-- ════════════════════════════════════════════════════════════
--  📅 SECCIÓN 4 — ANÁLISIS TEMPORAL
-- ════════════════════════════════════════════════════════════

-- Ventas por mes
SELECT
    DATE_FORMAT(v.fecha, '%Y-%m')           AS mes,
    COUNT(DISTINCT v.id)                    AS num_ventas,
    SUM(d.precio_unit * d.cantidad)         AS ingresos
FROM ventas v
JOIN detalle_ventas d ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY mes
ORDER BY mes;

-- Mes con mayores ingresos
SELECT
    DATE_FORMAT(v.fecha, '%Y-%m')           AS mes,
    SUM(d.precio_unit * d.cantidad)         AS ingresos
FROM ventas v
JOIN detalle_ventas d ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY mes
ORDER BY ingresos DESC
LIMIT 1;


-- ════════════════════════════════════════════════════════════
--  📦 SECCIÓN 5 — ANÁLISIS POR CATEGORÍA
-- ════════════════════════════════════════════════════════════

-- Ingresos por categoría de producto
SELECT
    cat.nombre                              AS categoria,
    COUNT(DISTINCT d.id)                    AS lineas_vendidas,
    SUM(d.cantidad)                         AS unidades,
    SUM(d.precio_unit * d.cantidad)         AS ingresos
FROM detalle_ventas d
JOIN productos p  ON d.producto_id = p.id
JOIN categorias cat ON p.categoria_id = cat.id
JOIN ventas v     ON d.venta_id = v.id
WHERE v.estado = 'pagada'
GROUP BY cat.id, cat.nombre
ORDER BY ingresos DESC;


-- ════════════════════════════════════════════════════════════
--  🔎 SECCIÓN 6 — DETALLE POR VENTA (VIEW útil)
-- ════════════════════════════════════════════════════════════

-- Vista completa de todas las ventas con detalle
SELECT
    v.id                                    AS venta_id,
    v.fecha,
    c.nombre                                AS cliente,
    c.ciudad,
    p.nombre                                AS producto,
    d.cantidad,
    d.precio_unit,
    (d.precio_unit * d.cantidad)            AS subtotal,
    v.estado
FROM ventas v
JOIN clientes c       ON v.cliente_id = c.id
JOIN detalle_ventas d ON d.venta_id = v.id
JOIN productos p      ON d.producto_id = p.id
ORDER BY v.fecha DESC, v.id;
