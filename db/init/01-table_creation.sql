CREATE TABLE IF NOT EXISTS categorias (
	categoria_id 	 		SERIAL 	 	PRIMARY KEY,
	nombre_categoria 		VARCHAR(40) 	NOT NULL,
	descripcion 	 		TEXT
);

CREATE TABLE IF NOT EXISTS paises (
	pais_id 	 			SERIAL 	 	PRIMARY KEY,
	nombre_pais  			VARCHAR(40) 	NOT NULL
);

CREATE TABLE IF NOT EXISTS tipos_clientes (
	tipo_cliente_id 	 	SERIAL 	 	PRIMARY KEY,
	nombre_tipo		     	VARCHAR(40) 	NOT NULL,
	descripcion 	 		TEXT
);

CREATE TABLE IF NOT EXISTS sucursales (
	sucursal_id 	 		SERIAL 	 	PRIMARY KEY,
	nombre_sucursal  		VARCHAR(40) 	NOT NULL,
	descripcion 	 		TEXT
);

CREATE TABLE IF NOT EXISTS empleados (
	empleado_id 	 		SERIAL 	 	PRIMARY KEY,
	nombre VARCHAR(100) 	NOT NULL,
	apellido VARCHAR(50),
	cargo VARCHAR(100) 		NOT NULL,
	email VARCHAR(100),
	telefono VARCHAR(12),
--								CREACIÓN DE COLUMNA Y FK CON SU VARIABLE
	sucursal_id 			INTEGER,
	CONSTRAINT fk_empleado_sucursal
		FOREIGN KEY (sucursal_id) REFERENCES sucursales(sucursal_id)
);

CREATE TABLE IF NOT EXISTS clientes (
	cliente_id 	 			SERIAL 	 	PRIMARY KEY,
	nombre_cliente 			VARCHAR(150) 	NOT NULL,
	email 					VARCHAR(100),
	telefono 				VARCHAR(12),
	direccion 				VARCHAR(255),
	ciudad 					VARCHAR(100),
--						CREACIÓN DE COLUMNA Y FK CON SU VARIABLE
	pais_id INTEGER,
	tipo_cliente_id 		INTEGER,
	CONSTRAINT fk_cliente_pais
		FOREIGN KEY (pais_id) REFERENCES paises(pais_id),
	CONSTRAINT fk_cliente_tipo
		FOREIGN KEY (tipo_cliente_id) REFERENCES tipos_clientes(tipo_cliente_id)
);

CREATE TABLE IF NOT EXISTS productos (
	producto_id 	 		SERIAL 	 	PRIMARY KEY,
	nombre_producto  		VARCHAR(40) 	NOT NULL,
	descripcion 	 		TEXT,
	precio			 		NUMERIC(10,2) NOT NULL,
	stock			 		INTEGER DEFAULT 0,
	categoria_id 			INTEGER,
	CONSTRAINT fk_producto_categoria
		FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id)

);

CREATE TABLE IF NOT EXISTS pedidos (
	pedido_id 	 			SERIAL 	 	PRIMARY KEY,
	cliente_id				INTEGER,
	empleado_id 			INTEGER,
	sucursal_id 			INTEGER,
	fecha_pedido 			DATE NOT NULL,
	estado 					VARCHAR(50),
	total 					NUMERIC (12,2),
	CONSTRAINT fk_pedido_cliente
	FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
	CONSTRAINT fk_pedido_empleado
	FOREIGN KEY (empleado_id) REFERENCES empleados(empleado_id),
	CONSTRAINT fk_pedido_sucursal
	FOREIGN KEY (sucursal_id) REFERENCES sucursales(sucursal_id)
);

CREATE TABLE IF NOT EXISTS detalle_pedidos (
	detalle_pedido_id 		SERIAL PRIMARY KEY,
    pedido_id 				INTEGER NOT NULL,
    producto_id 			INTEGER NOT NULL,
    cantidad 				INTEGER NOT NULL,
    precio_unitario 		NUMERIC(10,2) NOT NULL,
    descuento 				NUMERIC (5,2) DEFAULT 0,
    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (pedido_id) REFERENCES pedidos(pedido_id),
    CONSTRAINT fk_detalle_prdocto
        FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);


SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;