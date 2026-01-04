create database ex5 ;
use ex5 ;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') NOT NULL
);
INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1,  1, 1200000.00, '2024-09-01', 'completed'),
(2,  2, 2500000.00, '2024-09-03', 'pending'),
(3,  3, 1800000.00, '2024-09-05', 'completed'),
(4,  4, 3200000.00, '2024-09-07', 'cancelled'),
(5,  1,  900000.00, '2024-09-09', 'completed'),
(6,  2, 4500000.00, '2024-09-11', 'pending'),
(7,  3, 1500000.00, '2024-09-13', 'completed'),
(8,  4, 6000000.00, '2024-09-15', 'completed'),
(9,  5,  700000.00, '2024-09-17', 'cancelled'),
(10, 6, 2100000.00, '2024-09-19', 'pending'),
(11, 1, 3800000.00, '2024-09-21', 'completed'),
(12, 2,  950000.00, '2024-09-23', 'completed'),
(13, 3, 5200000.00, '2024-09-25', 'pending'),
(14, 4, 1600000.00, '2024-09-27', 'completed'),
(15, 5, 2900000.00, '2024-09-29', 'cancelled');
SELECT *FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 0;
SELECT *FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;
SELECT *FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;

