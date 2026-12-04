/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - DML Commands
Topic        : Insertion,deletion,updation,select
Purpose      : Insert and perform dml commands on department,student and course tables. 
Author       : Sanjay
Date         : 04-12-2026
--------------------------------------------------
*/

use college_db;

-- Part A: Populating the Database

-- Insert values into department table
INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');

-- Insert values into student table
INSERT INTO student (student_name, email, age, admission_date, department_id) 
VALUES 
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- Insert values into department table
INSERT INTO course (course_name, course_code, course_duration, course_fee, course_status) 
VALUES 
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Part B: Modifying Data (UPDATE & DELETE)

-- Exercise 1: Update a single record
UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

-- Exercise 2: Update multiple records
UPDATE course
SET course_fee = course_fee * 1.10;

-- Exercise 3: Delete a record
DELETE FROM student
WHERE student_name = 'Amit Singh';

-- Exercise 4: Safe delete practice
DELETE FROM department
WHERE department_id = 3;

-- Part C: Altering Table Structure

-- Exercise 5: Add a new column
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- Exercise 6: Modify a column
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

-- Exercise 7: Drop a column
ALTER TABLE department
DROP COLUMN building;

-- Part D: Querying Data

-- Exercise 8: Basic filtering with AND/OR
SELECT * FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Pattern matching with LIKE
SELECT * FROM student
ORDER BY admission_date DESC;

-- Exercise 10: Sorting results
SELECT * FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Aggregation
-- Count
SELECT COUNT(*) AS total_students
FROM student;

-- Average
SELECT AVG(age) AS average_age
FROM student;

-- Exercise 12: Grouping data (GROUP BY)
SELECT department_id, COUNT(*) AS student_count
FROM student
GROUP BY department_id;

-- Exercise 13: Joining tables (INNER JOIN)
SELECT student.student_name,
       student.email,
       department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;