/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Course Table Creation
Purpose      : Create Course table in college_db
Author       : Sanjay
Date         : 02-12-2026
--------------------------------------------------
*/

/*
Purpose:
Creates a course table to maintain
course information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. Check
*/
-- table creation
CREATE TABLE course
(
	course_ID INT PRIMARY KEY AUTO_INCREMENT,
    
    course_name VARCHAR(50) NOT NULL,
    
    course_code INT UNIQUE,
    
    course_duration INT CHECK (course_duration>0),
    
    course_fee DECIMAL(10, 2) CHECK (course_fee >= 0),
    
    course_status VARCHAR(10) DEFAULT 'Active'
);

-- Shows the created table's structure
DESCRIBE course;

