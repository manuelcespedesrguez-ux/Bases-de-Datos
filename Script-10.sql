create database matriculas_alumnos;


CREATE TABLE alumnos (
  id INT PRIMARY KEY,
  nombre VARCHAR(50)
);

CREATE TABLE matriculas (
  id INT PRIMARY KEY,
  alumno_id INT NULL,
  curso VARCHAR(50),
  FOREIGN KEY (alumno_id) REFERENCES alumnos(id)
);


INSERT INTO alumnos VALUES
(1, 'Ana'),
(2, 'Luis'),
(3, 'Marta'),
(4, 'Pedro');


INSERT INTO matriculas VALUES
(1, 1, 'Java'),
(2, 1, 'Bases de Datos'),
(3, 2, 'Python'),
(4, NULL, 'Docker');


-- Muestra el nombre del alumno y el curso solo deben aparecer alumnos que tengan matrícula.
select nombre, curso
from alumnos  
inner join matriculas on alumnos.id = matriculas.alumno_id; 

-- Otra forma 
select a.nombre, m.curso 
from alumnos a
inner join matriculas m on a.id = m.alumno_id;

-- Muestra todos los alumnos, estén o no matriculados. Los alumnos sin matrícula deben aparecer con NULL.
select a.nombre, m.curso
from alumnos a 
left join matriculas m on a.id = m.alumno_id;

-- Muestra todas las matrículas, tengan o no alumno asignado.
select m.curso, a.nombre
from alumnos a 
right join matriculas m on a.id = m.alumno_id;

-- Muestra todos los alumnos y todas las matrículas, coincidan o no.
select curso, a.nombre
from alumnos a 
cross join matriculas;

-- Simulamos en mysql un full join usando UNION
select a.nombre, m.curso
from alumnos a 
left join matriculas m on a.id = m.alumno_id
UNION
select m.curso, a.nombre
from alumnos a 
right join matriculas m on a.id = m.alumno_id;

-- Muestra el nombre de los alumnos matriculados en Java.
select a.nombre, m.curso
from alumnos a 
right join matriculas m on a.id = m.alumno_id
where m.curso = 'Java';

-- Muestra solo los alumnos que NO están matriculados.
select a.nombre, m.curso
from matriculas m 
right join alumnos a on a.id = m.alumno_id 
where m.curso is null;

-- Muestra el número de matrículas por alumno, los alumnos sin matrícula deben aparecer con 0.
select a.nombre, count(a.id) as tota_matriculas
from alumnos a 
join matriculas m on a.id = m.alumno_id 
group by a.nombre;