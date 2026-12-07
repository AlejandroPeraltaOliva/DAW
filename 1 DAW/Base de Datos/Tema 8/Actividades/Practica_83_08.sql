-- Usar la base de datos maratoon
USE maratoon;

-- Ejercicio 1 - Id de categoría
-- Crear una función categoria() para maratoon que devuelva el id de una categoría a partir de la edad de un corredor.

DELIMITER $$
DROP FUNCTION IF EXISTS categoria$$
CREATE FUNCTION categoria(edad INT)
    RETURNS INT
BEGIN
    DECLARE cat_id INT;

    /* Asumimos columnas: categorias.id, categorias.edad_min, categorias.edad_max */
    SELECT c.id
    INTO cat_id
    FROM categorias c
    WHERE edad BETWEEN c.edad_min AND c.edad_max
    LIMIT 1;

    RETURN cat_id;
END$$
DELIMITER ;

-- Ejercicio 2 - Procedimiento ActualizarCategoria
-- Actualiza la columna categoria_id de todos los corredores. Usar obligatoriamente la función categoria().

DELIMITER $$
DROP PROCEDURE IF EXISTS ActualizarCategoria$$
CREATE PROCEDURE ActualizarCategoria()
BEGIN
    DECLARE v_id_corredor INT;
    DECLARE v_edad INT;

    DECLARE cur CURSOR FOR
        SELECT id, Edad
        FROM corredores;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_id_corredor = NULL;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_id_corredor, v_edad;
        IF v_id_corredor IS NULL THEN
            LEAVE read_loop;
        END IF;

        UPDATE corredores
        SET categoria_id = categoria(v_edad)
        WHERE id = v_id_corredor;
    END LOOP;
    CLOSE cur;
END$$
DELIMITER ;

-- Ejercicio 3 - Procedimiento ProximosCumpleaños
-- Devuelve un listado con todos los corredores que cumplen año en la semana siguiente a la actual.

DELIMITER $$
DROP PROCEDURE IF EXISTS ProximosCumpleaños$$
CREATE PROCEDURE ProximosCumpleaños()
BEGIN
    /* Usamos mes y día del nacimiento para evaluar cumpleaños de hoy a hoy+7 días (incluyendo año siguiente si cae en esa ventana). */
    SELECT c.*
    FROM corredores c
    WHERE
        STR_TO_DATE(CONCAT(YEAR(CURDATE()), '-', DATE_FORMAT(c.FechaNacimiento, '%m-%d')), '%Y-%m-%d')
            BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
        OR
        STR_TO_DATE(CONCAT(YEAR(CURDATE()) + 1, '-', DATE_FORMAT(c.FechaNacimiento, '%m-%d')), '%Y-%m-%d')
            BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);
END$$
DELIMITER ;

-- Ejercicio 4 - Función NumerosPrimos (base de datos test)
-- Dado un entero n, devuelve la suma de todos los números primos desde 1 hasta n.

USE test;

DELIMITER $$
DROP FUNCTION IF EXISTS NumerosPrimos$$
CREATE FUNCTION NumerosPrimos(n INT)
    RETURNS INT
BEGIN
    DECLARE suma INT DEFAULT 0;
    DECLARE i INT DEFAULT 2;
    DECLARE j INT;
    DECLARE es_primo BOOLEAN;

    IF n IS NULL OR n < 2 THEN
        RETURN 0;
    END IF;

    WHILE i <= n DO
        SET j = 2;
        SET es_primo = TRUE;

        WHILE j*j <= i DO
            IF i % j = 0 THEN
                SET es_primo = FALSE;
                LEAVE;
            END IF;
            SET j = j + 1;
        END WHILE;

        IF es_primo THEN
            SET suma = suma + i;
        END IF;

        SET i = i + 1;
    END WHILE;

    RETURN suma;
END$$
DELIMITER ;

-- Ejercicio 5 - Factorial (base de datos test)
-- Dado un entero n, devuelve el factorial.

DELIMITER $$
DROP FUNCTION IF EXISTS factorial$$
CREATE FUNCTION factorial(n INT)
    RETURNS BIGINT
BEGIN
    DECLARE res BIGINT DEFAULT 1;
    DECLARE k INT DEFAULT 1;

    IF n < 0 THEN
        RETURN NULL;
    END IF;

    WHILE k <= n DO
        SET res = res * k;
        SET k = k + 1;
    END WHILE;

    RETURN res;
END$$
DELIMITER ;

