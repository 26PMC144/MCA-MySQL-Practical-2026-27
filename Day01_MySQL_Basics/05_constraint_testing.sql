/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Constraint Testing
Purpose      : Tests SQL constraints using sample
               department and student records
Author       : Rithu Merin Raju
Date         : 02-12-2026
--------------------------------------------------
*/

USE college_db;

-- 1. Insert valid department records
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

-- 2. Display department records
SELECT * FROM department;

-- 3. Insert a valid student record
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- 4. Display student records
SELECT * FROM student;
-- Test 1: Duplicate Primary Key
INSERT INTO department
(department_id, department_name, building)
VALUES
(1, 'Mathematics', 'Block C');
INSERT INTO department (department_name, building)
VALUES (NULL, 'Block D');

INSERT INTO department (department_name, building)
VALUES (NULL, 'Block D');

INSERT INTO department (department_name, building)
VALUES ('Commerce', 'Block C');

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'rahul@gmail.com', 15, '2026-06-01', 1);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Neha', 'neha@gmail.com', 22, '2026-06-01', 99);

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anjali', 'anjali@gmail.com', 23, '2026-06-01', 1);

SELECT * FROM student;