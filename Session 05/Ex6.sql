DROP DATABASE IF EXISTS ex6;
CREATE DATABASE ex6;
USE ex6;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL CHECK (stock > 0),
    status ENUM('active', 'inactive') NOT NULL,
    sold_quantity INT NOT NULL DEFAULT 0
);
INSERT INTO products (product_id, product_name, price, stock, status, sold_quantity) VALUES
(1,  'Tai nghe Sony WH-1000XM4', 2800000, 15, 'active', 120),
(2,  'Bàn phím cơ AKKO 3068',     1200000, 20, 'active', 85),
(3,  'Chuột Logitech G102',      650000,  30, 'active', 150),
(4,  'Ổ cứng SSD Samsung 500GB', 2300000, 10, 'active', 95),
(5,  'Webcam Logitech C920',     2900000, 8,  'active', 70),

(6,  'Loa Bluetooth JBL Go 3',   1100000, 25, 'active', 130),
(7,  'Tai nghe AirPods 2',       3200000, 12, 'inactive', 60),
(8,  'Bàn phím Logitech K380',   950000,  18, 'active', 90),
(9,  'Chuột không dây Xiaomi',   450000,  40, 'active', 160),
(10, 'Sạc dự phòng Anker',       1250000, 22, 'active', 110),

(11, 'Ổ cứng HDD WD 1TB',        1400000, 15, 'active', 75),
(12, 'Tai nghe JBL Tune 510BT',  1600000, 20, 'active', 98),
(13, 'Bàn phím cơ DareU EK87',   1350000, 17, 'active', 88),
(14, 'Chuột gaming Razer',       2100000, 10, 'active', 65),
(15, 'Loa Bluetooth Sony XB13',  1900000, 14, 'active', 80),

(16, 'Webcam Rapoo C260',        1050000, 16, 'active', 55),
(17, 'Tai nghe HyperX Cloud',    2990000, 9,  'active', 72),
(18, 'Bàn phím cơ E-Dra EK387',  1150000, 21, 'inactive', 40),
(19, 'Chuột Corsair Harpoon',    1800000, 13, 'active', 68),
(20, 'Loa Bluetooth Xiaomi',     1550000, 19, 'active', 92);
SELECT *FROM products
WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;
SELECT *FROM products
WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10, 10;