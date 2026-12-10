
SELECT
    c.Department,
    COUNT(e.EnrollID) AS Total_Enrollments,
    NVL(ROUND(AVG(e.Grade), 2), 0) AS Average_Grade
FROM Courses c
LEFT JOIN Enrollments e
    ON c.CourseID = e.CourseID
    AND e.Status <> 'DROPPED'
GROUP BY c.Department
ORDER BY Average_Grade DESC;
