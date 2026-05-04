CREATE DATABASE PruebaX;
USE PruebaX

CREATE TABLE Estudiante (
idEstudiante INT PRIMARY KEY IDENTITY (1, 1),
nombre VARCHAR (50) NOT NULL,
apellido VARCHAR (50) NOT NULL,
)
GO

CREATE TABLE Profesor(
idProfesor INT PRIMARY KEY IDENTITY (1, 1),
nombre VARCHAR (50) NOT NULL,
apellido VARCHAR (50) NOT NULL,
idEstudiante INT
FOREIGN KEY (idEstudiante) REFERENCES Estudiante(idEstudiante)
)
GO

INSERT INTO Estudiante
VALUES ('Marcos', 'Lagos')
GO

INSERT INTO Profesor
VALUES ('Carlos', 'Abea', 1)
GO

SELECT * FROM Profesor

--Login y Usuario
CREATE LOGIN Jose
WITH PASSWORD = '2006'

CREATE USER Jose
FOR LOGIN Jose

CREATE ROLE Jose_insertar_datos
SELECT * FROM Estudiante



SELECT * FROM Profesor