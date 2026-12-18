create database college_db;
use college_db;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    course VARCHAR(30),
    marks INT,
    city VARCHAR(30),
    email VARCHAR(100) UNIQUE,
    admission_date DATE
);
INSERT INTO students VALUES
(1, 'Arun', 'Python', 85, 'Chennai', 'arun@gmail.com', '2023-06-10'),
(2, 'Priya', 'Data Science', 92, 'Bangalore', 'priya@gmail.com', '2023-07-15'),
(3, 'Kumar', 'Python', 65, 'Chennai', 'kumar@gmail.com', '2022-08-20'),
(4, 'Divya', 'SQL', 78, 'Mumbai', 'divya@gmail.com', '2023-06-25'),
(5, 'Ravi', 'Data Science', 55, 'Chennai', 'ravi@gmail.com', '2024-01-10'),
(6, 'Meena', 'SQL', 88, 'Bangalore', 'meena@gmail.com', '2022-09-12'),
(7, 'Sanjay', 'Python', 95, 'Mumbai', 'sanjay@gmail.com', '2024-02-18'),
(8, 'Kavya', 'Data Science', 72, 'Chennai', 'kavya@gmail.com', '2023-11-05');

SELECT * FROM students;
SELECT student_name AS Student_Name ,marks AS Student_Marks FROM students;
SELECT DISTINCT course FROM students;
SELECT * FROM students WHERE marks BETWEEN 60 AND 90;
SELECT * FROM students WHERE city = 'Chennai' AND marks > 70;
SELECT * FROM students WHERE student_name LIKE '%a'; 
SELECT * FROM students WHERE course IN ('Python', 'SQL');
SELECT * FROM students WHERE city NOT IN ('Chennai');
SELECT * FROM students ORDER BY marks DESC; 
SELECT COUNT(*) AS Total_Students FROM students;
SELECT AVG(marks) AS Average_Marks FROM students;
SELECT MAX(marks) AS Highest_Marks,MIN(marks) AS Lowest_Marks FROM students;
SELECT course, COUNT(*) AS Total_Students FROM students GROUP BY course;
SELECT course, AVG(marks) AS Average_Marks FROM students GROUP BY course HAVING AVG(marks) > 75;
SELECT UPPER(student_name) AS Uppercase_Name,LOWER(student_name) AS Lowercase_Name FROM students;
SELECT CONCAT(student_name, ' - ', course) AS Student_Details FROM students;
SELECT student_name, LEFT(student_name, 3) AS First_Three_Characters FROM students;
SELECT student_name,admission_date,DATE_ADD(admission_date, INTERVAL 30 DAY) AS New_Admission_Date FROM students;