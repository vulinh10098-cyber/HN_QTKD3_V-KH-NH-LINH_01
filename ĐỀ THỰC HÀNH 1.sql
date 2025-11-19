# Phần I : Vẽ ERD gồm các thực thể với các thuộc tính chính và thuộc tính khóa ngoại, các quan hệ và liên kết giữa các thực thể 



## Phần II: Thiết kế cơ sở dữ liệu
-- sql
-- Tạo cơ sở dữ liệu
CREATE DATABASE online_course_management;
USE online_course_management;

-- Tạo bảng Student
CREATE DATABASE online_course_manage_student;
USE online_course_manage_student;  

-- Tạo bảng Student
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    student_full_name VARCHAR(150) NOT NULL,
    student_email VARCHAR(255) UNIQUE,
    student_phone VARCHAR(15) UNIQUE,
    student_dob DATE,
    gender ENUM('Nam', 'Nữ', 'Khác')  -- Thêm theo yêu cầu Phần II.2
);

-- Tạo bảng Course
CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(100),
    start_date DATE,
    end_date DATE,
    fee DECIMAL(10, 2)
);
-- Tạo bảng Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(10) NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    enroll_date DATE,
    enrollment_status ENUM('Confirmed', 'Cancelled', 'Pending'),
    slot_count INT NOT NULL DEFAULT 1,  -- Thêm theo yêu cầu Phần II.3
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Tạo bảng Payment
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    payment_method ENUM('Credit Card', 'Bank Transfer', 'Cash'),
    payment_amount DECIMAL(10, 2) CHECK (payment_amount > 0),  -- Thêm ràng buộc theo yêu cầu Phần II.4
    payment_date DATE,
    payment_status ENUM('Success', 'Failed', 'Pending'),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);

-- Thêm dữ liệu vào Student
INSERT INTO Student (student_id, student_full_name, student_email, student_phone, student_dob, gender) VALUES
('S0001', 'Le Hoang Nam', 'nam.le@example.com', '0901001001', '1995-01-01', 'Nam'),
('S0002', 'Nguyen Minh Chau', 'chau.nguyen@example.com', '0902002002', '1996-02-02', 'Nữ'),
('S0003', 'Pham Bao Anh', 'bao.pham@example.com', '0903003003', '1997-03-03', 'Nam'),
('S0004', 'Tran Kim Lien', 'lien.tran@example.com', '0904004004', '1998-04-04', 'Nữ'),
('S0005', 'Hoang Tien Dat', 'dat.hoang@example.com', '0905005005', '1999-05-05', 'Nam'),
('S0006', 'Vo Thi Mai', 'mai.vo@example.com', '0906006006', '2000-06-06', 'Nữ'),
('S0007', 'Doan Minh Tri', 'tri.doan@example.com', '0907007007', '2001-07-07', 'Nam'),
('S0008', 'Nguyen Thanh Ha', 'ha.nguyen@example.com', '0908008008', '2002-08-08', 'Nữ'),
('S0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0909009009', '2003-09-09', 'Nữ'),
('S0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0910001010', '2004-10-10', 'Nam');

-- Thêm dữ liệu vào Course
INSERT INTO Course (course_id, course_name, category, start_date, end_date, fee) VALUES
('C001', 'Web Development', 'Programming', '2025-07-01', '2025-08-01', 120.0),
('C002', 'Data Analysis', 'Data Science', '2025-07-10', '2025-08-15', 150.0),
('C003', 'Basic Photoshop', 'Design', '2025-07-05', '2025-07-30', 90.0),
('C004', 'Intro to Marketing', 'Marketing', '2025-07-12', '2025-08-20', 110.0);

-- Thêm dữ liệu vào Enrollment
INSERT INTO Enrollment (enrollment_id, student_id, course_id, enroll_date, enrollment_status, slot_count) VALUES
(1, 'S0001', 'C001', '2025-06-01', 'Confirmed', 1),
(2, 'S0002', 'C002', '2025-06-02', 'Pending', 2),
(3, 'S0003', 'C003', '2025-06-03', 'Cancelled', 3),
(4, 'S0004', 'C004', '2025-06-04', 'Confirmed', 1),
(5, 'S0005', 'C001', '2025-06-05', 'Pending', 2),
(6, 'S0006', 'C002', '2025-06-06', 'Cancelled', 3),
(7, 'S0007', 'C003', '2025-06-07', 'Confirmed', 1),
(8, 'S0008', 'C004', '2025-06-08', 'Pending', 2),
(9, 'S0009', 'C001', '2025-06-09', 'Cancelled', 3),
(10, 'S0010', 'C002', '2025-06-10', 'Confirmed', 1),
(11, 'S0001', 'C003', '2025-06-11', 'Pending', 2),
(12, 'S0002', 'C004', '2025-06-12', 'Cancelled', 3),
(13, 'S0003', 'C001', '2025-06-13', 'Confirmed', 1),
(14, 'S0004', 'C002', '2025-06-14', 'Pending', 2),
(15, 'S0005', 'C003', '2025-06-15', 'Cancelled', 3),
(16, 'S0006', 'C004', '2025-06-16', 'Confirmed', 1),
(17, 'S0007', 'C001', '2025-06-17', 'Pending', 2),
(18, 'S0008', 'C002', '2025-06-18', 'Cancelled', 3),
(19, 'S0009', 'C003', '2025-06-19', 'Confirmed', 1),
(20, 'S0010', 'C004', '2025-06-20', 'Pending', 2);

-- Thêm dữ liệu vào Payment (Lưu ý: payment_method 'E-wallet' đã được thêm vào enum)
INSERT INTO Payment (payment_id, enrollment_id, payment_method, payment_amount, payment_date, payment_status) VALUES
(1, 1, 'Credit Card', 120.0, '2025-06-01', 'Success'),
(2, 2, 'Bank Transfer', 150.0, '2025-06-02', 'Failed'),
(3, 3, 'E-wallet', 90.0, '2025-06-03', 'Pending'),
(4, 4, 'Credit Card', 110.0, '2025-06-04', 'Success'),
(5, 5, 'Cash', 120.0, '2025-06-05', 'Pending'),
(6, 6, 'E-wallet', 150.0, '2025-06-06', 'Success'),
(7, 7, 'Credit Card', 90.0, '2025-06-07', 'Failed'),
(8, 8, 'Bank Transfer', 110.0, '2025-06-08', 'Pending'),
(9, 9, 'Cash', 120.0, '2025-06-09', 'Success'),
(10, 10, 'Credit Card', 150.0, '2025-06-10', 'Pending');

-- Cập nhật trạng thái thanh toán
UPDATE Payment
SET payment_status = 'Success'
WHERE payment_amount > 0 AND payment_method = 'Credit Card' AND payment_date < CURRENT_DATE;

UPDATE Payment
SET payment_status = 'Pending'
WHERE payment_method = 'Bank Transfer' AND payment_amount < 100 AND payment_date < CURRENT_DATE;
DELETE FROM Payment
WHERE payment_status = 'Pending' AND payment_method = 'Cash';
-- Phần IV: Truy vấn dữ liệu

-- Lấy 5 học viên gồm mã, tên, email, ngày sinh, giới tính, sắp xếp theo tên tăng dần.

SELECT student_id, student_full_name, student_email, student_dob, gender
FROM Student
ORDER BY student_full_name ASC
LIMIT 5;

-- Lấy thông tin các khóa học gồm mã, tên, danh mục, sắp xếp theo học phí giảm dần

SELECT course_id, course_name, category
FROM Course
ORDER BY fee DESC;

--  Lấy thông tin các học viên gồm mã học viên, tên học viên, khoá học đã đăng ký và trạng thái Enrollment là "Cancelled"

SELECT s.student_id, s.student_full_name, e.course_id, e.enrollment_status
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
WHERE e.enrollment_status = 'Cancelled';

-- Lấy danh sách các khoá học gồm mã khoá học, mã học viên, khoá học đã đặt, và số lượng slot_count cho các khoá học có trạng thái "Confirmed", sắp xếp theo số lượng slot_count giảm dần


SELECT e.course_id, e.student_id, c.course_name, e.slot_count
FROM Enrollment e
JOIN Course c ON e.course_id = c.course_id
WHERE e.enrollment_status = 'Confirmed'
ORDER BY e.slot_count DESC;

-- Lấy danh sách các học viên gồm mã khoá học, tên học viên, khoá học đã đăng ký, và số lượng slot_count cho các học viên có số lượng slot_count trong khoảng từ 2 đến 3, sắp xếp theo tên học viên

SELECT e.course_id, s.student_full_name, c.course_name, e.slot_count
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id
WHERE e.slot_count BETWEEN 2 AND 3
ORDER BY s.student_full_name;

-- Lấy danh sách các học viên có ít nhất 2 slot và thanh toán ở trạng thái 'Pending'

SELECT DISTINCT s.student_id, s.student_full_name
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE e.slot_count >= 2 AND p.payment_status = 'Pending';

-- Lấy danh sách các học viên và số tiền đã thanh toán với trạng thái 'Success'

SELECT s.student_id, s.student_full_name, p.payment_amount
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status = 'Success';

-- Lấy danh sách 5 học viên đầu tiên có số lượng slot_count lớn hơn 1, sắp xếp theo số lượng slot_count giảm dần, gồm mã học viên, tên học viên, số lượng slot_count và trạng thái enrollment

SELECT s.student_id, s.student_full_name, e.slot_count, e.enrollment_status
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
WHERE e.slot_count > 1
ORDER BY e.slot_count DESC
LIMIT 5;

-- Lấy thông tin khoá học có số lượng đăng ký nhiều nhất

SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS enrollments
FROM Course c
JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrollments DESC
LIMIT 1;

-- Lấy danh sách các học viên có ngày sinh trước năm 2000 và đã thanh toán thành công
SELECT DISTINCT s.student_id, s.student_full_name
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE YEAR(s.student_dob) < 2000 AND p.payment_status = 'Success';