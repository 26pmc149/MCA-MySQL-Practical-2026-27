/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Student Table Creation
Purpose      : Create student table in college_db
Author       : Sanjay
Date         : 02-12-2026
--------------------------------------------------
*/

/*
Purpose:
Creates a student table to maintain
student information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
*/
-- table creation
CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,

    student_name VARCHAR(60) NOT NULL,

    email VARCHAR(100) UNIQUE NOT NULL,

    age INT CHECK (age >= 18),

    admission_date DATE NOT NULL,

    status VARCHAR(20) DEFAULT 'Active',

    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Display the created table
DESCRIBE student;
-- Execute query
SHOW TABLES;