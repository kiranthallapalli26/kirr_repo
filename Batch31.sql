create database batch31

use batch31

create table student
(
	roll int,
	sname varchar(20),
	addr varchar(300),
	age int
)

create schema us

create table us.student
(
	roll int,
	sname varchar(20),
	addr varchar(30),
	age int
)

select * from student

--1st Method
insert into student values(101,'Sam','Mumbai',10)

--2nd Method
insert into student(roll,sname,addr,age) values(102,'Ram','Mumbai',10)

--3rd Method/NULL
insert into student(roll,sname,addr) values(103,'Ram','Mumbai')
insert into student(roll,sname,age) values(104,'Ram',10)

--4th Method/Blank
insert into student(roll,sname,addr,age) values(105,'Ram','Mumbai','')
insert into student(roll,sname,addr,age) values(106,'Ram','',10)

---Update
update student
set addr = 'Delhi' where roll = 104

select * from student
---Delete
delete from student where roll = 106
delete from student
delete student

---Truncate
truncate table student

---Drop
Drop table student


---Alter
--Add Single Column
alter table student
add email varchar(20)

--Add Multiple Column
alter table student
add email1 varchar(20),email2 varchar(20)

--Delete Existing Column
alter table student
drop column email

--Delete Multiple Existing Column
alter table student
drop column email1,email2

---Alter Existing Column
alter table student
alter column addr varchar(30)

---Rename Column
exec sp_rename 'student.sname','student_name','column'

---Rename Table
exec sp_rename 'student','student_new'


--- Distinct

select * from student

select distinct * from student ---Row Level
select distinct(roll),* from student ---Column Level
select count(distinct(roll)) from student

---Alias
select count(distinct(roll)) as unique_count from student
select count(distinct(roll)) unique_count from student
select count(distinct(roll)) 'unique count' from student

--------------------------------------------------------------------
--------------------------------------------------------------------

---OR
select * from customers where country = 'USA'
select * from customers where country = 'USA' OR country = 'UK' OR country = 'France' Or country = 'Germany'

---In
select * from customers where country in ('USA','UK','France','Germany')

---AND
select * from customers where country = 'USA' and City = 'Portland'

---Not
select * from customers where not country = 'USA'
select * from customers where country != 'USA'
select * from customers where country <> 'USA'
select * from customers where country not in ('USA')

---Order By
select * from customers order by customerName
select * from customers order by customerName asc
select * from customers order by customerName desc
select country,customername from customers order by country desc, customername asc
select country,city,customername from customers order by country desc,city asc, customername asc

---Top
select top(5) * from products order by price desc
select top(5) * from products order by price asc

---Between (>= and <=)
select * from products where price between 10 and 20
select * from products where price >= 10 and price <= 20

---Wildcard
select * from customers where customerName like 'A%'
select * from customers where customerName like '%n'
select * from customers where customerName like '_s%'
select * from customers where customerName like '__s%'
select * from customers where customerName like '%super%'
select * from customers where customerName like '_a_i%'


---Aggregate Function (Count,Sum,Min,Max,Avg)

select sum(price) as sumofprice from products
select min(price) as minofprice from products
select max(price) as maxofprice from products
select avg(price) as avgofprice from products
select count(price) as countofprice from products


----Group By
select * from customers
select country,city from customers group by country,city
select country, count(*) as custcount from customers group by country

select country, count(*) as custcount from customers
group by country
order by custcount desc

select top(5) country, count(*) as custcount from customers
group by country
order by custcount desc

---Having
select country, count(*) as custcount from customers
where country = 'USA'
group by country
order by custcount desc

select country, count(*) as custcount from customers
group by country
having count(*) > 5
order by custcount desc

---Join
create table student2(ID int, Name varchar (20), Address varchar(50))
create table class(ID int, class varchar (20), section varchar(20))
insert into student2 values (1,'a','patna')
insert into student2 values(2,'b','delhi')
insert into student2 values(3,'c','bombay')
insert into student2 values(4,'d','punjab')
insert into student2 values(5,'e','patna')

insert into class values(4,5,'c')
insert into class values(5,2,'a')
insert into class values(6,6,'a')
insert into class values(7,7,'b')
insert into class values(8,1,'a')

---Inner
select * from student2
join class
on student2.id = class.id

select * from student2
inner join class
on student2.id = class.id

---Left
select * from student2
left join class
on student2.id = class.id

---Right
select * from student2
right join class
on student2.id = class.id

---Full
select * from student2
full join class
on student2.id = class.id

select student2.id,student2.Name,student2.Address,class.id,class.class,class.section from student2
join class
on student2.id = class.id

select s.id,s.Name,s.Address,c.id,c.class,c.section from student2 as s
join class as c
on s.id = c.id
