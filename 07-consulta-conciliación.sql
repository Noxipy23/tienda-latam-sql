-- Consulta de conciliación entre sistemas, pedidos y el producto post-suma de los detalles del pedido.
-- Para verificar que los datos sean veridicos y consistentes, se comparan ambos valores.
--- SI NO MUESTRA VALORES, SIGNIFICA QUE TODOS COINCIDEN Y SON CORRECTOS, SI MUESTRA VALORES, SIGNIFICA QUE 
---HAY INCONSISTENCIAS ENTRE EL TOTAL DEL PEDIDO Y LA SUMA DE LOS DETALLES DEL PEDIDO.

SELECT
    dp.pedido_id,
    TO_CHAR(SUM(dp.cantidad * dp.precio_unitario), 'FM999,999,990.00') AS total_detalle_pedido,
    TO_CHAR(p.total, 'FM999,999,990.00')                               AS total_pedido,
    TO_CHAR(p.total - SUM(dp.cantidad * dp.precio_unitario), 'FM999,999,990.00') AS diferencia
FROM detalle_pedidos dp
LEFT OUTER JOIN pedidos p ON dp.pedido_id = p.pedido_id
GROUP BY dp.pedido_id, p.total
--- NO SE USA <> PORQUE PUEDE HABER NULLS EN LA SUMA DE LOS DETALLES DEL PEDIDO, Y NO SE PUEDE COMPARAR NULL CON NULL
HAVING SUM(dp.cantidad * dp.precio_unitario) IS DISTINCT FROM p.total 
ORDER BY dp.pedido_id
;