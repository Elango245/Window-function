create database student_details;
use student_details;
show tables;
create table Students(
student_id int primary key,
student_name varchar(20),
student_subject varchar(30),
student_mark int
);

insert into Students values(1,'Yokesh','English',85),(2,'Bala','Maths',80),(3,'Saran','Biology',70),(4,'Lokesh','English',85),
(5,'Yash','Maths',65),(6,'Arun','Computer Science',95),(7,'Ganesh','Biology',75),
(8,'Dhanush','Computer Science',77),(9,'Karthik','English',67),(10,'Raj','Maths',88);
alter table Students modify student_subject varchar(30);

#sum
select sum(student_mark) as Total from Students;
select student_name,student_subject,student_mark, sum(student_mark) over (order by student_mark) as Total_mark from Students;

select student_name,student_subject,student_mark, sum(student_mark) over (partition by student_subject order by student_mark) as Total_mark from Students;

#Rank
insert into Students values(11,'Andrew','Biology',78);
select student_name,student_subject,student_mark, rank() over (partition by student_subject order by student_mark) as Rank_no from Students;

#Lag and Lead
select student_name,student_subject,student_mark, lag(student_mark,1,0) over (partition by student_subject order by student_mark) as Low_mark,
student_name,student_subject,student_mark, lead(student_mark,1,0) over (partition by student_subject order by student_mark) as High_mark from Students;