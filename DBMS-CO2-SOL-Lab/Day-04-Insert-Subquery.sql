
-- Activity 4: INSERT using Subquery
-- Database: co2_placement_db
-- Eligibility: CGPA >= 8.0

USE co2_placement_db;

-- 1. Insert all eligible students using a subquery.
-- Avoid inserting students who already exist in ScholarshipStudents.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);

-- 2. Display all scholarship students.
SELECT * FROM ScholarshipStudents;


-- 3. Change the CGPA of one student so that
-- the student becomes eligible.
-- StudentID 5 currently has CGPA 7.20.

UPDATE Students
SET CGPA = 8.20
WHERE StudentID = 5;

-- Verify the updated CGPA.
SELECT * FROM Students
WHERE StudentID = 5;


-- 4. Insert newly eligible students using another subquery.

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT S.StudentID, S.StudentName, S.Department, S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);

-- 5. Verify the expected scholarship records.
SELECT * FROM ScholarshipStudents
ORDER BY StudentID;

SELECT COUNT(*) AS TotalScholarshipStudents
FROM ScholarshipStudents;
