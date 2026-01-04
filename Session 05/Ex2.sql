create database ex2;
use ex2;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    city VARCHAR(255),
    status ENUM('active', 'inactive') NOT NULL
);
INSERT INTO customers (customer_id, full_name, email, city, status) VALUES
(1, 'Nguyen Van An', 'an.nguyen@gmail.com', 'Ha Noi', 'active'),
(2, 'Tran Thi Binh', 'binh.tran@gmail.com', 'Hai Phong', 'active'),
(3, 'Le Minh Chau', 'chau.le@gmail.com', 'Da Nang', 'inactive'),
(4, 'Pham Quoc Dung', 'dung.pham@gmail.com', 'Ho Chi Minh', 'active'),
(5, 'Vo Thi Hoa', 'hoa.vo@gmail.com', 'Can Tho', 'inactive'),
(6, 'Do Thanh Long', 'long.do@gmail.com', 'Ha Noi', 'active');
SELECT * FROM customers;
SELECT * 
FROM customers
WHERE city = 'Ho Chi Minh';
SELECT * 
FROM customers
WHERE status = 'active' AND city = 'Ha Noi';
SELECT * 
FROM customers
ORDER BY full_name ASC;
