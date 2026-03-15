CREATE DATABASE LabReportes;
GO

USE LabReportes;
GO

CREATE TABLE Clientes(
    IdCliente INT IDENTITY PRIMARY KEY,
    Nombre VARCHAR(100),
    Ciudad VARCHAR(100)
);


CREATE TABLE Empleados(
    IdEmpleado INT IDENTITY PRIMARY KEY,
    Nombre VARCHAR(100),
    Cargo VARCHAR(50)
);

CREATE TABLE Productos(
    IdProducto INT IDENTITY PRIMARY KEY,
    NombreProducto VARCHAR(100),
    Precio DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Ventas(
    IdVenta INT IDENTITY PRIMARY KEY,
    Fecha DATE,
    IdCliente INT,
    IdEmpleado INT,
    Total DECIMAL(10,2),

    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
    FOREIGN KEY (IdEmpleado) REFERENCES Empleados(IdEmpleado)
);

CREATE TABLE DetalleVenta(
    IdDetalle INT IDENTITY PRIMARY KEY,
    IdVenta INT,
    IdProducto INT,
    Cantidad INT,
    Subtotal DECIMAL(10,2),

    FOREIGN KEY (IdVenta) REFERENCES Ventas(IdVenta),
    FOREIGN KEY (IdProducto) REFERENCES Productos(IdProducto)
);

CREATE TABLE AuditoriaStock(
    IdAuditoria INT IDENTITY PRIMARY KEY,
    IdProducto INT,
    StockAnterior INT,
    StockNuevo INT,
    FechaCambio DATETIME DEFAULT GETDATE()
);

INSERT INTO Clientes VALUES
('Juan Perez','San Salvador'),
('Maria Lopez','Santa Ana'),
('Carlos Ruiz','San Miguel');

INSERT INTO Empleados VALUES
('Ana Martinez','Vendedor'),
('Luis Garcia','Vendedor');

INSERT INTO Productos VALUES
('Laptop',900,10),
('Mouse',25,50),
('Teclado',40,30);

INSERT INTO Ventas VALUES
('2026-02-01',1,1,950),
('2026-02-02',2,2,65);


INSERT INTO DetalleVenta VALUES
(1,1,1,900),
(1,2,2,50),
(2,2,1,25),
(2,3,1,40);


SELECT C.Nombre, SUM(V.Total) TotalComprado
FROM Ventas V
JOIN Clientes C ON V.IdCliente = C.IdCliente
GROUP BY C.Nombre;


SELECT P.NombreProducto, SUM(D.Cantidad) TotalVendido
FROM DetalleVenta D
JOIN Productos P ON D.IdProducto = P.IdProducto
GROUP BY P.NombreProducto;


CREATE TRIGGER trg_AuditoriaStock
ON Productos
AFTER UPDATE
AS
BEGIN
INSERT INTO AuditoriaStock(IdProducto,StockAnterior,StockNuevo)
SELECT 
d.IdProducto,
d.Stock,
i.Stock
FROM deleted d
JOIN inserted i ON d.IdProducto = i.IdProducto;
END;

CREATE TRIGGER trg_DescontarStock
ON DetalleVenta
AFTER INSERT
AS
BEGIN
UPDATE P
SET P.Stock = P.Stock - I.Cantidad
FROM Productos P
JOIN inserted I ON P.IdProducto = I.IdProducto;
END;


SELECT 
V.Fecha,
C.Nombre AS Cliente,
E.Nombre AS Empleado,
V.Total
FROM Ventas V
JOIN Clientes C ON V.IdCliente = C.IdCliente
JOIN Empleados E ON V.IdEmpleado = E.IdEmpleado;


SELECT * FROM Productos WHERE Stock < 20;



SELECT E.Nombre,
SUM(V.Total) AS TotalVendido 
FROM Ventas V 
JOIN Empleados E ON V.IdEmpleado = E.IdEmpleado
GROUP BY E.Nombre;

SELECT * FROM Productos WHERE Precio > 100;

SELECT V.Fecha,
C.Nombre AS Cliente,
V.Total
FROM Ventas V
JOIN Clientes C ON V.IdCliente = C.IdCliente;


SELECT 
C.Nombre,
SUM(V.Total) AS TotalComprado
FROM Ventas V
JOIN Clientes C ON V.IdCliente = C.IdCliente
GROUP BY C.Nombre;
