-- Activity 2: UPDATE Records
-- Database: co2_placement_db

USE co2_placement_db;

-- 1. Change the city of a student whose StudentID is specified.
UPDATE Students
SET City = 'Kochi'
WHERE StudentID = 3;

SELECT * FROM Students
WHERE StudentID = 3;


-- 2. Update the CGPA of a particular student.
UPDATE Students
SET CGPA = 9.00
WHERE StudentID = 1;

SELECT * FROM Students
WHERE StudentID = 1;


-- 3. Increase the fee of a selected training programme by 10%.
UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 101;

SELECT * FROM TrainingPrograms
WHERE ProgramID = 101;


-- 4. Change the status of a student's registration
-- from Registered to Completed.
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 2
AND Status = 'Registered';

SELECT * FROM Registrations
WHERE RegistrationID = 2;


-- 5. Update the scores of all students registered
-- for a particular training programme.
UPDATE Registrations
SET Score = 85
WHERE ProgramID = 102;

SELECT * FROM Registrations
WHERE ProgramID = 102;


-- 6. Update the status of all registrations
-- belonging to a particular programme.
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 104;

SELECT * FROM Registrations
WHERE ProgramID = 104;
