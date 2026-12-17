
-- Activity 3: Deleting Records
-- Database: co2_placement_db

USE co2_placement_db;

-- 1. Delete a registration using its RegistrationID.
DELETE FROM Registrations
WHERE RegistrationID = 12;

-- Verify
SELECT * FROM Registrations
WHERE RegistrationID = 12;


-- 2. Delete all cancelled registrations.
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- 3. Delete registrations belonging to a particular
-- training programme (ProgramID 103).
DELETE FROM Registrations
WHERE ProgramID = 103;

-- Verify
SELECT * FROM Registrations
WHERE ProgramID = 103;


-- 4. Verify that the intended records have been deleted.
SELECT * FROM Registrations
ORDER BY RegistrationID;


-- 5. Attempt to delete a student who has an associated
-- registration. This should demonstrate referential integrity.
DELETE FROM Students
WHERE StudentID = 1;

-- Check whether the student still exists.
SELECT * FROM Students
WHERE StudentID = 1;
