-- Student Learning Analytics System
-- Developer: Rafi (Junior Database Developer)
-- University: ABC University


-- TASK 1: DATABASE STRUCTURE


-- Drop existing tables to avoid duplication during re-runs
DROP TABLE IF EXISTS performance;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS students;

-- 1. students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL
);

-- 2. attendance table
CREATE TABLE attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    total_classes INT NOT NULL,
    attended_classes INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- 3. performance table
CREATE TABLE performance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course VARCHAR(100) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- SAMPLE DATA INSERTION

INSERT INTO students (student_id, name, department) VALUES
(1, 'Ayesha Rahman', 'CSE'),
(2, 'Tanvir Ahmed', 'EEE'),
(3, 'Sadia Akter', 'CSE'),
(4, 'Rakib Hasan', 'BBA'),
(5, 'Mehedi Islam', 'CSE');

INSERT INTO attendance (student_id, total_classes, attended_classes) VALUES
(1, 40, 38),
(2, 40, 28),
(3, 40, 30),
(4, 40, 40),
(5, 40, 20);

INSERT INTO performance (student_id, course, score) VALUES
(1, 'Database Systems', 88.5),
(1, 'Algorithms', 91.0),
(2, 'Circuits', 67.5),
(2, 'Electronics', 72.0),
(3, 'Data Structures', 45.0),
(3, 'Programming', 49.0),
(4, 'Management', 79.5),
(4, 'Accounting', 81.0),
(5, 'AI Fundamentals', 40.0),
(5, 'Machine Learning', 42.5);


-- TASK 2: ASSIGNMENT QUERIES


-- Q1. Display all students' names, IDs, and departments.
SELECT student_id, name, department
FROM students;

-- Q2. Calculate the attendance percentage for each student.
SELECT 
    s.student_id, 
    s.name, 
    (a.attended_classes * 100.0 / a.total_classes) AS attendance_percentage
FROM students s
JOIN attendance a ON s.student_id = a.student_id;

-- Q3. Show the list of students whose attendance percentage is below 75%.
SELECT 
    s.student_id, s.name, 
    (a.attended_classes * 100.0 / a.total_classes) AS attendance_percentage
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE (a.attended_classes * 100.0 / a.total_classes) < 75;

-- Q4. Find the average score of each student.
SELECT 
    s.student_id, s.name, 
    AVG(p.score) AS average_score
FROM students s
JOIN performance p ON s.student_id = p.student_id
GROUP BY s.student_id, s.name;

-- Q5. Display the names and courses of students who scored less than 50 in any course.
SELECT 
    s.name, p.course, p.score
FROM students s
JOIN performance p ON s.student_id = p.student_id
WHERE p.score < 50;

-- Q6. List all students who have attended all classes (100% attendance).
SELECT 
    s.student_id, s.name
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE a.attended_classes = a.total_classes;

-- Q7. Find the top 3 students with the highest average scores across all courses.
SELECT 
    s.student_id, s.name, 
    AVG(p.score) AS average_score
FROM students s
JOIN performance p ON s.student_id = p.student_id
GROUP BY s.student_id, s.name
ORDER BY average_score DESC
LIMIT 3;

-- Q8. Display the names of students who are in the "CSE" department and have an average score above 80%.
SELECT 
    s.name, s.department, 
    AVG(p.score) AS average_score
FROM students s
JOIN performance p ON s.student_id = p.student_id
WHERE s.department = 'CSE'
GROUP BY s.student_id, s.name, s.department
HAVING AVG(p.score) > 80;

-- Q9. Show the courses in which no student scored more than 90%.
SELECT DISTINCT p.course
FROM performance p
GROUP BY p.course
HAVING MAX(p.score) <= 90;

-- Q10. Identify 'at-risk' students (attendance < 75% AND average score < 50%).
SELECT 
    s.student_id, s.name,
    (a.attended_classes * 100.0 / a.total_classes) AS attendance_percentage,
    AVG(p.score) AS average_score
FROM students s
JOIN attendance a ON s.student_id = a.student_id
JOIN performance p ON s.student_id = p.student_id
GROUP BY s.student_id, s.name, a.attended_classes, a.total_classes
HAVING (a.attended_classes * 100.0 / a.total_classes) < 75 
   AND AVG(p.score) < 50;
