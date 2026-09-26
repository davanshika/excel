create database SchoolDB;
create table Student(
Std_ID int primary key, Std_Name varchar(20), Age int, Course varchar(20), Marks int);

insert into Student values
(101, 'Vanshika Patel' , 19 , 'IMBA' , 85),
(102, 'Dhani Shah' , 19 , 'BCA' , 78),
(103, 'Dhruv Patel' , 21 , 'MCA' , 64),
(104, 'Krish Jadav' , 22 , 'CS' , 63),
(105, 'Khwahish Gandhi' , 20 , 'Bcom' , 90);

select * from Student;

create table Employees(
Emp_ID int primary key, Emp_Name varchar(20), Bonus_Percentage Decimal, Join_date Date, currently_working bit);

insert into Employees Values
(101, 'Vanshika Patel' , 1.3 , '2026-01-10' , 1),
(102, 'Dhani Shah' , 2.1 , '2025-10-20' , 0),
(103, 'Dhruv Patel' , 1.8 , '2025-12-25' , 1),
(104, 'Krish Jadav' , 3.3 , '2026-02-01' , 0),
(105, 'Khwahish Gandhi' , 2.2 , '2026-01-05', 1);

select * from Employees;

drop table Employees;