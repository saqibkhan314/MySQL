create database test;

show databases;

use test;


create table employees(
  employee_id int primary key auto_increment,
  first_name varchar(50) not NULL,
  last_name varchar(50) not NULL,
  hire_date date default (CURRENT_DATE()),
  email varchar(50) unique,
  phone_number varchar(50) unique,
  salary decimal(10,2) check (salary > 10000),
  employment_status enum('active', 'on leave', 'terminated') default 'active',
  created_at timestamp default current_timestamp,
  updated_at timestamp default current_timestamp on update current_timestamp
)

insert into employees(
  -- employee_id,
  first_name,
  last_name,
  -- hire_date,
  email,
  phone_number,
  salary,
  employment_status
) values(
  'salman',
  'khan',
  'salman@gmail.com',
  '8637256645',
  20000,
  'active'

)


 select * from employees




create table departments(
  department_id int primary key auto_increment,
  department_name varchar(100) not null,
  location varchar(100),
  created_at timestamp default current_timestamp,
  updated_at timestamp default current_timestamp on update current_timestamp
)

insert into departments (department_name, location)
values
('IT','Building A'),
('HR', 'Building B'),
('Sales', 'Building C')

select * from departments
   
   



/* suppose once we have created a table and 2nd time if we want to add the new column or something else then we can use =====>> alter table table_name add column column_name datatype */


alter table employees add column description varchar(100)

/* alter table command with contraints*/


  alter table employees add column emergency_contact varchar(100) not null check (emergency_contact regexp '^[A-Za-z ]+: [0-9+-]+$')   -- this is will give error as we have not provided any default value for not null and in check regexp doesn't found so that is also null so null doesn't match with no of regexp..............so mysql refuses to add changes

  




  alter table employees
  rename column description to decript  --this is used to rename the column

  alter table employees 
  drop decript

/*

constraint ===>>> it means if we want apply rule in some column then constraint is used.

not null ===>>> means first name of any user can't be kept empty it must be filled 

primary key ====>>> means by applying the column is unique and not null means can't be kept empty...............like this there is another constarint called "unique" it si also used for same purpose but it allows null


primary key and unique creates index in which column we are using it .........bcoz of this searching becomes faster


auto_increment ====>> it means if employee id is given by employee then  assign that but if the employee id is not given by employee then choose the highest employee_id from the column and add 1 to it and assign that



default 'give something' ===>>> the default is what when user has not given something then it's default value will be assigned

default (CURRENT_DATE()) ====>>>> it will employee doen't give the employee date then its current date will be assigned

check (salary > 10000) ====>>> user can only enter salary > 10000

enum() ======>>>>> set of possible values like true or false or something very less like active', 'on leave', 'terminated'


timestamp default current_timestamp =======>>>>> Whenever you insert a record without specifying created_at, MySQL fills it automatically with the exact timestamp (date + time) at that moment. (format : YYYY-MM-DD HH:MM:SS)
*/













