------- Formulas varias

--- TOTAL DE CLIENTES
--- CLIENTES CON TELÉFONO

SELECT 
    COUNT(cliente_id) AS total_clientes, 
    COUNT(telefono) AS clientes_con_telefono 
FROM clientes
;

--- TOP 10 DE CLIENTES CON MÁS PEDIDOS HECHOS

SELECT 
    p.cliente_id,
	c.nombre_cliente,
    COUNT(*) AS pedidos_hechos
FROM pedidos p
INNER JOIN clientes c
	ON c.cliente_id = p.cliente_id
GROUP BY 
	p.cliente_id,
	c.nombre_cliente
ORDER BY pedidos_hechos DESC
LIMIT(10)
;

-- AGRUPACIÓN DE CUENTA DE PEDIDOS POR AÑOS Y MESES

SELECT
    EXTRACT(YEAR FROM fecha_pedido) AS ano, --EXTRACT no es una función de agrupación
    TRIM(TO_CHAR(fecha_pedido, 'TMMonth')) AS mes, -- va en group by
    COUNT(*) AS total_pedidos,
    SUM(total) AS dinero_recaudado
FROM pedidos
GROUP BY 
    ano,
    EXTRACT(MONTH FROM fecha_pedido),
    TRIM(TO_CHAR(fecha_pedido, 'TMMonth'))
ORDER BY 
    ano, 
    EXTRACT(MONTH FROM fecha_pedido);

---CANTIDAD DE CLIENTES PREMIUM AGRUPADOS POR PAIS Y Ciudad

SELECT 
    nombre_pais,
    ciudad,
    COUNT(*) AS total_clientes
FROM clientes
INNER JOIN paises
    ON paises.pais_id = clientes.pais_id
INNER JOIN tipos_clientes
    ON tipos_clientes.tipo_cliente_id = clientes.tipo_cliente_id
WHERE clientes.tipo_cliente_id = 2
GROUP BY 
    nombre_pais,
    ciudad
ORDER BY 
    nombre_pais,
    ciudad
;

--- PRECIO PROMEDIO Y PRECIO MAXIMO DE PRODUCTO AGRUPADO POR categoria_id

SELECT
    nombre_categoria,
    ROUND(AVG(precio), 2) AS precio_promedio,
    MAX(precio) AS precio_maximo
FROM
    productos
INNER JOIN categorias 
	ON categorias.categoria_id = productos.categoria_id
GROUP BY
    nombre_categoria
ORDER BY
    precio_promedio;

--- TOTAL DE PEDIDOS AGRUPADOS POR MES UTILIZANDO (EXTRACT, MONTH, FROM)
SELECT
    EXTRACT (
        YEAR
        FROM
            fecha_pedido
    ) AS ano,
    TRIM (TO_CHAR(fecha_pedido, 'TMMonth')) AS mes,
    COUNT(*) AS total_de_pedidos_hechos
FROM
    pedidos
GROUP BY
    ano,
    EXTRACT (
        MONTH
        FROM
            fecha_pedido
    ),
    TRIM (TO_CHAR(fecha_pedido, 'TMMonth'))
ORDER BY
    ano,
    EXTRACT (
        MONTH
        FROM
            fecha_pedido
    )
;