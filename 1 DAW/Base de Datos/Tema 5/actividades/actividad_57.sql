-- Alejandro Peralta Oliva
-- Actividad 5.7 Base de datos

USE test;			

DROP TABLE IF EXISTS pacientes;
CREATE TABLE IF NOT EXISTS pacientes(
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(15) NOT NULL,
    apellidos VARCHAR(40) NOT NULL,
    nss CHAR(12) UNIQUE NOT NULL,
	email VARCHAR(60) UNIQUE,
	telefono CHAR(13),
	poblacion VARCHAR(20) NOT NULL,
    expediente TEXT NOT NULL,
	dni CHAR(9) UNIQUE NOT NULL,
	historial_clinico TEXT NOT NULL,
    fecha_nac DATE NOT NULL,
    edad TINYINT UNSIGNED NOT NULL
);

INSERT INTO pacientes VALUES(
	NULL,
    'Luis',
    'Garcia Merino',
    '908765465164',
	'luisgarciamerino@gmail.com',
    '0034645348756',
    'Arcos',
	'La paciente es remitida por persistencia de la clínica, y no respuesta a pesar de
	tratamiento corticoideo e inmunosupresor. Además, en los últimos 3 meses
	aproximadamente, la paciente refiere visión borrosa, con pérdida de agudeza visual
	progresiva, más marcada en el ojo izquierdo. En el ultimo mes fotofobia intensa, y
	amaurosis total de ojo izquierdo. Valorada por Atención Primaria y Oftalmología, se
	atribuye etiología a catarata establecida en ese ojo, e incipiente en el otro. Quince días
	antes del ingreso, caída progresiva del párpado izquierdo, que a su llegada a nuestro
	centro ha evolucionado a ptosis completa. No refiere dolor durante este proceso, ni ha
	presentado diplopía en ningún momento.',
	'20398746G',
    'Alergia a Cefonizida (reacción cutánea y angioedema), Roxitromicina y Metronidazol
	(intolerancia digestiva).
	HTA de más de 10 años de evolución, con control deficiente de cifras tensionales, en
	tratamiento en la actualidad con 3 fármacos. Dislipemia en tratamiento farmacológico y
	dietético. No Diabetes Mellitus ni Hiperuricemia.
	Asma bronquial intrínseco, diagnosticado en 1996, con pruebas epicutáneas negativas y
	test de metacolina positivo. Tratamiento con B2-Agonistas y corticoides inhalados, con
	buen control de síntomas. En 2008, polipectomía nasal en HCS, tras la cual deja de
	precisar tratamiento de base y reagudizaciones. Espirometría al diagnóstico FVC 77%,
	FEV1 60%, FEV1/FVC 77%.',
    '2002-11-22',
    '20'
)