
-- Activity 5: Transaction Management - COMMIT
-- Database: co2_placement_db

USE co2_placement_db;

-- 1. Display the existing fee of a selected programme.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;

-- Start a transaction.
START TRANSACTION;

-- 2. Increase the programme fee by 500.
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 101;

-- 3. Verify the updated fee.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;

-- 4. Permanently save the change.
COMMIT;

-- 5. Verify that the updated fee remains available.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 101;


