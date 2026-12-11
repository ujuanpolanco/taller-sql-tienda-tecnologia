# Taller práctico: Sentencias SQL DDL, DML y DQL

**Fundamentos de Bases de Datos · MySQL** — Introducción al Backend y Bases de Datos, CampusLands.

Una tienda de tecnología necesita una base de datos para organizar su catálogo de productos. Los productos se clasifican en categorías, y de cada uno se guarda su nombre, marca, precio, cantidad disponible y categoría. En este taller se crea la base de datos desde cero, se registran datos, se hacen actualizaciones y eliminaciones, y se consultan los datos para la gestión del inventario.

## Contenido del repositorio

```
Taller-SQL-TiendaTecnologia/
├── sql/
│   └── taller_tienda_tecnologia.sql      # Las 20 soluciones, numeradas y comentadas
├── evidencias/
│   ├── Informe_Taller_SQL_TiendaTecnologia.pdf   # Informe con las capturas de cada ejercicio
│   └── capturas/                          # ej01.png ... ej20.png
└── README.md
```

## Modelo

`Categoria (1) ──── (N) Producto`

| Tabla | Campo | Tipo | Restricciones |
|---|---|---|---|
| Categoria | CategoriaID | INT | PK, AUTO_INCREMENT |
| | NombreCategoria | VARCHAR(60) | NOT NULL |
| | Descripcion | VARCHAR(150) | |
| Producto | ProductoID | INT | PK, AUTO_INCREMENT |
| | NombreProducto | VARCHAR(100) | NOT NULL |
| | Marca | VARCHAR(50) | |
| | Precio | DECIMAL(10,2) | NOT NULL |
| | Stock | INT | NOT NULL, DEFAULT 0 |
| | CategoriaID | INT | NOT NULL, FK → Categoria(CategoriaID) |

## Ejercicios

| Nivel | Ejercicios | Sentencias usadas |
|---|---|---|
| 1. DDL | 1–4 | `CREATE DATABASE IF NOT EXISTS`, `USE`, `CREATE TABLE` con `PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`, `DEFAULT` y `FOREIGN KEY` |
| 2. DML | 5–9 | `INSERT INTO`, `UPDATE ... SET ... WHERE`, `DELETE FROM ... WHERE` |
| 3. DQL | 10–20 | `SELECT`, `WHERE` con `>`, `<=`, `=`, `BETWEEN`, `LIKE`, `IN`, y `ORDER BY ... ASC / DESC` |

Después de cada sentencia DDL y DML, el script incluye una consulta de **verificación** (`DESCRIBE` o `SELECT`) que muestra que el cambio quedó aplicado.

### Resultados esperados

| # | Consulta | Filas |
|---|---|---|
| 10 | Todas las categorías | 5 |
| 11 | Todos los productos (8 insertados − 1 eliminado) | 7 |
| 12 | Nombre, marca y precio | 7 |
| 13 | `Precio > 200000` | 5 |
| 14 | `Stock <= 10` | 3 |
| 15 | `Marca = 'Logitech'` | 2 |
| 16 | `Precio BETWEEN 100000 AND 1000000` | 3 |
| 17 | `NombreProducto LIKE 'C%'` | 3 |
| 18 | `ORDER BY Precio ASC` | 7 |
| 19 | `ORDER BY Stock DESC` | 7 |
| 20 | `CategoriaID IN (1, 2)` | 4 |

## Cómo ejecutarlo

1. Abrir `sql/taller_tienda_tecnologia.sql` en MySQL Workbench, conectado al servidor local.
2. Ejecutar el script completo **una sola vez** sobre una base limpia (botón ⚡). El orden ya es DDL → DML → DQL.
3. Para volver a ejecutarlo, borrar antes la base: `DROP DATABASE TiendaTecnologiaBD;`

> **Nota sobre el modo seguro de Workbench:** Workbench trae activo `SQL_SAFE_UPDATES`, que bloquea los `UPDATE` y `DELETE` cuyo `WHERE` no usa la clave primaria (Error 1175). Como los ejercicios 7 a 9 filtran por `NombreProducto`, el script lo desactiva solo para esas tres sentencias y lo vuelve a activar enseguida.

## Autor

ujuanpolanco
