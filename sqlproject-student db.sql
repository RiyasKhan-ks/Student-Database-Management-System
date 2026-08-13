-- =====================================================
-- STUDENT DATABASE MANAGEMENT SYSTEM
-- MYSQL
-- =====================================================

DROP DATABASE IF EXISTS StudentDB;
CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M', 'F')),
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    City VARCHAR(50),
    State VARCHAR(50),
    ZipCode VARCHAR(20),
    EnrollmentDate DATE DEFAULT (CURDATE()),
    IsActive BOOLEAN DEFAULT 1
);

CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseCode VARCHAR(20) NOT NULL UNIQUE,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT NOT NULL CHECK (Credits BETWEEN 1 AND 6),
    Description VARCHAR(500),
    IsActive BOOLEAN DEFAULT 1
);

CREATE TABLE Instructors (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    HireDate DATE DEFAULT (CURDATE()),
    Department VARCHAR(50),
    IsActive BOOLEAN DEFAULT 1
);

CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE DEFAULT (CURDATE()),
    Grade CHAR(2) NULL CHECK (Grade IN ('A', 'B', 'C', 'D', 'F', 'I', 'W', NULL)),
    IsActive BOOLEAN DEFAULT 1,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE KEY (StudentID, CourseID)
);

CREATE TABLE CourseAssignments (
    AssignmentID INT AUTO_INCREMENT PRIMARY KEY,
    CourseID INT NOT NULL,
    InstructorID INT NOT NULL,
    Semester VARCHAR(20) NOT NULL,
    Year INT NOT NULL,
    IsActive BOOLEAN DEFAULT 1,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID),
    UNIQUE KEY (CourseID, Semester, Year)
);

CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    AttendanceDate DATE NOT NULL DEFAULT (CURDATE()),
    Status CHAR(1) NOT NULL CHECK (Status IN ('P', 'A', 'L')),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Students (FirstName, LastName, DateOfBirth, Gender, Email, Phone, City, State)
VALUES
('Rahul', 'Sharma', '2000-05-15', 'M', 'rahul.s@email.com', '9876543201', 'Mumbai', 'Maharashtra'),
('Priya', 'Patel', '2001-08-22', 'F', 'priya.p@email.com', '9876543202', 'Ahmedabad', 'Gujarat'),
('Amit', 'Singh', '1999-12-01', 'M', 'amit.s@email.com', '9876543203', 'Delhi', 'Delhi'),
('Sneha', 'Reddy', '2000-03-10', 'F', 'sneha.r@email.com', '9876543204', 'Bangalore', 'Karnataka'),
('Vikram', 'Kumar', '2001-07-19', 'M', 'vikram.k@email.com', '9876543205', 'Chennai', 'Tamil Nadu'),
('Neha', 'Joshi', '2000-11-25', 'F', 'neha.j@email.com', '9876543206', 'Pune', 'Maharashtra'),
('Arjun', 'Nair', '1999-09-30', 'M', 'arjun.n@email.com', '9876543207', 'Kochi', 'Kerala'),
('Meera', 'Iyer', '2001-02-14', 'F', 'meera.i@email.com', '9876543208', 'Hyderabad', 'Telangana'),
('Karan', 'Malhotra', '2000-06-07', 'M', 'karan.m@email.com', '9876543209', 'Chandigarh', 'Punjab'),
('Ananya', 'Gupta', '2001-04-18', 'F', 'ananya.g@email.com', '9876543210', 'Lucknow', 'Uttar Pradesh');

INSERT INTO Courses (CourseCode, CourseName, Credits, Description)
VALUES
('CS101', 'Introduction to Computer Science', 3, 'Fundamentals of programming'),
('CS201', 'Data Structures', 4, 'Advanced data organization'),
('CS301', 'Database Management Systems', 4, 'SQL and database design'),
('CS401', 'Operating Systems', 3, 'OS concepts and architecture'),
('CS501', 'Computer Networks', 3, 'Network protocols and security'),
('MA101', 'Mathematics I', 3, 'Calculus and algebra'),
('PH101', 'Physics I', 3, 'Mechanics and thermodynamics'),
('ENG101', 'Technical Writing', 2, 'Communication skills');

INSERT INTO Instructors (FirstName, LastName, Email, Phone, Department)
VALUES
('Dr. Raj', 'Kumar', 'raj.k@institute.edu', '9876543301', 'Computer Science'),
('Prof. Meera', 'Nair', 'meera.n@institute.edu', '9876543302', 'Computer Science'),
('Dr. Sunil', 'Rao', 'sunil.r@institute.edu', '9876543303', 'Mathematics'),
('Prof. Anita', 'Desai', 'anita.d@institute.edu', '9876543304', 'Physics'),
('Dr. Vikram', 'Singh', 'vikram.s@institute.edu', '9876543305', 'English'),
('Prof. Deepak', 'Sharma', 'deepak.s@institute.edu', '9876543306', 'Computer Science');

INSERT INTO Enrollments (StudentID, CourseID, Grade)
VALUES
(1, 1, 'A'), (1, 2, 'B'), (1, 3, 'A'),
(2, 1, 'B'), (2, 3, 'A'), (2, 4, 'B'),
(3, 2, 'C'), (3, 4, 'A'), (3, 5, 'B'),
(4, 1, 'A'), (4, 5, 'A'), (4, 6, 'B'),
(5, 2, 'B'), (5, 3, 'C'), (5, 7, 'A'),
(6, 1, 'A'), (6, 4, 'B'), (6, 8, 'A'),
(7, 3, 'B'), (7, 5, 'A'), (7, 6, 'C'),
(8, 2, 'A'), (8, 7, 'B'), (8, 8, 'B'),
(9, 1, 'B'), (9, 4, 'A'), (9, 5, 'A'),
(10, 3, 'A'), (10, 6, 'B'), (10, 8, 'A');

INSERT INTO CourseAssignments (CourseID, InstructorID, Semester, Year)
VALUES
(1, 1, 'Fall', 2024), (2, 2, 'Fall', 2024), (3, 1, 'Fall', 2024),
(4, 3, 'Fall', 2024), (5, 2, 'Fall', 2024), (6, 3, 'Fall', 2024),
(7, 4, 'Fall', 2024), (8, 5, 'Fall', 2024);

INSERT INTO Attendance (StudentID, CourseID, AttendanceDate, Status)
VALUES
(1, 1, '2024-10-01', 'P'), (1, 1, '2024-10-02', 'P'), (1, 1, '2024-10-03', 'P'),
(2, 1, '2024-10-01', 'P'), (2, 1, '2024-10-02', 'A'), (2, 1, '2024-10-03', 'P'),
(3, 2, '2024-10-01', 'P'), (3, 2, '2024-10-02', 'P'), (3, 2, '2024-10-03', 'L'),
(4, 3, '2024-10-01', 'A'), (4, 3, '2024-10-02', 'P'), (4, 3, '2024-10-03', 'P'),
(5, 4, '2024-10-01', 'P'), (5, 4, '2024-10-02', 'P'), (5, 4, '2024-10-03', 'P'),
(6, 5, '2024-10-01', 'P'), (6, 5, '2024-10-02', 'A'), (6, 5, '2024-10-03', 'A');

CREATE VIEW StudentCourseSummary AS
SELECT 
    s.StudentID,
    s.FirstName,
    s.LastName,
    COUNT(e.CourseID) AS TotalCourses,
    AVG(CASE 
        WHEN e.Grade = 'A' THEN 4.0
        WHEN e.Grade = 'B' THEN 3.0
        WHEN e.Grade = 'C' THEN 2.0
        WHEN e.Grade = 'D' THEN 1.0
        WHEN e.Grade = 'F' THEN 0.0
        ELSE 0.0
    END) AS GPA
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY s.StudentID;

CREATE VIEW CourseEnrollmentStats AS
SELECT 
    c.CourseID,
    c.CourseCode,
    c.CourseName,
    COUNT(e.StudentID) AS EnrolledStudents,
    AVG(CASE 
        WHEN e.Grade = 'A' THEN 4.0
        WHEN e.Grade = 'B' THEN 3.0
        WHEN e.Grade = 'C' THEN 2.0
        WHEN e.Grade = 'D' THEN 1.0
        WHEN e.Grade = 'F' THEN 0.0
        ELSE 0.0
    END) AS AvgGrade
FROM Courses c
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID;

DELIMITER //

CREATE PROCEDURE GetStudentEnrollments(IN studID INT)
BEGIN
    SELECT 
        s.StudentID,
        s.FirstName,
        s.LastName,
        c.CourseCode,
        c.CourseName,
        e.EnrollmentDate,
        e.Grade
    FROM Students s
    JOIN Enrollments e ON s.StudentID = e.StudentID
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE s.StudentID = studID;
END //

CREATE PROCEDURE GetCourseStudents(IN courseID INT)
BEGIN
    SELECT 
        s.StudentID,
        s.FirstName,
        s.LastName,
        s.Email,
        e.Grade,
        e.EnrollmentDate
    FROM Students s
    JOIN Enrollments e ON s.StudentID = e.StudentID
    WHERE e.CourseID = courseID;
END //

CREATE PROCEDURE UpdateStudentGrade(
    IN studID INT,
    IN courseID INT,
    IN newGrade CHAR(2)
)
BEGIN
    UPDATE Enrollments
    SET Grade = newGrade
    WHERE StudentID = studID AND CourseID = courseID;
END //

CREATE PROCEDURE GetAttendanceReport(IN studID INT)
BEGIN
    SELECT 
        c.CourseName,
        COUNT(a.AttendanceID) AS TotalDays,
        SUM(CASE WHEN a.Status = 'P' THEN 1 ELSE 0 END) AS PresentDays,
        SUM(CASE WHEN a.Status = 'A' THEN 1 ELSE 0 END) AS AbsentDays,
        SUM(CASE WHEN a.Status = 'L' THEN 1 ELSE 0 END) AS LateDays,
        ROUND((SUM(CASE WHEN a.Status = 'P' THEN 1 ELSE 0 END) / COUNT(a.AttendanceID)) * 100, 2) AS AttendancePercent
    FROM Students s
    JOIN Attendance a ON s.StudentID = a.StudentID
    JOIN Courses c ON a.CourseID = c.CourseID
    WHERE s.StudentID = studID
    GROUP BY c.CourseName;
END //

DELIMITER ;

CALL GetStudentEnrollments(1);
CALL GetCourseStudents(1);
CALL UpdateStudentGrade(1, 2, 'A');
CALL GetAttendanceReport(1);

SELECT * FROM StudentCourseSummary;
SELECT * FROM CourseEnrollmentStats;

SELECT 
    s.FirstName,
    s.LastName,
    s.Email,
    c.CourseName,
    e.Grade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE e.Grade = 'A'
LIMIT 10;

SELECT 
    c.CourseName,
    COUNT(e.StudentID) AS StudentCount
FROM Courses c
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseName
ORDER BY StudentCount DESC;

SELECT 
    s.FirstName,
    s.LastName,
    COUNT(e.CourseID) AS EnrolledCourses
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
GROUP BY s.StudentID
ORDER BY EnrolledCourses DESC
LIMIT 5;

SELECT 
    s.FirstName,
    s.LastName,
    COUNT(a.AttendanceID) AS TotalDays,
    SUM(CASE WHEN a.Status = 'P' THEN 1 ELSE 0 END) AS PresentDays,
    ROUND((SUM(CASE WHEN a.Status = 'P' THEN 1 ELSE 0 END) / COUNT(a.AttendanceID)) * 100, 2) AS AttendancePercent
FROM Students s
JOIN Attendance a ON s.StudentID = a.StudentID
GROUP BY s.StudentID
HAVING AttendancePercent < 75;