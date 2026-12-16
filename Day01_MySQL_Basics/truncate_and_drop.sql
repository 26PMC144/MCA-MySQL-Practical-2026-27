USE college_db; 
CREATE TABLE department_copy AS
SELECT * FROM department;
INSERT INTO department_copy
VALUES
(101, 'Computer Science'),
(102, 'Commerce'),
(103, 'Mathematics');
SELECT * FROM department_copy;
TRUNCATE TABLE department_copy;
SELECT COUNT(*) FROM department_copy;
TRUNCATE TABLE department;

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);
INSERT INTO temp_test
VALUES (1, 'Temporary record');
SELECT * FROM temp_test;
SHOW TABLES;
DROP TABLE IF EXISTS department_copy;