use world;

-- Muestra todos los paises
select * 
from country;

-- Muestra los países de Europa
select *
from country 
where continent = 'Europe';

-- Paises con mas de 50.000.000 de habitantes
select name 
from country
where population > 50e6;

-- Paises con esperanza de vida menor o igual que 80 años
select name
from country
where LifeExpectancy <= 80;

-- Ciudades que tengan entre 1000000 y 2000000 de habitantes
select name 
from country 
where population >= 1e6 and population <= 2e6;

-- También se puede hacer asi 
select name
from country
where population between 1e6 and 2e6;

-- Paises ordenados por poblacion mayor a menor
select name, population
from country 
order by population desc;

-- Las 10 ciudades mas pobladas del mundo
select name, population
from city
order by population desc limit 10;

-- Ciudades de España ordenadas por pobalción
select name, Population 
from city
where CountryCode = "ESP"
order by population desc;

-- Paises que comiencen por a
select name 
from country 
where name like 'a%';

-- Ciudades que contengan la palabra York
select name 
from city
where name like '%york%';

-- Paises de Europa o Asia
select name, Continent  
from country 
where continent = 'Europe' or continent = 'Asia';

-- Otra forma de hacerlo 
select name, continent
from country 
where Continent in ('europe', 'asia');

-- Población total del mundo
select sum(population)
from country;

-- Poblacion media de los paises
select avg(population)
from country;

-- Pais con la mayor esperanza de vida
select name, LifeExpectancy 
from country
order by LifeExpectancy desc limit 1;

-- Número de paises que tienen cada continente
select continent, count(*) as totalPaises
from country 
group by continent;

-- Continentes que tengan mas de 50 paises
select continent, count(*) as totalPaises
from country 
group by continent 
having totalpaises > 50;

-- Poblacion total por continente
select continent, sum(Population)
from country 
group by continent;

-- Paises con mas de un idioma oficial
select CountryCode, count(*)  
from countrylanguage c 
where IsOfficial = 'T'
group by countryCode
having count(*) > 1;

-- Muestra el pais junto a su capital
select country.name, city.Name
from country
join city on country.Capital = city.ID;

-- Muestra la ciudad junto con su pais
select city.name, country.name 
from city 
join country on country.code = city.CountryCode;

-- Muestra cada pais junto con el numero de ciudades que tiene
select country.name, count(city.ID) as totalCiudades
from country 
join city on city.CountryCode = country.Code 
group by country.Name;

