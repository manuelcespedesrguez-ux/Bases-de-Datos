DELIMITER $$ 

create trigger tr_validar_salario 
before insert on empleados 
for each row 
begin
	
	if new.sueldo < 1400 then
		signal sqlstate '4500' 
		set message_text='Error: sueldo < 1400'
	end if;
end$$ 

DELIMITER ;


insert into empleados(nombre, sueldo) values ('Ana', 4000);

insert into empleados(nombre, sueldo) values ('Juan', 1399);
	