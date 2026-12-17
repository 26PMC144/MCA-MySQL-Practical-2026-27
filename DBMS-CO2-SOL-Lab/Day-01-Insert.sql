CREATE DATABASE co2_placement_db;
USE co2_placement_db;

-- CO2: College Training and Placement Management System

CREATE DATABASE IF NOT EXISTS co2_placement_db;

USE co2_placement_db;

-- Table 1: Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(30),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

-- Table 2: Training Programs
CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100),
    Trainer VARCHAR(60),
    Fee DECIMAL(10,2),
    Duration INT
);

-- Table 3: Registrations
CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);

-- Table 4: Scholarship Students
CREATE TABLE ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(60),
    Department VARCHAR(30),
    CGPA DECIMAL(3,2)
);

-- Verify tables
SHOW TABLES;

USE co2_placement_db;

INSERT INTO Students VALUES
(1, 'Arun Kumar', 'Male', 'Computer Science', 4, 8.50, 'Kochi'),
(2, 'Anjali Nair', 'Female', 'Commerce', 4, 9.10, 'Kottayam'),
(3, 'Rahul Das', 'Male', 'Computer Science', 3, 7.80, 'Thrissur'),
(4, 'Meera Thomas', 'Female', 'Mathematics', 4, 8.90, 'Tiruvalla'),
(5, 'Adithya Raj', 'Male', 'Commerce', 2, 7.20, 'Kollam'),
(6, 'Sneha Joseph', 'Female', 'Computer Science', 4, 9.40, 'Ernakulam'),
(7, 'Vishnu Menon', 'Male', 'Mathematics', 3, 8.10, 'Palakkad'),
(8, 'Diya Mathew', 'Female', 'Commerce', 2, 8.70, 'Alappuzha'),
(9, 'Nikhil Varma', 'Male', 'Computer Science', 4, 6.90, 'Kozhikode'),
(10, 'Aparna Suresh', 'Female', 'Mathematics', 3, 9.20, 'Pathanamthitta');

INSERT INTO TrainingPrograms VALUES
(101, 'Python Programming', 'John Mathew', 3000, 30),
(102, 'Web Development', 'Anu Thomas', 4500, 45),
(103, 'Data Science', 'Rahul Menon', 5000, 60),
(104, 'Cyber Security', 'David George', 4000, 40);

INSERT INTO Registrations VALUES
(1, 1, 101, '2026-12-01', 'Completed', 85),
(2, 2, 102, '2026-12-02', 'Registered', NULL),
(3, 3, 101, '2026-12-03', 'Completed', 72),
(4, 4, 103, '2026-12-04', 'Registered', NULL),
(5, 5, 104, '2026-12-05', 'Cancelled', NULL),
(6, 6, 103, '2026-12-06', 'Completed', 95),
(7, 7, 102, '2026-12-07', 'Completed', 80),
(8, 8, 104, '2026-12-08', 'Registered', NULL),
(9, 9, 101, '2026-12-09', 'Cancelled', NULL),
(10, 10, 103, '2026-12-10', 'Completed', 90),
(11, 1, 104, '2026-12-11', 'Registered', NULL),
(12, 6, 102, '2026-12-12', 'Completed', 88);

INSERT INTO ScholarshipStudents VALUES
(2, 'Anjali Nair', 'Commerce', 9.10),
(6, 'Sneha Joseph', 'Computer Science', 9.40),
(10, 'Aparna Suresh', 'Mathematics', 9.20);

SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;
SELECT * FROM ScholarshipStudents;


