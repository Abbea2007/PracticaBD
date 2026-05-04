--Creacion de tablas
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

--Login, Usuario y Roles
CREATE LOGIN Jose
WITH PASSWORD = '2006'

CREATE USER Jose
FOR LOGIN Jose

CREATE ROLE Jose_insertar_datos
go
GRANT INSERT on Estudiante to Jose_insertar_datos

SELECT * FROM Estudiante

--Ejemplos de backup 

SELECT * FROM Estudiante
SELECT * FROM Profesor

--Full Backup
BACKUP DATABASE PruebaX
TO DISK = 'C:\RespaldosSQL2\PruebaXFull.bak'

--Diferencial Backup
BACKUP DATABASE PruebaX
TO DISK = 'C:\RespaldosSQL2\PruebaXdIFERENCIAL.bak'
WITH Differential

--Log Backup
BACKUP LOG PruebaX
TO DISK = 'C:\RespaldosSQL2\PruebaXLog.trn';
--Aqui se hace como un cambiolin
alter DATABASE PruebaX set recovery full

USE master;
GO
ALTER DATABASE PruebaX SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO
DROP DATABASE PruebaX;

--Restaurar la DATABASE
USE master;
GO

RESTORE DATABASE PruebaX
FROM DISK = 'C:\RespaldosSQL2\PruebaXFull.bak'
WITH RECOVERY;
GO

USE master;
GO

ALTER DATABASE PruebaX SET RECOVERY FULL;
GO

BACKUP DATABASE PruebaX
TO DISK = 'C:\RespaldosSQL2\PruebaXFull.bak'
WITH INIT;
GO

BACKUP LOG PruebaX
TO DISK = 'C:\RespaldosSQL2\PruebaXLog.trn'
WITH INIT;
GO