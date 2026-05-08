create database studentdetails;

use studentdetails;

select * from  studentdetails;

insert into studentdetails values(1, 'mohit', 20 , 'male');

insert into studentdetails values(2,'rohit',20,'male'),
(3, 'sana', 20 , 'female');

insert into studentdetails(id,name,age,gender) values(4,'javed', 21, 'male');

drop table studentdetails;

update studentdetails set name = 'rohit sharma' where id = 2; 

set sql_safe_updates = 0;

truncate table studentdetails;

delete from studentdetails where id = 1;

delete from studentdetails where id in(2,3);

delete from studentdetails;

alter table studentdetails add location varchar(20);

update studentdetails set location = 'India';

create table coursedetails(
course_id tinyint primary key,
course_name varchar(20) not null,
fees int check (fees > 0)
);

select * from coursedetails;

insert into coursedetails values(1, 'SQL', 15000),(2, 'Power BI', 10000);

create table studentInformation(
student_id int primary key,
name varchar(20),
age int check(age>18),
gender varchar(20),
course_id tinyint ,
foreign key(course_id) references coursedetails(course_id)
);

select * from studentinformation;

insert into studentinformation values(1,'Ram',20,'male', 1),(2,'Rohit',19,'male', 2), (3,'Rahul',19,'male', 2);

update studentdetails set location = 'Hyderabad' where id in(2,4);

update studentdetails set location = 'Delhi' where id = 1;

update studentdetails set location = 'Bangalore' where id = 3;

select student_ID, name, age from studentinformation;

select id, name, location from studentdetails where location = 'Hyderabad';

select count(*) as total_count from studentdetails;

select count(*) as total_count from studentdetails where location = 'Hyderabad';

INSERT INTO studentdetails (id, name, age, gender, location) VALUES
(5, 'Aarav', 22, 'male', 'Delhi'),
(6, 'Neha', 21, 'female', 'Mumbai'),
(7, 'Karan', 23, 'male', 'Bangalore'),
(8, 'Priya', 20, 'female', 'Kolkata'),
(9, 'Rahul', 22, 'male', 'Hyderabad');

select location, count(*) as countOfStudents from studentdetails group by location;

select location from studentdetails group by location;

select location, count(*) as countOfStudents from studentdetails 
group by location
having countOfStudents > 1;

select * from studentdetails order by name;

select * from studentdetails order by name desc;

select * from studentdetails limit 4;

-- CREATING ANOTHER DATABASE

create database bank;

use bank;

create table accountDetails(
	AccountId int primary key,
    name char(30) not null,
    age tinyint check(age > 18),
    accountType varchar(20),
    currentBalance int
);

select * from accountDetails;




