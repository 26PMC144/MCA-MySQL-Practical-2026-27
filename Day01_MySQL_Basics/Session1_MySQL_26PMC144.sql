
/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - Individual Assignment
Topic        : Library Management Database
Purpose      : Creates library_db with BOOK and
               MEMBER tables using constraints
Author       : Rithu Merin Raju
Register No. : 26PMC144
Date         : 02-12-2026
--------------------------------------------------
*/


CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(8,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);


CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(20) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);


SHOW TABLES;


DESCRIBE book;
DESCRIBE member;
