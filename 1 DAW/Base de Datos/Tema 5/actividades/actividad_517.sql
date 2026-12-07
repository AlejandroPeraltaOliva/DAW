-- Actividad 5.17 Alejandro Peralta Oliva
CREATE TABLE Departamentos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    funcion VARCHAR(255)
);

CREATE TABLE Categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    salarioBase DECIMAL(10,2) NOT NULL
);

CREATE TABLE Regiones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE Provincias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    region_id INT,
    FOREIGN KEY (region_id) REFERENCES Regiones(id)
);

CREATE TABLE Poblaciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    provincia_id INT,
    FOREIGN KEY (provincia_id) REFERENCES Provincias(id)
);

CREATE TABLE Empleados (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dir VARCHAR(255),
    poblacion VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(15),
    dni CHAR(9) UNIQUE NOT NULL,
    nss CHAR(12) UNIQUE,
    departamento_id INT,
    categoria_id INT,
    FOREIGN KEY (departamento_id) REFERENCES Departamentos(id),
    FOREIGN KEY (categoria_id) REFERENCES Categorias(id)
);

CREATE TABLE Almacen (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ubicacion VARCHAR(255),
    empleado_id INT,
    FOREIGN KEY (empleado_id) REFERENCES Empleados(id)
);

CREATE TABLE Estante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    almacen_id INT,
    descripcion VARCHAR(255),
    FOREIGN KEY (almacen_id) REFERENCES Almacen(id)
);

CREATE TABLE Familias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descripcion VARCHAR(100) NOT NULL
);

CREATE TABLE Articulos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    descripcion VARCHAR(255),
    precio_coste DECIMAL(10,2),
    precio_venta DECIMAL(10,2),
    unidades INT DEFAULT 0,
    almacen_id INT,
    estante_id INT,
    familia_id INT,
    FOREIGN KEY (almacen_id) REFERENCES Almacen(id),
    FOREIGN KEY (estante_id) REFERENCES Estante(id),
    FOREIGN KEY (familia_id) REFERENCES Familias(id)
);

CREATE TABLE Clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    cif CHAR(9) UNIQUE NOT NULL,
    email VARCHAR(100),
    web VARCHAR(100),
    direccion VARCHAR(255),
    telefono VARCHAR(15),
    movil VARCHAR(15),
    cpostal CHAR(5),
    poblacion_id INT,
    provincia_id INT,
    region_id INT,
    FOREIGN KEY (poblacion_id) REFERENCES Poblaciones(id),
    FOREIGN KEY (provincia_id) REFERENCES Provincias(id),
    FOREIGN KEY (region_id) REFERENCES Regiones(id)
);

CREATE TABLE Ventas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numVenta VARCHAR(20) UNIQUE NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    importe_total DECIMAL(12,2),
    cliente_id INT,
    forma_pago VARCHAR(50),
    observaciones TEXT,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(id)
);

CREATE TABLE detalles_ventas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    venta_id INT,
    linea_venta INT,
    articulo_id INT,
    precio DECIMAL(10,2),
    unidades INT,
    descuento DECIMAL(5,2),
    iva DECIMAL(5,2),
    importe DECIMAL(12,2),
    importe_iva DECIMAL(12,2),
    FOREIGN KEY (venta_id) REFERENCES Ventas(id),
    FOREIGN KEY (articulo_id) REFERENCES Articulos(id)
);

ALTER TABLE Clientes ADD COLUMN imagen VARCHAR(255);
ALTER TABLE Clientes ADD COLUMN Observaciones TEXT;

ALTER TABLE Articulos 
    ADD COLUMN stockMinimo INT CHECK (stockMinimo <= 10),
    ADD COLUMN stockMaximo INT CHECK (stockMaximo <= 1000);

CREATE INDEX idx_cliente_nombre ON Clientes(nombre);
CREATE INDEX idx_articulo_descripcion ON Articulos(descripcion);
CREATE INDEX idx_empleado_apellidos_nombre ON Empleados(apellidos, nombre);