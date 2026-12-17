-- User1 Grant CREATE SESSION to USER2
GRANT CREATE SESSION TO USER2 WITH ADMIN OPTION;


-- =============================================
-- Connected as: USER1
-- =============================================

-- Grant SELECT privileges
GRANT SELECT ON Courses TO USER2 WITH GRANT OPTION;
GRANT SELECT ON Students TO USER2;
GRANT SELECT ON Enrollments TO USER2;
GRANT SELECT ON Enrollments_LOG TO USER2;

-- Grant INSERT and UPDATE privileges
GRANT INSERT, UPDATE ON Enrollments TO USER2;
GRANT UPDATE ON Courses TO USER2;

-- Grant access to the enrollment sequence
GRANT SELECT ON SEQ_ENROLLMENTS TO USER2;
