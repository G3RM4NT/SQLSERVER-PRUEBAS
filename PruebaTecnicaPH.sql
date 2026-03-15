CREATE DATABASE PruebaTecnica;
GO

USE PruebaTecnica;
GO

--Creación de tablas

CREATE TABLE Clientes (
IdCliente INT IDENTITY PRIMARY KEY,
CodCliente VARCHAR(20),
NombreCli VARCHAR(100),
IdTipoCliente INT,
IdVendedor INT,
FOREIGN KEY (IdTipoCliente) REFERENCES TipoCliente (IdTipoCliente),
FOREIGN KEY (IdVendedor) REFERENCES Vendedor (IdVendedor)
);


CREATE TABLE Vendedor (
IdVendedor INT IDENTITY PRIMARY KEY,
Nombre_Vendedor VARCHAR(50),
);

CREATE TABLE TipoCliente (
IdTipoCliente INT IDENTITY PRIMARY KEY,
Nombre_TipoCli VARCHAR(50)
);

CREATE TABLE VENTAS (
IdVentas INT IDENTITY PRIMARY KEY,
IdCliente INT,
Mes INT,
Año INT,
Venta_Total FLOAT,
FOREIGN KEY (IdCliente) REFERENCES Clientes (IdCliente) 
);


--	Inserciones a las tablas 


INSERT INTO Vendedor VALUES (
 'German Gonzalez'
);


INSERT INTO Vendedor VALUES (
 'Blanca Mejia '
);

INSERT INTO Vendedor VALUES (
 'Manuel Pineda'
);

SELECT * FROM Vendedor

INSERT INTO TipoCliente (Nombre_TipoCli)
VALUES
('Mayorista'),
('Regular'),
('VIP');

SELECT * FROM TipoCliente


INSERT INTO Clientes (CodCliente, NombreCli, IdTipoCliente, IdVendedor)
VALUES

('A1', 'Ana Lopez', 1, 1),
('A2', 'Alberto Cruz', 2, 1),
('A3', 'Andrea Martinez', 3, 2),


('B1', 'Brayan Torres', 1, 2),
('B2', 'Beatriz Gomez', 2, 3),
('B3', 'Benjamin Rivera', 3, 1),


('C1', 'Carlos Hernandez', 1, 2),
('C2', 'Carmen Diaz', 2, 3),
('C3', 'Cristian Flores', 3, 1),
('C4', 'Claudia Perez', 1, 2);


SELECT  * FROM Clientes WHERE NombreCli = 'Ana Lopez' ;
  
SELECT  * FROM Clientes order by NombreCli asc ;

--Selecciona especificamente campos d euna tabla quitando el asterisco
SELECT  CodCliente, NombreCli  FROM Clientes ;



INSERT INTO VENTAS (IdCliente, Mes, Año, Venta_Total)
VALUES
(1, 1, 2014, 1500.50),
(2, 2, 2015, 2300.75),
(3, 3, 2016, 1800.20),
(4, 4, 2017, 950.00),
(5, 5, 2018, 3200.10),
(6, 6, 2019, 2750.60),
(7, 7, 2020, 4100.00),
(8, 8, 2021, 1999.99),
(9, 9, 2022, 3050.45),
(10, 10, 2023, 2875.30);


SELECT * FROM VENTAS

-- Prueba Numero 1
--Orden alfabetico de los clientes
SELECT NombreCli FROM CLIENTES ORDER BY NombreCli

-- Prueba Numero 2
--Total de ventas por vendedor y cliente
--Nombre Vendedor, Nombre Cliente, Total Venta

SELECT
ven.Nombre_Vendedor,
cli.NombreCli AS Nombre_Cliente,
SUM(ve.Venta_Total) AS Total_Venta
FROM VENTAS ve
INNER JOIN CLIENTES cli
ON cli.IdCliente = ve.IdCliente
INNER JOIN VENDEDOR ven
ON ven.IdVendedor = cli.IdVendedor
GROUP BY
ven.Nombre_Vendedor,
cli.NombreCli;

--Prueba Numero 3 
--Total de venta por tipo de cliente para el año 2014
--Tipo de Cliente, Total Venta

SELECT
tip.Nombre_TipoCli AS TipoCliente,
SUM(ve.Venta_Total) AS Venta_Total
FROM VENTAS ve
INNER JOIN CLIENTES cli
ON cli.IdCliente = ve.IdCliente
INNER JOIN TIPOCLIENTE tip
ON tip.IdTipoCliente = cli.IdTipoCliente
WHERE ve.Año = 2014
GROUP BY tip.Nombre_TipoCli;


--Mostrar clientes nombre, codigo y tipo con inner join

SELECT 
    c.CodCliente,
    c.NombreCli,
    t.Nombre_TipoCli
FROM Clientes c
INNER JOIN TipoCliente t
    ON c.IdTipoCliente = t.IdTipoCliente;

	--Mostrar nombre vendedor y cantidad d e clientes asignados

SELECT 
    v.Nombre_Vendedor,
    COUNT(C.NombreCli) AS Cantidad_Clientes
FROM Vendedor v
INNER JOIN Clientes c
    ON c.IdVendedor = v.IdVendedor
GROUP BY v.Nombre_Vendedor
ORDER BY Cantidad_Clientes DESC;

