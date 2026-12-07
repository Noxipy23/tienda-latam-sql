-- ============================================================
-- PASO 1: Explorar los datos disponibles
-- ============================================================

--TOTAL PEDIDOS = 200
SELECT 
	COUNT(*) AS total
FROM pedidos;
--TOTAL CLIENTES = 100
SELECT 
	COUNT(*) AS total
FROM clientes;
--TOTAL PRODUCTOS = 39
SELECT 
	COUNT(*) AS total
FROM productos;
--TOTAL DETALLE_PEDIDOS = 597
SELECT 
	COUNT(*) AS total
FROM detalle_pedidos;
--TOTAL SUCURSALES 20
SELECT 
	COUNT(*) AS total
FROM sucursales;

-- ============================================================
-- PASO 2: Construir el reporte de ventas por país
-- ============================================================
SELECT 
	pa.nombre_pais,
	COUNT(DISTINCT pe.sucursal_id) 										AS sucursal_por_pais,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario), 'FM$999,999,999.00') AS total_recaudado,
	TO_CHAR(AVG(dp.cantidad * dp.precio_unitario), 'FM$999,999,999.00') AS ticket_promedio
FROM pedidos pe
INNER JOIN sucursales s
	ON s.sucursal_id = pe.sucursal_id
INNER JOIN paises pa
	ON pa.pais_id = s.pais_id
INNER JOIN detalle_pedidos dp
	ON dp.pedido_id = pe.pedido_id
GROUP BY pa.nombre_pais
ORDER BY ticket_promedio DESC;

-- ============================================================
-- VARIANTE 1: Reporte por mes (top 12 meses)
-- ============================================================
SELECT 
	TO_CHAR(pe.fecha_pedido, 'YYYY-MM') AS mes,
	COUNT(pe.pedido_id) AS total_pedidos,
	TO_CHAR(sum(dp.cantidad * dp.precio_unitario), 'FM$999,999,999.00') AS total_recaudado			
FROM pedidos pe
INNER JOIN detalle_pedidos dp
	ON dp.pedido_id = pe.pedido_id
GROUP BY TO_CHAR(pe.fecha_pedido, 'YYYY-MM')
ORDER BY sum(dp.cantidad * dp.precio_unitario) DESC
LIMIT 12
;

-- ============================================================
-- VARIANTE 2: Top 10 productos más vendidos
-- ============================================================
SELECT 
	pr.nombre_producto 													AS producto,
	COUNT(dp.producto_id) 				  								AS total_veces_vendido,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario), 'FM$999,999,999.00') AS total_recaudado	
FROM detalle_pedidos dp
INNER JOIN productos pr
	ON pr.producto_id = dp.producto_id
INNER JOIN pedidos pe
	ON pe.pedido_id = dp.pedido_id
INNER JOIN sucursales s
	ON s.sucursal_id = pe.sucursal_id
GROUP BY 
	pr.nombre_producto
ORDER BY total_veces_vendido DESC
LIMIT 10
;

-- ============================================================
-- VARIANTE 3: Reporte por categoría con HAVING
-- ============================================================
SELECT 
	c.nombre_categoria 													AS categoria,
	COUNT(DISTINCT dp.pedido_id)         								AS pedidos_totales,
	SUM(dp.cantidad) 				  									AS total_veces_vendido,
	TO_CHAR(SUM(dp.cantidad * dp.precio_unitario), 'FM$999,999,999.00') AS total_recaudado
FROM detalle_pedidos dp
INNER JOIN productos pr
	ON pr.producto_id = dp.producto_id
INNER JOIN categorias c
	ON c.categoria_id = pr.categoria_id
INNER JOIN pedidos pe
	ON pe.pedido_id = dp.pedido_id
WHERE pe.estado <> 'Cancelado'
GROUP BY 
	c.nombre_categoria
HAVING SUM(dp.cantidad * dp.precio_unitario) > 25000
ORDER BY SUM(dp.cantidad * dp.precio_unitario) DESC --no ordenar por variables calculadas, sino por la formula que las genera
;

-- ============================================================
-- CONSULTA FINAL: Dashboard completo de TiendaLatam
-- ============================================================
SELECT
    'Paises activos' AS indicador,
    COUNT(DISTINCT pais_id)::TEXT AS valor
FROM
    sucursales
UNION ALL
SELECT
    'Sucursales',
    COUNT(*)::TEXT
FROM
    sucursales
UNION ALL
SELECT
    'Empleados',
    COUNT(*)::TEXT
FROM
    empleados
UNION ALL
SELECT
    'Productos',
    COUNT(*)::TEXT
FROM
    productos
UNION ALL
SELECT
    'Pedidos totales',
    COUNT(*)::TEXT
FROM
    pedidos
UNION ALL
SELECT
    'Líneas de detalle',
    COUNT(*)::TEXT
FROM
    detalle_pedidos;