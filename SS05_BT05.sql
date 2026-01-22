-- [ Xuất sắc ] Phân tích học tập và điểm số sinh viên

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    major VARCHAR(50)
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    credits INT
);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    score NUMERIC(5,2)
);

-- Insert dữ liệu mẫu vào bảng 
INSERT INTO students (name, major) VALUES
('Nguyễn Văn A', 'Computer Science'),
('Trần Thị B', 'Business Administration'),
('Lê Văn C', 'Mathematics'),
('Phạm Thị D', 'Physics');

INSERT INTO courses (name, credits) VALUES
('Introduction to Programming', 3),
('Database Systems', 4),
('Calculus I', 3),
('Physics Fundamentals', 4);

INSERT INTO enrollments (student_id, course_id, score) VALUES
(1, 1, 8.5),  
(1, 2, 9.0),  
(2, 2, 7.5),  
(2, 3, 8.0),  
(3, 3, 9.5),  
(3, 4, 7.0),  
(4, 4, 8.5);  

-- 1. ALIAS
SELECT s.name AS "Tên sinh viên", c.name AS "Môn học", e.score AS "Điểm"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- 2. Aggregate Functions
SELECT s.student_id, s.name AS "Tên sinh viên",
       AVG(e.score) AS "Điểm trung bình",
       MAX(e.score) AS "Điểm cao nhất",
       MIN(e.score) AS "Điểm thấp nhất"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name;

-- 3. GROUP BY / HAVING
SELECT s.major AS "Ngành học", AVG(e.score) AS "Điểm trung bình"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

-- 4. JOIN
SELECT s.name AS "Tên sinh viên", c.name AS "Môn học", c.credits AS "Số tín chỉ", e.score AS "Điểm"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- 5. Subquery
SELECT s.student_id, s.name AS "Tên sinh viên", AVG(e.score) AS "Điểm trung bình"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
HAVING AVG(e.score) > (SELECT AVG(score) FROM enrollments);

-- 6. UNION và INTERSECT
SELECT s.student_id, s.name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score >= 9
UNION
SELECT s.student_id, s.name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(e.course_id) >= 1;

SELECT s.student_id, s.name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score >= 9
INTERSECT
SELECT s.student_id, s.name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(e.course_id) >= 1;