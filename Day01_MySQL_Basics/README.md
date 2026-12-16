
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

17. The Two differences between TRUNCATE and DELETE
TRUNCATE TABLE	DELETE FROM
Removes all rows from a table quickly.	
Cannot use a WHERE clause.	
Resets AUTO_INCREMENT in MySQL.	
Causes an implicit commit in MySQL.	

DELETE FROM
Removes rows individually and can be slower for large tables.
Can use a WHERE clause to delete selected rows.
Does not normally reset AUTO_INCREMENT.
Can be rolled back when used inside a transaction with transactional tables.

<img width="1917" height="1017" alt="image" src="https://github.com/user-attachments/assets/34e2119c-b026-4701-b1d8-83cc45f138c7" />

18. Why will DROP TABLE department fail?
Explanation to write:

The department table is referenced by the student table through a FOREIGN KEY constraint. Therefore, MySQL prevents dropping the parent table while the foreign key relationship exists.

Steps to safely drop the table:
1. First, back up the required data.
2. Drop the FOREIGN KEY constraint from the student table.
3. Drop the student table or otherwise handle its dependent records, depending on the requirement.
4. Finally, drop the department table.

<img width="1917" height="1017" alt="image" src="https://github.com/user-attachments/assets/af5e0db0-a907-404b-a4dd-8f3f66fa8a06" />


## SQL Files
The SQL scripts for the practical exercises and individual assignment are available in this folder.

## Learning Outcome
Through this practical, I gained hands-on experience in creating databases and tables, applying constraints, inserting data and verifying database structures using MySQL Workbench.
