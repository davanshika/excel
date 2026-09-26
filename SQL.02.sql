create Database SalesAnalyticsDB;

Create table customers (
    id INT PRIMARY KEY,
    user_name VARCHAR(50) NOT NULL,
    age INT,
    country VARCHAR(50),
    amount_spend INT);

insert into customers Values
(101, 'Vanshika' , 20 , 'India' , 50000),
(102, 'Khwahish' , 22 , 'India' , 18000),
(103, 'Dhani' , 24 , 'UK' , 25000),
(104, 'Mauli' , 26 , 'USA' , 45500),
(105, 'Anurag' , 29 , 'China' , 35000),
(106, 'Sagar' , 31 , 'Japan' , 16000),
(107, 'Krish' , 33 , 'UK' , 55000),
(108, 'Priyansh' , 35 , 'USA' , 42000),
(109, 'Tej' , 37 , 'China' , 37000),
(110, 'Dev' , 39 , 'Japan' , 24000),
(111, 'Honey' , 40 , 'India' , 41000),
(112, 'Shreya' , 42 , 'UK' , 36000),
(113, 'Vidhi' , 44 , 'USA' , 40000),
(114, 'Vraj' , 46 , 'China' , 72500),
(115, 'Dhwani' , 48 , 'Japan' , 67000);

select * from customers;

select user_name, age, country from customers;

select user_name, country, amount_spend from customers;

select * 
from customers 
where amount_spend > 50000;

select *
from customers
where age < 30;

select * 
from customers 
where country = 'India';

select * 
from customers 
where amount_spend < 20000;

select * 
from customers
where age < 30 and amount_spend > 30000;

select * 
from customers 
where country = 'India' and amount_spend > 40000;

select * 
from customers
where country = 'India' or country = 'USA';

Select * 
from customers  
where (country = 'India' or country = 'USA') and amount_spend > 50000;

select * 
from customers
where not country = 'India';

select *
from customers
-- order by amount_spend asc;
order by amount_spend desc;

select user_name, age, country, amount_spend
from customers 
order by age asc;
 
select *
from customers
where age between 25 and 40 
and amount_spend > 30000 
and (country = 'India' or country = 'USA')
order by amount_spend desc;

select *
from customers
where age >= 30
and amount_spend > 40000
and not country = 'India'
order by amount_spend desc;