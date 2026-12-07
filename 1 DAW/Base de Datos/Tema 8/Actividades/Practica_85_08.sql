-- Usar la base de datos bancos
USE bancos;

-- Actividad 1 - bonificación apertura
-- Descripción: Permite una bonificación de 20€ para todo aquel que cree una cuenta en el banco
-- Nombre: bonificacion_apertura
-- Momento: After
-- Evento: Insert
DELIMITER $$
DROP TRIGGER IF EXISTS bonificacion_apertura$$
CREATE TRIGGER bonificacion_apertura AFTER INSERT ON cuentas
FOR EACH ROW
BEGIN
    INSERT INTO cuentas (cliente_id, fechahora, concepto, tipo, cantidad) VALUES (NEW.id, NOW(), 'Bonificación apertura', 'I', 20.00);

    UPDATE bancos.cuentas SET saldo = saldo + 20 WHERE id = NEW.id;
END$$
DELIMITER ;

SELECT * FROM cuentas;

-- Actividad 2 - validar movimiento
-- Descripción: Crear un TRIGGERS de forma que si un usuario realiza un movimiento en su cuenta de tipo R reintegro y resulta que la cantidad a retirar es superior al saldo disponible, registre finalmente ese movimiento pero como no tiene saldo, la cantidad a retirar sería cero. En caso de que el cliente tenga saldo se deberá actualizar la columna saldo de la tabla cuentas
-- Nombre: validar_movimiento
-- Momento: Before
-- Evento: Insert

DELIMITER $$
DROP TRIGGER IF EXISTS validar_movimiento$$
CREATE TRIGGER validar_movimiento
BEFORE INSERT ON movimientos
FOR EACH ROW
BEGIN
    DECLARE saldo_actual DECIMAL(10,2);

    IF NEW.tipo = 'R' THEN
        SELECT saldo INTO saldo_actual
        FROM cuentas
        WHERE id = NEW.cuenta_id;

        -- Si retira más de lo disponible, se registra pero con cantidad 0
        IF NEW.cantidad > saldo_actual THEN
            SET NEW.cantidad = 0;
        ELSE
            UPDATE cuentas
            SET saldo = saldo - NEW.cantidad
            WHERE id = NEW.cuenta_id;
        END IF;
    END IF;
END$$

DELIMITER ;
-- USO
INSERT INTO movimientos (cuenta_id, fechahora, concepto, tipo, cantidad) VALUES (1, NOW(), 'Retiro cajero', 'R', 50);
SELECT * FROM movimientos;