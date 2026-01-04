create database ex3;
use ex3;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') NOT NULL
);
INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 1, 2500000.00, '2024-10-01', 'completed'),
(2, 2, 1200000.00, '2024-10-03', 'pending'),
(3, 3, 800000.00,  '2024-10-05', 'cancelled'),
(4, 4, 5600000.00, '2024-10-07', 'completed'),
(5, 1, 300000.00,  '2024-10-10', 'pending'),
(6, 6, 4200000.00, '2024-10-12', 'completed');
SELECT * FROM orders;
SELECT * FROM orders
WHERE status = 'completed';
SELECT * FROM orders
WHERE total_amount > 5000000;
SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 5;
SELECT * FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;