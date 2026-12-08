/*
--------------------------------------------------
Course       : MCA Sem 2
Session      : Day 01 - Database Design and Implementation from a Scenario
Topic        : Database & Table Creation,insertion and testing
Purpose      : Creates a database named citycare_db and department,appointment,patient and doctor tables
Author       : Sanjay
Date         : 07-12-2026
--------------------------------------------------
*/

-- Creation

CREATE DATABASE citycare_db;

USE citycare_db;

-- 1.Department Table
-- Stores hospital department details.
-- UNIQUE prevents duplicate department names.

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);
desc department;

-- 2.Doctor Table
-- Stores doctor details.
-- Registration number and email must be unique.
-- Foreign key ensures that the department exists.

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);
desc doctor;

-- 3.Patient Table
-- Stores patient details.
-- Phone number must be unique.
-- CHECK restricts blood groups to standard types.

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN
        ('A+', 'A-', 'B+', 'B-',
         'AB+', 'AB-', 'O+', 'O-'))
);
desc patient;

-- 4.Appoinments Table
-- Stores appointments between doctors and patients.
-- Appointment status defaults to Scheduled.
-- Foreign keys ensure valid doctor and patient IDs.

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_datetime DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    CHECK (status IN
        ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
);
desc appointment;
show tables;

-- Insertion

-- Insert into department
INSERT INTO department
(department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

-- Insert into doctor
INSERT INTO doctor
(registration_number, full_name, specialization,
 email, department_id)
VALUES
('MED101', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@example.com', 1),
('MED102', 'Dr. Priya Nair', 'Pediatrician',
 'priya@example.com', 2);
 
 -- insert into patient
 INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Nair', '1998-05-15', '9876543210', 'A+'),
('Anjali Thomas', '2001-08-20', '9876543211', 'O+');

-- insert into appointment
INSERT INTO appointment
(doctor_id, patient_id, appointment_datetime)
VALUES
(1, 1, '2026-12-10 10:00:00'),
(2, 2, '2026-12-10 11:30:00');

-- Testing 
-- Test 1: Invalid department ID
INSERT INTO doctor
(registration_number, full_name, specialization,
 email, department_id)
VALUES
('MED103', 'Dr. John Mathew', 'Cardiologist',
 'john@example.com', 99);
 
 -- Test 2: Invalid blood group
 INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Kevin Joseph', '2000-06-10', '9876543212', 'C+');

-- Test 3: Duplicate phone number
INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Alan Thomas', '1999-04-12', '9876543210', 'B+');

-- Test 4: Doctor without a name
INSERT INTO doctor
(registration_number, full_name, specialization,
 email, department_id)
VALUES
('MED104', NULL, 'Cardiologist',
 'doctor4@example.com', 1);