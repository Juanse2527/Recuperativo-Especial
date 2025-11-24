--
-- SCRIPTS DE CREACIÓN DE LA BASE DE DATOS
--
-- Miembros del grupo
--Juan Sebastian Del Rio Layos
--
--

--
-- Creación de la VISTA (VIEW)
-- VISTA OBLIGATORIA PARA TODAS LAS CONSULTAS
--

CREATE OR REPLACE VIEW vw_graduados_general AS
SELECT
    -- Identificador del registro (tabla de hechos)
    g.id_graduados,
    g.graduados,
    g.semestre,

    -- Sexo
    s.id_sexo,
    s.sexo,

    -- Programa académico
    p.cod_snies,
    p.programa_academico,
    p.nivel_academico,
    p.nivel_formacion,
    p.metodologia,

    -- Área de conocimiento y NBC
    ac.id_area,
    ac.area_conocimiento,
    n.id_nbc,
    n.nbc,

    -- Institución (IES)
    i.id_ies,
    i.nombre_ies,
    i.cod_dpto_ies,
    d_ies.nombre_departamento AS departamento_ies,
    i.cod_mpio_ies,
    m_ies.nombre_municipio AS municipio_ies,

    -- Ubicación de oferta del programa
    g.cod_departamento AS cod_departamento_programa,
    d_prog.nombre_departamento AS departamento_programa,
    g.cod_municipio AS cod_municipio_programa,
    m_prog.nombre_municipio AS municipio_programa

FROM graduados g
JOIN institucion i ON g.id_ies = i.id_ies
JOIN programa p ON g.cod_snies = p.cod_snies
JOIN sexo s ON g.id_sexo = s.id_sexo
LEFT JOIN area_conocimiento ac ON p.id_area = ac.id_area
LEFT JOIN nbc n ON p.id_nbc = n.id_nbc
LEFT JOIN departamento d_ies ON i.cod_dpto_ies = d_ies.cod_departamento
LEFT JOIN municipio m_ies ON i.cod_mpio_ies = m_ies.cod_municipio
LEFT JOIN departamento d_prog ON g.cod_departamento = d_prog.cod_departamento
LEFT JOIN municipio m_prog ON g.cod_municipio = m_prog.cod_municipio;

