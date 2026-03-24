use sakila;

select first_name from actor;

select first_name, last_name from actor;

select * from actor;

select first_name as nombre, last_name as apellidos from actor;

select first_name, last_name  from actor where first_name = 'Penelope';

select first_name, last_name
from actor
where first_name = 'Penelope' and last_name  = 'MONROE';

select first_name, last_name
from actor
where first_name = 'Penelope' or first_name = 'NICK';


select title, rental_duration
from film 
where rental_duration > 5;

select first_name, last_name
from actor
where  first_name like 'CA&'

select first_name, last_name 
from actor 
where last_name like '%SON'

-- Coge los nombres y apellidos de los actores que tengan BER en el nombre
select first_name, last_name 
from actor
where first_name like '%BER%'

-- Ordena los actores primero por apellido y luego por nombre contrario al alfabeto
select actor_id, first_name, last_name 
from actor
order by first_name desc;

-- Ordena los actores primero por apellido y luego por nombre alfabeticamente
select actor_id, first_name, last_name 
from actor
order by last_name, first_name asc;

-- 5 primeros resultados
select first_name, last_name
from actor 
limit 5 offset 5;

-- Muestra Valores unicos
select distinct rating
from film;

-- Funcion agregacion contar
select count(*)
from actor;

-- Cuantas peliculas tiene calificacion PG
select count(*) 
from  film
where rating = 'PG';

select title, rental_rate 
from film;

-- Mostrar la mas cara y las mas barata para alquilar
select max(rental_rate), min (rental_rate) 
from film;

-- Mostrar la mas cara, la mas barata y la media de ambas
select max(rental_rate), min(rental_rate), avg(rental_rate)
from film;

-- Agrupación de datos
select rating, count(*) as total
from film 
group by rating;

-- Agrupar ordenando a la vez
select rating, count(*) as total
from film 
group by rating order by total desc;

-- Ejercicio 1: Muestra todos los datos de la tabla categoria
select *
from category;

-- Ejercicio 2: Muestra title y release_year de las peliculas
select title, release_year
from  film;

-- Ejercicio 3: Muestra peliculas cuya calififacion sea R
select title
from film
where rating = 'R';

-- Ejercicio 4: Muestra los clientes cuyo campo 'active' sea 1
select first_name, last_name 
from customer
where active = '1';

-- Ejercicio 5: Muestra las peliculas con duracion (length) mayor de 120
select title, length 
from film 
where length > 120;

-- Ejercicio 6: Muestra peliculas con duración entre 90 y 120 minutos
select title, length
from film 
where length >= 90 and length <= 120;

-- o tambien se puede hacer asi  
select title, length 
from film  
where length between 90 and 120;

-- Ejercicio 7a: Muestra los titulos de peliculas que empiecen por A
select title
from film
where title like 'A%';

-- Ejercicio 7b: Muestra los nombres de actores que tengan 3 letras
select first_name
from actor 
where first_name like '___';

-- Ejercicio 8: Muestra peliculas cuyo titulo contenga la palabra 'love'
select title 
from film 
where title like '%love%';

-- Ejercicio 9: Muestra peliculas ordenadas por duración de menor a mayor
select title, length
from film 
order by length asc;

-- Ejercicio 10: Lista clientes ordenador por apellido y nombre en orden alfabetico
select last_name, first_name 
from customer 
order by last_name asc;

-- Ejercicio 11: Muestra las 10 primeras peliculas
select title
from film 
limit 10 offset 10; 

-- Ejercicio 12: Muestra las 5 peliculas más largas
SELECT title, length
FROM film
ORDER BY length desc
LIMIT 5;

-- Ejercicio 13: Muestra 5 clientes a partir del 6º registro (descarta los 6 primeros)
select first_name, last_name 
from customer
limit 5 offset 5;

-- Ejercicio 14: Muestra los valores distintos(sin repetir) del campo release_year
select distinct release_year 
from  film;

-- Ejercicio 15: Cuenta cuantos clientes hay en total
select count(*) as total_costumer
from customer;

-- Ejercicio 16: Calcula el precio medio del alquiler (rental_rate) de las peliculas
select avg(rental_rate)
from film;

-- Ejercicio 17: Muestra el mayor y menor valor de replacement_cost
select max(replacement_cost), min(replacement_cost)
from film;


-- Contar los activos y los no activos
select active, count(*) from customer group by active;


-- Cuenta cuantas peliculas hay de cada calificacion de edades
select rating, count(*) from film group by rating;


-- Peliculas que aparezcan las calificaciones con mas de 200 films
select rating, count(*) as total from film group by rating having total > 200;

-- Where filtra filas
-- Having filtra grupos

-- Mostrar las peliculas junto con su idioma
select title, name 
from film
join language on film.language_id = language.language_id;


-- Mostrar los alquileres (rental) junto con el nombre de quien realizó el alquiler (customer)
-- Fecha del alquiler, coste, nombre y apellidos del customer
select rental_date, customer.first_name, customer.last_name
from rental 
join customer on rental.customer_id = customer.customer_id;