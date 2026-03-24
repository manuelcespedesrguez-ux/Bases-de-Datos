-- Empleados cuyo salario está por encima de la media de salarios de todos los empleados

select nombre from empleado e
where e.salario > (select avg(salario) from empleado);

-- Usando la claúsula with

with salario_promedio as (
select avg(salario) as promedio from empleado
)
select nombre, salario
from empleado
where salario > (select promedio from salario_promedio);

-- Funcion agregacion case

select nombre, salario,
case 
	when salario > 3000 then 'alto'
	when salario between 2000 and 3000 then 'medio'
	else 'bajo'
end as categoria_salarial
from empleado;

-- Función agregación if

-- select nombre, salario, hijos,
-- if(hijos >= 3, 'familia numerosa', 'normal') 
-- from empleado;

-- Función de agregación coalesce

select nombre, coalesce(direccion, 'Sin casa') 
from empleado;

-- Función de agregación nullif

select name, nullif(city, 'Coruña') 
from students s;

-- Función de agregación greates / least

select name, length(city), age, greatest(length(city), age) 
from students;

-- Funciones de agregacion para trabajar con json

-- select json_extract('{"nombre": "Juan", "edad":"30"}','$.nombre') from empleado e;

select '{"nombre":"Juan", "edad":"30"}'::json -> 'nombre' from empleado; 

select datos::json ->> 'altura' from students;

select jons_build_object('nombre', 'pepe', 'edad', 50) from empleado;

select json_build_array('bailar', 'cantar', 'cocinar') from empleado;

select json_build_object(
	'nombre', 'pepe',
	'edad', 50,
	'hobies', json_build_array('bailar', 'cantar', 'cocinar')
) from empleado;

select name, datos from students 
where json_exists(datos, 'peso');



explain analyze select nombre from empleado;

describe empleado;


-- Vistas
-- Vistas (consultas)
create view empleados_rrhh as select nombre from empleado where departamento = 'Recursos Humanos';

select *from empleados_rrhh er;

-- Vistas (materializada)
create materialized view empleados_rrhh_static as  
select nombre from empleado where departamento = 'Recursos Humanos';

select * from empleados_rrhh_static;
refresh materialized view empleados_rrhh_static;


-- Ejercicio 

-- Saca los estudiantes que han sacado notas por encima de la media 
-- Esta consulta almacénala como una vista normal

create view superiores_media as
select s.name, e.grade 
from students s
join enrollments e on s.id = e.student_id
where grade > (select avg(grade) from enrollments e);

select * from superiores_media;

-- version con width

create view superiores_media2 as 
with media as (select avg(grade) as promedio from enrollments)
select s.name, e.grade
from students s 
join enrollments e on s.id = e.student_id
where e.grade > (select promedio from media);

select * from superiores_media2;