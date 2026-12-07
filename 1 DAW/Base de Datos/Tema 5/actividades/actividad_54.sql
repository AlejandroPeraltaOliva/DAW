-- Actividad 5.4 de Base de datos Alejandro Peralta Oliva
-- 1. Borrar la tabla si existe
DROP TABLE IF EXISTS tipos_datos_string;

-- 2. Crear la tabla con los tipos de datos más apropiados
CREATE TABLE tipos_datos_string (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigo_postal CHAR(5),
    telefono VARCHAR(15), -- Incluye prefijo como +34
    apellidos VARCHAR(100),
    nombre VARCHAR(50),
    nombre_acronimo CHAR(5),
    historial TEXT,
    direccion VARCHAR(255),
    provincia VARCHAR(50),
    observaciones TEXT,
    contenido_libro LONGTEXT, -- Para grandes volúmenes de texto
    categoria ENUM('Primera', 'Segunda', 'Tercera', 'Regional'),
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. Añadir al menos 3 registros
INSERT INTO tipos_datos_string 
(codigo_postal, telefono, apellidos, nombre, nombre_acronimo, historial, direccion, provincia, observaciones, contenido_libro, categoria) 
VALUES 
('11001', '+34600111222', 'García Pérez', 'Juan', 'JGP', 'Sin antecedentes.', 'Calle Ancha 1', 'Cádiz', 'Buen alumno.', 'Érase una vez...', 'Primera'),
('28001', '+34611222333', 'López Iturbide', 'María', 'MLI', 'Alergia al polen.', 'Av. Libertad 15', 'Madrid', 'Requiere apoyo.', 'En un lugar de la Mancha...', 'Segunda'),
('08002', '+34622333444', 'Ruiz Soler', 'Carlos', 'CRS', 'Operado de rodilla.', 'Plaza Mayor 5', 'Barcelona', 'Excelente actitud.', 'Contenido extenso del libro...', 'Regional');

-- 4. Comprobar que los datos se han añadido
SELECT * FROM tipos_datos_string;