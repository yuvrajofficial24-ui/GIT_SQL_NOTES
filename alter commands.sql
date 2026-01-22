
This is Just For private  use and to learn it.

select * from practice_2;
rename table `practice(2)`TO `practice_2`;
select * from retailer_dataset_off;

USE XYZ;
DROP DATABASE XYZ;
CREATE TABLE RETAILER_INFO (Retailer VARCHAR(50),Retailer_ID INT PRIMARY KEY,
Invoice Date ,Region VARCHAR(50),State VARCHAR(50),
City VARCHAR(50),Beverage VARCHAR(50),
Brand VARCHAR(50),
Price_per_Unit DECIMAL(10,2),Unit_Sold INT,
Total_Sales DECIMAL(10,3),	Operating_Profit DECIMAL(10,3)
);
SELECT* FROM RETAILER_INFO;
ALTER TABLE Retailer_info
MODIFY COLUMN Total_Sales DECIMAL(10,2),
MODIFY COLUMN Operating_Profit DECIMAL(10,2);
alter table retailer_info modify column retailer_id varchar(10);
select* from retailer_dataset_off;
create database if not exists company;
select * from retailer_dataset_off;
-- insert into retailer_dataset_off
-- ("johnson","R1002","2024-10-28","south","california","san_francisco","mountain_dew","2","121","145.00","33.02");alter  table retailer_dataset_off

use spotify;
alter table retailer_dataset_off
add  Check (salary >=15000);
select retailer,Retailer ID Retailer ID, region from retailer_dataset_off;
select * from retailer_dataset_off where Region = "West";
select * from retailer_dataset_off where "Region" = "Texas" and "Total_sales" < "200";
select * from retailer_dataset_off;
select * from `retailer_dataset_off`
where Total_Sales between 200 and 800;
SELECT *FROM Retailer_dataset_off
order by Total_Sales desc;
SELECT * FROM Retailer_dataset_off
where `Region` = 'West'order by Total_Sales asc
;
select `Total_Sales`,`Retailer`, `Retailer Id`
from retailer_dataset_off
where region = 'West' and Total_Sales >500;
select count(Total_Sales)
from `Retailer_dataset_off`
WHERE `Region`= 'West';
use spotify;
select * from `Retailer_dataset_off`
where Region in ('West', 'East');
select * from `Retailer_dataset_off`
where `Beverage Brand` between 'F' AND 'P';
SELECT COUNT(State)
from Retailer_dataset_off
where `Beverage Brand` between "F" and "p";
select * from Retailer_dataset_off
where region not in ('West','East')
order by `Total_Sales` ASC
limit 5;
SELECT sum(TotaL_Sales)
from Retailer_dataset_off;

select * from Retailer_dataset_off;
select state ,count(state)
from Retailer_dataset_off
group by state
having max(`TotaL_Sales` <500);
select count(state)
from Retailer_dataset_off;


-- ALTER table Retailer_dataset_off
-- change `Total Sales` `Total_Sales` INT; but this allow you to change the column name or other modification using modify and change command
-- MODIFY COLUMN Total_Sales DECIMAL(10,2);--   Modify column only allow you to modify column datatype
select * from Retailer_dataset_off
where `Region` = 'West'
limit 3;

-- alter and change command 
-- alter table Retailer_dataset_off                  To add and modify col
-- add column age int not null default 19;       
-- alter table Retailer_dataset_off
-- modify age varchar(10);

-- alter table Retailer_dataset_off                   to rename table
-- rename to datasetdb;  
                               
-- alter table datasetdb                              To rename col
-- change `age` `Age` int;

-- select * from datasetdb;                          To delete col
-- alter table datasetdb                                   
-- drop column salary;

-- delete from merged_11                         to delete specific rows data
-- where `shuffle` = 'false'; 

set sql_safe_updates=0;   -- To turn off safe mode
select count(ts)
from merged_11;

create table coursedb(
student_id int primary key not null , course varchar(20)
);

insert into studentdb (student_id,name)
values
(101,'adam'),
(102,'bob'),
(103,'casey'
);


insert into coursedb (student_id,Course)
values
(102,'english'),
(105,'math'),
(103,'science'),
(107, 'hind'
);
alter table coursedb
change student_id course_id int;

select * from studentdb;
select * from coursedb;

--      JOINS : IN MYSQL 
-- --1) INNER JOIN:

select * from 
studentdb AS S
inner join coursedb AS C
on S.Student_id = C.Course_id;

-- 2) LEFT JOIN:
SELECT * FROM 
STUDENTDB AS s
left join coursedb as c
on s.student_id = c.course_id;

-- 3) right join
select * from                                        
studentdb as s
right join coursedb as c
on s.student_id = c.course_id;

select * from                                        
coursedb as c
right join studentdb as s
on c.course_id = s.student_id;

-- 3) full join

select * from 
studentdb as s 
left join coursedb as c
on s.student_id = c.course_id
UNION
select * from 
studentdb as s
right join coursedb AS c
on s.student_id = c.course_id;

-- 4)left exclusive joint
select * from 
studentdb AS s
left join coursedb as c
on s.student_id = c.course_id
where c.course_id is null;

-- 5) right exclusive join
select * from 
studentdb as s
right join coursedb as c
on s.student_id = c.course_id
where s.student_id is null; 

--  6)full exclusive join
select * from 
studentdb as s 
left join coursedb as c
on s.student_id = c.course_id
where c.course_id is null
UNION
select * from 
studentdb as s
right join coursedb AS c
on s.student_id = c.course_id
where s.student_id is null;

-- self join
select * from 
emp as e
join emp as m
on e.id = m.manager_id;

create table emp(
id int primary key,
name varchar(30),
manager_id int
);
insert into emp ( id , name, manager_id)
values
(101, "adam",103),
(102,"bob",104),
(103,"casey",null),
(104,"donald",103);
select * from emp;
-- union -- to obtain unique  values  
select name from emp
union
select name from emp;
-- union all to obtain all values as it is 
select * from emp
union all
select * from emp; 






 
