
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : Course Table Creation
Purpose      : Creates the course table with
               suitable data types and constraints
Author       : 26PMC144
Date         : 02-12-2026
--------------------------------------------------
*/


USE college_db;


CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(60) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    duration INT CHECK (duration > 0),
    course_fee DECIMAL(8,2) CHECK (course_fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);


DESCRIBE course;


SHOW TABLES;
