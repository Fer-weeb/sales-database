-- ============================================================
--  SALES DATABASE — Schema
--  Ejecutar primero: crea la base de datos y todas las tablas
-- ============================================================

CREATE DATABASE IF NOT EXISTS ventas_db;
USE ventas_db;

-- ── Clientes ─────────────────────────────────────────────
CREATE TABLE clientes (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nombre   VARCHAR(100) NOT NULL,
    correo   VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    ciudad   VARCHAR(60),
    creado   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ── Categorías de productos ───────────────────────────────
CREATE TABLE categorias (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(60) NOT NULL
);

-- ── Productos ─────────────────────────────────────────────
CREATE TABLE productos (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    precio       DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    stock        INT DEFAULT 0 CHECK (stock >= 0),
    categoria_id INT,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

-- ── Ventas (cabecera) ─────────────────────────────────────
CREATE TABLE ventas (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado     ENUM('pendiente', 'pagada', 'cancelada') DEFAULT 'pagada',
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- ── Detalle de ventas (líneas) ────────────────────────────
CREATE TABLE detalle_ventas (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    venta_id    INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad    INT NOT NULL CHECK (cantidad > 0),
    precio_unit DECIMAL(10,2) NOT NULL,     -- precio al momento de la venta
    FOREIGN KEY (venta_id)    REFERENCES ventas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);
