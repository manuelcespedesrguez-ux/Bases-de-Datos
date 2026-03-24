CREATE TABLE students (

    id SERIAL PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    age INT,

    city VARCHAR(100)

);



CREATE TABLE courses (

    id SERIAL PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    hours INT

);



CREATE TABLE enrollments (

    student_id INT,

    course_id INT,

    grade DECIMAL(4,2),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES students(id),

    FOREIGN KEY (course_id) REFERENCES courses(id)

);



INSERT INTO students (name, age, city) VALUES

('Ana', 20, 'Vigo'),

('Juan', 22, 'Pontevedra'),

('María', 19, 'Vigo'),

('Carlos', 23, 'Ourense'),

('Roberto', 30, 'Ourense'),

('Antia', 30, 'Coruña');





INSERT INTO courses (name, hours) VALUES

('Bases de Datos', 120),

('Programación', 200),

('Sistemas', 150),

('Latin', 50);





INSERT INTO enrollments (student_id, course_id, grade) VALUES

(1, 1, 8.5),

(1, 2, 7.0),

(2, 1, 6.0),

(3, 2, 9.0),

(4, 3, 5.5);





-- Nombre de los alumnos de coruña

select students.name from students where city = 'Coruña';



-- Alumnos (nombre) matriculados en Sistemas o programación

select s.name, c.name from students s

join enrollments e on e.student_id = s.id

join courses c on e.course_id = c.id

where c.name in ('Sistemas', 'Programación');



-- Alumnos (nombre) matriculados en Sistemas y programación

select distinct s.name, count(s.name) from students s

join enrollments e on e.student_id = s.id

join courses c on e.course_id = c.id

where c.name in ('Bases de Datos', 'Programación')

group by s.id, s.name

having count(distinct c.name) = 2;



-- Nombre de los cursos de más de 100 horas

select c.name from courses c

where hours > 100;



-- INTENTA HACER ESTAS CONSULTAS USANDO SUBCONSULTAS



-- Alumnos mayores que la media de edad

select name, age from students

where age > (select avg(age) as age_average from students);



-- Cursos con más horas que el curso 'Sistemas'

select c.name, c.hours from courses c

where hours > (select hours from courses where name = 'Sistemas');



-- Alumnos matriculados en algún curso

select name from students

where id in (select student_id from enrollments);



-- version con join

select distinct s.name from students s

join enrollments e on s.id = e.student_id;



-- Alumnos NO matriculados en ningún curso

select name from students

where id not in (select student_id from enrollments);



-- version con join

select distinct s.name from students s

left join enrollments e on s.id = e.student_id

where e.student_id is null;



-- Alumnos con nota mayor que la media

select s.name, e.grade from students s 

join enrollments e on e.student_id = s.id

where e.grade > (select avg(grade) from enrollments);



select name from students s 

where id in (select student_id from enrollments

where grade > (select avg(grade) from enrollments));



-- Cursos donde hay algún aprobado

select distinct name from courses

where id in (select course_id from enrollments where grade >= 5);



-- version con join

select distinct c.name from courses c

join enrollments e on e.course_id = c.id

where grade >= 5;



-- Alumnos de la ciudad con más alumnos

select max(city), count(city) from students group by city order by count(city) desc;



-- Mostrar la nota media global en cada fila



-- Nota media de CADA alumno (correlacionado)



-- Número de cursos de cada alumno



-- Nota máxima de cada alumno



-- Nombre del curso donde el alumno sacó su mejor nota









select name, city from students where lower(city) = lower('vigo');

select name, city from students where city ilike 'vigo';



create extension if not exists unaccent;

select name, city from students where unaccent(name) ilike unaccent('maria');





CREATE TABLE empleado (

    id serial PRIMARY KEY,

    nombre VARCHAR(100) NOT NULL,

    apellido VARCHAR(100) NOT NULL,

    salario DECIMAL(10,2) NOT NULL CHECK (salario >= 0),

    departamento VARCHAR(100) NOT NULL,

    fecha_contratacion DATE NOT NULL,

    correo VARCHAR(150) UNIQUE NOT NULL,

    telefono VARCHAR(20),

    direccion TEXT,

    hijos INT

);



INSERT INTO empleado (nombre, apellido, salario, departamento, fecha_contratacion, correo, telefono, direccion, hijos) VALUES

('Juan', 'Pérez', 2500.00, 'IT', '2020-05-15', 'juan.perez@email.com', '123456789', 'Calle 123, Ciudad A', 2),

('María', 'González', 3200.00, 'Recursos Humanos', '2018-09-10', 'maria.gonzalez@email.com', '987654321', 'Avenida 45, Ciudad B', 2),

('Carlos', 'Rodríguez', 2800.00, 'Marketing', '2019-07-21', 'carlos.rodriguez@email.com', '456789123', 'Calle 10, Ciudad C', 0),

('Ana', 'López', 3100.00, 'Ventas', '2017-03-05', 'ana.lopez@email.com', '159753486', 'Avenida 89, Ciudad D', 1),

('Luis', 'Fernández', 2700.00, 'IT', '2021-11-12', 'luis.fernandez@email.com', '753951258', 'Calle 77, Ciudad E', 1),

('Sofía', 'Martínez', 3300.00, 'Finanzas', '2016-02-20', 'sofia.martinez@email.com', '852741963', 'Calle 15, Ciudad F', 1),

('David', 'Ramírez', 2900.00, 'Marketing', '2019-10-30', 'david.ramirez@email.com', '369258147', 'Avenida 12, Ciudad G', 1),

('Laura', 'Hernández', 3400.00, 'Recursos Humanos', '2015-06-18', 'laura.hernandez@email.com', '741852963', 'Calle 98, Ciudad H', 0),

('Pedro', 'Torres', 2600.00, 'IT', '2022-01-25', 'pedro.torres@email.com', '258369147', 'Avenida 23, Ciudad I', 3),

('Elena', 'Díaz', 3150.00, 'Ventas', '2018-04-14', 'elena.diaz@email.com', '159357486', 'Calle 36, Ciudad J', 9);





-- funciones



select count(*) from empleado;

select count(departamento) from empleado;

select count(distinct departamento) from empleado;



select salario from empleado;

select sum(salario) from empleado;

select coalesce(sum(salario), 0) from empleado; --en el caso de haber un valor NULL en el sumatorio

select departamento, sum(salario) from empleado group by departamento;

select avg(salario) from empleado;

select departamento, avg(salario) from empleado group by departamento;



-- Empleados que cobran por encima de la media

select nombre from empleado 

where salario > (select avg(salario) from empleado);



select nombre from empleado

where salario = (select min(salario) from empleado);



select nombre from empleado

where salario = (select max(salario) from empleado);



select string_agg(correo, ', ') from empleado; --group_concat en mysql



--stddev variance







select contact(nombre, ' ', apellido) from empleado;

select nombre || ' ' || apellido as nombre_completo from empleado;



select nombre, length(nombre) from empleado;



select upper(nombre), lower(nombre) from empleado;



select substring(telefono, 1, 3) from empleado;



select trim('  Ho          la      ') from empleado;

select rtrim('  Ho          la      ') from empleado;

select ltrim('  Ho          la      ') from empleado;



select replace(correo, '@', '#') from empleado;



select left(correo, 3) from empleado;

select correo, left(correo, position('@' in correo)-1) from empleado;



select substring(correo, position('@' in correo)+1, length(correo)) from empleado;



select cast(salario as integer) from empleado;



select round(salario) from empleado;

select ceil(salario) from empleado;

select floor(salario) from empleado;

select trunc(salario) from empleado; --truncate en mysql

select abs(salario) from empleado;




INSERT INTO students (name, age, city) VALUES

('Ana', 20, 'Vigo'),

('Juan', 22, 'Pontevedra'),

('María', 19, 'Vigo'),

('Carlos', 23, 'Ourense'),

('Roberto', 30, 'Ourense'),

('Antia', 30, 'Coruña');





INSERT INTO courses (name, hours) VALUES

('Bases de Datos', 120),

('Programación', 200),

('Sistemas', 150),

('Latin', 50);





INSERT INTO enrollments (student_id, course_id, grade) VALUES

(1, 1, 8.5),

(2, 2, 7.0),

(2, 1, 6.0),

(3, 1, 9.0),

(4, 2, 5.5);





 -- Nombre de los alumnos de coruña

 seleccionar estudiantes. nombre de estudiantes donde ciudad = 'Coruña' ;



 -- Alumnos (nombre) matriculados en Sistemas o programación

 Seleccione s. nombre , c. nombre de los estudiantes s

 unirse a las inscripciones e en e.student_id = s.id

 unirse a los cursos c en e.course_id = c.id

 donde c. nombre en ( 'Sistemas' , 'Programación' ) ;



 -- Alumnos (nombre) matriculados en Sistemas y programación

 seleccionar nombre s distinto , contar ( nombre s) de los estudiantes s

 unirse a las inscripciones e en e.student_id = s.id

 unirse a los cursos c en e.course_id = c.id

 donde c. nombre en ( 'Bases de Datos' , 'Programación' )

 agrupar por s.id , s. nombre

 teniendo count ( distinto c. nombre ) = 2 ;



 -- Nombre de los cursos de más de 100 horas

 seleccione c. nombre de los cursos c

 donde horas > 100 ;



 -- INTENTA HACER ESTAS CONSULTAS USANDO SUBCONSULTAS



 -- Alumnos mayores que la media de edad

 Seleccione nombre , edad de los estudiantes

 donde edad > ( seleccione avg ( edad ) como age_average de estudiantes) ;



 -- Cursos con más horas que el curso 'Sistemas'

 seleccione c. nombre , c. horas de los cursos c

 donde horas > ( seleccione horas de cursos donde nombre = 'Sistemas' ) ;



 -- Alumnos matriculados en algún curso

 Seleccione el nombre de los estudiantes

 donde id en ( seleccione student_id de inscripciones) ;



 -- versión con unirse

 Seleccione un nombre s distinto del de los estudiantes

 unirse a las inscripciones e en s.id = e.student_id ;



 -- Alumnos NO matriculados en ningún curso

 Seleccione el nombre de los estudiantes

 donde id no está en ( seleccione student_id de inscripciones) ;



 -- versión con unirse

 Seleccione un nombre s distinto del de los estudiantes

 izquierda unirse inscripciones e en s.id = e.student_id

 donde e.student_id es nulo ;



 -- Alumnos con nota mayor que la media

 Seleccione el nombre de s., la calificación de e. de los estudiantes s

 unirse a las inscripciones e en e.student_id = s.id

 donde e.grade > ( seleccione avg (calificación) de las inscripciones) ;



 Seleccione el nombre de los estudiantes

 donde id en ( seleccione student_id de inscripciones

 donde grado > ( seleccione promedio (grado) de las inscripciones)) ;



 -- Cursos donde hay algún aprobado

 Seleccione un nombre distinto de los cursos

 donde id en ( seleccione course_id de inscripciones donde calificación >= 5 ) ;



 -- versión con unirse

 seleccionar c. nombre distinto de los cursos c

 unirse a las inscripciones e en e.course_id = c.id

 donde grado >= 5 ;



 -- Alumnos de la ciudad con más alumnos

 seleccionar max (ciudad), count (ciudad) del grupo de estudiantes por ciudad ordenar por count (ciudad) desc ;



 -- Mostrar la nota media global en cada fila



 -- Nota media de CADA alumno (correlacionado)



 -- Número de cursos de cada alumno



 -- Nota máxima de cada alumno



 -- Nombre del curso donde el alumno sacó su mejor nota 









 seleccionar nombre , ciudad de estudiantes donde menor (ciudad) = menor ( 'vigo' ) ;

 seleccionar nombre , ciudad de estudiantes donde ciudad me gusta 'vigo' ;



 crear extensión si no existe unaccent ;

 seleccionar nombre , ciudad de estudiantes donde sin acento ( nombre ) me gusta sin acento ( 'maria' ) ;





CREATE TABLE empleado (
    id serial PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL CHECK (salario >= 0),
    departamento VARCHAR(100) NOT NULL,
    fecha_contratacion DATE NOT NULL,
    correo VARCHAR(150) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    direccion TEXT,
    hijos INT
);

INSERT INTO empleado (nombre, apellido, salario, departamento, fecha_contratacion, correo, telefono, direccion, hijos) VALUES
('Juan', 'Pérez', 2500.00, 'IT', '2020-05-15', 'juan.perez3@email.com', '123456789', 'Calle 123, Ciudad A', 2),
('María', 'González', 3200.00, 'Recursos Humanos', '2018-09-10', 'maria4.gonzalez@email.com', '987654321', 'Avenida 45, Ciudad B', 2),
('Carlos', 'Rodríguez', 2800.00, 'Marketing', '2019-07-21', 'carlos5.rodriguez@email.com', '456789123', 'Calle 10, Ciudad C', 0),
('Ana', 'López', 3100.00, 'Ventas', '2017-03-05', 'ana.lop5ez@email.com', '159753486', 'Avenida 89, Ciudad D', 1),
('Luis', 'Fernández', 2700.00, 'IT', '2021-11-12', 'luis.fer5nandez@email.com', '753951258', 'Calle 77, Ciudad E', 1),
('Sofía', 'Martínez', 3300.00, 'Finanzas', '2016-02-20', 'so4fia.martinez@email.com', '852741963', 'Calle 15, Ciudad F', 1),
('David', 'Ramírez', 2900.00, 'Marketing', '2019-10-30', 'dav4id.ramirez@email.com', '369258147', 'Avenida 12, Ciudad G', 1),
('Laura', 'Hernández', 3400.00, 'Recursos Humanos', '2015-06-18', 'laur4a.hernandez@email.com', '741852963', 'Calle 98, Ciudad H', 0),
('Pedro', 'Torres', 2600.00, 'IT', '2022-01-25', 'pedro.tor4res@email.com', '258369147', 'Avenida 23, Ciudad I', 3),
('Elena', 'Díaz', 3150.00, 'Ventas', '2018-04-14', 'elena.dia4z@email.com', '159357486', 'Calle 36, Ciudad J', 9);





 -- funciones



 seleccionar recuento (*) de empleado ;

 seleccione recuento (departamento) de empleado ;

 seleccione recuento ( distinto departamento) de empleado ;



 seleccione salario de empleado ;

 seleccione suma (salario) de empleado ;

 select coalesce ( sum (salario), 0 ) de empleado ; --en el caso de haber un valor NULL en el sumatorio

 seleccione departamento, suma (salario) del grupo de empleados por departamento ;

 seleccione promedio (salario) de empleado ;

 seleccione departamento , promedio ( salario ) del grupo de empleados por departamento ;



 -- Empleados que cobran por encima de la media

 Seleccione el nombre del empleado

 donde salario > ( seleccione promedio ( salario ) de empleado ) ;



 Seleccione el nombre del empleado

 donde salario = ( select min ( salario ) from empleado ) ;



 Seleccione el nombre del empleado

 donde salario = ( select max ( salario ) from empleado ) ;



 select string_agg ( correo , ', ' ) from empleado ; --group_concat en mysql



 --stddev varianza 







 seleccione contacto ( nombre , '' , apellido ) de empleado ;

 seleccione nombre || ' ' || apellido como nombre_completo de empleado ;



 seleccione nombre , longitud ( nombre ) de empleado ;



 seleccione superior ( nombre ), inferior ( nombre ) de empleado ;



 seleccione subcadena ( teléfono , 1 , 3 ) de empleado ;



 seleccione trim ( 'Ho la' ) de empleado ;

 seleccione rtrim ( 'Ho la' ) de empleado ;

 seleccione ltrim ( 'Ho la' ) de empleado ;



 seleccione reemplazar ( correo , '@' , '#' ) de empleado ;



 seleccione izquierda ( correo , 3 ) de empleado ;

 seleccione correo , izquierda ( correo , posición ( '@' en correo )- 1 ) de empleado ;



 seleccione subcadena ( correo , posición ( '@' en correo )+ 1 , longitud ( correo )) de empleado ;



 select cast ( salario as integer ) de empleado ;



 seleccione ronda ( salario ) de empleado ;

 seleccione techo ( salario ) de empleado ;

 seleccione piso ( salario ) de empleado ;

 seleccione trunc ( salario ) de empleado ; --truncar en mysql

 seleccione abs ( salario ) de empleado ;