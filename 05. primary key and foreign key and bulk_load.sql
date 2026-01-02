use class1 ;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    `name` VARCHAR(100),
    age INT,
    city VARCHAR(100)
);

INSERT INTO students (student_id, `name`, age, city) VALUES
(1, 'John Doe', 18, 'New York'),
(2, 'Jane Smith', 17, 'Los Angeles'),
(3, 'Michael Johnson', 19, 'Chicago'),
(4, 'Emily Davis', 18, 'Houston');


CREATE TABLE courses (
    course_id INT,
    course_name VARCHAR(100),
    instructor VARCHAR(100),
    student_id int,
    FOREIGN KEY(student_id)
	REFERENCES students(student_id)
);

INSERT INTO courses (course_id, course_name, instructor, student_id) VALUES
(101, 'Mathematics', 'Prof. Smith', 1),
(102, 'Science', 'Dr. Johnson', 2),
(103, 'History', 'Prof. Brown', 3);


update courses 
set student_id = 5 where course_id = 1 ;

update students 
set student_id = 5 where student_id = 1 ;

delete from students
where student_id = 3 ;

delete from courses
where student_id = 3 ;


select * from students ;

select * from courses ;

desc students; 
----------------------------------------------------------------

CREATE TABLE students1 (
    student_id INT PRIMARY KEY,
    `name` VARCHAR(100),
    age INT,
    city VARCHAR(100)
);

INSERT INTO students1 (student_id, `name`, age, city) VALUES
(null, 'John Doe', 18, 'New York'),
(2, 'Jane Smith', 17, 'Los Angeles'),
(3, 'Michael Johnson', 19, 'Chicago'),
(4, 'Emily Davis', 18, 'Houston');


CREATE TABLE courses1 (
    course_id INT,
    course_name VARCHAR(100),
    instructor VARCHAR(100),
    student_id int,
    FOREIGN KEY(student_id)
	REFERENCES students1(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT INTO courses1 (course_id, course_name, instructor, student_id) VALUES
(101, 'Mathematics', 'Prof. Smith', null),
(102, 'Science', 'Dr. Johnson', 2),
(103, 'History', 'Prof. Brown', null);


select * from students1 ;

select * from courses1 ;

update students1 
set student_id = 5 where student_id = 1 ;

delete from students1
where student_id = 3 ;


create table emp (
id int primary key,
`name` varchar(20));

create table dept(
dept_id int,
dept_name varchar(20),
emp_id int,
foreign key (emp_id)
references emp(id) ) ;


create table salary (
pf int,
salary int,
emp_id int,
foreign key(emp_id)
references emp(id) ) ;


--------------------------------------------------


CREATE TABLE sales (
	order_id VARCHAR(15) NOT NULL, 
	order_date VARCHAR(15) NOT NULL, 
	ship_date VARCHAR(15) NOT NULL, 
	ship_mode VARCHAR(14) NOT NULL, 
	customer_name VARCHAR(22) NOT NULL, 
	segment VARCHAR(11) NOT NULL, 
	state VARCHAR(36) NOT NULL, 
	country VARCHAR(32) NOT NULL, 
	market VARCHAR(6) NOT NULL, 
	region VARCHAR(14) NOT NULL, 
	product_id VARCHAR(16) NOT NULL, 
	category VARCHAR(15) NOT NULL, 
	sub_category VARCHAR(11) NOT NULL, 
	product_name VARCHAR(127) NOT NULL, 
	sales DECIMAL(38, 0) NOT NULL, 
	quantity DECIMAL(38, 0) NOT NULL, 
	discount DECIMAL(38, 3) NOT NULL, 
	profit DECIMAL(38, 5) NOT NULL, 
	shipping_cost DECIMAL(38, 2) NOT NULL, 
	order_priority VARCHAR(8) NOT NULL, 
	`year` DECIMAL(38, 0) NOT NULL);
    

SET SESSION sql_mode = '';

load data infile 
'F:/sales_data_final.csv'
into table sales
fields terminated by ','
lines terminated by '\n'
ignore 1 rows;


select * from sales ;


