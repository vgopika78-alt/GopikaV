create database employee_information
use employee_information
create table Employees(emp_id int,emp_name varchar(100),department varchar(100),salary int,city varchar(100));
insert into Employees values(1,"Gopika","HR",30000,"Chennai"),
(2,"Arish","Manager",35000,"Manali"),
(3,"Divya","Helper",15000,"Erode"),
(4,"Balamurugan","CEO",100000,"Thiruthani"),
(5,"Fazludeen","Driver",10000,"Pudhupet");
select*from Employees;
select*from Employees where salary>=25000;
select*from Employees where department="HR";
update Employees set salary=20000 where emp_name ="Divya";
update Employees set city="Assam" where department="HR";
select emp_name na from Employees;
select distinct department from Employees;
select emp_name as Employee_Name from Employees;