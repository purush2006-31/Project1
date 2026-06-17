CREATE DATABASE placement_management;
USE placement_management;

# MODULE 1 : DEPARTMENT MANAGEMENT
# Task 1
CREATE TABLE departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

# Task 2
INSERT INTO departments VALUES
(1,'CSE'),
(2,'ECE'),
(3,'EEE'),
(4,'Mechanical'),
(5,'Civil');

# MODULE 2 : STUDENT MANAGEMENT

# Task 3
CREATE TABLE students(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    cgpa DECIMAL(3,2),
    dept_id INT,
    FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
);

# Task 4
INSERT INTO students(student_name,email,phone,cgpa,dept_id) VALUES
('Vamsi','vamsi@gmail.com','9876543210',8.90,1),
('Saran','saran@gmail.com','9876543211',8.20,1),
('Priya','priya@gmail.com','9876543212',9.10,2),
('Rahul','rahul@gmail.com','9876543213',7.80,1),
('Anjali','anjali@gmail.com','9876543214',8.70,3),
('Kumar','kumar@gmail.com','9876543215',7.50,4),
('Sneha','sneha@gmail.com','9876543216',9.30,2),
('Arjun','arjun@gmail.com','9876543217',8.10,5),
('Deepika','deepika@gmail.com','9876543218',8.60,3),
('Rakesh','rakesh@gmail.com','9876543219',7.90,4);

# Task 5
SELECT * FROM students;

# MODULE 3 : COMPANY MANAGEMENT

# Task 6
CREATE TABLE companies(
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    package_lpa DECIMAL(4,2)
);

# Task 7
INSERT INTO companies VALUES
(101,'TCS','Hyderabad',4.50),
(102,'Infosys','Bangalore',5.50),
(103,'Accenture','Chennai',6.00),
(104,'Wipro','Pune',5.00),
(105,'Cognizant','Hyderabad',7.00);

# Task 8
SELECT * FROM companies;

# MODULE 4 : JOB OPENINGS

# Task 9
CREATE TABLE jobs(
    job_id INT PRIMARY KEY,
    company_id INT,
    role_name VARCHAR(100),
    min_cgpa DECIMAL(3,2),
    FOREIGN KEY(company_id) REFERENCES companies(company_id)
);

# Task 10
INSERT INTO jobs VALUES
(1,101,'Java Developer',7.00),
(2,102,'Python Developer',7.50),
(3,103,'Full Stack Developer',8.00),
(4,104,'Data Analyst',7.00),
(5,105,'Software Engineer',8.00);

# Task 11
SELECT * FROM jobs;

# MODULE 5 : STUDENT APPLICATIONS

# Task 12
CREATE TABLE applications(
    application_id INT PRIMARY KEY,
    student_id INT,
    job_id INT,
    status VARCHAR(20),
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(job_id) REFERENCES jobs(job_id)
);

# Task 13
INSERT INTO applications VALUES
(1,1,1,'Applied'),
(2,2,2,'Applied'),
(3,3,3,'Selected'),
(4,4,4,'Applied'),
(5,5,5,'Selected'),
(6,6,1,'Rejected'),
(7,7,2,'Selected'),
(8,8,3,'Applied'),
(9,9,4,'Selected'),
(10,10,5,'Rejected');

# Task 14
SELECT * FROM applications;

# MODULE 6 : APTITUDE TEST

# Task 15
CREATE TABLE aptitude_tests(
    test_id INT PRIMARY KEY,
    student_id INT,
    marks INT,
    FOREIGN KEY(student_id) REFERENCES students(student_id)
);

# Task 16
INSERT INTO aptitude_tests VALUES
(1,1,85),(2,2,78),(3,3,92),(4,4,70),(5,5,88),
(6,6,67),(7,7,95),(8,8,80),(9,9,86),(10,10,75);

# Task 17
SELECT * FROM aptitude_tests;

# MODULE 7 : INTERVIEW MANAGEMENT

# Task 18
CREATE TABLE interviews(
    interview_id INT PRIMARY KEY,
    student_id INT,
    company_id INT,
    round_name VARCHAR(50),
    result VARCHAR(20),
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(company_id) REFERENCES companies(company_id)
);

# Task 19
INSERT INTO interviews VALUES
(1,1,101,'Technical','Pass'),
(2,2,102,'HR','Pass'),
(3,3,103,'Technical','Pass'),
(4,4,104,'HR','Fail'),
(5,5,105,'Managerial','Pass');

# Task 20
SELECT * FROM interviews;

# MODULE 8 : PLACEMENT MANAGEMENT

# Task 21
CREATE TABLE placements(
    placement_id INT PRIMARY KEY,
    student_id INT,
    company_id INT,
    package_lpa DECIMAL(4,2),
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(company_id) REFERENCES companies(company_id)
);

# Task 22
INSERT INTO placements VALUES
(1,3,103,6.00),
(2,5,105,7.00),
(3,7,102,5.50),
(4,9,104,5.00);

# Task 23
SELECT * FROM placements;

# Task 24
SELECT s.student_name,d.dept_name
FROM students s
JOIN departments d ON s.dept_id=d.dept_id;

# Task 25
SELECT s.student_name,c.company_name
FROM students s
JOIN applications a ON s.student_id=a.student_id
JOIN jobs j ON a.job_id=j.job_id
JOIN companies c ON j.company_id=c.company_id;

# Task 26
SELECT * FROM students WHERE cgpa>8;

# Task 27
SELECT * FROM companies WHERE package_lpa>5;

# Task 28
SELECT DISTINCT s.student_name
FROM students s
JOIN interviews i ON s.student_id=i.student_id;

# Task 29
SELECT s.student_name
FROM students s
JOIN placements p ON s.student_id=p.student_id;

# Task 30
SELECT student_name
FROM students
WHERE student_id NOT IN
(SELECT student_id FROM placements);

# Task 31
SELECT COUNT(*) FROM students;

# Task 32
SELECT AVG(cgpa) FROM students;

# Task 33
SELECT MAX(cgpa) FROM students;

# Task 34
SELECT MIN(cgpa) FROM students;

# Task 35
SELECT dept_id,COUNT(*)
FROM students
GROUP BY dept_id;

# Task 36
SELECT company_id,COUNT(*)
FROM placements
GROUP BY company_id;

# Task 37
SELECT dept_id,COUNT(*)
FROM students
GROUP BY dept_id
HAVING COUNT(*)>2;

# Task 38
SELECT company_id,COUNT(*)
FROM placements
GROUP BY company_id
HAVING COUNT(*)>1;

# Task 39
SELECT dept_id,AVG(cgpa)
FROM students
GROUP BY dept_id
HAVING AVG(cgpa)>8;

# Task 40
SELECT s.student_name,d.dept_name
FROM students s
INNER JOIN departments d
ON s.dept_id=d.dept_id;

# Task 41
SELECT s.student_name,
       c.company_name
FROM students s
JOIN applications a
ON s.student_id = a.student_id
JOIN jobs j
ON a.job_id = j.job_id
JOIN companies c
ON j.company_id = c.company_id;

# Task 42
SELECT c.company_name,
       j.role_name
FROM companies c
LEFT JOIN jobs j
ON c.company_id = j.company_id;

# Task 43
SELECT s.student_name,
       a.status
FROM students s
LEFT JOIN applications a
ON s.student_id = a.student_id;

# Task 44
SELECT s.student_name
FROM students s
LEFT JOIN applications a
ON s.student_id = a.student_id
WHERE a.application_id IS NULL;

# Task 45
SELECT *
FROM students
WHERE cgpa =
(
    SELECT MAX(cgpa)
    FROM students
);

# Task 46
SELECT *
FROM students
WHERE cgpa >
(
    SELECT AVG(cgpa)
    FROM students
);

# Task 47
SELECT *
FROM companies
WHERE package_lpa =
(
    SELECT MAX(package_lpa)
    FROM companies
);

# Task 48
SELECT s.student_name
FROM students s
JOIN placements p
ON s.student_id = p.student_id
JOIN companies c
ON p.company_id = c.company_id
WHERE c.company_name = 'TCS';

# Task 49
SELECT student_name
FROM students
WHERE student_id IN
(
    SELECT student_id
    FROM applications
)
AND student_id NOT IN
(
    SELECT student_id
    FROM placements
);

# VIEW TASKS

# Task 50
CREATE VIEW selected_students AS
SELECT s.student_name,
       c.company_name,
       p.package_lpa
FROM placements p
JOIN students s
ON p.student_id = s.student_id
JOIN companies c
ON p.company_id = c.company_id;

# Task 51
SELECT * FROM selected_students;

# Task 52
CREATE VIEW cgpa_above_8 AS
SELECT *
FROM students
WHERE cgpa > 8;

# STORED PROCEDURE TASKS

DELIMITER //

# Task 53
CREATE PROCEDURE display_students()
BEGIN
    SELECT * FROM students;
END //

# Task 54
CREATE PROCEDURE students_by_department(IN deptid INT)
BEGIN
    SELECT *
    FROM students
    WHERE dept_id = deptid;
END //

# Task 55
CREATE PROCEDURE display_placed_students()
BEGIN
    SELECT s.student_name,
           c.company_name,
           p.package_lpa
    FROM placements p
    JOIN students s
    ON p.student_id = s.student_id
    JOIN companies c
    ON p.company_id = c.company_id;
END //

# Task 56
CREATE PROCEDURE insert_student(
    IN sname VARCHAR(100),
    IN semail VARCHAR(100),
    IN sphone VARCHAR(15),
    IN scgpa DECIMAL(3,2),
    IN deptid INT
)
BEGIN
    INSERT INTO students
    (student_name,email,phone,cgpa,dept_id)
    VALUES
    (sname,semail,sphone,scgpa,deptid);
END //

# Task 57
CREATE PROCEDURE update_student_cgpa(
    IN sid INT,
    IN new_cgpa DECIMAL(3,2)
)
BEGIN
    UPDATE students
    SET cgpa = new_cgpa
    WHERE student_id = sid;
END //

DELIMITER ;

# TRIGGER TASKS

# Task 58

DELIMITER //
CREATE TRIGGER trg_application_status
BEFORE INSERT ON applications
FOR EACH ROW
BEGIN
    SET NEW.status = 'Applied';
END //

DELIMITER ;
# Task 59
DELIMITER //
CREATE TRIGGER trg_check_cgpa
BEFORE INSERT ON students
FOR EACH ROW
BEGIN
    IF NEW.cgpa < 6 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student CGPA must be at least 6';
    END IF;
END //

DELIMITER ;

# Task 60
CREATE TABLE student_backup(
    student_id INT,
    student_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    cgpa DECIMAL(3,2),
    dept_id INT,
    deleted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //
CREATE TRIGGER trg_student_backup
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_backup
    (
        student_id,
        student_name,
        email,
        phone,
        cgpa,
        dept_id
    )
    VALUES
    (
        OLD.student_id,
        OLD.student_name,
        OLD.email,
        OLD.phone,
        OLD.cgpa,
        OLD.dept_id
    );
END //
DELIMITER ;
