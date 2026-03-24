use escuela;

select * from estudiante;


create table  if not exists profesor(
	id int primary key auto_increment,
	nombre varchar(20) not null,
	apellidos varchar(40)
);


insert into profesor(nombre, apellidos) values
('Antonio', 'Benito'),
('Pepe', 'Domínguez'),
('Miguel', 'González');

select * from profesor;


select nombre, '-' from estudiante
union
select nombre,apellidos from profesor;