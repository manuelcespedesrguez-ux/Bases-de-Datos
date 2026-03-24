use escuela;
select nombre from estudiante;

create index idx_estudiante_nombre
on estudiante(nombre);

create index idx_estudiante_nombre_email
on estudiante(nombre,email);