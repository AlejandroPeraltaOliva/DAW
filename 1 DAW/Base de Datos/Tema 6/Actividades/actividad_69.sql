-- 1. Empleados.
SELECT e.id, e.nombre, e.apellido1, e.apellido2, e.salario, e.num_departamento, d.nombre_departamento
FROM empleado e
INNER JOIN departamento d ON e.num_departamento = d.num_departamento
ORDER BY e.id;

-- 2. Departamentos.
SELECT d.num_departamento AS id, d.nombre_departamento AS nombre, d.localizacion, d.nss_gerente AS jefe_departamento_id, e.nombre, e.apellido1, e.apellido2
FROM departamento d
INNER JOIN empleado e ON d.nss_gerente = e.nss
ORDER BY d.nombre_departamento;

-- 3. Empleados con supervisor
SELECT e.nss AS id, e.nombre, e.apellido1, e.apellido2, e.nss, e.salario, s.nombre AS nombre_supervisor, s.apellido1 AS apellido_supervisor
FROM empleado e
INNER JOIN empleado s ON e.nss_supervisor = s.nss
ORDER BY e.nss;

-- 4. Beneficiarios con Empleados
SELECT b.nombre_beneficiario AS nombre, b.sexo AS genero, b.parentesco, b.fecha_nacimiento AS fecha_nac, b.nss_empleado AS empleado_id, e.nombre, e.apellido1, e.apellido2
FROM beneficiario b
INNER JOIN empleado e ON b.nss_empleado = e.nss;

-- 5. Proyectos
SELECT p.num_proyecto AS id, p.nombre_proyecto AS descripcion, p.num_proyecto, p.localizacion, d.num_departamento AS departamento_id, d.nombre_departamento AS nombre_departamento
FROM proyecto p
INNER JOIN departamento d ON p.num_departamento = d.num_departamento;

-- 6. Proyectos con Jefe de Departamento
SELECT p.num_proyecto AS id, p.nombre_proyecto AS descripcion, p.num_proyecto, p.localizacion, d.num_departamento AS departamento_id, d.nombre_departamento AS nombre_departamento, e.nombre AS nombre_jefe, e.apellido1 AS apellido_jefe
FROM proyecto p
INNER JOIN departamento d ON p.num_departamento = d.num_departamento
INNER JOIN empleado e ON d.nss_gerente = e.nss;

-- 7. Informe empleados_proyectos
SELECT t.nss_empleado AS Empleado_id, t.num_proyecto AS proyecto_id, t.horas, e.nombre, e.apellido1, e.apellido2, p.nombre_proyecto AS descripcion
FROM trabaja_en t
INNER JOIN empleado e ON t.nss_empleado = e.nss
INNER JOIN proyecto p ON t.num_proyecto = p.num_proyecto
ORDER BY e.nombre, e.apellido1;