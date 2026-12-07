-- Actividad 5.5 de Base de datos Alejandro Peralta Oliva
-- 1. Crear la tabla si no existe
CREATE TABLE IF NOT EXISTS tipo_datos_fechas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fecha_nacimiento DATE,
    fecha_hora_nacimiento DATETIME,
    hora_llegada TIME,
    hora_salida TIME,
    anno_nacimiento YEAR,
    anno_fundacion YEAR,
    fecha_hora_salida DATETIME(3), -- Precisión milésimas
    fecha_hora_llegada DATETIME(3), -- Precisión milésimas
    fecha_hora_actual DATETIME(1),  -- Precisión décimas
    edad INT,
    create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Insertar 3 registros de ejemplo
INSERT INTO tipo_datos_fechas 
(fecha_nacimiento, fecha_hora_nacimiento, hora_llegada, hora_salida, anno_nacimiento, anno_fundacion, fecha_hora_salida, fecha_hora_llegada, fecha_hora_actual, edad)
VALUES 
('1990-05-15', '1990-05-15 10:30:00', '08:00:00', '16:00:00', 1990, 2010, '2024-01-10 16:00:00.123', '2024-01-10 08:00:00.456', '2024-01-10 12:00:00.5', 33),
('1985-10-20', '1985-10-20 22:15:00', '09:30:00', '18:30:00', 1985, 1995, '2024-02-15 18:30:00.987', '2024-02-15 09:30:00.111', '2024-02-15 10:00:00.2', 38),
('2000-01-01', '2000-01-01 00:01:00', '07:45:00', '15:45:00', 2000, 2020, '2024-03-20 15:45:00.005', '2024-03-20 07:45:00.999', '2024-03-20 09:00:00.8', 24);

-- 3. Comprobar los datos
SELECT * FROM tipo_datos_fechas;