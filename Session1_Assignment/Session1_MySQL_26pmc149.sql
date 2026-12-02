/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - Assignment
Topic        : library database and table creation
Purpose      : Create a database library_db and tables book,members
Author       : Sanjay
Date         : 02-12-2026
--------------------------------------------------
*/
-- Create database
CREATE DATABASE IF NOT EXISTS library_db;

-- Select the database for subsequent operations
USE library_db;

/* Create book and members table to maintain
library information.

Constraints used:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. DEFAULT
6. Check
*/

-- book table creation
CREATE TABLE book
(
    book_id int PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(50) NOT NULL ,

    isbn VARCHAR(15) unique,
    
    price int check (price>0),
    
    publication_year int check (publication_year >= 1900)
);



-- member table creation
CREATE TABLE members
(
    member_id int PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(30) NOT NULL ,

    email VARCHAR(25) unique,
    
    membership_type varchar(10) default 'Regular',
    
    age int check (age >= 18)
);

-- view table structure
desc book;
desc members;
show tables;
