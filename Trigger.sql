create table empleados (
	id int auto_increment primary key,
	nombre varchar(100) not null,
	descripcion text
);

insert into empleados(nombre) values ('Juan');

select * from empleados;

create table auditoria (
	id int auto_increment primary key,
	accion varchar(200),
	fecha timestamp default CURRENT_TIMESTAMP()
);


-- Me gustaría que cada vez que se añada(insert) un nuevo empleado 
-- Se guarde automaticamente un nuevo registro en auditoría
-- Esto se consigue con un trigger

create trigger tr_insert_empleado
after insert on empleados 
for each row  
insert into auditoria(accion) values ('Se insertó un nuevo empleado' + new.nombre);

insert into empleados(nombre) values('Pepe');

drop trigger tr_insert_empleado;

-- Al insertar un empleado con sueldo menor a 1400 de un error
alter table empleados 
add sueldo decimal(10,2); -- Check (sueldo >= 1400);

