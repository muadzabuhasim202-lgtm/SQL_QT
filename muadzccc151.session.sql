CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'student' 
);

-- 2. SCHOOL TABLE
CREATE TABLE school (
    school_id SERIAL PRIMARY KEY,
    school_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    campus VARCHAR(50)
);

-- 3. BUILDING TABLE
CREATE TABLE building (
    building_id SERIAL PRIMARY KEY,
    school_id INT REFERENCES school(school_id) ON DELETE CASCADE,
    building_name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE
);

-- 4. ROOM TABLE
CREATE TABLE room (
    room_id SERIAL PRIMARY KEY,
    building_id INT REFERENCES building(building_id) ON DELETE CASCADE,
    room_number VARCHAR(20) NOT NULL,
    capacity INT
);

-- 5. DEPARTMENT TABLE
CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    school_id INT REFERENCES school(school_id) ON DELETE CASCADE,
    department_name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE
);

-- 6. PROFESSOR TABLE
CREATE TABLE professor (
    professor_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE SET NULL,
    department_id INT REFERENCES department(department_id),
    employee_number VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- 7. SEMESTER TABLE
CREATE TABLE semester (
    semester_id SERIAL PRIMARY KEY,
    academic_year VARCHAR(20) NOT NULL, 
    term VARCHAR(20) NOT NULL           
);

-- 8. COURSE TABLE
CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES department(department_id),
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_title VARCHAR(150) NOT NULL,
    credits INT DEFAULT 3
);

-- 9. STUDENT TABLE 
CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE SET NULL,
    student_number VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);

-- 10. STUDENTS TABLE 
CREATE TABLE students (
    student_id INT REFERENCES student(student_id) ON DELETE CASCADE,
    school_id INT REFERENCES school(school_id),
    current_year_level INT,
    status VARCHAR(20) DEFAULT 'Active', 
    PRIMARY KEY (student_id)
);

-- 11. CLASS TABLE 
CREATE TABLE class (
    class_id SERIAL PRIMARY KEY,
    course_id INT REFERENCES course(course_id) ON DELETE CASCADE,
    professor_id INT REFERENCES professor(professor_id) ON DELETE SET NULL,
    room_id INT REFERENCES room(room_id) ON DELETE SET NULL,
    semester_id INT REFERENCES semester(semester_id) ON DELETE CASCADE,
    section VARCHAR(10) NOT NULL,
    schedule_day VARCHAR(20), 
    schedule_time TIME
);

-- 12. ENROLL TABLE
CREATE TABLE enroll (
    enroll_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES student(student_id) ON DELETE CASCADE,
    class_id INT REFERENCES class(class_id) ON DELETE CASCADE,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    final_grade DECIMAL(3,2) DEFAULT NULL
);

-- 13. ATTENDANCE TABLE
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    enroll_id INT REFERENCES enroll(enroll_id) ON DELETE CASCADE,
    attendance_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(10) NOT NULL CHECK (status IN ('Present', 'Absent', 'Late', 'Excused'))
);




INSERT INTO users (fullname, email, password_hash, role) VALUES 
('Juan Dela Cruz', 'juan@school.edu', 'hash123', 'student'),
('Dr. Maria Santos', 'maria.santos@school.edu', 'hash456', 'professor');


INSERT INTO school (school_name, address, campus) VALUES 
('Main State University', 'Manila, Philippines', 'Main Campus');


INSERT INTO building (school_id, building_name, code) VALUES (1, 'Engineering Building', 'ENG');
INSERT INTO room (building_id, room_number, capacity) VALUES (1, 'Room 301', 40);


INSERT INTO department (school_id, department_name, code) VALUES (1, 'College of Computer Studies', 'CCS');
INSERT INTO professor (user_id, department_id, employee_number, first_name, last_name, email) VALUES 
(2, 1, 'PROF-2026-01', 'Maria', 'Santos', 'maria.santos@school.edu');
INSERT INTO course (department_id, course_code, course_title, credits) VALUES 
(1, 'IT211', 'Database Management Systems', 3);


INSERT INTO semester (academic_year, term) VALUES ('2026-2027', '1st Semester');
INSERT INTO student (user_id, student_number, first_name, last_name, date_of_birth, gender) VALUES 
(1, 'STUD-2026-0001', 'Juan', 'Dela Cruz', '2005-06-15', 'Male');
INSERT INTO students (student_id, school_id, current_year_level, status) VALUES (1, 1, 2, 'Active');


INSERT INTO class (course_id, professor_id, room_id, semester_id, section, schedule_day, schedule_time) VALUES 
(1, 1, 1, 1, 'BSIT-2A', 'Mon/Wed', '09:00:00');
INSERT INTO enroll (student_id, class_id) VALUES (1, 1);
INSERT INTO attendance (enroll_id, status) VALUES (1, 'Present');