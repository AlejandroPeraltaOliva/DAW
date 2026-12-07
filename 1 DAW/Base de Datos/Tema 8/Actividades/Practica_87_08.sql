-- Usar la base de datos geslibros
USE geslibros;

-- 1. Crear la función importe_bruto()
-- Tipo : Función 
-- Parametros de entrada : id de la venta
-- Devuelve : valor monetario
-- Descripción : devolver el importe total de una venta a partir de las sumas de la columna importe de los registros de la tabla lineasventas, correspondientes a dicha venta

DELIMITER $$
DROP FUNCTION IF EXISTS importe_bruto $$
CREATE FUNCTION importe_bruto(p_id_venta INT) RETURNS DECIMAL(10,2)
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(lv.importe) INTO total
    FROM lineasventas lv
    WHERE lv.id_venta = p_id_venta;

    RETURN IFNULL(total, 0);
END $$

-- 2. Crear la función importe_iva_ventas()
-- Tipo : Función
-- Parametros de entrada : id de la venta
-- Devuelve : valor monetario
-- Descripción : devolver el importe de IVA correspondiente a una venta a partir de las columnas IVA e importe de los registros de la tabla lineasventas, correspondiente a dicha venta.
DELIMITER $$
DROP FUNCTION IF EXISTS importe_iva_ventas $$
CREATE FUNCTION importe_iva_ventas(p_id_venta INT) RETURNS DECIMAL(10,2)
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(lv.IVA * lv.importe) INTO total
    FROM lineasventas lv
    WHERE lv.id_venta = p_id_venta;

    RETURN IFNULL(total, 0);
END $$

-- 3. Crear el procedimiento estudio_stock
-- Tipo : Procedimiento
-- Parametros de entrada : 
-- Descripción : : este procedimiento deberá revisar el nivel de stock de todos los libros de la base de datos. y lo que hará es comprobar si el stock de un libro es inferior o igual al stock_minimo en caso que así sea se mostrará un informe de dicho libro con los siguientes datos:
-- Id del libro
-- Titulo
-- Precio coste
-- Stock
-- Stock_minimo
--Stock_maximo
-- Stock Necesario: Stock_maximo - Stock
-- Nota : no es necesario usar CURSOR

DELIMITER $$
DROP PROCEDURE IF EXISTS estudio_stock $$
CREATE PROCEDURE estudio_stock()
BEGIN
    SELECT
        l.id_libro,
        l.titulo,
        l.precio_coste,
        l.stock,
        l.stock_minimo,
        l.stock_maximo,
        (l.stock_maximo - l.stock) AS stock_necesario
    FROM libros l
    WHERE l.stock <= l.stock_minimo;
END $$

-- 4. Verificar_importe_total_venta
-- Tipo : procedimiento
-- Parametros : null
-- Descripción :  este procedimiento deberá revisar todas las ventas a clientes y realizará:
-- Comparará el valor de la columna Importe_bruto de la tabla ventas con el valor que devuelve la función importe_bruto_venta(), si los valores no son coincidentes el valor de la columna Importe_bruto deberá actualizarse con respecto al valor de la función.
-- Comparará el valor de la columna Importe_iva de la tabla ventas con el valor que devuelva la función Importe_iva_ventas() si no son coincidentes el valor de dicha columna deberá actualizarse a partir del valor que devuelva la función asociada.
-- Comparará el valor de la columna Importe_total de la tabla ventas con respecto a la suma de valores que devuelve la función importe_bruto_venta() e importe_iva_venta() en caso de no ser coincidentes el valor de la columna se actualizará con respecto al valor resultante de la suma de ambas funciones asociadas.
-- Nota : no es necesario usar CURSOR

DELIMITER $$
DROP PROCEDURE IF EXISTS Verificar_importe_total_venta $$
CREATE PROCEDURE Verificar_importe_total_venta()
BEGIN
    UPDATE ventas v
    SET
        v.Importe_bruto = importe_bruto(v.id_venta),
        v.Importe_iva = importe_iva_ventas(v.id_venta),
        v.Importe_total = importe_bruto(v.id_venta) + importe_iva_ventas(v.id_venta)
    WHERE
        v.Importe_bruto <> importe_bruto(v.id_venta)
        OR v.Importe_iva <> importe_iva_ventas(v.id_venta)
        OR v.Importe_total <> (importe_bruto(v.id_venta) + importe_iva_ventas(v.id_venta));
END $$

-- 5. Trigger actualizar_stock
-- Tipo : Triggers
-- Nombre : actualizar_stock
-- Momento : After
-- Evento : Insert
-- Table : lineasventas
-- Descripcion :  una vez que se inserte un registro en la tabla lineasventas se deberá actualizar la columna stock de la tabla libros correspondiente al libro incluido en dicha lineaventa, dicha actualización ha de tener en cuenta la columna cantidad
-- Ejemplo : Si del libro cuyo id es 10 vendo 3 unidades el stock de dicho libro se ha decremenar en 3 unidades

DELIMITER $$
DROP TRIGGER IF EXISTS actualizar_stock $$
CREATE TRIGGER actualizar_stock
AFTER INSERT ON lineasventas
FOR EACH ROW
BEGIN
    UPDATE libros l
    SET l.stock = l.stock - NEW.cantidad
    WHERE l.id_libro = NEW.id_libro;
END $$

-- 6. Trigger fuera_de_stock
-- Tipo : Trigger
-- Nombre : fuera_de_stock
-- Momento : Before
-- Evento : Insert
-- Tabla : lineasventas
-- Descripcion :  antes de añadir un registro en líneas ventas se verificará que el stock disponible es superior a las unidades incluidas en dicha lineaventa, en caso contrario, deberá actualizar las unidades al stock disponible. En caso que el stock disponible sea cero, las unidades de venta también serán cero
-- Ejemplo : si yo de un libro pretendo vender 2 unidades y el stock de dicho libro indica que tengo sólo una unidad, sólo permitirá vender esa unidad

DELIMITER $$
DROP TRIGGER IF EXISTS fuera_de_stock $$
CREATE TRIGGER fuera_de_stock
BEFORE INSERT ON lineasventas
FOR EACH ROW
BEGIN
    DECLARE stock_disponible INT;

    SELECT l.stock INTO stock_disponible
    FROM libros l
    WHERE l.id_libro = NEW.id_libro;

    IF stock_disponible IS NULL THEN
        SET NEW.cantidad = 0;
    ELSEIF stock_disponible <= 0 THEN
        SET NEW.cantidad = 0;
    ELSEIF NEW.cantidad > stock_disponible THEN
        SET NEW.cantidad = stock_disponible;
    END IF;
END $$

-- 7. Event lineas_ventas
-- Tipo : Event
-- Nombre : lineas_ventas
-- Tipo : periodico diario en este momento
-- Descripcion :  deberá generar en un archivo lineasventasdia.csv con los registros de lineasventas generados ese día

DELIMITER $$
DROP EVENT IF EXISTS lineas_ventas $$
CREATE EVENT lineas_ventas
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    INTO OUTFILE 'C:/lineasventasdia.csv'
    FIELDS TERMINATED BY ','
    LINES TERMINATED BY '\n'
    SELECT
        lv.id_linea,
        lv.id_venta,
        lv.id_libro,
        lv.cantidad,
        lv.importe,
        lv.IVA,
        lv.fecha
    FROM lineasventas lv
    WHERE DATE(lv.fecha) = CURDATE();
END $$

-- 8. Event rebajas
-- Tipo : Event
-- Nombre : rebajas
-- Tipo : sólo una vez el 1/06/2026 es decir el 1 de junio de 2026
-- Descripción: deberá aplicar un descuento de 10% al precio de venta de todos los libros

DELIMITER $$
DROP EVENT IF EXISTS rebajas $$
CREATE EVENT rebajas
ON SCHEDULE AT '2026-06-01 00:00:00'
DO
BEGIN
    UPDATE libros
    SET precio_venta = precio_venta * 0.9;
END $$
DELIMITER ;


