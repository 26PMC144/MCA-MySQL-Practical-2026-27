
# Day 01 – MySQL Basics

## Overview
This practical focuses on the fundamentals of MySQL and MySQL Workbench. It covers database creation, table creation, data types, constraints and basic SQL operations.

## Objectives
- Understand MySQL Server and MySQL Workbench.
- Connect to the MySQL Server.
- Create and select databases.
- Create tables using different data types.
- Apply and test SQL constraints.
- View database and table structures.

## Software Used
- MySQL Server 8.0
- MySQL Workbench 8.0

## Practical Exercises

### 1. Database Creation
Created a database named `college_db` and selected it for further operations.

![Database Creation](screenshots/Database_Creation_ss.png)

### 2. Department Table
Created the department table using PRIMARY KEY, AUTO_INCREMENT, NOT NULL, UNIQUE and DEFAULT constraints.

![Department Table](screenshots/department_table_ss.png)

### 3. Student Table
Created the student table with appropriate data types and constraints, including a FOREIGN KEY referencing the department table.

![Student Table](screenshots/student_table_ss.png)

### 4. Course Table
Created the course table and applied constraints such as PRIMARY KEY, UNIQUE, CHECK and DEFAULT.

![Course Table](screenshots/course_table_ss.png)

### 5. Data Insertion and Constraint Testing
Inserted records and tested constraints using valid and invalid data. Observed how MySQL handles constraint violations.

![Data Insertion](screenshots/insertion_ss.png)

## Individual Assignment – Library Database

Created a database named `library_db` with two tables:

**BOOK**
- book_id
- title
- isbn
- price
- publication_year

**MEMBER**
- member_id
- member_name
- email
- membership_type
- age

Applied the required constraints and verified the table structures.

![Database Creation](screenshots/Database_Creation_ss.png)

![Department Table](screenshots/department_table_ss.png)

![Student Table](screenshots/student_table_ss.png)

![Course Table](screenshots/course_table_ss.png)

![Data Insertion](screenshots/insertion_ss.png)

![Library Database Assignment](screenshots/Session1_MySQL_26PMC144_ss.png)

## SQL Files
The SQL scripts for the practical exercises and individual assignment are available in this folder.

## Learning Outcome
Through this practical, I gained hands-on experience in creating databases and tables, applying constraints, inserting data and verifying database structures using MySQL Workbench.
