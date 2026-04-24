CREATE DATABASE student_system;
USE student_system;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(255),
    price DECIMAL(10, 2)
);

CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY,
    course_id INT NULL, 
    student_id INT,
    enroll_date DATE
);

INSERT INTO Courses (course_id, course_name, price) VALUES
(1, 'Lập trình SQL cơ bản', 500000),
(2, 'Kỹ thuật xử lý Big Data', 1200000),
(3, 'Khóa học bí ẩn (Chưa ai mua)', 900000);

INSERT INTO Enrollments (enroll_id, course_id, student_id, enroll_date) VALUES
(101, 1, 1, '2024-01-10'), 
(102, 2, 2, '2024-02-15'), 
(103, NULL, 3, '2024-03-01'); 

SELECT c.* FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.course_id
);
-- Nên dùng NOT EXIST vì NOT EXISTS chỉ cần tìm thấy 1 dòng là bỏ qua luôn, còn NOT IN phải gom toàn bộ danh sách rồi mới so sánh.
-- NOT EXISTS nhảy thẳng đến dữ liệu qua mục lục (Index Seek), còn NOT IN thường phải quét sạch cả bảng vào RAM.