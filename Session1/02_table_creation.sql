/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - MySQL Basics
Topic        : Table Creation
Purpose      : Create tables in college_db
Author       : Sanjay
Date         : 02-12-2026
--------------------------------------------------
*/

/*
Purpose:
Creates a Department table to maintain
college department information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
*/

USE college_db;

CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display the table structure
DESCRIBE department;
