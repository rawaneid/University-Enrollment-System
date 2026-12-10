
CREATE OR REPLACE PROCEDURE ENROLL_STUDENT (
    p_course_id  IN NUMBER,
    p_student_id IN NUMBER
)
AS
    v_capacity       Courses.Capacity%TYPE;
    v_enrolled_count NUMBER;
    v_existing_count NUMBER;
BEGIN
    -- Get the course capacity
    SELECT Capacity
    INTO v_capacity
    FROM Courses
    WHERE CourseID = p_course_id;

    -- Count active enrollments in this course
    SELECT COUNT(*)
    INTO v_enrolled_count
    FROM Enrollments
    WHERE CourseID = p_course_id
      AND Status = 'ENROLLED';

    -- Check course capacity
    IF v_enrolled_count >= v_capacity THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Course capacity is full.'
        );
    END IF;

    -- Check if student already has a non-dropped enrollment
    SELECT COUNT(*)
    INTO v_existing_count
    FROM Enrollments
    WHERE CourseID = p_course_id
      AND StudentID = p_student_id
      AND Status <> 'DROPPED';

    IF v_existing_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Student is already enrolled in this course.'
        );
    END IF;

    -- Insert new enrollment
    INSERT INTO Enrollments (
        EnrollID,
        CourseID,
        StudentID,
        EnrollDate,
        Grade,
        Status
    )
    VALUES (
        SEQ_ENROLLMENTS.NEXTVAL,
        p_course_id,
        p_student_id,
        SYSDATE,
        NULL,
        'ENROLLED'
    );

END;
/

SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'ENROLL_STUDENT';

GRANT EXECUTE ON ENROLL_STUDENT TO USER2;