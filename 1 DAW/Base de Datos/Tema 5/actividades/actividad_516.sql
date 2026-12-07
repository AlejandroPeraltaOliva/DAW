-- Actividad 5.16 Alejandro Peralta Oliva
CREATE TABLE IF NOT EXISTS autores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50),
    fechaNac DATE,
    estilo VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS libros (id INT PRIMARY KEY AUTO_INCREMENT, titulo VARCHAR(255), autor VARCHAR(100));
CREATE TABLE IF NOT EXISTS socios (id INT PRIMARY KEY AUTO_INCREMENT, nombre VARCHAR(100), telefono VARCHAR(20));
CREATE TABLE IF NOT EXISTS pedidos (id INT PRIMARY KEY AUTO_INCREMENT, fecha DATE);
CREATE TABLE IF NOT EXISTS almacenes (id INT PRIMARY KEY AUTO_INCREMENT, nombre VARCHAR(100));
CREATE TABLE IF NOT EXISTS librosPedidos (id INT PRIMARY KEY AUTO_INCREMENT);

ALTER TABLE libros DROP COLUMN autor;
ALTER TABLE libros ADD COLUMN autor_id INT;
ALTER TABLE libros ADD CONSTRAINT fk_autor FOREIGN KEY (autor_id) REFERENCES autores(id);

ALTER TABLE libros 
    ADD COLUMN ISBN CHAR(13) UNIQUE,
    ADD COLUMN EAN CHAR(13) UNIQUE,
    ADD COLUMN categorias SET('DRAMA', 'NOVELA', 'COMEDIA'),
    ADD COLUMN tipo_lector ENUM('infantil', 'juvenil', 'adulto', 'mayor'),
    ADD COLUMN fecha_edicion DATE;

ALTER TABLE socios 
    ADD CONSTRAINT uni_telefono UNIQUE (telefono),
    ADD COLUMN direccion VARCHAR(255),
    ADD COLUMN poblacion VARCHAR(100),
    ADD COLUMN c_postal CHAR(5),
    ADD COLUMN provincia VARCHAR(50),
    ADD COLUMN nacionalidad VARCHAR(50),
    ADD COLUMN valoracion DECIMAL(4,2) CHECK (valoracion BETWEEN 0 AND 10);

ALTER TABLE socios CHANGE COLUMN nombre socio VARCHAR(255);

ALTER TABLE librosPedidos 
    ADD COLUMN descuento DECIMAL(4,3) CHECK (descuento BETWEEN 0 AND 1),
    ADD COLUMN importe DECIMAL(12,2);

CREATE INDEX idx_libro_titulo ON libros(titulo);
CREATE INDEX idx_pedido_fecha ON pedidos(fecha);
CREATE INDEX idx_almacen_nombre ON almacenes(nombre);
CREATE INDEX idx_socio_nombre ON socios(socio);