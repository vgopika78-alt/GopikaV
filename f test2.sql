create database Saravana_stores
use Saravana_stores
create table Products(product_id int, product_name varchar(100),category varchar(100),price int, stock int);
insert into Products values(111,"Saree","cloth",700,19),
(112,"Container","Plastic",80,90),
(113,"compact powder","Makeup items",900,02),
(114,"Pant","Cloth",100,01),
(115,"Drumstick","Vegtables",30,40);
select*from Products;
select * from Products where price>=10000;
update Products set price=1000 where product_name="Saree";
update Products set stock=100 where category="Plastic";
select product_name as p_name from Products;
select distinct product_name from Products;
delete from Products where product_id=114;