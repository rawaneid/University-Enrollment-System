-- =============================================
-- Connected as: USER1
-- =============================================

-- 1. Insert Courses

INSERT INTO Courses
    (CourseID, Title, Department, Credits, Capacity)
VALUES
    (SEQ_COURSES.NEXTVAL, 'Database Systems',
     'Computer Science', 3, 30);

INSERT INTO Courses
    (CourseID, Title, Department, Credits, Capacity)
VALUES
    (SEQ_COURSES.NEXTVAL, 'Data Structures',
     'Computer Science', 4, 30);

INSERT INTO Courses
    (CourseID, Title, Department, Credits, Capacity)
VALUES
    (SEQ_COURSES.NEXTVAL, 'Machine Learning',
     'Artificial Intelligence', 3, 25);

INSERT INTO Courses
    (CourseID, Title, Department, Credits, Capacity)
VALUES
    (SEQ_COURSES.NEXTVAL, 'Computer Networks',
     'Information Technology', 3, 25);

INSERT INTO Courses
    (CourseID, Title, Department, Credits, Capacity)
VALUES
    (SEQ_COURSES.NEXTVAL, 'Software Engineering',
     'Computer Science', 3, 30);


-- 2. Insert Students

INSERT INTO Students
    (StudentID, Name, Phone)
VALUES
    (SEQ_STUDENTS.NEXTVAL, 'Ahmed Hassan', '01010000001');

INSERT INTO Students
    (StudentID, Name, Phone)
VALUES
    (SEQ_STUDENTS.NEXTVAL, 'Mariam Ali', '01010000002');

INSERT INTO Students
    (StudentID, Name, Phone)
VALUES
    (SEQ_STUDENTS.NEXTVAL, 'Omar Khaled', '01010000003');

INSERT INTO Students
    (StudentID, Name, Phone)
VALUES
    (SEQ_STUDENTS.NEXTVAL, 'Salma Mohamed', '01010000004');

INSERT INTO Students
    (StudentID, Name, Phone)
VALUES
    (SEQ_STUDENTS.NEXTVAL, 'Youssef Adel', '01010000005');

COMMIT;


-- 3. Verify Courses
SELECT * FROM Courses ORDER BY CourseID;

-- 4. Verify Students
SELECT * FROM Students ORDER BY StudentID;