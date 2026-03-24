create database if not exists trakingDevice;
use trakingDevice;

-- Crear las tablas (campos y relaciones)
drop table if exists event;
drop table if exists device;
drop table if exists client;

create table if not exists client(
	id int auto_increment,
	name varchar(100) not null,
	surname varchar(200) not null,
	birth_date date,
	phone_contact varchar(20),
	name_contact varchar(100),
	primary key(id)
);

create table if not exists device(
	id int auto_increment,
	code varchar(50) not null unique,
	client_id int,
	activated datetime,
	foreign key (client_id) references client(id),
	primary key(id)
);

create table if not exists event(
	id int auto_increment,
	class enum('fall','batery_low','error_sensor') not null,
	date datetime default CURRENT_TIMESTAMP(),
	device_id int not null,
	foreign key (device_id) references device(id),
	primary key(id)
);


-- Insertar algun dato


INSERT INTO client (name, surname, birth_date, phone_contact, name_contact)
VALUES
('Teresa', 'Pardo Silva', '1930-02-11', '699111222', 'Luis Pardo'),
('José', 'Rodríguez Moure', '1946-10-05', '699222333', 'Carmen Rodríguez'),
('Elena', 'Santos Gil', '1955-05-19', '699333444', 'Raúl Santos'),
('Ramón', 'Lema Costa', '1939-12-28', '699444555', 'Ana Lema'),
('Pilar', 'Otero Vidal', '1949-07-01', '699555666', 'Miguel Otero'),
('Alfonso', 'Iglesias Paz', '1962-03-14', '699666777', 'Sandra Iglesias'),
('Nuria', 'Barreiro Alonso', '1958-09-25', '699777888', 'David Barreiro'),
('Ricardo', 'Suárez Prado', '1942-01-23', '699888999', 'María Suárez'),
('Beatriz', 'Lago Peña', '1970-11-30', '699999000', 'Hugo Lago'),
('Tomás', 'Veiga Ríos', '1934-06-17', '6999439000', ''),
('Dolores', 'Vázquez Romero', '1932-09-14', '644555666', 'José Vázquez'),
('Manuel', 'Gómez Torres', '1948-06-22', '655666777', 'Pilar Gómez'),
('Rosa', 'Castro Méndez', '1959-12-03', '666777888', 'Sergio Castro'),
('Francisco', 'Núñez Blanco', '1935-04-18', '677888999', 'Laura Núñez'),
('Isabel', 'Rey Iglesias', '1943-08-27', '688999000', 'Marcos Rey');

INSERT INTO device (code, client_id, activated)
VALUES
('DEV-001', 1, '2024-01-12 09:00:00'),
('DEV-002', 2, '2024-02-01 10:15:00'),
('DEV-003', 3, '2024-02-18 17:45:00'),
('DEV-004', 4, '2024-01-05 08:30:00'),
('DEV-005', 4, '2024-03-22 11:00:00'),
('DEV-006', 5, '2023-11-10 09:20:00'),
('DEV-007', 5, '2023-12-01 10:00:00'),
('DEV-008', 6, NULL),
('DEV-009', 7, '2024-04-20 12:00:00'),
('DEV-010', 8, '2024-02-10 08:00:00'),
('DEV-011', 8, '2024-02-12 08:05:00'),
('DEV-012', 8, '2024-02-15 08:10:00'),
('DEV-013', 9, '2024-01-01 00:00:00'),
('DEV-014', 10, NULL),
('DEV-015', 11, '2024-01-10 10:00:00'),
('DEV-016', 12, '2024-01-15 11:00:00'),
('DEV-017', 13, '2024-02-01 12:00:00'),
('DEV-018', 14, '2023-12-01 09:00:00'),
('DEV-019', 14, '2023-12-15 09:30:00'),
('DEV-020', 15, NULL),
('DEV-021', NULL, '2024-01-01 00:00:00'),
('DEV-022', NULL, NULL),
('DEV-023', NULL, NULL),
('DEV-024', NULL, NULL),
('DEV-025', NULL, NULL),
('DEV-026', NULL, NULL);


INSERT INTO event (class, date, device_id)
VALUES
-- DEV-001 (uso normal + incidente)
('batery_low',  '2024-03-01 22:10:00', 1),
('fall',        '2024-03-05 07:20:00', 1),

-- DEV-002 (usuario estable)
('batery_low',  '2024-03-10 21:00:00', 2),

-- DEV-003 (cliente problemático)
('batery_low',  '2024-03-02 20:00:00', 3),
('batery_low',  '2024-03-03 20:05:00', 3),
('batery_low',  '2024-03-04 20:10:00', 3),
('fall',        '2024-03-05 06:30:00', 3),

-- DEV-004 (evento raro)
('error_sensor','2024-03-06 13:00:00', 4),

-- DEV-005 (sin eventos) 👈 intencionado

-- DEV-006 (histórico antiguo)
('fall',        '2023-12-01 08:00:00', 6),
('batery_low',  '2023-12-15 21:00:00', 6),

-- DEV-007 (error puntual)
('error_sensor','2024-01-10 10:30:00', 7),

-- DEV-008 (no activado pero con eventos)
('batery_low',  '2024-02-01 22:00:00', 8),

-- DEV-009 (usuario joven, caída aislada)
('fall',        '2024-04-01 18:00:00', 9),

-- DEV-010 (uso normal)
('batery_low',  '2024-03-15 21:30:00', 10),

-- DEV-011 (solo batería)
('batery_low',  '2024-03-16 22:00:00', 11),
('batery_low',  '2024-03-17 22:05:00', 11),

-- DEV-012 (silencioso tras activación)
('batery_low',  '2024-02-20 21:45:00', 12),

-- DEV-013 (error aislado)
('error_sensor','2024-03-21 11:00:00', 13),

-- DEV-014 (no activado pero con caída)
('fall',        '2024-03-22 07:45:00', 14),

-- DEV-015 (uso básico)
('batery_low',  '2024-03-23 22:15:00', 15),

-- DEV-016 (evento crítico)
('fall',        '2024-03-24 06:50:00', 16),

-- DEV-017 (batería recurrente)
('batery_low',  '2024-03-24 21:55:00', 17),
('batery_low',  '2024-03-25 21:50:00', 17),

-- DEV-018 (muy antiguo)
('fall',        '2023-11-15 08:00:00', 18),
('batery_low',  '2023-11-20 20:00:00', 18),

-- DEV-019 (solo error)
('error_sensor','2023-11-22 14:30:00', 19),

-- DEV-020 (sin eventos) 👈 intencionado

-- DEV-021 (huérfano activo)
('fall',        '2024-04-05 09:00:00', 21),

-- DEV-022 (huérfano silencioso)

-- DEV-023 (huérfano silencioso)

-- DEV-024 (huérfano silencioso)

-- DEV-025 (huérfano antiguo)
('batery_low',  '2024-01-05 23:00:00', 25)

-- DEV-026 (sin activar ni eventos) 👈 intencionado
;

-- 1 Mostrar todos los clientes.
select * 
from client;

-- 2 Mostrar solo el nombre y apellido de todos los clientes.
select name, surname 
from client;

-- 3 Mostrar todos los dispositivos activados (que tengan fecha de activación).
select * 
from device
where activated is not null;

-- 4 Listar todos los eventos registrados.
select * 
from event;

-- 5 Mostrar los eventos cuyo tipo (class) sea fall.
select * 
from event 
where class='fall';

-- 6 Mostrar el nombre del cliente y el código de su dispositivo.
select name, code 
from device
join client on device.client_id = client.id;

-- 7 Listar los clientes que tienen al menos un dispositivo.
select *
from device
join device on device.client_id = client_id; 



-- 8 Mostrar los dispositivos sin cliente asignado.
select device.id 
from device
join client on device.client_id = client.id
where device.client_id is null;
-- 9 Mostrar todos los eventos junto con el código del dispositivo.
select *, code 
from event
join device on device.id = event.device_id;

-- 10 Contar cuántos eventos hay de cada tipo.
select class, count(class)
from event
group by class;

-- 11 Mostrar el nombre del cliente, el código del dispositivo y la fecha del evento.
select client.name, device.code, event.date from client

-- 12 Mostrar solo los eventos de tipo fall, incluyendo el nombre del cliente.


-- 13 Contar cuántos dispositivos tiene cada cliente.


-- 14 Mostrar los clientes que no tienen ningún dispositivo.


-- 15 Obtener el último evento registrado.


-- 16 Mostrar el último evento de cada dispositivo.


-- 17 Mostrar los clientes que han tenido al menos una caída (fall).


-- 18 Contar cuántos eventos tiene cada dispositivo, incluso si no tiene ninguno.


-- 19 Mostrar el cliente con más eventos registrados.


-- 20 Mostrar los dispositivos que no han generado ningún evento.

