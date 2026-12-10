
-- Blocking Demonstration on Enrollments
-- Use 3 separate connections/worksheets:
--   Session A = USER1, Session B = USER2, Session C = MANAGER_USER
-- Run the steps in order.


-- Step 1: Connected as USER1 (do NOT commit)
SELECT SYS_CONTEXT('USERENV','SID') AS My_SID FROM dual;   

UPDATE Enrollments
SET    Grade = 90
WHERE  EnrollID = 1;


-- Step 2: Connected as USER2 (this will wait)
SELECT SYS_CONTEXT('USERENV','SID') AS My_SID FROM dual;   

UPDATE USER1.Enrollments
SET    Status = 'COMPLETED'
WHERE  EnrollID = 1;
-- The statement hangs: USER2 is blocked by USER1


-- Step 3: Connected as MANAGER_USER
-- (run it WHILE Step 2 is still waiting)                 
SELECT
    CASE WHEN s.blocking_session IS NULL
         THEN 'BLOCKER (Session A)'
         ELSE 'WAITING (Session B)'
    END AS session_role,
    s.username,
    s.sid,
    s.serial#,
    s.status,
    s.event,
    s.blocking_session
FROM   v$session s
WHERE  s.username IN ('USER1', 'USER2')
AND   (s.blocking_session IS NOT NULL
       OR s.sid IN (SELECT blocking_session
                    FROM   v$session
                    WHERE  blocking_session IS NOT NULL))
ORDER BY CASE WHEN s.blocking_session IS NULL THEN 0 ELSE 1 END;


-- Step 4: Connected as USER1
COMMIT;
-- Session B's UPDATE completes right after this


-- Step 5: Connected as USER2
COMMIT;

SELECT EnrollID, Grade, Status
FROM   USER1.Enrollments
WHERE  EnrollID = 1;
-- Expected: Grade = 90, Status = COMPLETED


-- Step 6: Connected as MANAGER_USER                      
-- Re-run the Step 3 query: it should return NO ROWS,
-- which proves the blocking is released.