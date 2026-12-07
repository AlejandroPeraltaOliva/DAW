-- Actividad 1.
SELECT 
    e.nss AS id, 
    e.nombre, 
    e.apellido1, 
    e.apellido2, 
    e.nss, 
    TIMESTAMPDIFF(YEAR, e.fecha_nacimiento, CURDATE()) AS edad, 
    e.salario, 
    d.nombre_departamento AS nombre_departamento
FROM empleado e
LEFT JOIN departamento d ON e.num_departamento = d.num_departamento
ORDER BY e.nss;

-- Actividad 2.
SELECT 
    d.num_departamento AS id, 
    d.nombre_departamento AS nombre, 
    d.nss_gerente AS jefe_departamento_id, 
    e.nss AS empleado_id, 
    e.nombre, 
    e.apellido1, 
    e.apellido2
FROM departamento d
LEFT JOIN empleado e ON d.num_departamento = e.num_departamento
ORDER BY d.num_departamento;

-- Actividad 3.
SELECT 
    e.nss AS id, 
    e.nombre, 
    e.apellido1 AS apellidos, 
    d.nombre_departamento AS departamento, 
    p.nombre_proyecto AS proyecto, 
    t.horas AS horas_trabajadas
FROM empleado e
LEFT JOIN departamento d ON e.num_departamento = d.num_departamento
LEFT JOIN trabaja_en t ON e.nss = t.nss_empleado
LEFT JOIN proyecto p ON t.num_proyecto = p.num_proyecto
ORDER BY t.horas DESC;

-- Actividad 4.
SELECT 
    p.num_proyecto AS id, 
    p.nombre_proyecto AS nombre, 
    p.num_proyecto, 
    p.fecha_inicio, 
    d.nombre_departamento AS nombre_departamento, 
    e.nombre, 
    e.apellido1 AS apellidos, 
    t.horas
FROM proyecto p
LEFT JOIN departamento d ON p.num_departamento = d.num_departamento
LEFT JOIN trabaja_en t ON p.num_proyecto = t.num_proyecto
LEFT JOIN empleado e ON t.nss_empleado = e.nss
ORDER BY t.horas DESC;