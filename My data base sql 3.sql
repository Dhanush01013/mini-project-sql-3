
CREATE DATABASE mydatabase;
USE mydatabase;


CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    grade VARCHAR(10)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    credits INT
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
desc enrollments;

INSERT INTO students (name, age, grade) VALUES
('Fathima', 18, 'A'),
('Arun', 20, 'B'),
('Meena', 19, 'A'),
('Rahul', 21, 'C');

INSERT INTO courses (course_name, credits) VALUES
('SQL Basics', 3),
('Python for Data Analysis', 4),
('Power BI Essentials', 2);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-10-01'),
(1, 2, '2025-10-05'),
(2, 1, '2025-10-02'),
(3, 3, '2025-10-07');
 
 select name from students;








