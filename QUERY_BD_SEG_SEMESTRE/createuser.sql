create user 'joaoj' identified by '12345';

select *from mysql.user;

grant select on northwind.custumers to 'Joaoj';
grant select on northwind.orders  to 'Joaoj';
grant select on northwind.products  to 'Joaoj';

flush privileges;