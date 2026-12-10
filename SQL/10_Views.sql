
-- Connected as: USER1

-- View 1: Enrollment details
CREATE OR REPLACE VIEW V_Enrollments_DETAILS AS
SELECT
    e.EnrollID,
    s.Name        AS Student_Name,
    c.Title       AS Course_Title,
    c.Department,
    c.Credits,
    e.EnrollDate,
    e.Grade,
    e.Status
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses  c ON e.CourseID  = c.CourseID;

-- View 2: Enrollments count and average grade per department
CREATE OR REPLACE VIEW V_Enrollments_SUMMARY AS
SELECT
    c.Department,
    COUNT(e.EnrollID)         AS Total_Enrollments,
    ROUND(AVG(e.Grade), 2)    AS Average_Grade     
FROM Enrollments e
JOIN Courses c ON e.CourseID = c.CourseID
WHERE e.Status <> 'DROPPED'
GROUP BY c.Department;

-- Allow USER2 to query the views 
GRANT SELECT ON V_Enrollments_DETAILS TO USER2;
GRANT SELECT ON V_Enrollments_SUMMARY TO USER2;

-- Show the output of both views
SELECT * FROM V_Enrollments_DETAILS ORDER BY EnrollID;
SELECT * FROM V_Enrollments_SUMMARY ORDER BY Department;