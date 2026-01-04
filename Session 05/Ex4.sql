DROP DATABASE IF EXISTS ex4;
CREATE DATABASE ex4;
USE ex4;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL CHECK (stock > 0),
    status ENUM('active', 'inactive') NOT NULL,
    sold_quantity INT NOT NULL DEFAULT 0
);

INSERT INTO products (product_id, product_name, price, stock, status, sold_quantity) VALUES
(1, 'Laptop ASUS', 15000000, 10, 'active', 120),
(2, 'iPhone 12', 14000000, 8, 'active', 95),
(3, 'Tai nghe Sony', 1800000, 20, 'active', 60),
(4, 'Chuột Logitech', 450000, 30, 'inactive', 40),
(5, 'Bàn phím cơ AKKO', 1200000, 15, 'active', 75);

SELECT * 
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;

SELECT * 
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;

SELECT * 
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;
