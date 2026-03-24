use sakila;

select first_name from actor;

select first_name, last_name from actor;

select * from actor;

select first_name as nombre, last_name as apellidos from actor;

select first_name, last_name  from actor where first_name = 'PENELOPE';


-- Contar los activos y los no activos
select active, count(*) from customer group by active;


-- Cuenta cuantas peliculas hay de cada calificacion de edades
select rating, count(*) from film group by rating;


-- Peliculas que aparezcan las calificaciones con mas de 200 films
select rating, count(*) as total from film group by rating having total > 200;

-- Where filtra filas
-- Having filtra grupos

select * from film;