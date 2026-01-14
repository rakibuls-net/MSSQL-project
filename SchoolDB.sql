-- Step 1: Create the database
CREATE DATABASE SchoolDB;

USE SchoolDB;

-- Step 2: Teachers Table
CREATE TABLE Teachers (
    TeacherID INT PRIMARY KEY IDENTITY(1,1),
    [Name] NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(20),
    Department NVARCHAR(100)
);

-- Step 3: Subjects Table
CREATE TABLE Subjects (
    SubjectID INT PRIMARY KEY IDENTITY(1,1),
    SubjectName NVARCHAR(100) NOT NULL,
    Code NVARCHAR(20) UNIQUE
);




-- Step 4: Classrooms Table
CREATE TABLE Classrooms (
    ClassroomID INT PRIMARY KEY IDENTITY(1,1),
    RoomNumber NVARCHAR(20) NOT NULL,
    Capacity INT
);


-- Step 5: Class Schedules Table
CREATE TABLE ClassSchedules (
    ScheduleID INT PRIMARY KEY IDENTITY(1,1),
    TeacherID INT,
    SubjectID INT,
    ClassroomID INT,
    DayOfWeek NVARCHAR(20),        -- eg: Monday, Tuesday
    StartTime TIME,
    EndTime TIME,

    FOREIGN KEY (TeacherID) REFERENCES Teachers(TeacherID),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID),
    FOREIGN KEY (ClassroomID) REFERENCES Classrooms(ClassroomID)
);
INSERT INTO Teachers (Name, Email, Phone, Department)
VALUES
('Rahim Uddin', 'rahim@example.com', '01700000001', 'Science'),
('Karim Hossain', 'karim@example.com', '01700000002', 'Arts'),
('Nasima Begum', 'nasima@example.com', '01700000003', 'Commerce'),
('Jamal Khan', 'jamal@example.com', '01700000004', 'Mathematics'),
('Sabina Yasmin', 'sabina@example.com', '01700000005', 'Computer Science');


INSERT INTO Subjects (SubjectName, Code)
VALUES
('Mathematics', 'MATH101'),
('English Literature', 'ENG202'),
('Accounting', 'ACC301'),
('Physics', 'PHY112'),
('Computer Programming', 'CSE150');

INSERT INTO Classrooms (RoomNumber, Capacity)
VALUES
('A101', 40),
('B202', 35),
('C303', 50),
('D404', 30),
('E505', 60);

INSERT INTO ClassSchedules (TeacherID, SubjectID, ClassroomID, DayOfWeek, StartTime, EndTime)
VALUES
(1, 4, 1, 'Sunday', '09:00', '10:30'),   -- Rahim teaches Physics in A101
(2, 2, 2, 'Monday', '10:45', '12:15'),   -- Karim teaches English Literature in B202
(3, 3, 3, 'Tuesday', '11:00', '12:30'),  -- Nasima teaches Accounting in C303
(4, 1, 4, 'Wednesday', '08:30', '10:00'),-- Jamal teaches Mathematics in D404
(5, 5, 5, 'Thursday', '10:00', '11:30'); -- Sabina teaches Programming in E505

SELECT 
    cs.ScheduleID,
    t.Name AS TeacherName,
    s.SubjectName,
    c.RoomNumber,
    cs.DayOfWeek,
    cs.StartTime,
    cs.EndTime
FROM ClassSchedules cs
JOIN Teachers t ON cs.TeacherID = t.TeacherID
JOIN Subjects s ON cs.SubjectID = s.SubjectID
JOIN Classrooms c ON cs.ClassroomID = c.ClassroomID;

SELECT cs.ScheduleID, t.Name as Teacher_Name
FROM ClassSchedules cs
LEFT JOIN Teachers t ON cs.TeacherID = t.TeacherID;

SELECT cs.ScheduleID, t.Name
FROM ClassSchedules cs
RIGHT JOIN Teachers t ON cs.TeacherID = t.TeacherID;

SELECT *
FROM Teachers
WHERE Name LIKE '%Hossain';

CREATE LOGIN user_viewer WITH PASSWORD = 'abc123';
CREATE LOGIN user_editor WITH PASSWORD = 'abc123';

USE SchoolDB;
GO

-- Create user from login
CREATE USER viewer_user FOR LOGIN user_viewer;
CREATE USER editor_user FOR LOGIN user_editor;

GRANT SELECT ON Teachers TO viewer_user;
GRANT SELECT ON Subjects TO viewer_user;
GRANT SELECT ON ClassSchedules TO viewer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON Teachers TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON Subjects TO editor_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ClassSchedules TO editor_user;

  

