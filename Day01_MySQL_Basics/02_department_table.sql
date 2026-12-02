
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Department Table Creation
Purpose      : Creates the department table with
               primary key, unique and default rules
Author       : 26PMC144
Date         : 02-12-2026
--------------------------------------------------
*/


USE college_db;


CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);


DESCRIBE department;


SHOW TABLES;
