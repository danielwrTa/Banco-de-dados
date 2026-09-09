create user 'joao' identified by '1234';
select * from mysqly.user;
create user 'MARIA' identified by '1234';
 
create user 'PEDRO' identified by '1234';
create user 'JOAQUIN' identified by '1234';
 
 
grant select on northwind.customers to 'joao';
grant select on northwind.orders to 'joao';
grant select on northwind.products to 'joao';
GRANT SELECT,update  ON northwind.customers TO 'joao';
 
GRANT CREATE ON northind.* TO 'joao';
 
GRANT ALL PRIVILEGES ON northwind.* TO 'joao';
 
 
USE northwind;
FLUSH PRIVILEGES;
 
SELECT * FROM mysql.user;
SELECT * FROM mysql.tables_priv;
SELECT * FROM mysql.roles_mapping;
 
 
CREATE ROLE ANALISTAS;
CREATE ROLE estagiario;
CREATE ROLE programadores;
 
GRANT SELECT,INSERT,UPDATE, DELETE ON northwind.suppliers TO ANALISTAS;
 
GRANT SELECT ON northwind.* TO estagiario;
 
GRANT ANALISTAS TO 'MARIA';
GRANT estagiario TO 'PEDRO';

revoke select on northwind.customers from 'joao';

revoke ANALISTAS from 'MARIA';
 
FLUSH PRIVILEGES;


drop user 'joao';
drop user 'MARIA';
drop user 'JOAQUIN';
drop user 'PEDRO';
drop role ANALISTAS;
drop role estagiario;
drop role programadores;


