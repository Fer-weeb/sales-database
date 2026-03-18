# 📊 Sales Database — SQL + Análisis

Base de datos relacional para gestión y análisis de ventas.
Diseño normalizado nivel empresa con consultas analíticas reales.

## Archivos
```
sales-database/
├── schema.sql   → Crea la base de datos y las tablas
├── seed.sql     → Inserta datos de ejemplo realistas
├── queries.sql  → 15+ consultas analíticas organizadas
└── README.md
```

## Modelo Relacional

```
clientes ──┐
           ├──> ventas ──> detalle_ventas <── productos <── categorias
           └─────────────────────────────────────────────────────────
```

| Tabla           | Descripción                              |
|-----------------|------------------------------------------|
| `clientes`      | Datos de compradores                     |
| `categorias`    | Agrupación de productos                  |
| `productos`     | Catálogo con precio y stock              |
| `ventas`        | Cabecera: cliente, fecha, estado         |
| `detalle_ventas`| Líneas: producto, cantidad, precio       |

> **¿Por qué dos tablas para ventas?**
> Separar cabecera y detalle es normalización real — una venta puede tener N productos. Así evitas repetir datos del cliente en cada línea.

## Cómo ejecutar

```sql
-- 1. Crear estructura
source schema.sql

-- 2. Cargar datos de ejemplo
source seed.sql

-- 3. Correr análisis
source queries.sql
```

O en MySQL Workbench: abre cada archivo y ejecuta con `Ctrl+Shift+Enter`.

## Consultas incluidas

### 📊 Resumen General
- Total de ventas pagadas
- Ingresos totales generados
- Ticket promedio por venta
- Unidades vendidas

### 🏆 Ranking de Productos
- Top 5 productos por unidades vendidas
- Top 5 productos por ingresos
- Productos sin ventas (stock parado)

### 👥 Análisis de Clientes
- Cliente con más compras
- Top 5 clientes por dinero gastado
- Clientes que nunca compraron

### 📅 Análisis Temporal
- Ventas e ingresos por mes
- Mes con mayores ingresos

### 📦 Por Categoría
- Ingresos y unidades por categoría

### 🔎 Vista Completa
- Detalle de todas las ventas con JOIN de 4 tablas

## Conceptos SQL demostrados

| Concepto          | Ejemplo en el proyecto                      |
|-------------------|---------------------------------------------|
| `JOIN`            | Cruce de 4 tablas en la vista completa      |
| `GROUP BY`        | Ventas por mes, por cliente, por producto   |
| `SUM / COUNT / AVG` | Ingresos, totales, promedios             |
| `ORDER BY + LIMIT`| Rankings y top N                            |
| `NOT IN` subquery | Clientes sin compras, productos sin ventas  |
| `DATE_FORMAT`     | Agrupar por año-mes                         |
| `CHECK` / `ENUM`  | Validación a nivel de esquema               |
| Llaves foráneas   | Integridad referencial entre tablas         |
