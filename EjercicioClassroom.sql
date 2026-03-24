create database ebike_sharing;


drop table if exists rent cascade;
drop table if exists bike cascade;
drop table if exists station cascade;
drop table if exists user_app cascade;

create table if not exists user_app (
    id serial primary key,
    email text not null unique,
    name text not null,
    birth_date date,
    balance numeric(10,2) check(balance >= 0),
    active boolean,
    created_at timestamp
);

create table if not exists station (
    id serial primary key,
    name text not null,
    address text,
    capacity int not null check(capacity > 0),
    active boolean
);

create table if not exists bike (
    id serial primary key,
    code varchar(50) not null unique,
    battery_level numeric(10,2) check(battery_level between 0 and 100),
    status varchar(20) not null check(status in('disponible', 'en_uso', 'mantenimiento')),
    station_id int not null,
    constraint fk_bike_station foreign key(station_id) references station(id)
);

create table if not exists rent (
    id serial primary key,
    user_id int not null references user_app(id),
    bike_id int not null references bike(id),
    start_time timestamp not null,
    end_time timestamp check(end_time is null or end_time >= start_time),
    price numeric(10,2) not null check(price >= 0),
    incident boolean not null default false
);


SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';