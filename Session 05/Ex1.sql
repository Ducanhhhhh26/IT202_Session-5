create database ex1;
use ex1;
create table products(
	product_id int primary key,
    product_name VARCHAR(255) not null,
    price DECIMAL(10,2) not null,
    stock INT not null check(stock > 0),
   status ENUM('active', 'inactive') NOT NULL
);
INSERT INTO products (product_id, product_name, price, stock, status) VALUES
(1, 'Laptop Dell Inspiron', 15000000, 10, 'active'),
(2, 'iPhone 13', 18000000, 8, 'active'),
(3, 'Tai nghe Bluetooth', 500000, 20, 'active'),
(4, 'Chuột không dây', 300000, 15, 'inactive'),
(5, 'Màn hình Samsung 24 inch', 3500000, 5, 'active'),
(6, 'Bàn phím cơ', 1200000, 12, 'inactive');
SELECT * 
FROM products;
SELECT * 
FROM products
WHERE status = 'active';
SELECT * 
FROM products
WHERE price > 1000000;
SELECT * 
FROM products
WHERE status = 'active'
ORDER BY price ASC;