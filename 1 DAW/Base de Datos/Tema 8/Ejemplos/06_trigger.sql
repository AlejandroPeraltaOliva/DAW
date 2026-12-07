-- ejemplo trggers en PL/SQL
/*
USE bancos;

-- Ejemplo 1 
-- Descripción : Trigger para actualizar el saldo de una cuenta cada vez que se inserta un nuevo movimiento
-- Nombre : Actualizar_saldo
-- Momento : AFTER
-- Evento : INSERT

DELIMITER $$
DROP TRIGGER IF EXISTS Actualizar_Saldo$$
CREATE TRIGGER Actualizar_Saldo AFTER INSERT ON movimientos
FOR EACH ROW 
BEGIN   
    UPDATE bancos.cuentas SET saldo = saldo + NEW.cantidad WHERE id = NEW.cuenta_id;
END$$

-- USO 
DELIMITER ;
INSERT INTO movimientos (cuenta_id, fechahora, concepto, tipo,cantidad) VALUES (1,NOW(), 'Devolución Amazon', 'I', 100);
*/