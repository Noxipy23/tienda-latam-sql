-- CATEGORIAS CON + 5 PRODUCTOS

SELECT 
    nombre_categoria,
    COUNT(producto_id) AS cuenta_productos
FROM productos
INNER JOIN categorias
    ON categorias.categoria_id = productos.categoria_id
GROUP BY nombre_categoria
HAVING COUNT(producto_id) >= 5
;

-- PAISES CON + 10 CLIENTES

SELECT 
    nombre_pais,
    COUNT(*) AS total_clientes
FROM clientes
INNER JOIN paises
    ON paises.pais_id = clientes.pais_id
GROUP BY
    nombre_pais
HAVING COUNT(*) >= 10;
-- CLIENTES QUE REALIZARON MAS DE 5 PEDIDOS


SELECT 
    nombre_cliente,
    COUNT(*) AS total_pedidos_hechos
FROM PEDIDOS
INNER JOIN clientes
    ON clientes.cliente_id = pedidos.cliente_id
GROUP BY 
    nombre_cliente
HAVING COUNT(*) >=5
;