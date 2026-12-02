-- EXPERIMENTS

-- Experiment 1 – Duplicate primary key
-- inserting a student with an existing student ID.
insert into student (student_id,student_name, email, age, admission_date, department_id)values(1,'Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- Experiment 2 – NULL in a NOT NULL column
-- inserting a student without providing a student name.
insert into student (student_id, email, age, admission_date, department_id)values(3, 'arun@gmail.com', 21, '2026-06-01', 1);

-- Experiment 3 – Duplicate email
-- inserting another student using arun@gmail.com.
insert into student (student_name, email, age, admission_date, department_id)values('Ajay','arun@gmail.com', 21, '2026-06-01', 1);

-- Experiment 4 – CHECK constraint violation
-- inserting a student with age 15.
insert into student (student_name, email, age, admission_date, department_id)values('Ajay','ajay@gmail.com', 15, '2026-06-01', 1);

-- Experiment 5 – FOREIGN KEY violation
-- inserting a student with department_id = 99, assuming that department does not exist.
insert into student (student_name, email, age, admission_date, department_id)values('Alex','alex@gmail.com', 24, '2026-06-01', 99);

-- Experiment 6 – DEFAULT constraint
-- Insert a valid student without specifying the status column.
insert into student (student_name, email, age, admission_date, department_id)values('Alwin','alwin@gmail.com', 25, '2026-06-01', 1);
