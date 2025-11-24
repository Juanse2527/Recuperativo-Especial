--
-- SCRIPTS DE CREACIÓN DE LA BASE DE DATOS
--
-- Juan Sebastian Del Rio Layos
--
--
--

--
-- Tablas en orden de creación
-- 1.- Tablas Independientes

--departamento

--area_conocimiento

--nbc

--sexo


-- 2.- Tablas Dependientes
--municipio

--institucion

--programa

--graduados

--

-- Tabla "1"
---- =========================================================
-- Tabla "departamento"
-- =========================================================
CREATE TABLE departamento (
    cod_departamento      VARCHAR(2)   PRIMARY KEY,
    nombre_departamento   VARCHAR(100) NOT NULL
);



--
-- Tabla "2"
---=========================================================
-- Tabla "area_conocimiento"
-- =========================================================
CREATE TABLE area_conocimiento (
    id_area           SERIAL        PRIMARY KEY,
    area_conocimiento VARCHAR(100)  NOT NULL,
    CONSTRAINT uk_area_conocimiento UNIQUE (area_conocimiento)
);

--
-- Tabla "3"
-- =========================================================
-- Tabla "nbc"
-- =========================================================
CREATE TABLE nbc (
    id_nbc  SERIAL        PRIMARY KEY,
    nbc     VARCHAR(150)  NOT NULL,
    CONSTRAINT uk_nbc UNIQUE (nbc)
);


--
-- Tabla "4"
-- =========================================================
-- Tabla "sexo"
-- =========================================================
CREATE TABLE sexo (
    id_sexo SMALLINT     PRIMARY KEY,
    sexo    VARCHAR(10)  NOT NULL,
    CONSTRAINT uk_sexo UNIQUE (sexo)
);


--
-- Tabla "5"
-- =========================================================
-- Tabla "municipio"
-- =========================================================
CREATE TABLE municipio (
    cod_municipio     VARCHAR(5)   PRIMARY KEY,
    nombre_municipio  VARCHAR(100) NOT NULL,
    cod_departamento  VARCHAR(2)   NOT NULL,
    CONSTRAINT fk_municipio_departamento
        FOREIGN KEY (cod_departamento)
        REFERENCES departamento (cod_departamento)
);

--
-- Tabla "6"
-- =========================================================
-- Tabla "institucion"
-- =========================================================
CREATE TABLE institucion (
    id_ies       INTEGER       PRIMARY KEY,
    nombre_ies   VARCHAR(200)  NOT NULL,
    cod_dpto_ies VARCHAR(2)    NOT NULL,
    cod_mpio_ies VARCHAR(5)    NOT NULL,
    CONSTRAINT fk_inst_departamento
        FOREIGN KEY (cod_dpto_ies)
        REFERENCES departamento (cod_departamento),
    CONSTRAINT fk_inst_municipio
        FOREIGN KEY (cod_mpio_ies)
        REFERENCES municipio (cod_municipio)
);


--
-- Tabla "7"
-- =========================================================
-- Tabla "programa"
-- =========================================================
CREATE TABLE programa (
    cod_snies         INTEGER       PRIMARY KEY,
    programa_academico VARCHAR(200) NOT NULL,
    nivel_academico    VARCHAR(50)  NOT NULL,
    nivel_formacion    VARCHAR(50)  NOT NULL,
    metodologia        VARCHAR(50)  NOT NULL,
    id_area            INTEGER       NOT NULL,
    id_nbc             INTEGER       NOT NULL,
    id_ies             INTEGER       NOT NULL,
    CONSTRAINT fk_programa_area
        FOREIGN KEY (id_area)
        REFERENCES area_conocimiento (id_area),
    CONSTRAINT fk_programa_nbc
        FOREIGN KEY (id_nbc)
        REFERENCES nbc (id_nbc),
    CONSTRAINT fk_programa_institucion
        FOREIGN KEY (id_ies)
        REFERENCES institucion (id_ies)
);

--
-- Tabla "8"
-- =========================================================
-- Tabla "graduados"
-- =========================================================
CREATE TABLE graduados (
    id_graduados     SERIAL PRIMARY KEY,
    id_ies           INTEGER     NOT NULL,
    cod_snies        INTEGER     NOT NULL,
    id_sexo          SMALLINT    NOT NULL,
    cod_departamento VARCHAR(2)  NOT NULL,
    cod_municipio    VARCHAR(5)  NOT NULL,
    semestre         VARCHAR(10) NOT NULL,
    graduados        INTEGER     NOT NULL,

    CONSTRAINT fk_grad_institucion 
        FOREIGN KEY (id_ies)
        REFERENCES institucion (id_ies),

    CONSTRAINT fk_grad_programa 
        FOREIGN KEY (cod_snies)
        REFERENCES programa (cod_snies),

    CONSTRAINT fk_grad_sexo
        FOREIGN KEY (id_sexo)
        REFERENCES sexo (id_sexo),

    CONSTRAINT fk_grad_departamento 
        FOREIGN KEY (cod_departamento)
        REFERENCES departamento (cod_departamento),

    CONSTRAINT fk_grad_municipio
        FOREIGN KEY (cod_municipio)
        REFERENCES municipio (cod_municipio)
);
