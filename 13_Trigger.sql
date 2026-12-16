-- =============================================
-- Connected as: USER1
-- Trigger: log every INSERT and UPDATE on Enrollments
-- =============================================

SET SERVEROUTPUT ON;

CREATE OR REPLACE TRIGGER TRG_ENROLLMENTS_LOG
AFTER INSERT OR UPDATE ON Enrollments
FOR EACH ROW
DECLARE
    v_action Enrollments_LOG.ActionType%TYPE;
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
    ELSE
        v_action := 'UPDATE';
    END IF;

    INSERT INTO Enrollments_LOG (LogID, EnrollID, ActionType, ActionTime)
    VALUES (SEQ_ENROLLMENTS_LOG.NEXTVAL, :NEW.EnrollID, v_action, SYSTIMESTAMP);
END;
/
SHOW ERRORS TRIGGER TRG_ENROLLMENTS_LOG;

SELECT TRIGGER_NAME, STATUS
FROM   USER_TRIGGERS
WHERE  TRIGGER_NAME = 'TRG_ENROLLMENTS_LOG';


-- Test 1: new INSERT (student 1 in course 3)
BEGIN
    ENROLL_STUDENT(3, 1);
END;
/

-- Test 2: UPDATE (grade the row that was just inserted)
UPDATE Enrollments
SET    Grade  = 88,
       Status = 'COMPLETED'
WHERE  StudentID = 1
AND    CourseID  = 3
AND    Status    = 'ENROLLED';

COMMIT;


-- Show the log contents
SELECT LogID, EnrollID, ActionType,
       TO_CHAR(ActionTime, 'DD-MON-YYYY HH24:MI:SS') AS ActionTime
FROM   Enrollments_LOG
ORDER  BY LogID;
