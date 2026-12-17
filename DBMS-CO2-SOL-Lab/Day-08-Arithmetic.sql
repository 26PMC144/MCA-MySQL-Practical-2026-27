
-- Activity 8: Arithmetic Operators
-- Database: co2_placement_db
-- Objective: Perform calculations using SQL arithmetic operators.

USE co2_placement_db;

-- 1. Display programme fee with an additional Rs. 500 charge.
SELECT
    ProgramName,
    Fee,
    Fee + 500 AS Fee_With_Charge
FROM TrainingPrograms;

-- 2. Display programme fee after a 10% increase.
SELECT
    ProgramName,
    Fee,
    Fee * 1.10 AS Fee_After_Increase
FROM TrainingPrograms;

-- 3. Display programme fee after a 15% discount.
SELECT
    ProgramName,
    Fee,
    Fee * 0.85 AS Fee_After_Discount
FROM TrainingPrograms;

-- 4. Display CGPA multiplied by 10.
SELECT
    StudentName,
    CGPA,
    CGPA * 10 AS Percentage_Equivalent
FROM Students;

-- 5. Display CGPA and its difference from 8.0.
SELECT
    StudentName,
    CGPA,
    CGPA - 8.0 AS Difference_From_8
FROM Students;

-- 6. Display registration scores increased by 5 bonus marks.
SELECT
    RegistrationID,
    StudentID,
    Score,
    Score + 5 AS Score_With_Bonus
FROM Registrations;

-- 7. Display remaining fee after deducting Rs. 1,000 advance.
SELECT
    ProgramName,
    Fee,
    Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;
