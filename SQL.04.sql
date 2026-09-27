create database salesanalysis;

create table sales_transaction (
    transaction_id int primary key,
    customer_name varchar(50),
    product_name varchar(50),
    category varchar(50),
    quantity int,
    unit_price int,
    discount int,
    city varchar(50),
    payment_mode varchar(50),
    salesperson varchar(50),
    customer_type varchar(50)
);

insert into sales_transaction Values
(1031, 'Raj Mehta' , 'MacBook Pro' , 'Electronics' , 2 , 125000 , 10 , 'Mumbai' , 'Online' , 'Rahul' , 'Premium'),
(1032, 'Priya Shah' , 'Office Chair' , 'Furniture' , 5 , 12000 , 8 , 'Mumbai' , 'Card' , 'Neha' , 'Regular'),
(1033, 'Rohan Patel' , 'Smartphone X' , 'Electronics' , 3 , 45000 , 12 , 'Ahmedabad' , 'UPI' , 'Amit' , 'Premium'),
(1034, 'Sneha Verma' , 'Refrigerator' , 'Appliances' , 1 , 68000 , 15 , 'Delhi' , 'Card' , 'Priya' , 'VIP'),
(1035, 'Karan Joshi' , 'Dining Table' , 'Furniture' , 4 , 18000 , 5 , 'Pune' , 'Cash' , 'Rahul' , 'Regular'),
(1036, 'Ananya Rao' , 'Laptop Air 14' , 'Electronics' ,	1 , 62000 , 7 , 'Bangalore' , 'Online' , 'Neha' , 'Premium'),
(1037, 'Vikram Singh' , 'Washing Machine' , 'Appliances' , 2 , 42000 , 18 , 'Jaipur' , 'UPI' , 'Amit' , 'Regular'),
(1038, 'Meera Kapoor' , 'Smartphone Pro' , 'Electronics' , 4 , 55000 , 20 , 'Mumbai' , 'Card' , 'Priya' , 'VIP0'),
(1039, 'Aditya Shah' , 'Sofa Set' , 'Furniture' , 3 , 35000 , 10 , 'Ahmedabad' , 'Online' , 'Rahul' , 'Premium'),
(1040, 'Ishita Patel' , 'Air Conditioner' , 'Appliances' , 2 , 58000 , 12 , 'Surat' , 'UPI' , 'Neha' , 'Premium'),
(1041, 'Raj Malhotra' , 'Gaming Laptop' , 'Electronics' , 2 , 95000 , 15 , 'Delhi' , 'Card' , 'Amit' , 'VIP'),
(1042, 'Kavya Desai' , 'Bookshelf' , 'Furniture' , 6 , 9000 , 5 , 'Pune' , 'Cash' , 'Priya' , 'Regular'),
(1043, 'Arjun Mehta' , 'Smart TV 55' , 'Electronics' , 2 , 72000 , 18 , 'Bangalore' , 'Online' , 'Rahul' , 'Premium'),
(1044, 'Nisha Sharma' , 'Microwave Oven' , 'Appliances' , 3 , 22000 , 8 , 'Ahmedabad' , 'UPI' , 'Neha' , 'Regular'),
(1045, 'Yash Patel' , 'Refrigerator Pro' , 'Appliances' , 1 , 82000 , 20 , 'Mumbai' , 'Card' , 'Amit' , 'VIP'),
(1046, 'Simran Kaur' , 'Office Desk' , 'Furniture' , 5 , 16000 , 12 , 'Delhi' , 'Online' , 'Priya' , 'Regular'),
(1047, 'Dev Kumar', 'Smartphone Ultra' , 'Electronics' , 3 , 68000 , 10 , 'Jaipur' , 'UPI' , 'Rahul' , 'Premium'),
(1048, 'Riya Shah',	'Washing Machine Pro', 'Appliances' , 4 , 48000 , 22, 'Surat' , 'Card' , 'Neha' , 'Premium'),
(1049, 'Manav Joshi', 'Premium Sofa' , 'Furniture' , 2 , 65000 , 15 , 'Ahmedabad ' , 'Online' , 'Amit' , 'VIP'),
(1050, 'Pooja Mehta', 'Tablet Pro' , 'Electronics' , 5 , 32000 , 8 , 'Pune' , 'UPI' , 'Priya' , 'Regular'),
(1051, 'Harsh Verma', 'Laptop Ultra' , 'Electronics' , 3 , 88000 , 25 , 'Mumbai' , 'Card' , 'Rahul' , 'VIP'),
(1052, 'Neel Shah',	'Air Conditioner Pro' ,	'Appliances' , 2 , 76000 , 10 , 'Delhi' , 'Online' , 'Neha' , 'Premium'),
(1053, 'Tanvi Rao',	'Dining Set' , 'Furniture' , 4 , 28000 , 18 , 'Bangalore' , 'Cash' , 'Amit' , 'Regular'),
(1054, 'Siddharth Patel', 'Smart TV Pro' , 'Electronics' , 6 , 60000 ,12 , 'Surat' , 'UPI' , 'Priya' , 'Premium'),
(1055, 'Aisha Khan', 'Double Door Refrigerator' , 'Appliances' , 2 , 92000 , 20 , 'Ahmedabad' , 'Card' , 'Rahul' , 'VIP'),
(1056, 'Mohit Singh', 'Executive Chair', 'Furniture' , 7 , 14000 , 10 , 'Jaipur' , 'Online' , 'Neha' , 'Regular'),
(1057, 'Diya Mehta', 'Gaming Monitor' ,	'Electronics' , 3 , 52000 , 15 , 'Delhi' , 'UPI' , 'Amit' , 'Premium'),
(1058, 'Varun Shah', 'Washing Machine' , 'Appliances' ,	5 , 38000 , 28 , 'Mumbai' , 'Cash' , 'Priya' , 'Regular'),
(1059, 'Isha Patel', 'Luxury Sofa' , 'Furniture' , 3 , 78000 , 12 , 'Pune' , 'Card' , 'Rahul' , 'VIP'),
(1060, 'Dhruv Sharma', 'Business Laptop' , 'Electronics' , 2 , 110000 , 18 , 'Bangalore' , 'Online' , 'Neha' , 'VIP');


select * from sales_transaction;

--01
select
    count(transaction_id) as total_transaction_id, 
    sum(quantity) as total_quantity_sold,
    sum(quantity * unit_price) as total_sales_value, 
    AVG(unit_price) as avg_unit_price,
    MAX(unit_price) as highest_unit_price,
    MIN(unit_price) as lowest_unit_price
from sales_transaction;

--02
select 
   category, 
   COUNT(transaction_id) as total_transaction_id,
   sum(quantity) as total_quantity_sold,
   sum(quantity * unit_price) as total_sales_value,
   AVG(unit_price) as avg_unit_price
from sales_transaction
group by category
order by total_sales_value desc; 

--03
select 
   salesperson,
   COUNT(transaction_id) as total_transaction_id,
   sum(quantity) as total_quantity_sold,
   sum(quantity * unit_price) as total_sales_value,
   AVG(unit_price) as avg_unit_price
from sales_transaction
group by salesperson
order by total_sales_value desc;

--04
select 
   city,
   COUNT(transaction_id) as total_transaction_id,
   sum(quantity) as total_quantity_sold,
   sum(quantity * unit_price) as total_sales_value,
   AVG(unit_price) as avg_unit_price
from sales_transaction
group by city
order by total_sales_value desc;

--05
select 
   customer_type,
   COUNT(transaction_id) as total_transaction_id,
   sum(quantity) as total_quantity_sold,
   sum(quantity * unit_price) as total_sales_value,
   AVG(unit_price) as avg_unit_price
from sales_transaction
group by customer_type
order by total_sales_value desc;

--06
select
   payment_mode,
   COUNT(transaction_id) as total_transaction_id,
   sum(quantity) as total_quantity_sold,
   sum(quantity * unit_price) as total_sales_value,
   AVG(unit_price) as avg_unit_price
from sales_transaction
group by payment_mode
order by total_sales_value desc;

--07
select 
     category,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(unit_price) as avg_unit_price
from sales_transaction
group by category
having sum(quantity * unit_price) > 300000;

--08
select 
     salesperson,
     COUNT(transaction_id) as total_transaction_id,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value
from sales_transaction
group by salesperson
having sum(quantity * unit_price) > 500000
order by total_sales_value desc;

--09
select 
     product_name,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(unit_price) as avg_unit_price
from sales_transaction
group by product_name
having sum(quantity) > 5
order by total_quantity_sold desc; 
 
 --10
select 
      category,
      customer_type = 'Premium',
      COUNT(transaction_id) as total_transaction_id,
      sum(quantity) as total_quantity_sold,
      sum(quantity * unit_price) as total_sales_value,
      AVG(unit_price) as avg_unit_price
from sales_transaction
group by category
having sum(quantity * unit_price) > 200000;

--11
select 
      salesperson,
      customer_type = 'VIP',
      COUNT(transaction_id) as total_transaction_id,
      sum(quantity) as total_quantity_sold,
      sum(quantity * unit_price) as total_sales_value
from sales_transaction
group by salesperson
having sum(quantity * unit_price) > 300000;

--12
select 
      city,
      COUNT(transaction_id) as total_transaction_id,
      sum(quantity) as total_quantity_sold,
      sum(quantity * unit_price) as total_sales_value
from sales_transaction
where payment_mode = 'Online' or  payment_mode = 'Card'
group by city
having sum(quantity * unit_price) > 300000;
 --13     
select 
     discount,
     COUNT(transaction_id) as total_transaction_id,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(unit_price) as avg_unit_price
from sales_transaction
group by discount
having count (*) >= 2;

--14
select 
     salesperson,
     category = 'Elecronics',
     count(transaction_id) as total_transaction_id, 
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value, 
     AVG(unit_price) as avg_unit_price,
     MAX(unit_price) as highest_unit_price
from sales_transaction
group by salesperson
having sum(quantity * unit_price) > 250000;

--15
select 
     city,
     category = 'Furniture',
     COUNT(transaction_id) as total_transaction_id,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(unit_price) as avg_unit_price
from sales_transaction
where quantity > 2 
group by city
having sum(quantity * unit_price) > 50000;

--16
select 
     salesperson,
     category = 'Appliances',
     COUNT(transaction_id) as total_transaction_id,
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(unit_price) as avg_unit_price
from sales_transaction
where not payment_mode = 'Cash' and discount < 20
group by salesperson
having sum(quantity * unit_price) > 100000;

--17
select
     customer_type,
     count(transaction_id) as total_transaction_id, 
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value, 
     AVG(unit_price) as avg_unit_price,
     MAX(unit_price) as highest_unit_price
from sales_transaction
where customer_type in ('Premium' , 'VIP')
group by customer_type
order by total_sales_value desc;
     
--18
select 
     salesperson,
     count(transaction_id) as total_transaction_id, 
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value,
     AVG(discount) as avg_discount
from sales_transaction
where discount > 15
group by salesperson 
having count(transaction_id) >=2;

--19
insert into sales_transaction Values
(1061, 'Dhani Shah', 'MacBook Pro' , 'Electronics' , 2 , 125000 , 15 , 'Mumbai' , 'Online' , 'Rahul' , 'Premium');

select * from sales_transaction; 

--20
select 
     salesperson,
     category,
     count(transaction_id) as total_transaction_id, 
     sum(quantity) as total_quantity_sold,
     sum(quantity * unit_price) as total_sales_value, 
     AVG(unit_price) as avg_unit_price,
     MAX(unit_price) as highest_unit_price,
     MIN(unit_price) as lowest_unit_price,
     AVG(discount) as avg_discount
from sales_transaction
where customer_type in ('Premium' , 'VIP') and 
    not payment_mode = 'Cash' and
    quantity > 1 and 
    discount < 20
group by salesperson , category
having sum(quantity * unit_price) > 200000 
order by total_sales_value desc;

    
