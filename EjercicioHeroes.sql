CREATE TYPE moral_alignment AS ENUM ('hero', 'villain', 'antihero');

-- =========================================
-- Tabla: teams
-- =========================================
CREATE TABLE teams (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    founded_year INTEGER CHECK (founded_year > 1900),
    headquarters VARCHAR(150),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- Tabla: heroes
-- =========================================
CREATE TABLE heroes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hero_name VARCHAR(100) NOT NULL UNIQUE,
    real_name VARCHAR(150),
    birth_date DATE,
    height_cm NUMERIC(5,2) CHECK (height_cm > 0),
    weight_kg NUMERIC(5,2) CHECK (weight_kg > 0),
    alignment moral_alignment DEFAULT 'hero',
    is_active BOOLEAN DEFAULT TRUE,
    biography TEXT,
    extra_info JSONB,
    team_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_team
        FOREIGN KEY (team_id)
        REFERENCES teams(id)
        ON DELETE SET NULL
);

-- =========================================
-- Tabla: powers
-- =========================================
CREATE TABLE powers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    power_level INTEGER CHECK (power_level BETWEEN 1 AND 100),
    element VARCHAR(50)
);

-- =========================================
-- Tabla intermedia N:M: hero_powers
-- =========================================
CREATE TABLE hero_powers (
    hero_id INTEGER NOT NULL,
    power_id INTEGER NOT NULL,
    mastery_level INTEGER DEFAULT 1 CHECK (mastery_level BETWEEN 1 AND 10),
    unlocked_at DATE DEFAULT CURRENT_DATE,
    
    PRIMARY KEY (hero_id, power_id),
    
    CONSTRAINT fk_hp_hero
        FOREIGN KEY (hero_id)
        REFERENCES heroes(id)
        ON DELETE CASCADE,
        
    CONSTRAINT fk_hp_power
        FOREIGN KEY (power_id)
        REFERENCES powers(id)
        ON DELETE CASCADE
);

-- =========================================
-- Tabla: villains
-- =========================================
CREATE TABLE villains (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    villain_name VARCHAR(100) NOT NULL UNIQUE,
    real_name VARCHAR(150),
    threat_level INTEGER DEFAULT 1 CHECK (threat_level BETWEEN 1 AND 10),
    is_alive BOOLEAN DEFAULT TRUE,
    first_appearance DATE,
    biography TEXT
);

-- =========================================
-- Tabla: hero_villain_battles
-- =========================================
CREATE TABLE hero_villain_battles (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hero_id INTEGER NOT NULL,
    villain_id INTEGER NOT NULL,
    battle_date DATE DEFAULT CURRENT_DATE,
    location VARCHAR(150),
    hero_won BOOLEAN,
    damage_cost NUMERIC(12,2) DEFAULT 0 CHECK (damage_cost >= 0),
    
    CONSTRAINT fk_battle_hero
        FOREIGN KEY (hero_id)
        REFERENCES heroes(id)
        ON DELETE CASCADE,
        
    CONSTRAINT fk_battle_villain
        FOREIGN KEY (villain_id)
        REFERENCES villains(id)
        ON DELETE CASCADE
);






INSERT INTO teams (name, founded_year, headquarters, active)
VALUES
('Avengers', 1963, 'New York', TRUE),
('X-Men', 1963, 'Xavier Institute, Westchester', TRUE),
('Fantastic Four', 1961, 'Baxter Building, New York', TRUE),
('Guardians of the Galaxy', 2008, 'Milano Ship', TRUE),
('Defenders', 1971, 'New York', FALSE);


INSERT INTO heroes 
(hero_name, real_name, birth_date, height_cm, weight_kg, alignment, biography, extra_info, team_id)
VALUES
('Iron Man', 'Tony Stark', '1970-05-29', 185.50, 85.00, 'hero',
 'Genius billionaire inventor',
 '{"intelligence": 100, "universe": "Earth-616", "techLevel": "extreme"}',
 (SELECT id FROM teams WHERE name = 'Avengers')),

('Captain America', 'Steve Rogers', '1920-07-04', 188.00, 108.00, 'hero',
 'Super soldier',
 '{"serum": true, "leadership": 95}',
 (SELECT id FROM teams WHERE name = 'Avengers')),

('Thor', 'Thor Odinson', '0965-01-01', 198.00, 290.00, 'hero',
 'God of Thunder',
 '{"realm": "Asgard", "weapon": "Mjolnir"}',
 (SELECT id FROM teams WHERE name = 'Avengers')),

('Wolverine', 'James Howlett', '1882-10-05', 160.00, 136.00, 'antihero',
 'Mutant with adamantium claws',
 '{"mutation": "healing factor", "skeleton": "adamantium"}',
 (SELECT id FROM teams WHERE name = 'X-Men')),

('Spider-Man', 'Peter Parker', '2001-08-10', 178.00, 76.00, 'hero',
 'Friendly neighborhood hero',
 '{"intelligence": 90, "spiderSense": true}',
 NULL),

('Deadpool', 'Wade Wilson', '1985-02-11', 188.00, 95.00, 'antihero',
 'Mercenary with a mouth',
 '{"healingFactor": true, "humorLevel": 999}',
 NULL);


INSERT INTO powers (name, description, power_level, element)
VALUES
('Super Strength', 'Extreme physical strength', 95, 'Physical'),
('Flight', 'Ability to fly', 80, 'Air'),
('Regeneration', 'Rapid healing ability', 90, 'Biological'),
('Energy Blast', 'Shoots energy beams', 85, 'Energy'),
('Spider Sense', 'Danger precognition', 88, 'Psychic'),
('Weapon Mastery', 'Expert in weapons', 75, 'Skill'),
('Thunder Control', 'Manipulates lightning', 98, 'Electric');



INSERT INTO hero_powers (hero_id, power_id, mastery_level)
SELECT h.id, p.id, 9
FROM heroes h, powers p
WHERE h.hero_name = 'Thor' AND p.name IN ('Super Strength','Flight','Thunder Control');

INSERT INTO hero_powers (hero_id, power_id, mastery_level)
SELECT h.id, p.id, 8
FROM heroes h, powers p
WHERE h.hero_name = 'Iron Man' AND p.name IN ('Flight','Energy Blast','Weapon Mastery');

INSERT INTO hero_powers (hero_id, power_id, mastery_level)
SELECT h.id, p.id, 10
FROM heroes h, powers p
WHERE h.hero_name = 'Wolverine' AND p.name IN ('Regeneration','Super Strength');

INSERT INTO hero_powers (hero_id, power_id, mastery_level)
SELECT h.id, p.id, 9
FROM heroes h, powers p
WHERE h.hero_name = 'Spider-Man' AND p.name IN ('Spider Sense','Super Strength');



INSERT INTO villains 
(villain_name, real_name, threat_level, is_alive, first_appearance, biography)
VALUES
('Thanos', 'Thanos', 10, FALSE, '1973-02-01', 'Mad Titan obsessed with balance'),
('Loki', 'Loki Laufeyson', 8, TRUE, '1962-08-01', 'God of Mischief'),
('Green Goblin', 'Norman Osborn', 7, TRUE, '1964-07-01', 'Industrialist turned villain'),
('Magneto', 'Erik Lehnsherr', 9, TRUE, '1963-09-01', 'Master of magnetism'),
('Ultron', 'Ultron AI', 9, TRUE, '1968-05-01', 'Rogue artificial intelligence');



INSERT INTO hero_villain_battles 
(hero_id, villain_id, battle_date, location, hero_won, damage_cost)
VALUES
((SELECT id FROM heroes WHERE hero_name='Iron Man'),
 (SELECT id FROM villains WHERE villain_name='Ultron'),
 '2015-05-01', 'Sokovia', TRUE, 1500000000.00),

((SELECT id FROM heroes WHERE hero_name='Thor'),
 (SELECT id FROM villains WHERE villain_name='Loki'),
 '2012-05-04', 'New York', TRUE, 800000000.00),

((SELECT id FROM heroes WHERE hero_name='Captain America'),
 (SELECT id FROM villains WHERE villain_name='Thanos'),
 '2018-04-27', 'Wakanda', FALSE, 2500000000.00),

((SELECT id FROM heroes WHERE hero_name='Spider-Man'),
 (SELECT id FROM villains WHERE villain_name='Green Goblin'),
 '2002-05-03', 'New York', TRUE, 20000000.00),

((SELECT id FROM heroes WHERE hero_name='Wolverine'),
 (SELECT id FROM villains WHERE villain_name='Magneto'),
 '2000-07-14', 'Liberty Island', FALSE, 450000000.00);

-- Ejercicios

-- Ejercicio 1

select hero_name, alignment
from heroes h 
where is_active = true;

-- Ejercicio 2

select villain_name, threat_level
from villains 
where is_alive = true
order by threat_level desc;

-- Ejercicio 3

select name, founded_year
from teams t
where active = true;

-- Ejercicio 4

select *
from powers p 
where p.power_level > 90;

-- Ejercicio 5

select hero_name
from heroes h 
where team_id is null;

-- Ejercicio 6

select *
from hero_villain_battles hvb 
where hvb.damage_cost > 100000000;

-- Ejercicio 7

select *
from heroes h 
where h.created_at :: date = current_date;

-- Ejercicio 8

select h.hero_name, t.name as team
from heroes h 
left join teams t on h.team_id = t.id;

-- Ejercicio 9 

select h.hero_name, p.name as power
from heroes h
join hero_powers hp on h.id = hp.hero_id 
join powers p on hp.power_id = p.id;

-- Ejercicio 10

select distinct h.hero_name
from heroes h 
join hero_powers hp on h.id = hp.hero_id 
join powers p on hp.power_id = p.id 
where p.name = 'Flight';

-- Ejercicio 11

select h.hero_name, v.villain_name, b.location, b.hero_won
from hero_villain_battles b
join heroes h on b.hero_id = h.id 
join villains v on b.villain_id = v.id;

-- Ejercicio 12

select distinct h.hero_name
from heroes h 
join hero_villain_battles b on h.id = b.hero_id 
where b.hero_won = false;

-- Ejercicio 13

select t.name, count(h.id) as total_heroes
from teams t 
left join heroes h on t.id = h.team_id 
group by t.name; 

-- Ejercicio 14

select h.hero_name, count(hp.power_id) as total_powers
from heroes h
left join hero_powers hp on h.id = hp.hero_id 
group by h.hero_name; 

-- Ejercicio 15

select h.hero_name, sum(b.damage_cost) as total_damage
from heroes h
join hero_villain_battles b on h.id = b.hero_id 
group by h.hero_name;

-- Ejercicio 16

select v.villain_name, count(*) as total_battles
from villains v
join hero_villain_battles b on v.id = b.villain_id 
group by v.villain_name
order by total_battles desc limit 1;

-- Ejercicio 17

select t.name, count(h.id) as total
from teams t
join heroes h on t.id = h.team_id 
group by t.name  
order by total desc
limit 1;

-- Ejercicio 18

select element, avg(power_level) as avg_power
from powers p 
group by element;

-- Ejercicio 19 

select h.hero_name
from heroes h
join  hero_powers hp on h.id = hp.hero_id 
group by h.hero_name 
having count(*) > 2;

-- Ejercicio 20

select extract(year from battle_date) as year, sum(damage_cost) as total_cost
from hero_villain_battles
group by year;

-- Ejercicio 21

select hero_name
from heroes
where id = (
	select hero_id
	from hero_powers
	group by hero_id order by count(*) desc
	limit 1
);

-- Ejercicio 22

select h.hero_name
from heroes h 
join hero_powers hp on h.id = hp.hero_id 
group by h.hero_name 
having count(*) > (
	select avg(cnt)
	from (
		select count(*) cnt
		from hero_powers
		group by hero_id
	)sub 
);

-- Ejercicio 23

select villain_name
from villains v  
order by threat_level desc 
limit 1;

-- Ejercicio 24

select h.hero_name
from heroes h
where not exists (
	select 1
	from hero_villain_battles b
	where b.hero_id = h.id
	and b.hero_won = false
);

-- Ejercicio 25

select h.hero_name
from heroes h
join hero_powers hp on h.id = hp.hero_id 
join powers p in hp.power_id = p.id
group by h.hero_name 
having max(p.power_level) > 95;

-- Ejercicio 26

select h.hero_name
from hero_villain_battles b
join heroes h on b.hero_id = h.id 
order by b.damage_cost desc
limit 1;

-- Ejercicio 31 

select h.hero_name
from heroes h
join hero_villain_battles b on h.id = b.hero_id
group by h.hero_name
having sum(case when b.hero_won then 1 else 0 end) 
	> sum(case when hero_won = false then 1 else 0 end);

-- Ejercicio 32

select t.name
from teams t 
join heroes h on t.id = h.team_id 
join hero_villain_battles b on h.id = b.hero_id
group by t.name 
order by sum(b.damage_cost) desc 
limit 1;

-- Ejercicio 33

select h.hero_name
from heroes h
join hero_powers hp on h.id = hp.hero_id 
group by h.hero_name 
order by avg(hp.mastery_level) desc
limit 1;

-- Ejercicio 34

select v.villain_name
from villains v
join hero_villain_battles b on v.id = b.villain_id 
where b.hero_won = true
group by v.villain_name 
having count(distinct b.hero_id) > 1;

-- Ejercicio 35


-- Ejerciio 36


-- Ejercicio 37


-- Ejercicio 38


-- Ejercicio 39


-- Ejercicio 40


-- Ejercicio 41


-- Ejercicio 42


-- Ejercicio 43

select h.hero_name, sum(b.damage_cost) as total_cost
from heroes h
join hero_villain_battles hvb on h.id = hvb.hero_id 
group by h.hero_name 
order by total_cost desc
limit 3;

-- Ejercicio 44

select h.hero_name
from heroes h
where not exists(
	select 1
	from villains v
	where not exists(
		select 1
		from hero_villain_battles hvb 
		where hvb.hero_id = h.id 
		and hvb.villain_id = v.id 
	)
);


-- Ejercicio 45



-- Ejercicio 46


-- Ejericicio 47


-- Ejercicio 48


-- Ejercicio 49


-- Ejercicio 50