show databases ;

create database class1 ;

use class1 ;

show tables ;

create table students (id int, `name` varchar(10) ) ;

select * from students ;

describe students ;

insert into students values (1, "vijay") ;

insert into students values (2, "vijay2"),
(3, "vijay3"),
(4, "vijay4"),
(5, "vijay5") ;

alter table students 
add column age int ;


alter table students 
add column DOB varchar(10) after id ;

insert into students values ( 2, '2002-06-15', "vijay2",23 ) ;

insert into students values (2, null, "vijay2",23 ) ;

insert into students (id, dob, age)
values (2, '2002-06-17',26 ) ;

alter table students 
add column grade varchar(10) first ;

update students
set dob = "2000-01-01" where id = 5 ;

update students
set age = 25 where id = 2 ;

update students
set grade = "A"  ;

alter table students
modify dob date ;

delete from students
where grade = "A" ;

update students
set grade = null ;

alter table students
drop column grade ;


delete from students
where `name` is null ;

alter table students
rename column id to std_id ;

rename table students to `std` ;

truncate table `std` ;

select * from `std` ;

drop table `std` ;

drop database class1 ;

