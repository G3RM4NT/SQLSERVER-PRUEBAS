CREATE DATABASE RepasoDeNoche;
Use RepasoDeNoche;
GO;

CREATE TABLE Estudiantes(
id_estudiante int identity primary key,
nombre varchar(25) not null,
apellido varchar (25) not null,
carrera varchar (50)  not null,
fecha_ingreso date not null
);

CREATE TABLE Profesores(
id_profesor int identity primary key,
nombre varchar(25) not null,
especialidad varchar (25) not null,
salario int not null,
);
 CREATE TABLE Materias(
id_materia int identity primary key,
nombre_materia varchar(25) not null,
creditos varchar (25) not null,
id_profesor int not null,
Foreign key (id_profesor) references Profesores(id_profesor)
);

CREATE TABLE Inscripciones(
id_inscripcion  int identity primary key,
id_estudiante int not null,
id_materia int not null,
fecha_inscripcion date not null,
nota_final int not null
foreign key (id_estudiante) references Estudiantes(id_estudiante),
foreign key (id_materia) references Materias(id_materia)
);

INSERT INTO Profesores VALUES (
 'German',  'Matematicas','1200'
)
INSERT INTO Profesores VALUES (
 'Cesar',  'Sociales','1500'
)
INSERT INTO Profesores VALUES (
 'Bryan',  'Software','2000'
)

Select * From Profesores

INSERT INTO Estudiantes VALUES (
 'Daniela', 'Bonilla' ,'Matematicas','10/05/2022'
)

INSERT INTO Estudiantes VALUES (
 'Claudia', 'Nochez' ,'Matematicas','10/05/2023'
)
INSERT INTO Estudiantes VALUES (
 'Imanol', 'Ramirez' ,'Software','10/05/2021'
)
INSERT INTO Estudiantes VALUES (
 'Manuel', 'Gonzalez' ,'Sociales','10/05/2022'
)

select * from Estudiantes

INSERT INTO Materias (nombre_materia, creditos, id_profesor)
VALUES ('Algebra', 4, 1);

INSERT INTO Materias (nombre_materia, creditos, id_profesor)
VALUES ('Historia Universal', 3, 2);

INSERT INTO Materias (nombre_materia, creditos, id_profesor)
VALUES ('Programacion Avanzada', 5, 3);

SELECT * FROM Materias;

INSERT INTO Inscripciones (id_estudiante, id_materia, fecha_inscripcion, nota_final)
VALUES (1, 1, '2026-02-01', 85);

INSERT INTO Inscripciones (id_estudiante, id_materia, fecha_inscripcion, nota_final)
VALUES (2, 1, '2026-02-01', 70);

INSERT INTO Inscripciones (id_estudiante, id_materia, fecha_inscripcion, nota_final)
VALUES (3, 3, '2026-02-02', 95);

INSERT INTO Inscripciones (id_estudiante, id_materia, fecha_inscripcion, nota_final)
VALUES (4, 2, '2026-02-03', 55);

INSERT INTO Inscripciones (id_estudiante, id_materia, fecha_inscripcion, nota_final)
VALUES (1, 3, '2026-02-04', 88);

SELECT * FROM Inscripciones


--nombre, apellido materia profesor y nota final de estudiante
SELECT 
    e.nombre,
    e.apellido,
    m.nombre_materia,
    p.nombre AS profesor,
    i.nota_final
FROM Estudiantes e
INNER JOIN Inscripciones i 
    ON e.id_estudiante = i.id_estudiante
INNER JOIN Materias m 
    ON i.id_materia = m.id_materia
INNER JOIN Profesores p 
    ON m.id_profesor = p.id_profesor;

	--Seleccion de nombre de materia , promedio de notas e inscritos 
	SELECT 
	M.nombre_materia,
	 AVG(i.nota_final) AS promedio_notas,
	COUNT(I.id_inscripcion) AS INSCRITOS
	from Materias M
	inner join Inscripciones I
	on M.id_materia  = I.id_materia 
	group by m.nombre_materia;

	--El profesor que tiene MÁS estudiantes inscritos en total.
SELECT 
    p.nombre,
    COUNT(i.id_inscripcion) AS total_estudiantes
FROM Profesores p
INNER JOIN Materias m
    ON p.id_profesor = m.id_profesor
INNER JOIN Inscripciones i
    ON m.id_materia = i.id_materia
GROUP BY p.nombre
ORDER BY total_estudiantes DESC;

Select top 3 * from Inscripciones ORDER BY id_materia ASC