USE pedidos_join;


create table if not exists clientes(
	id int primary key,
	nombre varchar(50)
);


create table if not exists pedidos(
	id int primary key,
	cliente_id int NULL,
	producto varchar(200),
	foreign key (cliente_id) references clientes(id)
);

insert into clientes values
(1, 'Ana'),
(2, 'Luis'),
(3, 'Marta'),
(4, 'Paula'); -- Paula nunca compró nada

insert into pedidos values
(100, 1, 'Portátil'), -- Ana compra portátil
(200, 1, 'Ratón'), -- Ana compra ratón
(300, 2, 'Teclado'), -- Luis compra teclado
(400, 3, 'Módulo de RAM'), -- Marta compra módulo RAM
(500, NULL, 'Tarjeta Gráfica');


-- Solo muestra los registros que coinciden en ambas tablas
select nombre, producto
from clientes 
join pedidos on clientes.id = pedidos.cliente_id;

-- Otra forma de ponerlo
select nombre, producto
from clientes 
inner join pedidos on clientes.id = pedidos.cliente_id;


-- Muestra todos los clientes tengan o no pedidos
select nombre, producto 
from clientes  
left join pedidos on clientes.id = pedidos.cliente_id;


-- Muestra todos los pedidos tengan o no clientes
select nombre, producto 
from clientes 
right join pedidos on clientes.id = pedidos.cliente_id;


-- Muestra todo, tenga coincidencia o no (no funciona en mysql o sqlite)
select nombre, producto 
from clientes
full join pedidos on clientes.id = pedidos.cliente_id;

-- Muestra todo tenga coincidencia o no (mysql o sqlite)
select nombre, producto
from clientes
cross join pedidos on clientes.id = pedidos.cliente_id;

-- Combina todo con todo ()

