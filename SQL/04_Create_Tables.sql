-- =============================================
-- Connected as: USER1
-- =============================================

-- 1. Create Courses table
CREATE TABLE Courses (
    CourseID NUMBER,
    Title VARCHAR2(100) NOT NULL,
    Department VARCHAR2(50) NOT NULL,
    Credits NUMBER(2) NOT NULL,
    Capacity NUMBER(3) NOT NULL,

    CONSTRAINT pk_courses PRIMARY KEY (CourseID),
    CONSTRAINT chk_courses_credits CHECK (Credits > 0),
    CONSTRAINT chk_courses_capacity CHECK (Capacity > 0)
);

-- 2. Create Students table
CREATE TABLE Students (
    StudentID NUMBER,
    Name VARCHAR2(100) NOT NULL,
    Phone VARCHAR2(20) NOT NULL,

    CONSTRAINT pk_students PRIMARY KEY (StudentID),
    CONSTRAINT uq_students_phone UNIQUE (Phone)
);

-- 3. Create Enrollments table
CREATE TABLE Enrollments (
    EnrollID NUMBER,
    CourseID NUMBER NOT NULL,
    StudentID NUMBER NOT NULL,
    EnrollDate DATE DEFAULT SYSDATE NOT NULL,
    Grade NUMBER(5,2),
    Status VARCHAR2(20) DEFAULT 'ENROLLED' NOT NULL,

    CONSTRAINT pk_enrollments PRIMARY KEY (EnrollID),

    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID),

    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),

    CONSTRAINT chk_enrollments_grade
        CHECK (Grade BETWEEN 0 AND 100),

    CONSTRAINT chk_enrollments_status
        CHECK (Status IN ('ENROLLED', 'COMPLETED', 'DROPPED'))
);

-- 4. Create sequences
CREATE SEQUENCE SEQ_COURSES
START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE SEQ_STUDENTS
START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE SEQ_ENROLLMENTS
START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE SEQUENCE SEQ_ENROLLMENTS_LOG
START WITH 1 INCREMENT BY 1 NOCACHE;

-- 5. Create Enrollments log table
CREATE TABLE Enrollments_LOG (
    LogID NUMBER,
    EnrollID NUMBER NOT NULL,
    ActionType VARCHAR2(10) NOT NULL,
    ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,

    CONSTRAINT pk_enrollments_log PRIMARY KEY (LogID),

    CONSTRAINT chk_enrollments_log_action
        CHECK (ActionType IN ('INSERT', 'UPDATE'))
);