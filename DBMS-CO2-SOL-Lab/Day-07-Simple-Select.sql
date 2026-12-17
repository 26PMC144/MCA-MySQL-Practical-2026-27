
-- Activity 7: Simple SELECT Statements
-- Database: co2_placement_db
-- Objective: Retrieve information from the database tables.

USE co2_placement_db;

-- 1. Display all records from Students.
SELECT * FROM Students;

-- 2. Display all records from TrainingPrograms.
SELECT * FROM TrainingPrograms;

-- 3. Display all records from Registrations.
SELECT * FROM Registrations;

-- 4. Display StudentName, Department and CGPA.
SELECT StudentName, Department, CGPA
FROM Students;

-- 5. Display ProgramName and Fee.
SELECT ProgramName, Fee
FROM TrainingPrograms;

-- 6. Display StudentID, ProgramID and Status.
SELECT StudentID, ProgramID, Status
FROM Registrations;

-- 7. Display student names and CGPAs using meaningful aliases.
SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Grade Point Average'
FROM Students;
