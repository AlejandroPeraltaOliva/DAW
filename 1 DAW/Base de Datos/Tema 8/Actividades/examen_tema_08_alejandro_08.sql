
-- EJERCICIO 1: Función resumen_cliente()
USE BANCOS;

DELIMITER $$
DROP FUNCTION IF EXISTS resumen_cliente$$
CREATE FUNCTION resumen_cliente(p_id_cliente INT UNSIGNED)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_total INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total
    FROM cuentas c
    WHERE c.cliente_id = p_id_cliente;

    RETURN v_total;
END$$
DELIMITER ;




--EJERCICIO 2: Función saldo_medio_ciudad()

DELIMITER $$
DROP FUNCTION IF EXISTS saldo_medio_ciudad$$
CREATE FUNCTION saldo_medio_ciudad(p_ciudad VARCHAR(50))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_media DECIMAL(10,2) DEFAULT 0.00;

    SELECT
        COALESCE(AVG(c.saldo), 0.00)
    INTO v_media
    FROM cuentas c
    INNER JOIN clientes cl ON cl.id = c.cliente_id
    WHERE cl.ciudad = p_ciudad;

    RETURN v_media;
END$$
DELIMITER ;



-- EJERCICIO 3: Procedimiento clientes_saldo_negativo()

DELIMITER $$
DROP PROCEDURE IF EXISTS clientes_saldo_negativo$$
CREATE PROCEDURE clientes_saldo_negativo()
BEGIN
    SELECT DISTINCT
        cl.id,
        cl.nombre,
        cl.apellidos,
        cl.email,
        c.iban,
        c.saldo
    FROM clientes cl
    INNER JOIN cuentas c ON c.cliente_id = cl.id
    WHERE c.saldo < 0;
END$$
DELIMITER ;

--EJERCICIO 4: (Procedimiento) aplicar_interes()
DELIMITER $$
DROP PROCEDURE IF EXISTS aplicar_interes$$
CREATE PROCEDURE aplicar_interes(IN p_porcentaje DECIMAL(5,2))
BEGIN
    
END$$
DELIMITER ;

-- Usar geslibros
USE geslibros;
--EJERCICIO 5: Trigger actualizar_stock_venta (AFTER INSERT)

DELIMITER $$
DROP TRIGGER IF EXISTS actualizar_stock_venta$$
CREATE TRIGGER actualizar_stock_venta
AFTER INSERT ON lineasventas
FOR EACH ROW
BEGIN
    UPDATE libros
    SET stock = stock - NEW.cantidad
    WHERE id = NEW.libro_id;
END$$
DELIMITER ;

-- EJERCICIO 6: Trigger control_precio_libro (BEFORE UPDATE)

DELIMITER $$
DROP TRIGGER IF EXISTS control_precio_libro$$
CREATE TRIGGER control_precio_libro
BEFORE UPDATE ON libros
FOR EACH ROW
BEGIN
    IF NEW.precio_venta <= NEW.precio_coste THEN
        SET NEW.precio_venta = NEW.precio_coste * 1.10;
    END IF;
END$$
DELIMITER ;



-- EJERCICIO 7: Procedimiento verificar_importes_ventas()

DELIMITER $$
DROP PROCEDURE IF EXISTS verificar_importes_ventas$$
CREATE PROCEDURE verificar_importes_ventas()
BEGIN
    
END$$
DELIMITER ;



-- EJERCICIO 8: Evento exportar_movimientos_diarios

USE bancos;

-- Asegurar que EVENT SCHEDULER está habilitado (si tienes permisos)
SET GLOBAL event_scheduler = ON;

DELIMITER $$
DROP EVENT IF EXISTS exportar_movimientos_diarios$$
CREATE EVENT exportar_movimientos_diarios
ON SCHEDULE
    EVERY 1 DAY
    STARTS '2026-06-02 00:00:00'
DO
BEGIN
    /* Exporta movimientos del día CURDATE() */
    -- Ajusta columna de fecha si en tu tabla no se llama fechahora
    SET @dummy := 1;

    SELECT 1 INTO @dummy;

    SELECT
        m.id,
        DATE(m.fechahora) AS fecha,
        m.concepto,
        m.tipo,
        m.importe,
        m.cuenta_iban AS iban
    FROM movimientos m
    WHERE DATE(m.fechahora) = CURDATE()
    INTO OUTFILE 'C://movimientos_dia.csv'
    FIELDS TERMINATED BY ';'
    LINES TERMINATED BY '\n';
END$$
DELIMITER ;



