create table empleados (
	id int auto_increment primary key,
	nombre varchar(100) not null,
	descripcion text
);

insert into empleados(nombre) values ('Juan');

select * from empleados;