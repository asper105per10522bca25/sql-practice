create database besantsql;

use besantsql;
drop table users;

create table users
(
name varchar(255),
age int
);
select * from users;
alter table users change degree dept varchar (100);
ALTER TABLE users DROP COLUMN dept;
insert into users(name,age)values ('dev', 21);
insert into users(name,age)values('jee',21);
select * from users;
alter table users add salary varchar(100);
select* from users;
drop table users;
insert into users (name,age)values('je',20);
select * from users;

select name from users;
select name as user_name,age as user_age from users;

-- -----------------------------------------------------------------------------------------
drop table employe;
create table employe(
empid int,
name varchar(322),
age int
);
alter table employe add salary int;
alter table employe add designation varchar(100);
alter table employe add department varchar(100);
select *from employe;

insert into employe(empid,name,age,salary,designation,department)values
(101,'jeeva',21,5000,'dharmapuri','it'),
(102,'kith',21,5000,'dharmapuri','it'),
(103,'vela',21,5000,'dharmapuri','sales'),
(104,'dev',21,3000,'dharmapuri','manager');
select * from employe;


select *from employe;
-- view list 5000 
select name, salary from employe where salary >= 5000;
-- fetch name , designation of employe in it department
select name,designation,department from employe where department ="it";
-- fetch name,salary, of the sales team
select name,salary,department from employe where department = "sales";
-- display department , name salary as net salary for all employes
select department, name,salary as net_salary from employe;
-- operators there specialn charector  used to perform some operation
-- arithmatc + - * /
select name ,(salary +5000)as new_salary from employe;
select name from employe;
select* from employe;
select name,salary from employe;
alter table employe change salary sal int(100);
alter table employe change sal salary int(100);
select* from employe;
alter table employe ;
drop table employe;
-- --------------------------------------------------------------------------------------------------
-- ----------------------24 02 26--------------------------------------------------------  

use besantsql;
drop table users;
create table users(
name varchar(255),
age int
);
 insert into users (name,age) values ('amal', 20);
 drop table users;
 insert into users (name , age) values ('name1', 20),('name2',22),('name3',25),('name4' ,21);
 select * from users;
 select name from users;
 select age from users;
select age,name from users;
-- &
  -- Customers table-ல CustomerID = 1 இருக்கும் row-க்கு ContactName-ஐ மாற்றுகிறோம்
  set sql_safe_updates = 0;
UPDATE users SET age = 28 where name ='amal';
  set sql_safe_updates = 1;
  -- &
  -- Alias
  select name as user_Name , age as user_age from users;
  
  -- employee , empId, name, age, email, dept, designation , salary,
  drop table employe;
create table employe (
empId int,
name varchar(255),
age int,
email varchar(100),
department varchar(100),
designation varchar(100),
salary int,
hours_worked int,
lop_days int
);

select * from employe;

insert into employe values 
(1,'emp 1', 23, 'emp1@test.com','IT','software engineer',35000, 160,0),
(2,'emp 2', 28, 'emp2@test.com','IT','software engineer',55000, 145,2),
(3,'emp 3', 33, 'emp3@test.com','sales','sales head',28000, 180,5),
(4,'emp 4', 39, 'emp4@test.com','marketing','marketing manager',62000, 200,1),
(5,'emp 5', 46, 'emp5@test.com','management','cto',150000,110,0)
;
select * from employe;
select name,age from employe;
select name, department from employe;
select name, department, designation from employe;
select name, designation, salary from employe;

-- salary 50000 vida athikam list

select name, salary from employe where salary > 50000;


-- fetch name , designation of employees in IT department
-- it workers list
select name , designation, department from employe where department = "IT";


-- fetch name, salary , of the sales team
-- want sales 
select name,designation, salary from employe where department = "sales";

-- dispay department, name, salary as net salary for all employees
-- name change
select department, name , salary as net_salary from employe;

-- operators there are special characters used to perform some operation
-- arithmatic + - * /  salary add
select name , (salary + 5000) as new_Salary from employe; 


select name ,salary as current_salary, (salary + 5000) as new_Salary from employe;
select * from employe;

-- Find new salary is 10% increment is given to all employee
select name,salary as old_salary, salary +(salary * 0.08) as new_salary from employe;

-- find the per annum salary
-- find the salary after 2.6% professional tax is deducted
-- find the salary after a 7% income tax is deducted on top of the pt  
-- find per hour pay of each employee if the total work hour is 160 per month
 select name, salary as current_salary, salary*12 as ctc , 
 salary - (salary *0.026) as salary_after_pt ,
 ( salary - (salary *0.026)) - ( ( salary - (salary *0.026)) * 0.07) as inhand_salary 
 from employe;
 
 select name, salary / 160 as per_hour_pay from employe;
 select * from employe;
 
 -- ----------------------------------25-2-2026-----------------------------------------------------
 
-- comparison > <>=<=in
-- find employee whose work is less then 160 hr
select name, department, hours_worked from employe where hours_worked < 160;
select name, department, hours_worked from employe where hours_worked > 160;
select name, department, hours_worked from employe where hours_worked >= 160;

-- weite seperate queries to find emplloye who earns more then 11k, 50k,less then
select name, department,salary from employe where salary> 50000;
select name, department,salary from employe where salary> 100000;
select name, department,salary from employe where salary<50000;

-- find emp name as senior_emp, department,age of people above 40, above30 as sid,  below 30 as jr
select name as senior, department,age from employe where age> 40;
select name, department, age from employe where age between 30 and 40;
select name as jr , department, age from employe where age < 30;

-- ----------------------------------------------------------------------------------
-- subquery  in use
use besantsql;
select*from employe;
select name,department from employe where department in ('it');

select *from employe where department in ('sales');


select* from employe where name in(select name from student);

select name from employe where name='jeeva' and name in (select name from student );