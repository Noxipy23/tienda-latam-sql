ALTER TABLE sucursales
	ADD COLUMN IF NOT EXISTS pais_id INTEGER
			   CONSTRAINT fk_sucursal_pais REFERENCES paises(pais_id);

SELECT COUNT(*)
	FROM sucursales;

UPDATE sucursales AS s
SET pais_id = v.pais_id
FROM (VALUES
    (1,  1),   -- Buenos Aires Centro  -> Argentina
    (2,  1),   -- Palermo              -> Argentina
    (3,  1),   -- Córdoba              -> Argentina
    (4,  2),   -- Santiago Centro      -> Chile
    (5,  2),   -- Providencia          -> Chile
    (6,  3),   -- Lima Miraflores      -> Perú
    (7,  3),   -- Lima San Isidro      -> Perú
    (8,  4),   -- Bogotá Chapinero     -> Colombia
    (9,  4),   -- Medellín El Poblado  -> Colombia
    (10, 5),   -- CDMX Polanco         -> México
    (11, 5),   -- Monterrey            -> México
    (12, 6),   -- São Paulo Paulista   -> Brasil
    (13, 6),   -- Rio de Janeiro       -> Brasil
    (14, 7),   -- Montevideo           -> Uruguay
    (15, 8),   -- Asunción             -> Paraguay
    (16, 9),   -- La Paz               -> Bolivia
    (17, 10),  -- Quito                -> Ecuador
    (18, 10),  -- Guayaquil            -> Ecuador
    (19, 11),  -- Caracas              -> Venezuela
    (20, 12)   -- Ciudad de Panamá     -> Panamá
) AS v(sucursal_id, pais_id)
WHERE s.sucursal_id = v.sucursal_id
RETURNING *;
