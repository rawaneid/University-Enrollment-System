SET SERVEROUTPUT ON;
-- F1
CREATE OR REPLACE FUNCTION fn_avg_grade_by_department (
    p_department IN VARCHAR2
) RETURN NUMBER
IS
    v_avg NUMBER;
BEGIN
    SELECT NVL(ROUND(AVG(e.Grade), 2), 0)
    INTO   v_avg
    FROM   Enrollments e
    JOIN   Courses c ON c.CourseID = e.CourseID
    WHERE  c.Department = p_department
    AND    e.Status <> 'DROPPED'
    AND    e.Grade IS NOT NULL;

    RETURN v_avg;
END fn_avg_grade_by_department;
/
SHOW ERRORS FUNCTION fn_avg_grade_by_department;

-- F2
CREATE OR REPLACE FUNCTION fn_total_credits_by_student (
    p_student_id IN NUMBER
) RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT NVL(SUM(c.Credits), 0)
    INTO   v_total
    FROM   Enrollments e
    JOIN   Courses c ON c.CourseID = e.CourseID
    WHERE  e.StudentID = p_student_id
    AND    e.Status IN ('ENROLLED', 'COMPLETED');

    RETURN v_total;
END fn_total_credits_by_student;
/
SHOW ERRORS FUNCTION fn_total_credits_by_student;

-- F3
CREATE OR REPLACE FUNCTION fn_top_student_name
RETURN VARCHAR2
IS
    v_name Students.Name%TYPE;
BEGIN
    SELECT Name
    INTO   v_name
    FROM (
        SELECT   s.Name
        FROM     Enrollments e
        JOIN     Students s ON s.StudentID = e.StudentID
        WHERE    e.Status <> 'DROPPED'
        AND      e.Grade IS NOT NULL
        GROUP BY s.StudentID, s.Name
        ORDER BY AVG(e.Grade) DESC, s.StudentID ASC
    )
    WHERE ROWNUM = 1;

    RETURN v_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END fn_top_student_name;
/
SHOW ERRORS FUNCTION fn_top_student_name;

-- Testing

-- F1
SELECT fn_avg_grade_by_department('Computer Science')        AS avg_cs   FROM dual;
SELECT fn_avg_grade_by_department('Information Technology') AS avg_it   FROM dual;
SELECT fn_avg_grade_by_department('Artificial Intelligence') AS avg_ai   FROM dual;
SELECT fn_avg_grade_by_department('No Such Department')      AS avg_none FROM dual;

-- F2
SELECT fn_total_credits_by_student(1) AS credits_ahmed   FROM dual;
SELECT fn_total_credits_by_student(2) AS credits_mariam  FROM dual; 
SELECT fn_total_credits_by_student(5) AS credits_youssef FROM dual; 
SELECT fn_total_credits_by_student(99) AS credits_none   FROM dual; 

-- F3
SELECT fn_top_student_name AS top_student FROM dual;

--all students with their total credits
SELECT s.StudentID, s.Name,
       fn_total_credits_by_student(s.StudentID) AS total_credits
FROM   Students s
ORDER  BY s.StudentID;