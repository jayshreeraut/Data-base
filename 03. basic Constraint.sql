-- Constraint

Not null
default
check
auto_increment
enum
unique
primary key
foreign key


create database class1 ;

use class1 ;

#NOT NULL Constraint
CREATE TABLE Student(
Id INTEGER, 
LastName TEXT NOT NULL,
FirstName TEXT NOT NULL, 
City VARCHAR(35));

INSERT INTO Student VALUES(1, 'Hanks', null, 'New York'); 


#UNIQUE Constraint
CREATE TABLE ShirtBrands(Id INTEGER, BrandName VARCHAR(40) UNIQUE, Size VARCHAR(30));

INSERT INTO ShirtBrands(Id, BrandName, Size) VALUES(1, null, 38),
(2, 'Cantabil', 40); 


#CHECK Constraint
#CHECK (expression)  
CREATE TABLE Persons (  
    ID int NOT NULL,  
    `Name` varchar(45) NOT NULL,  
    Age int CHECK (Age>=18)  
);  


INSERT INTO Persons(Id, `Name`, Age)   
VALUES (1,'Robert', null), (2, 'Joseph', 35), (3, 'Peter', 40); 


#DEFAULT Constraint

CREATE TABLE Person (  
    ID int NOT NULL,  
    `Name` varchar(45) NOT NULL,  
    Age int,  
    City varchar(25) DEFAULT 'New York'  
);  

INSERT INTO Person(Id, `Name`, Age)   
VALUES (1,'Robert', 15),   
(2, 'Joseph', 35, 'California'),   
(3, 'Peter', 40, 'Alaska');  


#AUTO_INCREMENT Constraint

CREATE TABLE Animals(  
id int AUTO_INCREMENT,   
`name` CHAR(30) NOT NULL,   
PRIMARY KEY (id));  


INSERT INTO Animals ( `name`) VALUES   
('Tiger'),('Dog'),('Penguin'),   
('Camel'),('Cat'),('Ostrich'); 

CREATE TABLE Animal(  
id varchar(5) AUTO_INCREMENT,   
`name` CHAR(30) NOT NULL,   
PRIMARY KEY (id));  


-- ENUM Constraint

CREATE TABLE Shirts (    
    id INT PRIMARY KEY AUTO_INCREMENT,     
    `name` VARCHAR(35),     
    size ENUM('small', 'medium', 'large', 'x-large') );  

INSERT INTO Shirts(id, `name`, size)     
VALUES (1,'t-shirt', 'medium'),     
(2, 'casual-shirt', 'small'),     
(3, 'formal-shirt', 'large'),
(4, 'formal-shirt', "small"); 

select * from Shirts ;

desc Shirts ;

not null - unique, check, default, enum, 

unique - not null, check

default - not null, check, enum


create employees (
id int auto_increment primary key,
`name` varchar(20) not null,
age int check (age >= 21) not null default 21 ,
email varchar(20) unique not null,
department enum("account", "admin", "sales", "production", "HR") not null default "sales" ;

CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(20) NOT NULL,
    age INT NOT NULL DEFAULT 21 CHECK (age >= 21),
    email VARCHAR(50) UNIQUE NOT NULL,
    department ENUM('account', 'admin', 'sales', 'production', 'HR') 
        NOT NULL DEFAULT 'sales'
);


desc employees ;


select * from dress ;



