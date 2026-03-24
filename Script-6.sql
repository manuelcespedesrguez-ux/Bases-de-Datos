create database escuela;

create schema primero_DAM;

alter database escuela rename to escuela_cebem;

create table estudiante (
	id int primary key,
	nombre varchar(50),
	edad int,
	clase varchar(100)
);

use escuela_cebem;
alter table estudiante
add telefono varchar(15);

alter table estudiante 
drop column edad;

drop schema primero_DAM;

