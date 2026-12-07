-- Ejercicio 1
SELECT nombre, apellido1, apellido2 
FROM empleado 
WHERE num_departamento = (SELECT num_departamento FROM empleado WHERE nombre = 'John' AND apellido1 = 'Smith');

-- Ejercicio 2
SELECT nombre, apellido1, apellido2 
FROM empleado 
WHERE fecha_nacimiento < (SELECT fecha_nacimiento FROM empleado WHERE nombre = 'Franklin' AND apellido1 = 'Wong');

-- Ejercicio 3
SELECT nombre, apellido1, apellido2, salario 
FROM empleado 
WHERE salario > (SELECT AVG(salario) FROM empleado);

-- Ejercicio 4
SELECT * FROM empleado 
WHERE num_departamento = (SELECT num_departamento FROM departamento WHERE nombre = 'Investigación');

-- Ejercicio 5
SELECT descripcion, localizacion 
FROM proyecto 
WHERE num_departamento = (SELECT num_departamento FROM departamento WHERE nombre = 'Administración');

-- Ejercicio 6
SELECT * FROM empleado 
WHERE nss IN (SELECT DISTINCT nss_empleado FROM trabaja_en);

-- Ejercicio 7
SELECT * FROM empleado 
WHERE nss NOT IN (SELECT DISTINCT nss_empleado FROM trabaja_en);

-- Ejercicio 8
SELECT * FROM empleado 
WHERE nss IN (SELECT DISTINCT nss_empleado FROM beneficiario);

-- Ejercicio 9
SELECT * FROM empleado 
WHERE salario = (SELECT MAX(salario) FROM empleado);

-- Ejercicio 10
SELECT nombre, apellido1, apellido2, salario 
FROM empleado 
WHERE salario > ANY (SELECT salario FROM empleado WHERE num_departamento = 1);

-- Ejercicio 11 (Versión con ALL)
SELECT nombre, apellido1, apellido2, salario 
FROM empleado 
WHERE salario > ALL (SELECT salario FROM empleado WHERE num_departamento = 2);

-- Ejercicio 11 (Versión sin ALL)
SELECT nombre, apellido1, apellido2, salario 
FROM empleado 
WHERE salario > (SELECT MAX(salario) FROM empleado WHERE num_departamento = 2);

-- Ejercicio 12
SELECT * FROM empleado 
WHERE nss IN (SELECT nss_empleado FROM trabaja_en WHERE horas > ANY (SELECT horas FROM trabaja_en));