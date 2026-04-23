create database bt3;
use bt3;

-- 1. Tạo bảng Học viên
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- 2. Tạo bảng Giao dịch
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(100),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(id)
);

-- 3. Chèn dữ liệu mẫu
INSERT INTO Students (id, name, email) VALUES
(1, 'Nguyen Van A', 'ana@example.com'),  
(2, 'Le Thi B', 'beee@example.com'),      
(3, 'Tran Van C', 'ceee@example.com'),   
(4, 'Pham Diep', 'diep@example.com'),   
(5, 'Hoang D', 'hoang@example.com');      

INSERT INTO Payments (payment_id, student_id, course_name, payment_date) VALUES
(101, 1, 'JavaScript Basic', '2024-05-15'),
(102, 4, 'SQL Masterclass', '2024-02-10'),
(103, 3, 'HTML/CSS Beginner', '2023-12-20'),
(104, 1, 'React JS', '2024-08-20');

EXPLAIN SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 FROM Payments p 
    WHERE p.student_id = s.id 
    AND p.payment_date BETWEEN '2024-01-01' AND '2024-12-31'
);