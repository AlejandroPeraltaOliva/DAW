-- Usar la base de datos bancos
USE bancos;

-- Actividad 1 - movimientos_semanales
-- Al final de la semana genera un documento moviweek.csv con todos los movimientos de la semana
-- El evento inicia: 2026-05-14 00:00:00
DELIMITER$$
DROP EVENT IF EXISTS movimientos_semanales$$
CREATE EVENT IF NOT EXIST movimientos_semanales
ON SCHEDULE AT '2026-05-14 00:00:00'
DO
BEGIN
    INTO FILE 'C:/movimientos/moviweek.csv'
    FIELDS TERMINATED BY ','
    LINES TERMINATED BY '\n'
END$$

DELIMITER ;
DO CALL movimientos_semanales;

-- Actividad 2 - verificacion_saldo_diario
-- Al final de cada dia se deberá verificar el saldo de todas las cuentas, para ello usar el procedimiento actualizar_saldo
DELIMITER$$
DROP EVENT IF EXISTS verificacion_saldo_diario$$
CREATE EVENT IF NOT EXIST verificacion_saldo_diario
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    CALL actualizar_saldo();
END$$

DELIMITER ;
DO CALL verificacion_saldo_diario;

-- Actividad 3 - verificacion-cliente_mensual
-- Este evento deberá generar un fichero llamado clientesenrojo.csv con los detalles de los clientes qeu tienen alguna cuenta en saldo rojo, inferior a 0.
-- El fichero deberá registrar las siguientes columnas: 
    -- Id cliente
    -- Nombre
    -- Apellidos
    -- email
    -- iban (num cuenta)
    -- saldo

DELIMITER$$
DROP EVENT IF EXISTS verificacion_cliente_mensual$$
CREATE EVENT IF NOT EXISTS verificacion_cliente_mensual
ON SCHEDULE EVERY 1 MONTH
DO
BEGIN
    INTO FILE 'C:/verificacion/clientesenrojo.csv'
    FIELDS TERMINATED BY ','
    LINES TERMINATED BY '\n'
    SELECT clientes.id_cliente, clientes.nombre, clientes.apellidos, clientes.email, cuentas.iban, cuentas.saldo
    FROM clientes 
    JOIN cuentas ON clientes.id_cliente = cuentas.id_cliente
    WHERE cuentas.saldo < 0;
END$$

DELIMITER ;
DO CALL verificacion_cliente_mensual;