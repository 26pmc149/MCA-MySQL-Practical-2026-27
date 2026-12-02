/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Insertion
Purpose      : Create Course table in college_db
Author       : Sanjay
Date         : 02-12-2026
--------------------------------------------------
*/
-- inserting values to department table
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');
-- view the records
select * from department;

-- inserting values to student table
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);
-- view the records
select * from student;


