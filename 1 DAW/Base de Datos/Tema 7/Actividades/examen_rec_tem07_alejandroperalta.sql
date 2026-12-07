-- Uso de las bases de datos 
USE gesbank;


-- 1. Crear Usuarios
-- 1.1 Crear el usuario cajero con password Caj3ro#25. Sin privilegio y solo accede a la base de datos de test.
CREATE USER 'cajero@localhost' IDENTIFIED BY 'Caj3ro#25';
SET PASSWORD FOR 'cajero@localhost' = PASSWORD('Caj3ro#25');

-- 1.2 Crear el usuario auditor con password Aud1t@2025. Sin privilegio y solo accede a la base de datos test.
CREATE USER 'auditor@localhost' IDENTIFIED BY 'Aud1t#2025';
SET PASSWORD FOR 'auditor@localhost' IDENTIFIED BY ('Aud1t#2025');

-- 1.3 Crear el usuario cuyo nombre sera nombre seguido del primer apellido, con password Recup#07. Sin privilegios
CREATE USER 'alejandroperalta@localhost' IDENTIFIED BY 'Recup#07';
SET PASSWORD FOR 'alejandroperalta@localhost' IDENTIFIED BY ('Recup#07');


-- 2. Asignación de privilegios
-- 2.1 Asignar al cajero privilegios de superadministrador: todos los privilegios incluyendo GRANT OPTION.
GRANT SELECT, INSERT, UPDATE ON *.* TO 'cajero@localhost';
GRANT OPTION ON *.* TO 'cajero@localhost';

-- 2.2 Asignar a cajero todos los privilegios en la base de datos gesbank
GRANT SELECT, INSERT, UPDATE ON gesbank.* TO 'cajero@localhost';

-- 2.3 Asignar privilegios a cajero sobre la tabla cuentas y movimientos en la base de datos gesbank
GRANT SELECT, INSERT, UPDATE ON gesbank.movimientos TO 'cajero@localhost';
GRANT SELECT, INSERT, UPDATE ON gesbank.cuentas TO 'cajero@localhost';

-- 2.4 Asignar privilegions a auditor SELECT sobre las tablas clientes, cuentas y movimientos sobre la base de dastos gesbank
GRANT SELECT ON gesbank.cuentas TO 'cajero@localhost';
GRANT SELECT ON gesbank.movimientos TO 'cajero@localhost';
GRANT SELECT ON gesbank.clientes TO 'cajero@localhost';

-- 2.5 Asignar al usuario auditor privilegios de consulta y actualización sobre las columnas apellidos, nombre, telefono, ciudad y email de la tabla clientes de la base de datos gesbank
GRANT SELECT, UPDATE (apellidos, nombre, telefono, ciudad, email) ON gesbank.clientes TO 'auditor@localhost';

-- 2. Asignar al usuario auditor privilegios para sólo consultar las columnas id, num_cuenta y saldo, y actualizar únicamente la columna fecha_ul_mov de la tabla cuentas de la base de datos gesbank.
GRANT SELECT (id, num_cuenta, saldo) ON gesbank.cuentas TO 'auditor@localhost';

-- 2.7 Asignar al usuario con tu nombre todos los privilegios para acceder en modo consulta a todas las tablas de la base de datos gesbank excepto a la tabla movimientos.
GRANT SELECT ON gesbank.clientes TO 'alejandroperalta@localhost';
GRANT SELECT ON gesbank.cuentas TO 'alejandroperalta@localhost';    


-- 3. Eliminar privilegios
-- 3.1 Quitar al usuario cajero el privilegio GRANT OPTION.
REVOKE GRANT OPTION ON *.* FROM 'cajero@localhost';

-- 3.2 Quitar al cajero todos los privielgios sobre todas las bases de datos
REVOKE SELECT, INSERT, UPDATE ON *.* FROM 'cajero@localhost';

-- 3.3 Quitar al usuario cajero todos los privilegios de la base de datos gesbank
REVOKE SELECT, UPDATE, INSERT ON gesbank.* FROM 'cajero@localhost';

-- 3.4 Quitar al usuario auditor el privilegio de inserción sobre la tabla movimientos de la base de datos
REVOKE INSERT ON gesbank.movimientos FROM 'auditor@localhost';

-- 3.5 Quitar el usuario audito el privilegio consulta sobre las columnas id,num_cuenta y saldo de la tabla cuentas de la base de datos gesbank
REVOKE SELECT (id, cuentas, saldo) ON gesbank.cuentas TO 'auditor@localhost';

-- 3.6 Quitar el usuario el privilegio de acceso a todas las tablas de la bse de datos gesbank excepto a las tablas clientes y cuentas
REVOKE SELECT ON gesbank.movimientos FROM 'alejandroperalta@localhost';

-- 3.7 Quitar al usuario con tu nombre los privilegios de consulta, actualización y eliminación sobre las tablas clientes, cuentas y roles de la base de datos gesbank
REVOKE SELECT, UPDATE, DELETE ON gesbank.clientes TO 'alejandroperalta@localhost';
REVOKE SELECT, UPDATE, DELETE ON gesbank.cuentas TO 'alejandroperalta@localhost';
REVOKE SELECT, UPDATE, DELETE ON gesbank.roles TO 'alejandroperalta@localhost';

-- 4. Renombrar usuarios y cambiar passwords
-- 4.1 Renombrar el usuario cajero a cajero_admin
RENAME USER 'cajero@localhost' TO 'cajero_admin@localhost';

-- 4.2 Renombrar el usuario auditor a auditor_ro
RENAME USER 'auditor@localhost' TO 'auditor_ro@localhost';

-- 4.3 Cambiar el password del usuario cajero_admin. El nuevo password será Admin#2026. Se ha de mostrar la obtención del password cifrado
SET PASSWORD FOR 'cajero_admin@localhost' = PASSWORD('Admin#2026');

-- 4.4 Cambiar el password del usuario auditor_ro. El nuevo password será ReadOnly#99. Se ha de mostrar la obtención del password cifrado
SET PASSWORD FOR 'auditor_ro@localhost' = PASSWORD('ReadOnly#99');

-- 4.5 Eliminar el usuario con tu nombre
DROP USER 'alejandroperalta@localhost';

-- 5. Transacción con SAVEPOINT - base de datos gescomercial
-- usar la base de datos gescomercial
USE gescomercial;

-- 5.1 Iniciar transacción
START TRANSACTION;

-- 5.2 Crear un SAVEPOINT llamado antes_cambio
SAVEPOINT antes_cambio;

-- 5.3 Insertar dos nuevos productos con datos válidos a criterio del alumno pertenecientes a la categoría 'Hardware' (id = 1) y al proveedor con id = 1


-- 5.4 Crear un SAVEPOINT llamado despues_insercion
SAVEPOINT despues_insercion;

-- 5.5 Incrementar un 12% el precio_venta de todos los productos cuyo estado sea 'En promoción'
SET precio_venta = precio_venta * 1.12 WHERE estado = 'En promoción';

-- 5.6 Incrementar en un 8% el precio_venta de todos los productos cuyo estado sea 'Activo'.
SET precio_venta = precio_venta * 1.08 WHERE estado = 'Activo';

-- 5.7 Si tras la subida algún producto del proveedor con id = 1 superase un precio_venta de 1.000 €, deshacer únicamente las actualizaciones de precios volviendo al SAVEPOINT despues_insercion, manteniendo así los dos productos insertados.

-- 5.8 Terminar con un commit
COMMIT;

-- 6. Funciones MySQL - Base de datos gescomercial
-- Usamos la bases de datos gescomercial
USE gescomercial;

-- 6.1 Mostrar el nombre de cada producto en mayúsculas, junto con la longitud total del nombre y los 5 primeros caracteres del nombre como código abreviado.
SELECT UPPER(nombre) AS nombre_mayusculas, LENGTH(nombre) AS longitud_nombre, LEFT(nombre, 5) AS codigo_abreviado FROM productos;

-- 6.2 Mostrar el nombre del producto, el precio_coste, el precio_venta y el margen comercial formateado con separador de miles y 2 decimales usando FORMAT. El margen se calcula como precio_venta - precio_coste. Ordenar de mayor a menor margen
SELECT nombre, precio_coste, precio_venta, FORMAT(precio_venta - precio_coste, 2) AS margen_comercial FROM productos ORDER BY margen_comercial DESC;

-- 6.3 Mostrar el nombre del cliente, la provincia y el número de días transcurridos desde que se dio de alta (create_at) hasta hoy. Usar DATEDIFF. Ordenar de mayor a menor antigüedad.
SELECT nombre, provincia, DATEDIFF(NOW(), create_at) AS dias_desde_alta FROM clientes ORDER BY dias_desde_alta DESC;

-- 6.4 Mostrar los clientes dados de alta este mes. Usar MONTH(create_at) y MONTH(NOW()).
SELECT nombre, create_at FROM clientes WHERE MONTH(create_at) = MONTH(NOW());

-- 6.5 Mostrar el nombre del producto, el stock actual, el stock mínimo y una columna calculada llamada diferencia_stock que indique cuántas unidades faltan para alcanzar el stock_max. Ordenar de mayor a menor diferencia.
SELECT nombre, stock_actual, stock_minimo, (stock_max - stock_actual) AS diferencia_stock FROM productos ORDER BY diferencia_stock DESC;

-- 6.6 Mostrar para cada cliente el nombre, la ciudad y el código postal extraídos de la columna direccion. La dirección tiene el formato 'Calle, ciudad'; extraer la ciudad usando SUBSTRING_INDEX
SELECT nombre, SUBSTRING_INDEX(direccion, ', ', -1) AS ciudad, SUBSTRING_INDEX(direccion, ', ', 1) AS codigo_postal FROM clientes;

-- 6.7 Mostrar para cada producto un código de producto con el siguiente formato: EAN3ULTIMOS/5PRIMLETRAS_NOMBRE/ESTADO. Usar RIGHT, LEFT, UPPER, CONCAT y SUBSTRING_INDEX.
SELECT CONCAT('EAN3', RIGHT(id, 3), '/', LEFT(UPPER(nombre), 5), '_', UPPER(estado)) AS codigo_producto FROM productos;

-- 7. Bloqueo de tablas - Base de datos gesbank
-- Usar la base de datos gesbank
USE gesbank;

-- 7.1 Bloquear la tabla cuentas en modo lectura
LOCK TABLES cuentas READ;

-- 7.2 Comprobar que se puede consultar (SELECT) la tabla cuentas (debe permitirlo).
SELECT gesbank.cuentas;

-- 7.3 Intentar insertar una nueva cuenta (no debe permitirlo; indicar en un comentario el error obtenido)


-- 7.4 Desbloquear todas las tablas
UNLOCK TABLES;

-- Iniciar una transascción
START TRANSACTION;

-- 7.5 Bloquear en modo exclusivo (FOR UPDATE) el registro del cliente con id = 1 de la tabla clientes
LOCK TABLES clientes WHERE id = 1 FOR UPDATE;

-- 7.6 Dentro de la misma transacción, actualizar el telefono y el email del cliente con id = 1 con datos válidos a criterio del alumno
UPDATE clientes SET telefono = '623456789', email = 'alumno01@gmail.com' WHERE id = 1;

-- 7.7 Insertar un nuevo movimiento de ingreso (tipo = 'I') para la cuenta con id = 1 con datos válidos a criterio del alumno
INSERT INTO movimientos (id_cuenta, tipo, importe, fecha_movimiento) VALUES (1, 'I', 500.00, NOW());

-- 7.8 Confirmar la transacción 
COMMIT;

-- 8. Exportar e importar datos
-- 8.1 Exportar al fichero clientes_sevilla.csv todos los clientes cuya provincia sea 'Sevilla'. El fichero ha de estar en formato CSV con las siguientes características: 
-- Separador de campos: ;
-- Separador de registros: \n
-- Valores no numéricos entre comillas dobles ""
-- Columnas a exportar: id, nombre, direccion, poblacion, c_postal, provincia, telefono, email
SELECT id, nombre, direccion, poblacion, c_postal, provincia, telefono, email
INTO OUTFILE '/var/lib/mysql-files/clientes_sevilla.csv'
FIELDS TERMINATED BY ';' ENCLOSED BY '"' LINES TERMINATED BY '\n'
FROM clientes
WHERE provincia = 'Sevilla';

-- 8.2 Realizar una copia de seguridad completa (estructura y datos) de la base de datos gescomercial mediante mysqldump. Archivo de salida: gescomercial_backup.sql.


-- 8.3 Realizar una copia de seguridad únicamente de las tablas productos y ventas de la base de datos gescomercial. Archivo de salida: gescomercial_productos_ventas.sql.


-- 8.4 Exportar la base de datos gescomercial completa en formato XML mediante mysqldump. Archivo de salida: gescomercial.xml.
SELECT FROM gescomercial INTO OUTFILE 'C\\Users\\Alumno_03\\Documentos\\gescomercial.xml' FIELD TERMINATED BY ';' LINES TERMINATED BY '\n';

-- 8.5 Crear un fichero productos_nuevos.csv con datos válidos de al menos 3 productos nuevos que no existan en la base de datos. El fichero debe respetar la estructura de la tabla productos (sin id).


-- 8.6 Importar los datos del fichero productos_nuevos.csv a la tabla productos de la base de datos gescomercial.
LOAD DATA IN FILE 'C\\Users\\Alumno_03\\Documentos\\productos_nuevos.csv' INTO DATABASE gescomercial FIELD TERMINATED BY ';' LINES TERMINATED BY '\n';
