-- Usar la base de datos bancos
USE bancos;

-- Ejercicio 1 - Saldo total
-- Crear una función que devuelva la suma total del saldo de todas las cuentas.
-- Requisitos:
-- NO tiene ningún parámetro de entrada.
-- Devuelve un valor numérico de tipo monetario (DECIMAL(10,2)).
DELIMITER $$
DROP FUNCTION IF EXISTS saldo_total$$
CREATE FUNCTION saldo_total()
    RETURNS DECIMAL(10,2)
BEGIN
    DECLARE saldo DECIMAL(10,2);

    SELECT COALESCE(SUM(c.saldo),0)
    INTO saldo
    FROM cuentas c;

    RETURN saldo;
END$$
DELIMITER ;

-- Ejercicio 2 - Mejor cliente
-- Crear una función que devuelve el id del mejor cliente.
-- Siendo el mejor cliente aquél al que pertenece la cuenta de mayor saldo.
-- Requisitos:
-- No tiene ningún parámetro de entrada.
-- Devuelve un valor entero con el id del cliente.
DELIMITER $$
DROP FUNCTION IF EXISTS mejor_cliente$$
CREATE FUNCTION mejor_cliente()
    RETURNS INT
BEGIN
    DECLARE cliente_id INT;

    SELECT c.cliente_id
    INTO cliente_id
    FROM cuentas c
    ORDER BY c.saldo DESC
    LIMIT 1;

    RETURN cliente_id;
END$$
DELIMITER ;

-- Ejercicio 3 - Funciçon saldo_cuentas
-- Se desea crear la función saldo_cuentas para la base de datos bancos, que me devuelva a partir de los movimientos (tabla movimientos) de una cuenta el saldo actual de dicha cuenta. Se trata de una procedimiento de verificación puesto que en la tabla cuentas tengo la columna saldo.

DELIMITER $$
DROP FUNCTION IF EXISTS saldo_cuentas$$
CREATE FUNCTION saldo_cuentas(cuenta_id INT UNSIGNED)
    RETURNS DECIMAL(10,2)
BEGIN
    DECLARE saldo_actual DECIMAL(10,2);

    /* Sumamos movimientos: ingresos (+) y reintegros/gastos (-) */
    SELECT COALESCE(SUM(
        CASE
            WHEN m.importe >= 0 THEN m.importe
            ELSE m.importe
        END
    ), 0)
    INTO saldo_actual
    FROM movimientos m
    WHERE m.cuenta_id = cuenta_id;

    RETURN saldo_actual;
END$$
DELIMITER ;

-- Ejercicio 4 - Procedimiento verificar saldo
-- Crear un procedimiento para la base de datos Bancos llamado verificar_saldo, este procedimiento comprobará que la columna saldo e la tabla Cuentas, coincide con el valor que devuelve la función desarrollada en el apartado anterior saldo_cuenta(). En caso de que no coincida deberá mostrar todos los detalles (todas las columnas) de esta cuenta.

-- El procedimiento recibirá como parámetro de entrada id de la cuenta que se quiere verificar. 
DELIMITER $$
DROP PROCEDURE IF EXISTS verificar_saldo$$
CREATE PROCEDURE verificar_saldo(IN p_cuenta_id INT UNSIGNED)
BEGIN
    DECLARE saldo_func DECIMAL(10,2);

    SET saldo_func = saldo_cuentas(p_cuenta_id);

    /* Si no coincide, mostramos todos los detalles de la cuenta */
    IF (SELECT c.saldo FROM cuentas c WHERE c.id = p_cuenta_id) <> saldo_func THEN
        SELECT *
        FROM cuentas c
        WHERE c.id = p_cuenta_id;
    END IF;
END$$
DELIMITER ;

-- Ejercicio 5 - Procedimiento auditar_saldo
-- Idem que el anterior, pero en caso de no coincidencia de los saldos, actualizar a partir del saldo total obtenido a partir de los movimientos.
DELIMITER $$
DROP PROCEDURE IF EXISTS auditar_saldo$$
CREATE PROCEDURE auditar_saldo(IN p_cuenta_id INT UNSIGNED)
BEGIN
    DECLARE saldo_func DECIMAL(10,2);

    SET saldo_func = saldo_cuentas(p_cuenta_id);

    /* Si no coincide, actualizamos el saldo en Cuentas */
    IF (SELECT c.saldo FROM cuentas c WHERE c.id = p_cuenta_id) <> saldo_func THEN
        UPDATE cuentas c
        SET c.saldo = saldo_func
        WHERE c.id = p_cuenta_id;

        /* y devolvemos la cuenta actualizada (detalles) */
        SELECT *
        FROM cuentas c
        WHERE c.id = p_cuenta_id;
    END IF;
END$$
DELIMITER ;


