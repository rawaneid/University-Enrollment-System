-- =============================================
-- Connected as: USER2
-- =============================================

-- Enrollment 1: Ahmed Hassan - Database Systems
INSERT INTO USER1.Enrollments
    (EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
    (USER1.SEQ_ENROLLMENTS.NEXTVAL,
     1, 1, SYSDATE, NULL, 'ENROLLED');

-- Enrollment 2: Mariam Ali - Data Structures
INSERT INTO USER1.Enrollments
    (EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
    (USER1.SEQ_ENROLLMENTS.NEXTVAL,
     2, 2, SYSDATE, 85, 'COMPLETED');

-- Enrollment 3: Omar Khaled - Machine Learning
INSERT INTO USER1.Enrollments
    (EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
    (USER1.SEQ_ENROLLMENTS.NEXTVAL,
     3, 3, SYSDATE, NULL, 'ENROLLED');

-- Enrollment 4: Salma Mohamed - Computer Networks
INSERT INTO USER1.Enrollments
    (EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
    (USER1.SEQ_ENROLLMENTS.NEXTVAL,
     4, 4, SYSDATE, 72, 'COMPLETED');

-- Enrollment 5: Youssef Adel - Software Engineering
INSERT INTO USER1.Enrollments
    (EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
    (USER1.SEQ_ENROLLMENTS.NEXTVAL,
     5, 5, SYSDATE, NULL, 'DROPPED');

COMMIT;


-- Verify enrollment records
SELECT
    e.EnrollID,
    s.Name,
    c.Title,
    e.EnrollDate,
    e.Grade,
    e.Status
FROM USER1.Enrollments e
JOIN USER1.Students s
    ON e.StudentID = s.StudentID
JOIN USER1.Courses c
    ON e.CourseID = c.CourseID
ORDER BY e.EnrollID;