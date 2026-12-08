# TiendaLatam: práctica de SQL con PostgreSQL

Base de datos **ficticia** de una cadena de tiendas con sucursales en Latinoamérica, creada para practicar SQL: diseño de tablas, carga de datos, consultas con `JOIN`, `GROUP BY`, `HAVING`, CTE y verificación de la calidad de los datos.

> Todos los datos son inventados. Ningún cliente, pedido ni precio es real.

## Qué contiene la base de datos

| Elemento | Cantidad |
|---|---|
| Países | 12 |
| Sucursales | 20 |
| Clientes | 100 |
| Productos | 39 |
| Pedidos | 200 |
| Líneas de detalle de pedido | 597 |

**Tablas (9):** `categorias`, `paises`, `tipos_clientes`, `sucursales`, `empleados`, `clientes`, `productos`, `pedidos` y `detalle_pedidos`.

**Cómo se relacionan las principales:**

- Un **pedido** pertenece a un cliente, lo atiende un empleado y se hace en una sucursal.
- Un pedido tiene una o varias **líneas** en `detalle_pedidos`, y cada línea apunta a un producto.
- Cada **sucursal** pertenece a un país y cada **producto** a una categoría.
- Estados de pedido: Completado (124), Enviado (30), Cancelado (25) y En proceso (21).

## Archivos

| Archivo | Contenido |
|---|---|
| `01-table_creation.sql` | Creación de las 9 tablas |
| `02-data_insertion.sql` | Datos de prueba |
| `03-consultas_varias.sql` | Conteos, top de clientes, pedidos por año y mes, clientes premium por país y ciudad, precio promedio y máximo por categoría |
| `04-groupby_having.sql` | Filtros sobre grupos: categorías con más de 5 productos, países con más de 10 clientes, clientes con más de 5 pedidos |
| `05-resumen-tiendalatam.sql` | Reportes de ventas: por país, por mes, top de productos, por categoría y un resumen general |
| `06-alter_column.sql` | Cambios a la estructura de las tablas (`ALTER TABLE`) |
| `07-verificacion_totales.sql` | Comprobación de que `pedidos.total` coincide con la suma de sus detalles |

## Cómo ejecutarlo

Necesitas PostgreSQL instalado.

```bash
createdb tienda
psql -d tienda -f 01-table_creation.sql
psql -d tienda -f 02-data_insertion.sql
psql -d tienda -f 06-alter_column.sql
```

Después abre cualquiera de los archivos `03` a `07` (con `psql -d tienda -f archivo.sql` o desde tu editor SQL) y ejecuta las consultas.

## Resultados destacados

### Ticket promedio por país (sin pedidos cancelados)

Es el promedio de lo que gasta un cliente por **pedido**, no por línea.

| País | Sucursales | Total recaudado | Ticket promedio |
|---|---|---|---|
| Ecuador | 2 | $42,700.02 | $2,511.77 |
| Paraguay | 1 | $9,485.54 | $2,371.39 |
| Panamá | 1 | $29,879.68 | $2,298.44 |
| Perú | 2 | $56,060.07 | $2,076.30 |
| Argentina | 3 | $58,482.09 | $1,624.50 |
| Chile | 2 | $27,262.85 | $1,434.89 |
| Brasil | 2 | $12,963.78 | $1,296.38 |
| Bolivia | 1 | $8,887.77 | $1,269.68 |
| México | 2 | $23,971.53 | $1,261.66 |
| Venezuela | 1 | $8,480.15 | $1,211.45 |
| Uruguay | 1 | $5,953.22 | $992.20 |
| Colombia | 2 | $7,419.96 | $742.00 |

Paraguay tiene pocos pedidos (4 sin contar cancelados), así que su ticket cambia mucho con un solo pedido grande.

### Calidad de los datos

Los 200 pedidos tienen su `total` igual a la suma de sus líneas, no hay pedidos sin detalle y ningún total es nulo (`07-verificacion_totales.sql`). La columna `descuento` vale 0 en todas las líneas, así que esta comprobación no cubre descuentos.

## Errores que encontré y corregí

Dejo registro porque aprender de ellos fue parte de la práctica:

1. **`SUM` en lugar de `MAX`**: una columna llamada `precio_maximo` sumaba los precios.
2. **Ordenar por texto**: ordenar por una columna formateada con `TO_CHAR` ordena como texto (`'9,000'` queda por encima de `'10,000'`). Se debe ordenar por la fórmula numérica y dar formato solo al mostrar.
3. **Ticket promedio calculado por línea**: tras el `JOIN` con `detalle_pedidos`, cada fila es una línea, no un pedido. El promedio por línea ($534.92) era tres veces menor que el real por pedido ($1,596.72).
4. **Duplicación de filas con `JOIN`**: usar `AVG(pedidos.total)` después de unir con los detalles repite cada pedido una vez por línea y infla el promedio. La regla: si unes con una tabla "de muchos", los agregados deben usar columnas de esa tabla, o no hacer el `JOIN`.
5. **Pedidos cancelados** incluidos en las ventas, que distorsionaban los promedios. Ahora se excluyen con `WHERE estado <> 'Cancelado'`.

## Próximos pasos

- [ ] Convertir los reportes en un dashboard interactivo
- [ ] Empaquetar el proyecto para que se ejecute con un solo comando
- [ ] Añadir un diagrama de las tablas
