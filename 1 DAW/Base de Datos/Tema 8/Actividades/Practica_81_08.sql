-- Usar la base de datos bancos
USE bancos;

-- Ejercicio 1 - Saldo total de todas las cuentas
-- Crear un prcedimiento que devuelva una lista de todos lo cllientes de una determinada ciudad.

-- Nombre : clientes_por_ciudad
-- Parametros : ciudad (VARCHAR2)
-- Descripción : debuelve una lista de los clientes que residen en la ciudad especificada.

DELIMITER $$
DROP PROCEDURE IF EXISTS clientes_por_ciudad$$
CREATE PROCEDURE clientes_por_ciudad(IN ciudad VARCHAR(20))
BEGIN
    SELECT * FROM clientes WHERE ciudad = ciudad;
END$$

DELIMITER ;

CALL clientes_por_ciudad('Ubrique');

-- Ejercicio 2 - Procedimiento movimientos
-- Crear un procedimiento que devuelva todos los movimientos de una determinada cuenta. 

--Nombre procedimiento: movimientos_cuentas()
-- Parámetro de entrada el ID de una cuenta (INT UNSIGNED)
-- Devolverá una consulta con todos los movimientos que pertenezcan a esa cuenta. 
-- Mostrará todas las columnas de la tabla movimientos.

DELIMITER $$
DROP PROCEDURE IF EXISTS movimientos_cuentas$$
CREATE PROCEDURE movimientos_cuentas(IN cuenta_id INT UNSIGNED)
BEGIN
    SELECT * FROM movimientos WHERE cuenta_id = cuenta_id;
END$$

DELIMITER ;

CALL movimientos_cuentas(2);

-- Ejercicio 3 - Procedimiento cuentas
--  Crear un procedimiento que devuelva todos los movimientos de una determinada cuenta. 

-- Nombre procedimiento : movimientos_cuentas()
-- Parámetro de entrada el ID de una cuenta (INT UNSIGNED)
-- Devolverá una consulta con todos los movimientos que pertenezcan a esa cuenta.
-- Mostrará todas las columnas de la tabla movimientos.

DELIMITER $$
DROP PROCEDURE IF EXISTS cuentas_cliente$$
-- CREATE PROCEDURE cuentas_cliente(IN cliente_id INT UNSIGNED)
BEGIN
    SELECT * FROM cuentas WHERE cuentas.cliente_id = cuentas.cliente_id; 
END$$   

DELIMITER ; 

CALL cuentas_cliente(1);


-- Ejercicio 4 - Procedimiento SaldosBajos
-- Crear un procedimiento llamado SaldosBajos sobre la base de datos bancos que devuelva una lista de aquellas cuentas que tinenen un saldo inferior a 200 euros.

DELIMITER $$
DROP PROCEDURE IF EXISTS SaldosBajos $$
CREATE PROCEDURE bancos.SaldosBajos()
BEGIN
    SELECT * FROM cuentas WHERE saldo < 200;
END$$

DELIMITER ;
CALL SaldosBajos();


-- Ejercicio 5 - Saldo total por cliente
-- Realizar un procedimieto que devuelva el saldo total por cliente ordenado alfabeticamente. 

-- El listado mostrará el id cliente, el nombre del cliente, el apellido del cliente, el dni del cliente, la ciudda ddel cliente y el saldo total de todas sus cuentas

DELIMITER $$
DROP PROCEDURE IF EXISTS saldo_total_cliente $$
CREATE PROCEDURE bancos.saldo_total_cliente()
BEGIN
    SELECT clientes.id, clientes.nombre, clientes.apellidos, clientes.dni, clientes.ciudad, SUM(cuentas.saldo) AS saldo_total
    FROM clientes
    JOIN cuentas ON clientes.id = cuentas.cliente_id
    GROUP BY clientes.id
    ORDER BY clientes.nombre;
END$$

DELIMITER ;

CALL saldo_total_cliente();
