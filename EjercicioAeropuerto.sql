create database aeropuerto;

-- DROP TABLE personal;
-- DROP TABLE reserva;
-- DROP TABLE pasajero;
-- DROP TABLE vuelo;
-- DROP TABLE aeropuerto;

CREATE TABLE aeropuerto(
	id serial PRIMARY key,
	nombre varchar(255) NOT NULL,
	codigo varchar(10) NOT NULL,
	ciudad varchar(50) NOT NULL,
	estado varchar(50) NOT NULL
);


CREATE TABLE vuelo(
	id serial PRIMARY KEY,
	numero varchar(50) NOT NULL,
	fecha_salida timestamp NOT NULL,
	fecha_llegada timestamp NOT NULL,
	estado varchar(50) NOT NULL DEFAULT 'Scheduled',
	id_aeropuerto_salida int REFERENCES aeropuerto(id) ON DELETE cascade,
	id_aeropuerto_llegada  int REFERENCES aeropuerto(id) ON DELETE cascade,
	
	CONSTRAINT check_times CHECK (fecha_salida < fecha_llegada),
	CONSTRAINT check_states CHECK
			( estado IN ('Scheduled','Completed', 'Cancelled', 'Delayed') )
);


CREATE TABLE pasajero(
	id serial PRIMARY KEY,
	nombre varchar(100) NOT NULL,
	apellidos varchar(255) NOT NULL,
	email varchar(255) NOT NULL UNIQUE,
	telefono varchar(20)
);


CREATE TABLE reserva(
	id_vuelo int NOT NULL REFERENCES vuelo(id) ON DELETE cascade,
	id_pasajero int NOT NULL REFERENCES pasajero(id) ON DELETE cascade,
	fecha_reserva timestamp NOT NULL default(current_timestamp),
	asiento varchar(4) NOT null, -- CHECK (asiento >= 1),
	PRIMARY KEY (id_vuelo, id_pasajero)
);


create table personal(
	id serial primary key,
	nombre varchar(100) NOT NULL,
	apellidos varchar(255) NOT NULL,
	puesto varchar(100),
	id_aeropuerto int references aeropuerto(id) on delete cascade
);


INSERT INTO aeropuerto (nombre, codigo, ciudad, estado) VALUES
('Aeropuerto Internacional de Barcelona El Prat', 'BCN', 'Barcelona', 'Cataluña'),
('Aeropuerto Adolfo Suárez Madrid-Barajas', 'MAD', 'Madrid', 'Madrid'),
('Aeropuerto Internacional de Cancún', 'CUN', 'Cancún', 'Quintana Roo'),
('Aeropuerto Internacional de Ciudad de México', 'MEX', 'Ciudad de México', 'CDMX'),
('Aeropuerto de Londres-Heathrow', 'LHR', 'Londres', 'Inglaterra'),
('Aeropuerto Internacional de Los Ángeles', 'LAX', 'Los Ángeles', 'California'),
('Aeropuerto de São Paulo-Guarulhos', 'GRU', 'São Paulo', 'São Paulo'),
('Aeropuerto Internacional de Tokio Narita', 'NRT', 'Tokio', 'Kanto'),
('Aeropuerto Internacional de Frankfurt', 'FRA', 'Frankfurt', 'Hesse'),
('Aeropuerto Internacional de Sídney', 'SYD', 'Sídney', 'Nueva Gales del Sur'),
('Aeropuerto Internacional de París Charles de Gaulle', 'CDG', 'París', 'Isla de Francia'),
('Aeropuerto Internacional de Roma-Fiumicino', 'FCO', 'Roma', 'Lazio'),
('Aeropuerto de Bogotá El Dorado', 'BOG', 'Bogotá', 'Cundinamarca'),
('Aeropuerto Internacional de Ámsterdam Schiphol', 'AMS', 'Ámsterdam', 'Países Bajos'),
('Aeropuerto Internacional de Dubái', 'DXB', 'Dubái', 'Emiratos Árabes Unidos'),
('Aeropuerto Internacional de Hong Kong', 'HKG', 'Hong Kong', 'Región Administrativa Especial'),
('Aeropuerto Internacional de Toronto Pearson', 'YYZ', 'Toronto', 'Ontario'),
('Aeropuerto de Cancún Internacional', 'CUN', 'Cancún', 'Quintana Roo'),
('Aeropuerto Internacional de Los Ángeles', 'LAX', 'Los Ángeles', 'California'),
('Aeropuerto de Lima Jorge Chávez', 'LIM', 'Lima', 'Callao');


INSERT INTO vuelo (numero, fecha_salida, fecha_llegada, id_aeropuerto_salida, id_aeropuerto_llegada, estado) VALUES
('IB1234', '2025-01-15 08:30:00', '2025-01-15 10:45:00', 1, 2, 'Scheduled'),
('IB5678', '2025-01-15 09:00:00', '2025-01-15 14:00:00', 2, 1, 'Cancelled'),
('AM4321', '2025-01-15 10:30:00', '2025-01-15 12:00:00', 4, 3, 'Scheduled'),
('LH9876', '2025-01-15 11:15:00', '2025-01-15 12:50:00', 5, 1, 'Completed'),
('AA6789', '2025-01-15 13:00:00', '2025-01-15 15:30:00', 6, 2, 'Scheduled'),
('BA4567', '2025-01-16 14:45:00', '2025-01-16 17:00:00', 2, 5, 'Scheduled'),
('AF1234', '2025-02-10 06:00:00', '2025-02-10 08:30:00', 7, 3, 'Cancelled'),
('JL7890', '2025-02-20 07:00:00', '2025-02-20 14:00:00', 8, 1, 'Completed'),
('QF8765', '2025-02-25 09:30:00', '2025-02-25 12:00:00', 9, 10, 'Scheduled'),
('LA1122', '2025-03-01 13:00:00', '2025-03-01 16:00:00', 10, 4, 'Scheduled'),
('KL3589', '2025-03-05 08:00:00', '2025-03-05 10:00:00', 1, 2, 'Completed'),
('VS1290', '2025-03-06 18:15:00', '2025-03-06 20:30:00', 2, 6, 'Cancelled'),
('NH9999', '2025-03-07 09:00:00', '2025-03-07 11:30:00', 3, 7, 'Scheduled'),
('DL2305', '2025-03-08 07:00:00', '2025-03-08 09:00:00', 4, 5, 'Scheduled'),
('UX9821', '2025-03-09 10:30:00', '2025-03-09 12:00:00', 5, 8, 'Completed'),
('PR2345', '2025-03-10 12:45:00', '2025-03-10 15:15:00', 6, 3, 'Cancelled'),
('SU2876', '2025-03-12 13:00:00', '2025-03-12 15:30:00', 7, 9, 'Scheduled'),
('TK1594', '2025-03-13 14:15:00', '2025-03-13 16:00:00', 8, 10, 'Scheduled'),
('EY3045', '2025-03-14 09:00:00', '2025-03-14 11:30:00', 9, 1, 'Completed'),
('OS1423', '2025-03-15 11:30:00', '2025-03-15 13:45:00', 10, 2, 'Scheduled');


INSERT INTO pasajero (nombre, apellidos, email, telefono) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', '612345678'),
('Ana', 'García', 'ana.garcia@email.com', '623456789'),
('Carlos', 'Martínez', 'carlos.martinez@email.com', '634567890'),
('Laura', 'Rodríguez', 'laura.rodriguez@email.com', '645678901'),
('Miguel', 'López', 'miguel.lopez@email.com', '656789012'),
('Patricia', 'Sánchez', 'patricia.sanchez@email.com', '667890123'),
('Luis', 'Fernández', 'luis.fernandez@email.com', '678901234'),
('Marta', 'Jiménez', 'marta.jimenez@email.com', '689012345'),
('Raúl', 'Vázquez', 'raul.vazquez@email.com', '690123456'),
('Beatriz', 'Hernández', 'beatriz.hernandez@email.com', '701234567'),
('José', 'González', 'jose.gonzalez@email.com', '712345678'),
('María', 'López', 'maria.lopez@email.com', '723456789'),
('Tomás', 'Ramírez', 'tomas.ramirez@email.com', '734567890'),
('Isabel', 'Pérez', 'isabel.perez@email.com', '745678901'),
('Ricardo', 'Serrano', 'ricardo.serrano@email.com', '756789012'),
('Antonio', 'Jiménez', 'antonio.jimenez@email.com', '767890123'),
('Sonia', 'Torres', 'sonia.torres@email.com', '778901234'),
('Berta', 'Fernández', 'berta.fernandez@email.com', '789012345'),
('Rocío', 'Paredes', 'rocio.paredes@email.com', '790123456');


INSERT INTO reserva (id_pasajero, id_vuelo, asiento, fecha_reserva) VALUES
(1, 1, '12A', '2025-01-10 12:00:00'),
(2, 1, '14B', '2025-01-10 13:00:00'),
(3, 2, '15C', '2025-01-10 14:00:00'),
(4, 3, '16D', '2025-01-11 08:00:00'),
(5, 4, '17E', '2025-01-11 09:00:00'),
(6, 5, '18F', '2025-01-12 10:00:00'),
(7, 6, '19A', '2025-01-12 11:00:00'),
(8, 7, '20B', '2025-01-13 10:30:00'),
(9, 8, '21C', '2025-01-13 12:00:00'),
(10, 9, '22D', '2025-01-14 08:30:00'),
(1, 10, '23E', '2025-02-05 09:30:00'),
(2, 2, '24F', '2025-02-06 10:00:00'),
(3, 3, '25A', '2025-02-07 11:00:00'),
(4, 4, '26B', '2025-02-08 12:00:00'),
(5, 5, '27C', '2025-02-09 13:00:00'),
(6, 6, '28D', '2025-02-10 14:00:00'),
(7, 7, '29E', '2025-02-11 15:30:00'),
(8, 8, '30F', '2025-02-12 16:00:00'),
(9, 9, '31A', '2025-02-13 17:00:00'),
(10, 10, '32B', '2025-02-14 18:30:00');


INSERT INTO personal (nombre, apellidos, puesto, id_aeropuerto) VALUES
('José', 'González', 'Piloto', 1),
('María', 'Fernández', 'Azafata', 1),
('Luis', 'Ramírez', 'Controlador de tráfico aéreo', 2),
('Eva', 'Martínez', 'Piloto', 3),
('Pedro', 'Álvarez', 'Azafata', 4),
('Isabel', 'Vázquez', 'Mantenimiento', 5),
('Carlos', 'Molina', 'Azafata', 6),
('Laura', 'Serrano', 'Piloto', 7),
('Ricardo', 'Paredes', 'Controlador de tráfico aéreo', 8),
('Ana', 'Gómez', 'Azafata', 9),
('Sergio', 'López', 'Piloto', 10),
('Carmen', 'Núñez', 'Azafata', 1),
('Martín', 'Sánchez', 'Mantenimiento', 2),
('Alberto', 'García', 'Controlador de tráfico aéreo', 3),
('Rocío', 'Torres', 'Piloto', 4),
('Adriana', 'Martín', 'Azafata', 5),
('Javier', 'Lozano', 'Mantenimiento', 6),
('Berta', 'Campos', 'Azafata', 7),
('Tomás', 'Jiménez', 'Piloto', 8);

-- Ejercicios:

-- Ejercicio 1

select * 
from vuelo v 
where estado = 'Scheduled';

-- Ejercicio 2

select *
from pasajero p 
where apellidos = 'Jiménez';

-- Ejercicio 3

select numero, fecha_salida, fecha_llegada
from vuelo v 
where fecha_salida > '2025-03-04';

-- Ejercicio 4 

select *
from vuelo v
where numero like 'IB%';

-- Ejercicio 5 

select *
from  vuelo v 
where estado != 'Completed';

-- Ejercicio 6

select *
from vuelo v 
where numero like '%AA%';

-- Ejercicio 7 

select *
from pasajero p 
where LOWER(nombre) like lower('j%');

-- Ejercicio 8 

select *
from vuelo 
where fecha_salida between '2025-01-01' and '2025-01-16';

-- Ejercicio 9 

select numero 
from vuelo v 
join aeropuerto a on v.id_aeropuerto_salida = a.id where a.nombre = 'Aeropuerto Internacional de Barcelona El Prat';

-- Ejercicio 10

select * 
from pasajero 
where nombre like '%Ana%';

-- Ejercicio 12

select id_vuelo, count(*) as cantidad_reservas
from reserva
group by id_vuelo;

-- Ejercicio 13

select id, count(*) as count
from vuelo 
where estado = 'Scheduled'
group by id_aeropuerto_salida;

-- Ejercicio 14

select p.nombre, p.apellidos
from pasajero p 
join reserva r on p.id = r.id_pasajero 
join vuelo v on r.id_vuelo = v.id 
where v.numero = 'IB1234';

-- Ejercicio 15

select *
from vuelo v 
where numero like '%LH%'
and estado = 'Completed';

-- Ejercicio 16

select * 
from vuelo v 
where numero != 'IB1234'
and estado in ('Completed', 'Cancelled');

-- Ejercicio 18

select count(*) as count
from vuelo
where estado != 'Completed';

-- Ejercicio 20

select id_aeropuerto_llegada , count(*) as cantidad_vuelos
from vuelo v
group by v.id_aeropuerto_llegada ;


-- Ejercicio 21

update vuelo 
set estado = 'Scheduled'
where numero = 'IB1234';

-- Ejercicio 21 
delete from vuelo 
where estado = 'limitado';

-- Ejercicio 22

alter table aeropuerto  
add pais varchar(100);

-- Ejercicio 23

alter table pasajero alter column telefono type varchar(15);

-- Ejercicio 24

update pasajero 
set telefono = '123456789'
where email = 'juan.perez@gmail.com';

-- Ejercicio 25

select p.nombre, p.apellidos, count(r.id_vuelo) as cantidad_reservas
from pasajero p
left join reserva r on p.id = r.id_pasajero 
group by p.id, p.nombre, p.apellidos;

-- Ejercicio 26

select distinct p.nombre, p.apellidos
from pasajero p
join reserva r on p.id = r.id_pasajero 
join vuelo v on r.id_vuelo = v.id
where date(v.fecha_salida) = date(v.fecha_llegada );

-- Ejercicio 27

select distinct p.nombre, p.apellidos
from pasajero p 
join reserva r on p.id = r.id_pasajero 
join vuelo v on r.id_vuelo = v.id 
join aeropuerto a on v.id_aeropuerto_salida = a.id 
where a.ciudad = 'Madrid';

-- Ejercicio 29

select *
from vuelo 
where numero like '%AA%'
and estado = 'Scheduled';

-- Ejercicio 30 

select id_pasajero, id_vuelo, asiento, fecha_reserva
from reserva r 
where r.fecha_reserva between '2025-01-11' and '2025-01-11';

-- Ejercicio 31

select p.nombre, p.apellidos
from pasajero p
join reserva r on p.id = r.id_pasajero 
join vuelo v on r.id_vuelo = v.id 
where v.numero like '%IB%';

-- Ejercicio 34

update vuelo 
set estado = 'Completed'
where estado = 'Restricted';

-- Ejercicio 35

create index idx_vuelo_numero
on vuelo(numero);

-- Ejercicio 36

select *
from vuelo 
where extract(hour from fecha_salida) < 12;

-- Ejercicio 38

select v.numero, count(r.id_vuelo) as cantidad_reservas
from vuelo v
join reserva r on v.id = r.id_vuelo 
where v.numero like '%LH%'
group by v.numero 
having count(r.id_vuelo) >= 2;

-- Ejercicio 39

select count(*) as cantidad_pasajeros
from reserva r 
join vuelo v on r.id_vuelo = v.id 
where v.numero = 'IB1234';

-- Ejercicio 40

delete from reserva 
where fecha_reserva < '2023-01-01';

-- Ejercicio 41

delete from pasajero 
where id not in (
	select distinct id_pasajero
	from reserva r 
);

