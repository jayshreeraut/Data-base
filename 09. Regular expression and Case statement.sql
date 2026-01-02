use bulk_load ;

select * from sales ;


select * from sales where product_name regexp "color" ;

select * from sales where customer_name regexp "^o";

select * from sales where customer_name regexp "le$";

select * from sales where sales regexp "55";

select * from sales where customer_name regexp "^[ovy]";

SELECT * FROM sales WHERE customer_name REGEXP '^.{19}$';

select * from sales where customer_name Rlike "^e|^y" ;

select * from sales where customer_name Rlike "^e|y$" ;

select * from sales where country Rlike "^in..a" ;

select * from sales where country like "aus%";

select * from sales where country like "%d";

select * from sales where customer_name like "%jon%";

select * from sales where country like "in__a" ;

select * from sales where product_name like "%disk%card%" ;

select * from ml.computer ;

select * from ml.computer where `cpu` like "%2.5ghz%"  ;

CREATE TABLE employees21 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO employees21 (first_name, last_name, email) VALUES
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.org'),
('Alice', 'Johnson', 'alice.johnson@example.co.in'),
('Bob', 'Brown', 'bob102.brown@example.net'),
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.org'),
('Alice', 'Johnson', 'alice.johnson@got.co.in'),
('Bob', 'Brown', 'bob.brown@example.net'),
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.org'),
('Alice', 'Johnson', 'alice.johnson@example.com'),
('Bob', 'Brown', 'bob.brown123@example.net');

select * from employees21 ;

select * from employees21 where email like "%.org" ;

select * from employees21 where email like "%@%.%.%" ;

-- Case statments


select * from sales ;

select quantity, 
case
	when quantity < 100 then "low"
    when quantity > 500 then "high"
    else "Medium" 
end as qty_flage from sales ; 


select country, 
case 
	when country = "italy" then "Italy"
    when country = "france" then "France"
    when country = "germany" then "Germany"
    else null
end as new_country from sales 
where country in ("italy", "France", "germany");    

alter table sales
add column new_country varchar(20) after country ;

update sales 
set new_country = case
					when country = "italy" then "Italy"
					when country = "france" then "France"
					when country = "germany" then "Germany"
				end ;
                
select * from practice.dress ;


delete from practice.dress
where SleeveLength = case
						when SleeveLength = "halfsleeve" then "halfsleeve"
                        when Sleevelength = "sleevless" then "sleevless" 
                        end ;
                





    

   







