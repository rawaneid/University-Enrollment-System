-- =============================================
-- Deadlock Demonstration (Enrollments <-> Courses)
-- Session A = USER1, Session B = USER2
-- Run ONE step at a time, in order.
-- Do NOT run this file as a whole script (F5).
-- =============================================


-- Step 0: USER1 (start both sessions clean)
COMMIT;
-- Step 0: USER2
COMMIT;


-- Step 1: Connected as USER1 -> locks the Enrollments row
UPDATE Enrollments
SET    Grade = 95
WHERE  EnrollID = 1;


-- Step 2: Connected as USER2 -> locks the Courses row
UPDATE USER1.Courses
SET    Capacity = 35
WHERE  CourseID = 1;


-- Step 3: Connected as USER1 -> waits for USER2
UPDATE Courses
SET    Capacity = 40
WHERE  CourseID = 1;


-- Step 4: Connected as USER2 -> waits for USER1 (deadlock)
UPDATE USER1.Enrollments
SET    Grade = 80
WHERE  EnrollID = 1;

-- Oracle detects the deadlock after a few seconds and raises
-- ORA-00060: deadlock detected while waiting for resource
-- in ONE of the two sessions (usually USER1, Step 3).
-- Only that statement is rolled back. The other session keeps waiting.


-- Step 5: in the session that received ORA-00060
ROLLBACK;
-- The other session's waiting UPDATE completes now


-- Step 6: in the other session
ROLLBACK;


-- Step 7: Connected as USER1 (verify the data did not change)
SELECT EnrollID, Grade, Status FROM Enrollments WHERE EnrollID = 1;
SELECT CourseID, Title, Capacity FROM Courses WHERE CourseID = 1;
