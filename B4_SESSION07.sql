CREATE DATABASE B4;
USE B4;
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10, 2)
);


CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    course_id INT 
);

INSERT INTO Courses (id, title, price) VALUES
(1, 'Lập trình Java', 500000),
(2, 'Thiết kế đồ họa', 400000),
(3, 'Khóa học ế (Cần xả kho)', 600000);

-- Chèn danh sách đăng ký
INSERT INTO Enrollments (enrollment_id, course_id) VALUES
(101, 1),
(102, 2),
(103, NULL);
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id
);