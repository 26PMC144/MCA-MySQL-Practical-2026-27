SELECT student_id, student_name, department_id
FROM student
WHERE student_name = 'Arun Kumar';
UPDATE student
SET department_id = 2
WHERE student_id = 1;
SELECT * FROM student
WHERE student_id = 2;
SET SQL_SAFE_UPDATES = 0;
UPDATE course
SET course_fee = course_fee * 1.10;
SELECT * FROM course;
DELETE FROM student
WHERE student_name = 'Amit Singh';
DELETE FROM department
WHERE department_id = 3;
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);
DESCRIBE Student;
ALTER TABLE department
DROP COLUMN building;
describe department;
