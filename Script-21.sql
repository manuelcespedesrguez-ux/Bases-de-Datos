create database smart_city;

create table ciudadanos (
	id serial primary key,
	nombre varchar(30) not null, 
	email varchar(100) not null unique,
	telefono varchar(20),
	fecha_registro timestamp default current_timestamp
);


create table departamentos (
	id serial primary key,
	nombre varchar(30) not null unique,
	descripcion text not null
);

create table tecnicos (
	id serial not null primary key, 
	department_id integer not null, 
	nombre varchar(30) not null,
	especialidad varchar(300) not null,
	active boolean default true,
	
	constraint fk_dept
		foreign key (department_id)
		references departamentos(id)
		on delete cascade
);

