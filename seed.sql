-- ============================================================
--  SALES DATABASE — Seed Data
--  Ejecutar después de schema.sql: llena las tablas con datos
-- ============================================================

USE ventas_db;

-- ── Categorías ────────────────────────────────────────────
INSERT INTO categorias (nombre) VALUES
    ('Electrónica'),
    ('Ropa'),
    ('Hogar'),
    ('Deportes'),
    ('Alimentos');

-- ── Clientes ─────────────────────────────────────────────
INSERT INTO clientes (nombre, correo, telefono, ciudad) VALUES
    ('Ana García',      'ana.garcia@email.com',    '555-1001', 'Ciudad de México'),
    ('Carlos López',    'carlos.lopez@email.com',  '555-1002', 'Guadalajara'),
    ('María Rodríguez', 'maria.rod@email.com',     '555-1003', 'Monterrey'),
    ('Luis Martínez',   'luis.martinez@email.com', '555-1004', 'Puebla'),
    ('Sofía Hernández', 'sofia.h@email.com',       '555-1005', 'Ciudad de México'),
    ('Diego Torres',    'diego.torres@email.com',  '555-1006', 'Tijuana'),
    ('Valeria Ruiz',    'valeria.r@email.com',     '555-1007', 'Monterrey'),
    ('Andrés Morales',  'andres.m@email.com',      '555-1008', 'Guadalajara');

-- ── Productos ─────────────────────────────────────────────
INSERT INTO productos (nombre, precio, stock, categoria_id) VALUES
    ('Laptop Pro 15"',      18500.00, 12, 1),
    ('Smartphone X12',       8200.00, 30, 1),
    ('Audífonos Bluetooth',  1350.00, 50, 1),
    ('Teclado Mecánico',     2100.00, 25, 1),
    ('Monitor 27"',          6800.00, 10, 1),
    ('Camiseta Dry-Fit',      380.00, 100, 2),
    ('Pants Deportivo',       750.00, 60,  2),
    ('Cafetera Automática',  2800.00, 20,  3),
    ('Silla Ergonómica',     4500.00, 15,  3),
    ('Lámpara LED',           620.00, 40,  3),
    ('Pelota de Fútbol',      450.00, 80,  4),
    ('Proteína Whey 1kg',     900.00, 45,  5);

-- ── Ventas ────────────────────────────────────────────────
INSERT INTO ventas (cliente_id, fecha, estado) VALUES
    (1, '2025-01-05 10:30:00', 'pagada'),
    (2, '2025-01-12 14:15:00', 'pagada'),
    (3, '2025-01-20 09:00:00', 'pagada'),
    (1, '2025-02-03 16:45:00', 'pagada'),
    (4, '2025-02-14 11:20:00', 'pagada'),
    (5, '2025-02-28 13:00:00', 'pagada'),
    (2, '2025-03-07 10:10:00', 'pagada'),
    (6, '2025-03-15 15:30:00', 'pagada'),
    (1, '2025-03-22 08:50:00', 'pagada'),
    (7, '2025-04-01 17:00:00', 'pagada'),
    (3, '2025-04-10 12:00:00', 'cancelada'),
    (8, '2025-04-18 09:30:00', 'pagada'),
    (5, '2025-05-02 14:00:00', 'pagada'),
    (2, '2025-05-20 11:45:00', 'pagada'),
    (4, '2025-06-08 16:00:00', 'pendiente');

-- ── Detalle de ventas ─────────────────────────────────────
INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unit) VALUES
    (1, 1,  1, 18500.00),   -- Ana compra Laptop
    (1, 3,  2,  1350.00),   -- Ana compra 2 Audífonos
    (2, 2,  1,  8200.00),   -- Carlos compra Smartphone
    (2, 6,  3,   380.00),   -- Carlos compra 3 Camisetas
    (3, 8,  1,  2800.00),   -- María compra Cafetera
    (3, 10, 2,   620.00),   -- María compra 2 Lámparas
    (4, 4,  1,  2100.00),   -- Ana compra Teclado
    (4, 3,  1,  1350.00),   -- Ana compra Audífonos
    (5, 9,  1,  4500.00),   -- Luis compra Silla
    (6, 11, 2,   450.00),   -- Sofía compra 2 Pelotas
    (6, 7,  1,   750.00),   -- Sofía compra Pants
    (7, 5,  1,  6800.00),   -- Carlos compra Monitor
    (7, 4,  1,  2100.00),   -- Carlos compra Teclado
    (8, 12, 2,   900.00),   -- Diego compra 2 Proteínas
    (9, 2,  1,  8200.00),   -- Ana compra Smartphone
    (10,1,  1, 18500.00),   -- Valeria compra Laptop
    (12,6,  5,   380.00),   -- Andrés compra 5 Camisetas
    (12,7,  2,   750.00),   -- Andrés compra 2 Pants
    (13,3,  1,  1350.00),   -- Sofía compra Audífonos
    (14,12, 3,   900.00),   -- Carlos compra 3 Proteínas
    (15,9,  1,  4500.00);   -- Luis compra Silla (pendiente)
