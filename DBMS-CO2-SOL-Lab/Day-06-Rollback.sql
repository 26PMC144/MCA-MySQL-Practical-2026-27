
-- Activity 6: Transaction Management - ROLLBACK
-- Database: co2_placement_db

USE co2_placement_db;

-- 1. Display the current fee of a selected program.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

-- Start a transaction.
START TRANSACTION;

-- 2. Update the fee to an incorrect amount.
UPDATE TrainingPrograms
SET Fee = 9999
WHERE ProgramID = 102;

-- 3. Display the modified fee.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

-- 4. Undo the incorrect update.
ROLLBACK;

-- 5. Verify that the original fee is restored.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

-- 6. Perform another update and permanently save it.
START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 200
WHERE ProgramID = 102;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;

COMMIT;

-- Verify the committed fee.
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 102;
