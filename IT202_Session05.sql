CREATE DATABASE session05;
USE session05;

-- Bài 1
CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    status ENUM('active', 'inactive')
);

INSERT INTO Product (product_id, product_name, price, stock, status) VALUES
(1, 'Laptop Dell', 15000000, 10, 'active'),
(2, 'Chuột Logitech', 500000, 50, 'active'),
(3, 'Bàn phím cơ', 1200000, 20, 'inactive'),
(4, 'Màn hình LG', 3500000, 15, 'active'),
(5, 'Tai nghe Sony', 900000, 30, 'active'),
(6, 'Máy in Canon', 2500000, 12, 'active'),
(7, 'Ổ cứng SSD Samsung', 1800000, 25, 'active'),
(8, 'USB Kingston 32GB', 250000, 100, 'active'),
(9, 'Loa Bluetooth JBL', 2200000, 40, 'active'),
(10, 'Điện thoại iPhone', 20000000, 8, 'active'),
(11, 'Máy ảnh Nikon', 12000000, 5, 'inactive'),
(12, 'Ghế gaming DXRacer', 4500000, 10, 'active'),
(13, 'Router Wifi TP-Link', 950000, 60, 'active'),
(14, 'Máy chiếu Epson', 7000000, 7, 'active'),
(15, 'Smartwatch Garmin', 5500000, 20, 'active');


SELECT * FROM Product;
SELECT * FROM Product WHERE status = 'active';
SELECT * FROM Product WHERE price > 1000000;
SELECT * FROM Product WHERE status = 'active' ORDER BY price ASC;

-- Bài 2
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    city VARCHAR(255),
    status ENUM('active', 'inactive')
);

INSERT INTO Customers (customer_id, full_name, email, city, status) VALUES
(1, 'Nguyễn Văn A', 'a123@gmail.com', 'TPHCM', 'active'),
(2, 'Trần Thị B', 'b456@gmail.com', 'Hà Nội', 'active'),
(3, 'Đỗ Văn C', 'c789@gmail.com', 'TPHCM', 'inactive');

SELECT * FROM Customers;
SELECT * FROM Customers WHERE city = 'TPHCM';
SELECT * FROM Customers WHERE status = 'active' AND city = 'Hà Nội';
SELECT * FROM Customers ORDER BY full_name ASC;

-- Bài 3
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO Orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 1, 4500000, '2023-12-01', 'completed'),
(2, 2, 6000000, '2023-12-03', 'pending'),
(3, 1, 7500000, '2023-12-05', 'completed'),
(4, 3, 3000000, '2023-12-07', 'cancelled'),
(5, 2, 5200000, '2023-12-09', 'completed'),
(6, 1, 2000000, '2023-12-10', 'pending'),
(7, 3, 8000000, '2023-12-11', 'completed');

SELECT * FROM Orders WHERE status = 'completed';
SELECT * FROM Orders WHERE total_amount > 5000000;
SELECT * FROM Orders ORDER BY order_date DESC LIMIT 5;
SELECT * FROM Orders WHERE status = 'completed' ORDER BY total_amount DESC;


-- Bài 4
ALTER TABLE Product ADD sold_quantity INT;
UPDATE Product SET sold_quantity = 120 WHERE product_id = 1;
UPDATE Product SET sold_quantity = 300 WHERE product_id = 2;
UPDATE Product SET sold_quantity = 150 WHERE product_id = 3;
UPDATE Product SET sold_quantity = 200 WHERE product_id = 4;
UPDATE Product SET sold_quantity = 180 WHERE product_id = 5;
UPDATE Product SET sold_quantity = 90 WHERE product_id = 6;
UPDATE Product SET sold_quantity = 220 WHERE product_id = 7;
UPDATE Product SET sold_quantity = 500 WHERE product_id = 8;
UPDATE Product SET sold_quantity = 160 WHERE product_id = 9;
UPDATE Product SET sold_quantity = 75 WHERE product_id = 10;
UPDATE Product SET sold_quantity = 30 WHERE product_id = 11;
UPDATE Product SET sold_quantity = 140 WHERE product_id = 12;
UPDATE Product SET sold_quantity = 310 WHERE product_id = 13;
UPDATE Product SET sold_quantity = 60 WHERE product_id = 14;
UPDATE Product SET sold_quantity = 200 WHERE product_id = 15;

SELECT * FROM Product ORDER BY sold_quantity DESC LIMIT 10;
SELECT * FROM Product ORDER BY sold_quantity DESC LIMIT 5 OFFSET 10;
SELECT * FROM Product WHERE price < 2000000 ORDER BY sold_quantity DESC;


-- Bài 5:
SELECT * FROM Orders WHERE status IN ('pending', 'completed') ORDER BY order_date DESC LIMIT 5 OFFSET 0;
SELECT * FROM Orders WHERE status IN ('pending', 'completed') ORDER BY order_date DESC LIMIT 5 OFFSET 5;
SELECT * FROM Orders WHERE status IN ('pending', 'completed') ORDER BY order_date DESC LIMIT 5 OFFSET 10;


-- Bài 6:
SELECT *
FROM Product
WHERE status = 'active'
AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 0;

SELECT *
FROM Product
WHERE status = 'active'
AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC
LIMIT 10 OFFSET 10;
