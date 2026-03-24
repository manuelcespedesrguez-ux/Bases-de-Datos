use almacen;

create table clientes(
	id_cliente int auto_increment primary key,
	nombre varchar(20),
	apellidos varchar(200)
);

insert into clientes(nombre, apellidos) values ('Manolo', 'Gomez Ruiz');
insert into clientes(nombre, apellidos) values ('Maria', 'Martinez Rodriguez');