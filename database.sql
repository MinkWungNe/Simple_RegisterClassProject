CREATE DATABASE IF NOT EXISTS school CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE school;

-- Xóa bảng cũ nếu đã tồn tại để làm sạch dữ liệu
DROP TABLE IF EXISTS records;
DROP TABLE IF EXISTS users;

-- Tạo bảng 'records'
CREATE TABLE records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    stname VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    course VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    fee DOUBLE NOT NULL
);

-- Tạo bảng 'users'
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Thêm tài khoản admin mặc định với mật khẩu là 'admin123' đã băm bằng BCrypt
-- (mật khẩu băm: $2a$10$G.xHkFg355TS/jUjOPlxOuLWQ820Nt6roZ49Uz4HE1CBDpBqFhC.q)
INSERT INTO users (username, password) VALUES ('admin', '$2a$10$G.xHkFg355TS/jUjOPlxOuLWQ820Nt6roZ49Uz4HE1CBDpBqFhC.q');

-- Thêm dữ liệu mẫu mới
INSERT INTO records (stname, course, fee) VALUES 
('Nguyen Van A', 'Java Programming', 5000000),
('Tran Thi B', 'Web Development', 6000000),
('Le Van C', 'Python for Data Science', 5500000),
('Pham Minh D', 'Database Management', 4500000),
('Hoang Thi E', 'Mobile App Development', 7000000);
