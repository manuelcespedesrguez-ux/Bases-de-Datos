-- create database discografica;

create table if not exists gender (
	id serial primary key,
	gender_name varchar(50) not null,
	description text,
	is_popular boolean default true 
);

create table if not exists artists (
	id serial primary key,
	artist_name varchar(50) not null,
	id_gender int,
	origin_country varchar(50) not null ,
	state_active boolean default true
);

create table if not exists albums (
	id serial primary key, 
	id_artist int,
	title varchar(150) not null, 
	release_data date not null,
	price numeric(10,2) check (price > 0)
);

create table if not exists songs (
	id serial primary key,
	song_name varchar(150) not null,
	id_album int,
	track_name varchar(150) not null,
	duration int check (duration > 0),
	is_explicit boolean default false 
);

-- Un álbum puede tener varios artistas

create table if not exists album_artists (
    id_album int references albums(id),
    id_artist int references artists(id),
    primary key (id_album, id_artist)
);

-- Una canción puede tener varios artistas

create table if not exists song_artists (
    id_song int references songs(id),
    id_artist int references artists(id),
    primary key (id_song, id_artist)
);

-- Una canción puede pertenecer a varios géneros

create table if not exists song_genres (
    id_song int references songs(id),
    id_gender int references gender(id),
    primary key (id_song, id_gender)
);

-- Un álbum puede pertenecer a varios géneros

create table if not exists album_genres (
    id_album int references albums(id),
    id_gender int references gender(id),
    primary key (id_album, id_gender)
);

-- Un artista puede pertenecer a varios géneros

create table artist_genres (
    id_artist int references artists(id),
    id_gender int references gender(id),
    primary key (id_artist, id_gender)
);

-- Inserción de datos 

-- Datos de género

insert into gender (id, gender_name, description, is_popular) 
values 
(1, 'Rock', 'Clásicos de guitarra y bandas legendarias.', true),
(2, 'Pop', 'Éxitos comerciales y melodías actuales.', true),
(3, 'Jazz', 'Ritmos complejos y secciones de viento.', true),
(4, 'Urban', 'Géneros callejeros como Trap y Reggaetón.', true),
(5, 'Indie', 'Música de sellos independientes.', true),
(6, 'Metal', 'Sonidos potentes y distorsión extrema.', false);

-- Datos de artistas

insert into artists (id, artist_name, id_gender, origin_country, state_active) 
values 
(1, 'Rosalía', 4, 'España', true),
(2, 'Bad Bunny', 4, 'Puerto Rico', true),
(3, 'The Weeknd', 2, 'Canadá', true),
(4, 'Mick Jagger', 1, 'Reino Unido', true),
(5, 'Daft Punk', 2, 'Francia', false),
(6, 'Bizarrap', 4, 'Argentina', true);

-- Datos de albums

insert into albums (id, title, release_data, price) 
values
(1, 'Motomami', '2022-03-18', 25.00),
(2, 'After Hours', '2020-03-20', 18.50),
(3, 'Un Verano Sin Ti', '2022-05-06', 22.00),
(4, 'Discovery', '2001-03-12', 15.00),
(5, 'Hackney Diamonds', '2023-10-20', 21.00),
(6, 'Single Sessions', '2024-01-01', 10.00);

-- Datos de canciones

insert into songs (id, song_name, id_album, track_name, duration, is_explicit) values 
(1, 'Saoko', 1, 'Saoko - Edit', 137, false),
(2, 'Blinding Lights', 2, 'Blinding Lights - Single', 200, false),
(3, 'Moscow Mule', 3, 'Moscow Mule - Original', 288, true),
(4, 'One More Time', 4, 'One More Time - Radio', 320, false),
(5, 'Angry', 5, 'Angry - Video Version', 226, false),
(6, 'BZRP Session 53', NULL, 'Shakira Session', 213, true);

-- Datos albumes artistas

insert into album_artists (id_album, id_artist) 
values 
(1, 1), (1, 2), 
(2, 3),         
(3, 2), (3, 1),
(4, 5),         
(5, 4),      
(6, 6), (6, 1); 

-- Datos canciones albumes

insert into song_artists (id_song, id_artist)
values
(1, 1),        
(2, 3), (2, 1), 
(3, 2),         
(4, 5),         
(5, 4),       
(6, 6), (6, 1); 

-- Datos canciones genero 

insert into song_genres (id_song, id_gender) 
values 
(1, 4), (1, 2), 
(2, 2), (2, 5),
(3, 4),         
(4, 2), (4, 3), 
(5, 1),       
(6, 4), (6, 2); 

-- Datos albumes generos

insert into album_genres (id_album, id_gender) 
values
(1, 4), (1, 2), 
(2, 2),         
(3, 4),         
(4, 2),       
(5, 1),   
(6, 4), (6, 5); 

-- Datos artista género

insert into artist_genres (id_artist, id_gender)
values 
(1, 4), 
(1, 2),
(4, 1),
(6, 4); 

-- Usuario con permiso lectura

create user musical_analist with password 'kike132';

grant select on all tables in schema public to musical_analist;

-- Creación de trigger 
-- Este trigger no permite que se puedan vender álbumes con coste menor a 1.00

create or replace function minimun_price_validate() 
returns trigger as
begin 
	if new.price < 1.00 then 
		raise exception 'El precio del disco es demasiado bajo';
	end if;
	return new;
end;


create trigger tr_album_price
before insert or update on albums
for each row execute function minimun_price_validate();


-- Creación vista 

create view view_active_artists as  
select a.artist_name, g.gender_name, a.origin_country
from artists a 
join gender g on a.id_gender = g.id;

-- Consulta de actualización

update albums 
set price = price * 1.10 
where id in (select id_album from album_genres where id_gender = 4);

update gender 
set gender_name = upper(gender_name) 
where length(description) < 20;

update artists 
set state_active = false 
where id in (
    select id_artist from album_artists 
    where id_album in (select id from albums where release_data < '2000-01-01')
);

-- Consulta borrado

delete from songs 
where is_explicit = true and duration < 180;

delete from gender 
where id not in (select distinct id_gender from song_genres); 

delete from albums 
where price < 5.00 
and id_artist in (select id from artists where state_active = false);

delete from songs 
where duration < 30;

-- Consulta select

-- Buscar artistas de 'Reino Unido' que estén activos

select artist_name from artists 
where origin_country = 'Reino Unido' and state_active = true;

-- Muestra el nombre de la canción y qué artistas colaboran en ella

select s.song_name, a.artist_name
from songs s
join song_artists sa on s.id = sa.id_song
join artists a on sa.id_artist = a.id;

-- Muestra el precio promedio de los álbumes por artista, solo para aquellos cuyo promedio sea superior a 15.00

select a.artist_name, AVG(al.price) as precio_medio
from artists a
join album_artists aa on a.id = aa.id_artist
join albums al on aa.id_album = al.id
group by a.artist_name
having AVG(al.price) > 15.00;

-- Obtener los nombres de los géneros que tienen canciones explícitas

select gender_name 
from gender 
where id in (
    select id_gender 
    from song_genres 
    where id_song in (select id from songs where is_explicit = true)
);

