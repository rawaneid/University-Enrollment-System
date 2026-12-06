-- =============================================
-- Connected as: USER1
-- =============================================

SET SERVEROUTPUT ON;

BEGIN
    FOR rec IN (
        SELECT
            s.Name AS Student_Name,
            c.Title AS Course_Title,
            c.Department,
            e.EnrollDate,
            e.Grade,
            e.Status
        FROM Enrollments e
        JOIN Students s
            ON e.StudentID = s.StudentID
        JOIN Courses c
            ON e.CourseID = c.CourseID
        ORDER BY e.EnrollDate
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE('--------------------------------');
        DBMS_OUTPUT.PUT_LINE('Student Name: ' || rec.Student_Name);
        DBMS_OUTPUT.PUT_LINE('Course Title: ' || rec.Course_Title);
        DBMS_OUTPUT.PUT_LINE('Department: ' || rec.Department);

        DBMS_OUTPUT.PUT_LINE(
            'Enrollment Date: ' ||
            TO_CHAR(rec.EnrollDate, 'DD-MON-YYYY')
        );

        IF rec.Grade IS NULL THEN
            DBMS_OUTPUT.PUT_LINE('Grade: Not graded');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Grade: ' || rec.Grade);
        END IF;

        IF rec.Status = 'ENROLLED' THEN
            DBMS_OUTPUT.PUT_LINE('Status: Currently Enrolled');

        ELSIF rec.Status = 'COMPLETED' THEN
            DBMS_OUTPUT.PUT_LINE('Status: Course Completed');

        ELSIF rec.Status = 'DROPPED' THEN
            DBMS_OUTPUT.PUT_LINE('Status: Dropped');
        END IF;

        DBMS_OUTPUT.PUT_LINE('');
    END LOOP;
END;
/

-- Verify enrollment records
SELECT
    e.EnrollID,
    s.Name,
    c.Title,
    e.Status
FROM Enrollments e
JOIN Students s
    ON e.StudentID = s.StudentID
JOIN Courses c
    ON e.CourseID = c.CourseID
ORDER BY e.EnrollID;