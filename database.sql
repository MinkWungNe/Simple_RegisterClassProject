CREATE DATABASE IF NOT EXISTS school CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE school;

-- Tạo bảng 'records'
CREATE TABLE IF NOT EXISTS records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    stname VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    course VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    fee DOUBLE NOT NULL
);

-- Tạo bảng 'users'
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Thêm tài khoản admin mặc định với mật khẩu là 'admin123' đã băm bằng BCrypt
-- (mật khẩu băm: $2a$10$8K/T2fD1yP90P4gE6F4gEeQ6UqQ7m16XqL7fXWvYy5p7UuM1e/R6e)
INSERT INTO users (username, password) 
SELECT 'admin', '$2a$10$8K/T2fD1yP90P4gE6F4gEeQ6UqQ7m16XqL7fXWvYy5p7UuM1e/R6e'
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'admin');

-- Thêm dữ liệu mẫu
INSERT INTO records (stname, course, fee) VALUES ('Nguyen Van A', 'Java Programming', 5000000);
