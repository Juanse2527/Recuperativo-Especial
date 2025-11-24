--
-- SCRIPTS DE CREACIÓN DE LA BASE DE DATOS
--
-- Miembros del grupo
--  Juan Sebstian Del Rio Layos
--

--
-- TODAS LAS CONSULTAS USAN LA VIEW: vw_graduados_general
--


-- =========================================================
-- Consulta 9.1
-- ¿Cuáles son las 10 Instituciones con mayor número de graduados?
-- =========================================================
SELECT
    nombre_ies AS institucion,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY nombre_ies
ORDER BY total_graduados DESC
LIMIT 10;



-- =========================================================
-- Consulta 9.2
-- ¿Cuáles son los 7 departamentos con mayor número de graduados?
-- (se toma el departamento donde se ofrece el programa)
-- =========================================================
SELECT
    departamento_programa AS departamento,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY departamento_programa
ORDER BY total_graduados DESC
LIMIT 7;



-- =========================================================
-- Consulta 9.3
-- ¿Cuáles son los 10 programas académicos con mayor número de graduados?
-- =========================================================
SELECT
    programa_academico,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY programa_academico
ORDER BY total_graduados DESC
LIMIT 10;



-- =========================================================
-- Consulta 9.4
-- ¿Cuáles son los 10 programas académicos con mayor número de graduados HOMBRES?
-- =========================================================
SELECT
    programa_academico,
    SUM(graduados) AS total_graduados_hombres
FROM vw_graduados_general
WHERE UPPER(sexo) = 'HOMBRE'
GROUP BY programa_academico
ORDER BY total_graduados_hombres DESC
LIMIT 10;



-- =========================================================
-- Consulta 9.5
-- ¿Cuáles son los 10 programas académicos con mayor número de graduados MUJERES?
-- =========================================================
SELECT
    programa_academico,
    SUM(graduados) AS total_graduados_mujeres
FROM vw_graduados_general
WHERE UPPER(sexo) = 'MUJER'
GROUP BY programa_academico
ORDER BY total_graduados_mujeres DESC
LIMIT 10;



-- =========================================================
-- Consulta 9.6
-- ¿Cuál es el programa académico con mayor número de graduados?
-- Nota: organizado por institución, departamento, municipio y sexo.
-- =========================================================
SELECT
    nombre_ies       AS institucion,
    departamento_programa,
    municipio_programa,
    programa_academico,
    sexo,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY
    nombre_ies,
    departamento_programa,
    municipio_programa,
    programa_academico,
    sexo
ORDER BY total_graduados DESC
LIMIT 1;



-- =========================================================
-- Consulta 9.7
-- ¿Cuáles son los 5 programas académicos con menor número de graduados?
-- (se excluyen los que tengan 0 graduados)
-- =========================================================
SELECT
    programa_academico,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY programa_academico
HAVING SUM(graduados) > 0
ORDER BY total_graduados ASC
LIMIT 5;



-- =========================================================
-- Consulta 9.8
-- ¿Cuáles son los 5 departamentos con menor número de graduados?
-- (se toma el departamento donde se ofrece el programa)
-- =========================================================
SELECT
    departamento_programa AS departamento,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY departamento_programa
HAVING SUM(graduados) > 0
ORDER BY total_graduados ASC
LIMIT 5;



-- =========================================================
-- Consulta 9.9
-- ¿Cuáles son los 5 municipios con menor número de graduados?
-- (se toma el municipio donde se ofrece el programa)
-- =========================================================
SELECT
    municipio_programa AS municipio,
    SUM(graduados) AS total_graduados
FROM vw_graduados_general
GROUP BY municipio_programa
HAVING SUM(graduados) > 0
ORDER BY total_graduados ASC
LIMIT 5;



-- =========================================================
-- Consulta 9.10
-- ¿En qué posición se encuentra el Pascual Bravo en número de graduados
-- entre todas las instituciones?
-- (usar la columna 'posicion' que devuelve esta consulta)
-- =========================================================
SELECT
    nombre_ies AS institucion,
    total_graduados,
    posicion
FROM (
    SELECT
        nombre_ies,
        SUM(graduados) AS total_graduados,
        RANK() OVER (ORDER BY SUM(graduados) DESC) AS posicion
    FROM vw_graduados_general
    GROUP BY nombre_ies
) t
WHERE UPPER(nombre_ies) LIKE '%PASCUAL BRAVO%';
