-- 1. Consultas Básicas
SELECT * FROM jugadores;
SELECT * FROM equipos;
SELECT * FROM partidos;
SELECT * FROM partidos ORDER BY fecha DESC LIMIT 3;

-- 2. Consultas con LIMIT
SELECT * FROM goles ORDER BY minuto ASC LIMIT 5;
SELECT * FROM goles LIMIT 5 OFFSET 4;
SELECT * FROM partidos ORDER BY fecha DESC LIMIT 3;
SELECT * FROM partidos WHERE id_equipo_visitante = (SELECT id FROM equipos WHERE nombre = 'Betis') LIMIT 1;
SELECT * FROM partidos WHERE goles_visitante = 0 LIMIT 1;
SELECT * FROM goles LIMIT 5 OFFSET 3;

-- 3. Consultas (lista columnas)
SELECT id, nombre, id_equipo FROM jugadores;
SELECT id AS Numero, nombre AS "Nombre Jugador", id_equipo AS "Código Equipo" FROM jugadores;
SELECT id Numero, nombre "Nombre Jugador", id_equipo "Código Equipo" FROM jugadores;
SELECT jugadores.id, jugadores.nombre, jugadores.id_equipo FROM jugadores;
SELECT futbol.jugadores.id, futbol.jugadores.nombre, futbol.jugadores.id_equipo FROM futbol.jugadores;
SELECT (32 + (0.33 * 10)) / 4;

-- 4. Con predicados (WHERE)
SELECT * FROM jugadores WHERE id_equipo = 2;
SELECT * FROM jugadores WHERE id = 4;
SELECT * FROM jugadores WHERE id_equipo = 2 ORDER BY fecha_nacimiento DESC LIMIT 3;
SELECT * FROM equipos WHERE capacidad > 10000;
SELECT * FROM equipos WHERE capacidad > 12000 AND fundacion > 1970;
SELECT * FROM goles WHERE id_jugador = 1;
SELECT * FROM goles WHERE id_jugador = 1 AND id_partido IN (SELECT id FROM partidos WHERE id_equipo_local = (SELECT id_equipo FROM jugadores WHERE id = 1));
SELECT * FROM jugadores WHERE nombre = 'Lamine';
SELECT * FROM jugadores WHERE id_equipo = 1 AND nombre = 'Jude';
SELECT * FROM partidos WHERE id_equipo_local = 3 AND goles_local > goles_visitante;
SELECT * FROM partidos WHERE goles_local > goles_visitante;
SELECT * FROM partidos WHERE goles_local = goles_visitante;
SELECT * FROM partidos WHERE goles_visitante > goles_local;
SELECT * FROM partidos WHERE ABS(goles_local - goles_visitante) > 1;

-- 5. Operadores IN, BETWEEN, LIKE
SELECT * FROM jugadores WHERE id_equipo IN (SELECT id FROM equipos WHERE nombre IN ('Real Madrid', 'Barcelona', 'Betis'));
SELECT * FROM equipos WHERE capacidad BETWEEN 40000 AND 80000;
SELECT * FROM equipos WHERE capacidad >= 30000;
SELECT * FROM jugadores WHERE YEAR(fecha_nacimiento) BETWEEN 1995 AND 2000;
SELECT * FROM jugadores WHERE nombre LIKE 'D%';
SELECT * FROM jugadores WHERE nombre LIKE '%Alarcón%';

-- 6. Con criterios de ordenación (ORDER BY)
SELECT * FROM jugadores ORDER BY nombre DESC;
SELECT * FROM equipos ORDER BY capacidad DESC;
SELECT * FROM jugadores ORDER BY id_equipo ASC, nombre ASC;
SELECT * FROM jugadores WHERE id_equipo = 1 ORDER BY fecha_nacimiento ASC;
SELECT * FROM jugadores WHERE id_equipo = 2 ORDER BY fecha_nacimiento DESC;