-- Comandos de definición de datos DDL
create database escuela;

-- Borrar database
drop database escuela;

create database escuela
character set utf8mb4
 
-- _ci hola = Hola = HOLA
-- _cs hola != Hola != HOLAalter 
-- _ai cafe = café
-- _as cafe != café
-- _bin 

create database escuela
character set utf8mb4
collate utf8mb4_unicode_ci;

-- Crear esquema
use escuela;
create schema primero_DAM;


-- Borrar esquema
drop schema primero_DAM;

