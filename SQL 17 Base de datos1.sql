CREATE DATABASE IF NOT EXISTS clinica_veterinaria_3fn;
USE clinica_veterinaria_3fn;

CREATE TABLE Tutor (
    id_DNI VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    telefono VARCHAR(40)
);

CREATE TABLE Mascota (
    id_Hiatoria_clinica VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    especie VARCHAR(60) NOT NULL,
    raza VARCHAR(80),
    sexo VARCHAR(30) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    id_DNI VARCHAR(20) NOT NULL,
    CONSTRAINT fk_mascota_tutor
        FOREIGN KEY (id_DNI) REFERENCES Tutor(id_DNI)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Veterinario (
    id_matricula_profesional VARCHAR(40) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    telefono VARCHAR(40),
    especialidad_clinica VARCHAR(100)
);

CREATE TABLE Consulta_Veterinaria (
    id_Consulta VARCHAR(30) PRIMARY KEY,
    fecha DATE NOT NULL,
    motivo_consulta VARCHAR(180) NOT NULL,
    peso_actual DECIMAL(6, 2) NOT NULL,
    temperatura DECIMAL(4, 2) NOT NULL,
    diagnostico VARCHAR(220),
    id_matricula_profesional VARCHAR(40) NOT NULL,
    id_Hiatoria_clinica VARCHAR(30) NOT NULL,
    CONSTRAINT fk_consulta_veterinario
        FOREIGN KEY (id_matricula_profesional) REFERENCES Veterinario(id_matricula_profesional)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_consulta_mascota
        FOREIGN KEY (id_Hiatoria_clinica) REFERENCES Mascota(id_Hiatoria_clinica)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Vacuna (
    id_Codigo_vacuna VARCHAR(30) PRIMARY KEY,
    nombre_comercial VARCHAR(100) NOT NULL,
    laboratorio VARCHAR(100) NOT NULL,
    numero_de_lote VARCHAR(50) NOT NULL,
    descripcion VARCHAR(180)
);

CREATE TABLE Aplicacion_de_vacuna (
    Id_aplicación VARCHAR(30) PRIMARY KEY,
    fecha_de_aplicación DATE NOT NULL,
    horario TIME NOT NULL,
    id_Hiatoria_clinica VARCHAR(30) NOT NULL,
    id_Codigo_vacuna VARCHAR(30) NOT NULL,
    CONSTRAINT fk_aplicacion_mascota
        FOREIGN KEY (id_Hiatoria_clinica) REFERENCES Mascota(id_Hiatoria_clinica)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_aplicacion_vacuna
        FOREIGN KEY (id_Codigo_vacuna) REFERENCES Vacuna(id_Codigo_vacuna)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Tutor (id_DNI, nombre, apellido, direccion, telefono) VALUES
    ('35111222', 'Valeria', 'Lopez', 'San Martin 410', '261-4401122'),
    ('38444555', 'Diego', 'Fernandez', 'Belgrano 920', '261-4403344');

INSERT INTO Mascota (id_Hiatoria_clinica, nombre, especie, raza, sexo, fecha_nacimiento, id_DNI) VALUES
    ('HC-001', 'Thor', 'Canino', 'Golden Retriever', 'Macho', '2022-05-14', '35111222'),
    ('HC-002', 'Mora', 'Felino', 'Comun Europeo', 'Hembra', '2024-02-20', '38444555');

INSERT INTO Veterinario (id_matricula_profesional, nombre, apellido, telefono, especialidad_clinica) VALUES
    ('MP-1024', 'Luciano', 'Rojas', '261-5509988', 'Clinica Medica'),
    ('MP-2048', 'Camila', 'Sosa', '261-5507766', 'Inmunologia y Cirugia');

INSERT INTO Consulta_Veterinaria (id_Consulta, fecha, motivo_consulta, peso_actual, temperatura, diagnostico, id_matricula_profesional, id_Hiatoria_clinica) VALUES
    ('CNS-10', '2026-11-28', 'Control general y decaimiento', 31.50, 38.80, 'Leve deshidratacion', 'MP-1024', 'HC-001'),
    ('CNS-11', '2026-12-01', 'Revision anual', 4.20, 38.40, 'Buen estado general', 'MP-2048', 'HC-002');

INSERT INTO Vacuna (id_Codigo_vacuna, nombre_comercial, laboratorio, numero_de_lote, descripcion) VALUES
    ('VAC-A1', 'Antirrabica Plus', 'BioVet', 'LOT-2026-09', 'Inmunizacion antirrabica anual'),
    ('VAC-B2', 'Triple Felina', 'VetLab', 'LOT-2026-14', 'Proteccion viral felina');

INSERT INTO Aplicacion_de_vacuna (Id_aplicación, fecha_de_aplicación, horario, id_Hiatoria_clinica, id_Codigo_vacuna) VALUES
    ('APL-01', '2026-11-28', '10:30:00', 'HC-001', 'VAC-A1'),
    ('APL-02', '2026-12-01', '16:15:00', 'HC-002', 'VAC-B2');

SELECT * FROM Mascota;

SELECT
    id_Consulta AS consulta,
    fecha AS fecha_atencion,
    motivo_consulta AS motivo,
    diagnostico
FROM Consulta_Veterinaria;

SELECT DISTINCT especie
FROM Mascota;

SELECT id_Hiatoria_clinica, nombre, especie, raza, fecha_nacimiento
FROM Mascota
WHERE especie = 'Canino' AND fecha_nacimiento >= '2020-01-01';

SELECT id_matricula_profesional, nombre, apellido, especialidad_clinica
FROM Veterinario
WHERE especialidad_clinica LIKE '%Clinica%';

SELECT id_Consulta, id_Hiatoria_clinica, diagnostico
FROM Consulta_Veterinaria
WHERE diagnostico IS NOT NULL;

SELECT id_Hiatoria_clinica, nombre, fecha_nacimiento
FROM Mascota
ORDER BY fecha_nacimiento DESC, nombre ASC;

SELECT Id_aplicación, fecha_de_aplicación, horario
FROM Aplicacion_de_vacuna
ORDER BY fecha_de_aplicación DESC, horario DESC;

UPDATE Consulta_Veterinaria
SET peso_actual = 32.00, diagnostico = 'Recuperado favorablemente'
WHERE id_Consulta = 'CNS-10';

UPDATE Mascota
SET raza = 'Mestizo'
WHERE id_Hiatoria_clinica = 'HC-002';

DELETE FROM Aplicacion_de_vacuna
WHERE Id_aplicación = 'APL-02';