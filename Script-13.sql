create user 'pepe'@'localhost' identified by 'AlumnoDAM';


grant select , delete
on escuela.profesor
to 'pepe'@'localhost';

insert into profesor(nombre, apellidos) values 
('Marta', 'Ruiz');

select * from profesor;

revoke delete 
on escuela.profesor
from 'pepe'@'localhost';