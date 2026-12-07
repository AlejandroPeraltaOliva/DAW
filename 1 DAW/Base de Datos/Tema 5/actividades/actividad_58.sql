# Actividad 5.8
# Alejandro Peralta Oliva
# Tema 5 - DDL
# Curso: 1ºDAW 22/23
# Fecha: 12/01/2023

# Creamos la base de datos con cotejamiento UTF8MB4_GENERAL_CI
DROP DATABASE IF EXISTS instituto;
CREATE DATABASE IF NOT EXISTS instituto 
CHARACTER SET UTF8MB4 COLLATE UTF8MB4_GENERAL_CI;

# Indicamos en que base de datos vamos a crear las tablas
USE instituto;

# Creamos la primera tabla del ejercicio
DROP TABLE IF EXISTS departamentos;
CREATE TABLE IF NOT EXISTS departamentos(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    codigo_dept CHAR(3) UNIQUE NOT NULL
);

# Creamos la segunda tabla del ejercicio
DROP TABLE IF EXISTS profesores;
CREATE TABLE IF NOT EXISTS profesores(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(35) NOT NULL,
    email VARCHAR(60) UNIQUE,
    fecha DATE NOT NULL,
    especialidad VARCHAR(60) NOT NULL,
    nrp CHAR(10) UNIQUE NOT NULL,
    departamento_id INT UNSIGNED,
    FOREIGN KEY(departamento_id) REFERENCES departamentos (id) 
    ON DELETE RESTRICT ON UPDATE CASCADE
);

# Creamos la tercera tabla del ejercicio
DROP TABLE IF EXISTS asignaturas;
CREATE TABLE IF NOT EXISTS asignaturas (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    nivel CHAR(4) NOT NULL,
    codigo_asig CHAR(7) UNIQUE NOT NULL,
    horas TINYINT UNSIGNED NOT NULL,
    departamento_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_asignatura_depart FOREIGN KEY (departamento_id)
        REFERENCES departamentos (id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

# Creamos la cuarta tabla del ejercicio
drop table if exists horario;
CREATE TABLE IF NOT EXISTS horario (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    profesor_id INT UNSIGNED NOT NULL,
    dia TINYINT CHECK (dia BETWEEN 1 AND 5),
    tramo TINYINT CHECK (tramo BETWEEN 1 AND 6),
    turno ENUM('1', '2'),
    asignatura_id INT UNSIGNED NOT NULL ,
    horas TINYINT UNSIGNED NOT NULL,
	FOREIGN KEY(profesor_id) REFERENCES profesores (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY(asignatura_id) REFERENCES asignaturas (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

# Añadimos valores a la tabla DEPARTAMENTOS
insert into departamentos values(
null,
'Informatica',
'INF'
),
(
null,
'Audiovisuales',
'AVS'
),
(
null,
'Matematicas',
'MAT'
);

# Añadimos valores a la tabla profesores
insert into profesores values (
null,
'Jose',
'Perez Jimenez',
null,
'2021/09/10',
'Matematicas aplicadas a Bachillerato',
'3289960112',
3
),
(
null,
'Laura',
'Santos Sanchez',
'lasasan69@gmail.com',
'2009/09/11',
'Creación de productos audiovisuales y espectaculos',
'2345678912',
2
);

# Añadimos valores a la tabla Asignatura
insert into asignaturas values(
null,
'Producción y Realización en Cine y Televisión',
'alto',
'PRCV1RA',
'230:00:00',
2
);

# Añadimos valores a la tabla Horario
insert into horario values(
null,
2,
3,
5,
'1',
1,
'02:00:00'
);