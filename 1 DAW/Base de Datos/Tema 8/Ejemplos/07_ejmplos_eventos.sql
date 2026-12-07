-- Ejemplos de eventos en SQL

-- Variable global sheduler para activar el programador de eventos
SET GLOBAL event_scheduler = ON;
SHOW variables LIKE 'event_scheduler';

-- Usar la base de datos bancos
USE bancos;

-- Crear evento Listado_clientes
-- Listado de clientes de la base de datos bancos
-- Sólo una vez
-- a las 9:35 de la mañana
DELIMITER$$
DROP EVENT IF EXISTS listado_clientes$$
CREATE EVENT listado_clientes IF NOT EXISTS listado_clientes
ON SCHEDULE AT '2026-06-26 09:35:00' ENABLE
DO 
BEGIN
    SELECT * FROM bancos.clientes;
END$$