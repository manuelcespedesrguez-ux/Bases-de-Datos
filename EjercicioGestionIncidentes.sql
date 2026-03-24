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
    id serial primary key,
    departament_id integer not null,
    nombre varchar(30) not null,
    especialidad varchar(300) not null,
    active boolean default true
);

create table incidentes (
	id serial primary key,
	titulo text not null,
	descrpcion text,
	fecha_reportre timestamp default current_timestamp,
	latitud numeric,
	longitud numeric, 
	ciudadano_id integer references ciudadanos(id),
	categoria_id integer references categoria_incidentes(id),
	departamentos_id integer references departamentos(id)	
);

alter table incidentes 
add column estado text check (estado in ('abierta', 'en_proceso', 'resuelta', 'cerrada'));

create table categoria_incidentes (
	id serial primary key,
	nombre text unique not null,
	descripcion text
);

create table incidente_tecnico (
	incidente_id integer references incidentes(id),
	tecnico_id integer references tecnicos(id),
	fecha_asignacion timestamp default current_timestamp,
	primary key (incidente_id, tecnico_id)
);

create table historial_estados (
	id serial primary key,
	incidente_id integer references incidentes(id),
	estado_anterior text,
	estado_nuevo text,
	fecha_cambio timestamp default current_timestamp,
	comentario text
);

create table valoraciones (
	incidente_id integer unique references incidentes(id),
	puntuacion integer check(puntuacion between 1 and 5),
	comentario text
);

INSERT INTO ciudadanos (nombre, email, telefono) VALUES
('Ana López', 'ana.lopez@gmail.com', '600123001'),
('Carlos Méndez', 'carlos.mendez@yahoo.es', '611234002'),
('Lucía Fernández', 'luciaf@gmail.com', NULL),
('Miguel Torres', 'miguel.t@gmail.com', '622345003'),
('Sara Gómez', 'sara.gomez@hotmail.com', '633456004'),
('Pablo Ruiz', 'pablo.ruiz@gmail.com', NULL),
('Elena Castro', 'elena.castro@gmail.com', '644567005'),
('Jorge Martín', 'jorge.martin@outlook.es', '655678006'),
('Nuria Pérez', 'nuria.perez@gmail.com', '666789007'),
('Iván Soto', 'ivan.soto@gmail.com', NULL);

INSERT INTO departamentos (nombre, descripcion) VALUES
('Alumbrado', 'Gestión de farolas y sistemas de iluminación'),
('Obras Públicas', 'Baches, aceras y pavimentación'),
('Limpieza', 'Basura y limpieza viaria'),
('Tráfico', 'Semáforos y señalización'),
('Aguas', 'Fugas, alcantarillado y suministro'),
('Seguridad', 'Actos vandálicos y emergencias urbanas');

INSERT INTO categoria_incidentes (nombre, descripcion) VALUES
('Farola apagada', 'Problemas de iluminación nocturna'),
('Bache', 'Desperfectos en la calzada'),
('Basura acumulada', 'Contenedores llenos o residuos'),
('Semáforo averiado', 'Fallos de señalización'),
('Fuga de agua', 'Pérdidas visibles de agua'),
('Vandalismo', 'Daños intencionados');

INSERT INTO tecnicos (nombre, especialidad, active, department_id) VALUES
('Luis Romero', 'Electricidad urbana', true, 1),
('María Sánchez', 'Instalaciones LED', true, 1),
('Antonio Vidal', 'Asfaltado', true, 2),
('Raquel Pardo', 'Obras civiles', false, 2),
('David León', 'Gestión residuos', true, 3),
('Laura Campos', 'Limpieza industrial', true, 3),
('Fernando Gil', 'Semáforos inteligentes', true, 4),
('Clara Núñez', 'Señalización vial', true, 4),
('Hugo Prieto', 'Fontanería urbana', true, 5),
('Marta Iglesias', 'Red de alcantarillado', true, 5),
('Sergio Ramos', 'Seguridad urbana', true, 6),
('Paula Ortega', 'Inspección vandalismo', false, 6);

INSERT INTO incidentes 
(titulo, descrpcion, latitud, longitud, ciudadano_id, categoria_id, departamentos_id)
VALUES 
('Farola sin luz', 'La farola lleva días apagada', 40.416775, -3.703790, 1, 1, 1),
('Bache enorme', 'Imposible circular sin dañar el coche', 40.417200, -3.704500, 2, 2, 2),
('Contenedor rebosando', 'Basura por toda la acera', 40.418000, -3.705000, 3, 3, 3),
('Semáforo intermitente', 'Se queda en rojo permanente', 40.419000, -3.706000, 4, 4, 4),
('Fuga en fuente', 'Agua saliendo sin parar', 40.420000, -3.707000, 5, 5, 5),
('Banco destrozado', 'Pintadas y madera rota', 40.421000, -3.708000, 6, 6, 6),
('Farola parpadea', 'Se apaga y enciende', 40.422000, -3.709000, 7, 1, 1),
('Aceras sucias', 'Muchos residuos tras evento', 40.423000, -3.710000, 8, 3, 3),
('Semáforo apagado', 'Cruce peligroso', 40.424000, -3.711000, 9, 4, 4),
('Fuga subterránea', 'Humedad constante', 40.425000, -3.712000, 10, 5, 5);

INSERT INTO incidente_tecnico (incidente_id, tecnico_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7),
(5, 9),
(5, 10),
(6, 11),
(7, 1),
(8, 5),
(9, 7),
(9, 8),
(10, 9);


INSERT INTO historial_estados 
(incidente_id, estado_anterior, estado_nuevo, comentario)
VALUES
(1, NULL, 'abierta', 'Incidencia registrada'),
(2, 'abierta', 'en_proceso', 'Equipo de obras asignado'),
(3, 'en_proceso', 'resuelta', 'Zona limpiada correctamente'),
(4, NULL, 'abierta', 'Reporte ciudadano'),
(5, 'abierta', 'en_proceso', 'Técnicos revisando fuga'),
(6, 'resuelta', 'cerrada', 'Caso cerrado tras inspección'),
(7, 'en_proceso', 'resuelta', 'Farola reparada'),
(8, NULL, 'abierta', 'Pendiente de limpieza'),
(9, 'abierta', 'en_proceso', 'Revisión de semáforo'),
(10, NULL, 'abierta', 'Inspección inicial');


INSERT INTO valoraciones (incidente_id, puntuacion, comentario) VALUES
(3, 5, 'Muy rápido y eficaz'),
(6, 3, 'Se tardó bastante'),
(7, 4, 'Buen trabajo del técnico');


insert into ciudadanos (nombre, email, telefono) 
values ('Laura Méndez', 'laura.mendez@gmail.com', '677889900');

insert into incidentes (titulo, descrpcion, estado, latitud, longitud, ciudadano_id, categoria_id, departamentos_id)
values (
    'Semáforo desincronizado', 
    'El semáforo cambia demasiado rápido y provoca retenciones', 
    'abierta', 
    40.426500, 
    -3.713200, 
    (select id from ciudadanos where email = 'laura.mendez@gmail.com'),
    (select id from categoria_incidentes where nombre = 'Semáforo averiado'), 
    (select id from departamentos where nombre = 'Tráfico')
);









