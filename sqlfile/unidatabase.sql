CREATE TABLE students ( 
   student_id int primary key, 
   name varchar (50) not null,
   surname varchar (50),
   programme varchar (50),
   average decimal (10,1),
   enrollment_date date);

INSERT INTO students ("student_id","name","surname","programme","average","enrollment_date")
values
 ('1', 'Emma','Watson','Data Science','91.2','2023-08-25'),
 ('2','James','Rodriguez','Biotechnology','78.5','2022-08-25'),
 ('3','Priya','Patel','Robotics','98.0','2023-09-20'),
 ('4','Alex','Turner','Data Science','84.3','2021-09-5');

SELECT *FROM students

SELECT name ||' '|| surname AS full_name, programme
FROM students

select name, surname, average from students where average > 90.0

update students
set average = 85.5
where student_id ='2';

update students
set programme ='Data Science'
where student_id ='3'

delete from students
where student_id ='4'

insert into students (student_id,name,surname,programme,average,enrollment_date)
values ('5','Lucas','Kim','Cybersecurity','81.5','2025-11-13')

SELECT programme, COUNT(*) AS number_of_students
FROM students
GROUP BY programme

