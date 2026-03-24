create database tienda;
use tienda;

create table productos (
	id INT primary key,
	nombre VARCHAR(50),
	STOCK INT
);

insert into productos
values
(1, 'Teclado', 10),
(2, 'Ratón', 20);


insert into  productos(id, nombre, stock) values 
(3, 'RAM', 5),
(4, 'CD', 3)
-- returning id, nombre;


select id, nombre
from productos
where id in (3,4);

insert into productos(id, nombre, stock) values
(1, 'Teclado', 15)
on duplicate key update stock=stock + 5;