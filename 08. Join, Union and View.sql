secreate database class1 ;

use class1 ;

create table if not exists course (
course_id int ,
course_name varchar(50),
course_desc varchar(60),
course_tag varchar(50)) ;


create table if not exists student(
student_id int ,
student_name varchar(30),
student_mobile int ,
student_course_enroll varchar(30),
student_course_id int ) ;


insert into course values(101 , 'fsda' , 'full stack data analytics' , 'Analytics'),
(102 , 'fsds' , 'full stack data analytics' , 'Analytics'),
(103 , 'fsds' , 'full stack data science' , 'DS'),
(104 , 'big data' , 'full stack big data' , 'BD'),
(105 , 'mern' , 'web dev' , 'mern'),
(106 , 'blockchain' , 'full stack blockchain' , 'BC'),
(101 , 'java' , 'full stack java' , 'java'),
(102 , 'testing' , 'full testing ' , 'testing '),
(105 , 'cybersecurity' , 'full stack cybersecurity' , 'cybersecurity'),
(109 , 'c' , 'c language' , 'c'); 

insert into student values(301 , "sudhanshu", 3543453,'yes', 101),
(302 , "sudhanshu", 3543453,'yes', 102),
(301 , "sudhanshu", 3543453,'yes', 105),
(302 , "sudhanshu", 3543453,'yes', 106),
(303 , "sudhanshu", 3543453,'yes', 101),
(304 , "sudhanshu", 3543453,'yes', 108),
(305 , "sudhanshu", 3543453,'yes', 105),
(306 , "sudhanshu", 3543453,'yes', 107),
(306 , "sudhanshu", 3543453,'yes', 103) ;


select * from course ;

select * from student ;

select course.course_id, course.course_name, student.student_course_id, student.student_name
from course join student 
on course.course_id = student.student_course_id ;


select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c join student s
on c.course_id = s.student_course_id ;

-- inner, left, right, cross, full join


select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c left join student s
on c.course_id = s.student_course_id ;


select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c right join student s
on c.course_id = s.student_course_id ;

select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c right join student s
on c.course_id = s.student_course_id where c.course_id is null;


select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c cross join student s
on c.course_id = s.student_course_id ;


-- Create the employees table
CREATE TABLE employees (
    employee_id INT,
    `name` VARCHAR(50),
    manager_id INT
);

-- Insert demo data into the employees table
INSERT INTO employees (employee_id, `name`, manager_id) VALUES
(1, 'Alice', NULL),
(2, 'Bob', 1),
(3, 'Charlie', 1),
(4, 'David', 2),
(5, 'Eva', 2);


SELECT 
    e1.`name` AS employee_name,
    e2.`name` AS manager_name
FROM employees e1 right join employees e2
on e1.manager_id = e2.employee_id;


-- Create the employees table
CREATE TABLE employees1 (
    emp_id INT,
    emp_name VARCHAR(50),
    dept_id INT
);

-- Create the departments table
CREATE TABLE departments (
    dept_id INT,
    dept_name VARCHAR(50)
);


-- Insert data into the employees table
INSERT INTO employees1 (emp_id, emp_name, dept_id) VALUES
(1, 'John', 101),
(2, 'Alice', 102),
(3, 'Bob', 101),
(4, 'Diana', 103);

-- Insert data into the departments table
INSERT INTO departments (dept_id, dept_name) VALUES
(101, 'HR'),
(102, 'Finance'),
(103, 'IT');


SELECT * 
FROM employees1 
NATURAL JOIN departments;


-- union

CREATE TABLE Employees2 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100)
);

INSERT INTO Employees2 (EmployeeID, Name, Email) VALUES
(4, 'Alice Smith', 'alice@example.com'),
(5, 'Bob Johnson', 'bob@example.com'),
(6, 'Charlie Brown', 'charlie@example.com');





CREATE TABLE Contractors (
    ContractorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100)
);

INSERT INTO Contractors (ContractorID, Name, Email) VALUES
(4, 'David Wilson', 'david@example.com'),
(5, 'Eva Green', 'eva@example.com'),
(6, 'Bob Johnson', 'bob.johnson@example.com');  -- Note the duplicate name


select * from employees2 
union 
select * from contractors ;

select name, email from employees2 
union 
select name, email from contractors ;

select EmployeeID, email from employees2 
union 
select email , name  from contractors ;


select name, email from employees2 
union 
select name, email  from contractors ;

select name, email from employees2 
union all
select name, email  from contractors ;

-- view 

select * from student ;

create view v1 as select student_id, student_mobile, student_name from student ;

select * from v1 where student_id > 303;

create view v2 as select c.course_id, c.course_name, s.student_course_id, s.student_name
from course c join student s
on c.course_id = s.student_course_id ;


select * from v2 ;
