-- Active: 1795459170162@@127.0.0.1@3306@dwes_tienda
/*
Permite la creación de un usuario con privilegios restringidos:
Base de Datos: dwes_tienda
Privilegios:
- INSERT
- UPDATE
- DELETE
- SELECT
*/

USE dwes_tienda;
CREATE USER 'user_dwes_tienda'@'localhost' IDENTIFIED BY '123456';
GRANT SELECT, INSERT, UPDATE, DELETE ON dwes_tienda.* TO 'user_dwes_tienda'@'localhost';
FLUSH PRIVILEGES;
SELECT * FROM mysql.user;
