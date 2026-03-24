start transaction;


update estudiante set email = 'luisito2@gmail.com' where nombre = 'Luisito';
update estudiante set nombre = 'Luis' where nombre = 'Luisito';

commit;

-- Deshacxe todos los cambios del último commit
-- rollback;

savepoint nombre_del_punto_gurdado;
rollback to nombre_del_punto_guardado;