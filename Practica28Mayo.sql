/*Crear una base de datos llamada UniversidadBD la cual maneja dos modulos
academico y seguridad

Modulo Acdamico: Carrera y Estudiante.

Modulo Seguridad: Cargo y Usuario.
*/

USE master
GO

IF EXISTS(SELECT * FROM sys.databases WHERE name = 'UniversidadBD1')
BEGIN
	DROP DATABASE UniversidadBD1
END
GO

CREATE DATABASE UniversidadBD1
GO

USE UniversidadBD1
GO

-- Schema: contenedor lógico para organizar objetos

CREATE SCHEMA Academico
GO

CREATE SCHEMA Seguridad
GO

--TABLA: Academico.Carrera

CREATE TABLE Academico.Carrera(
	idCarrera INT IDENTITY(1,1),
	nombreCarrera NVARCHAR(100) NOT NULL,
	precio DECIMAL(10,2) NOT NULL,
	created_at DATETIME DEFAULT GETDATE(),
	updated_at DATETIME NULL,
	deleted_at DATETIME NULL,

	CONSTRAINT PK_Carrera PRIMARY KEY(idCarrera),

	CONSTRAINT CK_Carrera_Precio
	CHECK(precio > 0),

	CONSTRAINT CK_Carrera_UpdatedAt
	CHECK(
		updated_at IS NULL
		OR updated_at >= created_at
	),

	CONSTRAINT CK_Carrera_DeletedAt
	CHECK(
		deleted_at IS NULL
		OR deleted_at >= created_at
	)
)
GO

--TABLA: Academico.Estudiante

CREATE TABLE Academico.Estudiante(
	idEstudiante INT IDENTITY(1,1),
	cif VARCHAR(8) NOT NULL,
	nombreEstudiante NVARCHAR(60) NOT NULL,
	apellido NVARCHAR(60) NOT NULL,
	fechaNac DATETIME NOT NULL,
	emailEstudiante NVARCHAR(120) NOT NULL,
	idCarrera INT NOT NULL,

	CONSTRAINT PK_Estudiante
	PRIMARY KEY(idEstudiante),

	CONSTRAINT UQ_Estudiante_CIF
	UNIQUE(cif),

	CONSTRAINT UQ_Estudiante_Email
	UNIQUE(emailEstudiante),

	CONSTRAINT CK_Estudiante_CIF
	CHECK(LEN(cif)=8),

	CONSTRAINT CK_Estudiante_Email
	CHECK(emailEstudiante LIKE '%@%.%'),

	CONSTRAINT CK_Estudiante_FechaNac
	CHECK(fechaNac < GETDATE()),

	CONSTRAINT FK_Estudiante_Carrera
	FOREIGN KEY(idCarrera)
	REFERENCES Academico.Carrera(idCarrera)
)
GO

--TABLA: Seguridad.Cargo

CREATE TABLE Seguridad.Cargo(
	idCargo INT IDENTITY(1,1),
	nombreCargo NVARCHAR(60) NOT NULL,
	created_at DATETIME DEFAULT GETDATE(),
	updated_at DATETIME NULL,
	deleted_at DATETIME NULL,

	CONSTRAINT PK_Cargo
	PRIMARY KEY(idCargo),

	CONSTRAINT CK_Cargo_UpdatedAt
	CHECK(
		updated_at IS NULL
		OR updated_at >= created_at
	),

	CONSTRAINT CK_Cargo_DeletedAt
	CHECK(
		deleted_at IS NULL
		OR deleted_at >= created_at
	)
)
GO

--TABLA: Seguridad.Usuario

CREATE TABLE Seguridad.Usuario(
	idUsuario INT IDENTITY(1,1),
	cif VARCHAR(8) NOT NULL,
	nombreUsuario NVARCHAR(60) NOT NULL,
	apellidoUsuario NVARCHAR(60) NOT NULL,
	fechaNac DATETIME NOT NULL,
	clave VARBINARY(20) NOT NULL,
	emailUsuario NVARCHAR(120) NOT NULL,
	idCargo INT NOT NULL,
	created_at DATETIME DEFAULT GETDATE(),
	updated_at DATETIME NULL,
	deleted_at DATETIME NULL,

	CONSTRAINT PK_Usuario
	PRIMARY KEY(idUsuario),

	CONSTRAINT UQ_Usuario_CIF
	UNIQUE(cif),

	CONSTRAINT UQ_Usuario_Email
	UNIQUE(emailUsuario),

	CONSTRAINT CK_Usuario_CIF
	CHECK(LEN(cif)=8),

	CONSTRAINT CK_Usuario_Email
	CHECK(emailUsuario LIKE '%@%.%'),

	CONSTRAINT CK_Usuario_FechaNac
	CHECK(fechaNac < GETDATE()),

	CONSTRAINT CK_Usuario_UpdatedAt
	CHECK(
		updated_at IS NULL
		OR updated_at >= created_at
	),

	CONSTRAINT CK_Usuario_DeletedAt
	CHECK(
		deleted_at IS NULL
		OR deleted_at >= created_at
	),

	CONSTRAINT FK_Usuario_Cargo
	FOREIGN KEY(idCargo)
	REFERENCES Seguridad.Cargo(idCargo)
)
GO

--PRUEBAS

-- INSERT CORRECTO EN CARGO


INSERT INTO Seguridad.Cargo(
	nombreCargo
)
VALUES
('Administrador')
GO

-- INSERT CORRECTO EN CARRERA


INSERT INTO Academico.Carrera(
	nombreCarrera,
	precio
)
VALUES
('Ingenieria en Sistemas',2500)
GO

-- INSERT CORRECTO EN USUARIO

INSERT INTO Seguridad.Usuario(
	cif,
	nombreUsuario,
	apellidoUsuario,
	fechaNac,
	clave,
	emailUsuario,
	idCargo
)
VALUES
(
	'20260001',
	'Juan',
	'Perez',
	'2000-05-10',
	CONVERT(VARBINARY(20),'12345'),
	'juan@gmail.com',
	1
)
GO

-- INSERT CORRECTO EN ESTUDIANTE


INSERT INTO Academico.Estudiante(
	cif,
	nombreEstudiante,
	apellido,
	fechaNac,
	emailEstudiante,
	idCarrera
)
VALUES
(
	'20260002',
	'Maria',
	'Lopez',
	'2002-08-15',
	'maria@gmail.com',
	1
)
GO


-- PRUEBA DE ERROR INTENCIONAL
-- DEBE FALLAR POR CHECK DEL PRECIO


INSERT INTO Academico.Carrera(
	nombreCarrera,
	precio
)
VALUES
('Medicina',-500)
GO