
-- Activity 9: Using DISTINCT
-- Database: co2_placement_db
-- Objective: Retrieve unique values from tables.

USE co2_placement_db;

-- 1. Display different departments.
SELECT DISTINCT Department
FROM Students;

-- 2. Display different cities.
SELECT DISTINCT City
FROM Students;

-- 3. Display different registration statuses.
SELECT DISTINCT Status
FROM Registrations;

-- 4. Display different semesters.
SELECT DISTINCT Semester
FROM Students;

-- 5. Display unique combinations of Department and City.
SELECT DISTINCT Department, City
FROM Students;

-- 6. Display different training programmes for which students have registered.
SELECT DISTINCT TP.ProgramName
FROM TrainingPrograms TP
INNER JOIN Registrations R
ON TP.ProgramID = R.ProgramID;
