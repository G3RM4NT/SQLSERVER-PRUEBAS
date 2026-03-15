CREATE DATABASE EmpleosElsalvador;
GO

USE EmpleosElsalvador;
GO

CREATE TABLE Empresas(
    id_empresa INT PRIMARY KEY,
    nombre_empresa VARCHAR(50),
    ciudad VARCHAR(50)
);

CREATE TABLE Puestos(
    id_puesto INT PRIMARY KEY,
    nombre_puesto VARCHAR(50),
    salario INT
);

CREATE TABLE Empleados(
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(50),
    edad INT,
    id_empresa INT,
    id_puesto INT,

    FOREIGN KEY (id_empresa) REFERENCES Empresas(id_empresa),
    FOREIGN KEY (id_puesto) REFERENCES Puestos(id_puesto)
);


INSERT INTO Empresas VALUES
(1,'Google','San Salvador'),
(2,'Microsoft','Santa Ana'),
(3,'Amazon','San Miguel');

select * from Empresas


INSERT INTO Puestos VALUES
(1,'Programador',900),
(2,'Diseñador',700),
(3,'Administrador',800);
 
 select * from Puestos


INSERT INTO Empleados VALUES
(1,'Carlos',25,1,1),
(2,'Ana',30,2,2),
(3,'Luis',28,1,3),
(4,'Maria',22,3,1),
(5,'Jose',35,2,3);

select * from Empleados


--seleccionar nombre empresa y nombre empleado de cada empresa

SELECT empr.nombre_empresa 'Nombre_Empresa' ,emp.nombre 'Nombre_Empleado'
FROM Empresas empr
INNER JOIN Empleados emp
on empr.id_empresa = emp.id_empresa

--seleccionar nombre empleado, nombre empresa y nombre puesto

select emp.nombre 'Nombre_empleado' , empr.nombre_empresa 'Nombre_Empresa', pues.nombre_puesto 'Nombre_puesto'
FROM Empleados emp
INNER JOIN Empresas empr 
ON emp.id_empresa = empr.id_empresa
INNER JOIN Puestos pues 
ON emp.id_puesto = pues.id_puesto

--Nombre empresa y cantidad de empleados

select empr.nombre_empresa 'Nombre_Empresa' , COUNT(emp.id_empleado) AS 'Total_empleados'
FROM Empresas empr 
INNER JOIN Empleados emp
on empr.id_empresa = emp.id_empresa
group by empr.nombre_empresa

--SELECCIONAR EMPRESAS QUE TENGAS MAS DE 1 EMPLEADO.
select empr.nombre_empresa 'Nombre_Empresa' , COUNT(emp.id_empleado) AS 'Total_empleados'
FROM Empresas empr 
INNER JOIN Empleados emp
on empr.id_empresa = emp.id_empresa
group by empr.nombre_empresa
HAVING COUNT (emp.id_empleado) >1

--Seleccionar nombre de la empresa y salario promedio de empleados 
SELECT empr.nombre_empresa 'Nombre_empresa', AVG(pues.salario) as 'Promedio_salarios'
FROM Empresas empr
inner join Empleados  emp
on empr.id_empresa = emp.id_empresa
inner join Puestos pues 
on emp.id_puesto = pues.id_puesto
group by empr.nombre_empresa

--seleccionar empleado, empresa y salario pero mostrar solo 3 empleados con mayor salario

select top 3
empr.nombre_empresa 'Nombre_empresa' , emp.nombre 'Nombre_empleado', pues.salario  'Salario'
from Empresas empr 
inner join Empleados  emp
on empr.id_empresa = emp.id_empresa
inner join Puestos pues
on emp.id_puesto = pues.id_puesto
order by pues.salario DESC;


--practica left join
SELECT empr.nombre_empresa,
       emp.nombre
FROM Empresas empr
LEFT JOIN Empleados emp
ON empr.id_empresa = emp.id_empresa;

-- si hubiera emnpresa sin empleados apareceria null
 



 SELECT empr.nombre_empresa 'Nombre_empresa', COUNT(emp.id_empleado) as 'Total_empleados'
 FROM Empresas empr
 LEFT JOIN Empleados emp
 on empr.id_empresa = emp.id_empresa
 group by empr.nombre_empresa