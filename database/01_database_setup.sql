-- Smart College Document Management System
-- Oracle SQL database setup script
-- Review sample data and change demo values before using in a real database.

-- 1. USERS
CREATE TABLE USERS (
    user_id NUMBER GENERATED ALWAYS AS IDENTITY
        (START WITH 1 INCREMENT BY 1) PRIMARY KEY,
    name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    password VARCHAR2(100) NOT NULL,
    role VARCHAR2(20) NOT NULL,
    is_active NUMBER(1) DEFAULT 1 NOT NULL
);

-- 2. STUDENT
-- user_id uses NUMBER to match USERS.user_id.
CREATE TABLE STUDENT (
    student_id VARCHAR2(20) PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    gender VARCHAR2(10),
    contact_no VARCHAR2(15),
    parent_name VARCHAR2(50),
    department VARCHAR2(30) NOT NULL,
    year_of_study NUMBER(1) NOT NULL,
    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id)
        REFERENCES USERS(user_id)
);

-- 3. DOCUMENT_TYPE
CREATE TABLE DOCUMENT_TYPE (
    document_type_id NUMBER PRIMARY KEY,
    document_name VARCHAR2(50) UNIQUE NOT NULL,
    hod_approval_required VARCHAR2(3) NOT NULL
);

-- 4. DOCUMENT_REQUEST
CREATE TABLE DOCUMENT_REQUEST (
    request_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id VARCHAR2(20) NOT NULL
        REFERENCES STUDENT(student_id),
    document_type_id NUMBER NOT NULL
        REFERENCES DOCUMENT_TYPE(document_type_id),
    reason VARCHAR2(200) NOT NULL,
    request_date DATE DEFAULT SYSDATE,
    status VARCHAR2(20) DEFAULT 'Pending'
);

-- 5. APPROVAL
CREATE TABLE APPROVAL (
    approval_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    request_id NUMBER NOT NULL,
    approver_id NUMBER NOT NULL,
    approver_role VARCHAR2(20) NOT NULL,
    approval_status VARCHAR2(20) DEFAULT 'Pending',
    remarks VARCHAR2(200),
    approval_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_approval_request
        FOREIGN KEY (request_id)
        REFERENCES DOCUMENT_REQUEST(request_id),
    CONSTRAINT fk_approval_user
        FOREIGN KEY (approver_id)
        REFERENCES USERS(user_id)
);

-- 6. NOTIFICATION
-- student_id is nullable because notifications may target a user directly.
CREATE TABLE NOTIFICATION (
    notification_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id VARCHAR2(20)
        REFERENCES STUDENT(student_id),
    request_id NUMBER
        REFERENCES DOCUMENT_REQUEST(request_id),
    message VARCHAR2(300) NOT NULL,
    notification_date DATE DEFAULT SYSDATE,
    is_read VARCHAR2(1) DEFAULT 'N' NOT NULL
);

ALTER TABLE NOTIFICATION
ADD recipient_user_id NUMBER;

ALTER TABLE NOTIFICATION
ADD CONSTRAINT fk_notification_user
FOREIGN KEY (recipient_user_id)
REFERENCES USERS(user_id);

-- 7. STAFF_ADVISOR
CREATE TABLE STAFF_ADVISOR (
    advisor_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    department VARCHAR2(50) NOT NULL,
    CONSTRAINT fk_staff_advisor_user
        FOREIGN KEY (user_id)
        REFERENCES USERS(user_id)
);

-- 8. HOD
CREATE TABLE HOD (
    hod_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    department VARCHAR2(50) NOT NULL,
    CONSTRAINT fk_hod_user
        FOREIGN KEY (user_id)
        REFERENCES USERS(user_id)
);

-- 9. ADMIN
CREATE TABLE ADMIN (
    admin_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id NUMBER UNIQUE NOT NULL,
    department VARCHAR2(50),
    CONSTRAINT fk_admin_user
        FOREIGN KEY (user_id)
        REFERENCES USERS(user_id)
);

-- 10. ADMIN_PROCESS
CREATE TABLE ADMIN_PROCESS (
    process_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    request_id NUMBER NOT NULL,
    admin_id NUMBER NOT NULL,
    process_status VARCHAR2(30) DEFAULT 'Pending',
    remarks VARCHAR2(250),
    process_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_process_request
        FOREIGN KEY (request_id)
        REFERENCES DOCUMENT_REQUEST(request_id),
    CONSTRAINT fk_process_admin
        FOREIGN KEY (admin_id)
        REFERENCES ADMIN(admin_id)
);

-- 11. DOCUMENT_TYPE SAMPLE DATA
INSERT INTO DOCUMENT_TYPE
    (document_type_id, document_name, hod_approval_required)
VALUES
    (1, 'Bonafide Certificate', 'No');

INSERT INTO DOCUMENT_TYPE
    (document_type_id, document_name, hod_approval_required)
VALUES
    (2, '10th / 12th Marksheet', 'Yes');

INSERT INTO DOCUMENT_TYPE
    (document_type_id, document_name, hod_approval_required)
VALUES
    (3, 'Semester Marksheet', 'Yes');

INSERT INTO DOCUMENT_TYPE
    (document_type_id, document_name, hod_approval_required)
VALUES
    (4, 'Conduct Certificate', 'Yes');

INSERT INTO DOCUMENT_TYPE
    (document_type_id, document_name, hod_approval_required)
VALUES
    (5, 'Fee Receipt', 'No');

-- DEMO USER ROW:
-- Replace the demo values before running this insert.
-- The password shown here is only a placeholder; do not store real passwords
-- in a public repository. Production applications should store password hashes.
INSERT INTO USERS (name, email, password, role, is_active)
VALUES (
    'Demo Staff Advisor',
    'demo.advisor@example.com',
    'CHANGE_ME_BEFORE_USE',
    'Staff Advisor',
    1
);

COMMIT;

-- 12. BASIC CHECK QUERIES
SELECT * FROM STUDENT;

SELECT user_id, name
FROM USERS
WHERE email = 'demo.advisor@example.com';

-- Use this query to inspect the student table structure in SQL*Plus/SQL Developer:
-- DESC STUDENT;

-- JDBC PREPARED STATEMENT QUERY:
-- Keep the ? placeholder for use from Java PreparedStatement.
SELECT COUNT(*)
FROM NOTIFICATION n
JOIN STUDENT s ON n.student_id = s.student_id
WHERE s.user_id = ?
  AND n.is_read = 'N';
