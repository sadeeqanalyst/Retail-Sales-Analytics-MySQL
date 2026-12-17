CREATE DATABASE retail_sales_project;
use retail_sales_project;
select database();
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    gender VARCHAR(10),
    city VARCHAR(50),
    country VARCHAR(50),
    signup_date DATE
);
describe customers;
USE retail_sales_project;

INSERT INTO customers
(customer_id, customer_name, email, gender, city, country, signup_date)
VALUES
(1, 'Ali Khan', 'ali@gmail.com', 'Male', 'Peshawar', 'Pakistan', '2025-01-10'),
(2, 'Sara Ahmed', 'sara@gmail.com', 'Female', 'Islamabad', 'Pakistan', '2025-01-15'),
(3, 'Ahmed Shah', 'ahmed@gmail.com', 'Male', 'Lahore', 'Pakistan', '2025-02-01'),
(4, 'Ayesha Noor', 'ayesha@gmail.com', 'Female', 'Karachi', 'Pakistan', '2025-02-12'),
(5, 'Usman Ali', 'usman@gmail.com', 'Male', 'Peshawar', 'Pakistan', '2025-02-20'),
(6, 'Hina Malik', 'hina@gmail.com', 'Female', 'Islamabad', 'Pakistan', '2025-03-05'),
(7, 'Bilal Khan', 'bilal@gmail.com', 'Male', 'Quetta', 'Pakistan', '2025-03-11'),
(8, 'Fatima Zahra', 'fatima@gmail.com', 'Female', 'Lahore', 'Pakistan', '2025-03-18'),
(9, 'Hamza Ahmed', 'hamza@gmail.com', 'Male', 'Karachi', 'Pakistan', '2025-04-02'),
(10, 'Zainab Ali', 'zainab@gmail.com', 'Female', 'Peshawar', 'Pakistan', '2025-04-09'),
(11, 'Omar Farooq', 'omar@gmail.com', 'Male', 'Multan', 'Pakistan', '2025-04-15'),
(12, 'Mariam Khan', 'mariam@gmail.com', 'Female', 'Islamabad', 'Pakistan', '2025-05-01'),
(13, 'Danish Shah', 'danish@gmail.com', 'Male', 'Lahore', 'Pakistan', '2025-05-08'),
(14, 'Noor Fatima', 'noor@gmail.com', 'Female', 'Karachi', 'Pakistan', '2025-05-16'),
(15, 'Saad Ahmed', 'saad@gmail.com', 'Male', 'Peshawar', 'Pakistan', '2025-06-03'),
(16, 'Iqra Malik', 'iqra@gmail.com', 'Female', 'Quetta', 'Pakistan', '2025-06-12'),
(17, 'Fahad Ali', 'fahad@gmail.com', 'Male', 'Multan', 'Pakistan', '2025-06-20'),
(18, 'Kiran Noor', 'kiran@gmail.com', 'Female', 'Lahore', 'Pakistan', '2025-07-04'),
(19, 'Tariq Khan', 'tariq@gmail.com', 'Male', 'Islamabad', 'Pakistan', '2025-07-11'),
(20, 'Sana Ahmed', 'sana@gmail.com', 'Female', 'Karachi', 'Pakistan', '2025-07-19');

select * from customers;
select count(*) as total_customer
from customers;

USE retail_sales_project;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    brand VARCHAR(50),
    unit_price DECIMAL(10,2),
    cost_price DECIMAL(10,2),
    stock_quantity INT
);
USE retail_sales_project;

INSERT INTO products
(product_id, product_name, category, brand, unit_price, cost_price, stock_quantity)
VALUES
(101, 'Laptop', 'Electronics', 'HP', 150000, 125000, 20),
(102, 'Smartphone', 'Electronics', 'Samsung', 85000, 70000, 35),
(103, 'Wireless Mouse', 'Accessories', 'Logitech', 2500, 1500, 100),
(104, 'Keyboard', 'Accessories', 'Dell', 4500, 3000, 80),
(105, 'LED Monitor', 'Electronics', 'Samsung', 45000, 38000, 25),
(106, 'Headphones', 'Accessories', 'Sony', 8000, 5500, 60),
(107, 'Office Chair', 'Furniture', 'IKEA', 22000, 17000, 15),
(108, 'Office Desk', 'Furniture', 'IKEA', 35000, 28000, 12),
(109, 'Printer', 'Electronics', 'Canon', 32000, 26000, 18),
(110, 'USB Drive', 'Storage', 'SanDisk', 1800, 1000, 150),
(111, 'External SSD', 'Storage', 'Samsung', 18000, 14000, 40),
(112, 'Power Bank', 'Accessories', 'Anker', 6500, 4500, 55),
(113, 'Tablet', 'Electronics', 'Apple', 95000, 80000, 10),
(114, 'Smart Watch', 'Accessories', 'Apple', 28000, 22000, 22),
(115, 'Bookshelf', 'Furniture', 'IKEA', 18000, 14000, 9),
(116, 'Router', 'Networking', 'TP-Link', 7500, 5500, 30),
(117, 'Webcam', 'Accessories', 'Logitech', 5500, 3800, 45),
(118, 'Gaming Laptop', 'Electronics', 'Lenovo', 210000, 180000, 8),
(119, 'Hard Drive', 'Storage', 'Seagate', 12000, 9000, 28),
(120, 'Network Switch', 'Networking', 'TP-Link', 9500, 7000, 16);
select * from products;
select count(*) as total_products
from products;
USE retail_sales_project;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    shipping_city VARCHAR(50),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);
describe orders;

show create table orders;

USE retail_sales_project;

INSERT INTO orders
(order_id, customer_id, order_date, order_status, payment_method, shipping_city)
VALUES
(1001, 1, '2025-01-12', 'Delivered', 'Cash', 'Peshawar'),
(1002, 2, '2025-01-18', 'Delivered', 'Card', 'Islamabad'),
(1003, 3, '2025-02-05', 'Delivered', 'Online', 'Lahore'),
(1004, 4, '2025-02-15', 'Pending', 'Cash', 'Karachi'),
(1005, 5, '2025-02-22', 'Delivered', 'Card', 'Peshawar'),
(1006, 6, '2025-03-08', 'Delivered', 'Online', 'Islamabad'),
(1007, 7, '2025-03-14', 'Cancelled', 'Cash', 'Quetta'),
(1008, 8, '2025-03-20', 'Delivered', 'Card', 'Lahore'),
(1009, 9, '2025-04-04', 'Delivered', 'Online', 'Karachi'),
(1010, 10, '2025-04-12', 'Pending', 'Cash', 'Peshawar'),
(1011, 11, '2025-04-18', 'Delivered', 'Card', 'Multan'),
(1012, 12, '2025-05-04', 'Delivered', 'Online', 'Islamabad'),
(1013, 13, '2025-05-11', 'Delivered', 'Cash', 'Lahore'),
(1014, 14, '2025-05-19', 'Delivered', 'Card', 'Karachi'),
(1015, 15, '2025-06-06', 'Delivered', 'Online', 'Peshawar'),
(1016, 16, '2025-06-15', 'Pending', 'Cash', 'Quetta'),
(1017, 17, '2025-06-23', 'Delivered', 'Card', 'Multan'),
(1018, 18, '2025-07-07', 'Delivered', 'Online', 'Lahore'),
(1019, 19, '2025-07-14', 'Cancelled', 'Cash', 'Islamabad'),
(1020, 20, '2025-07-22', 'Delivered', 'Card', 'Karachi'),
(1021, 1, '2025-08-02', 'Delivered', 'Online', 'Peshawar'),
(1022, 2, '2025-08-10', 'Delivered', 'Cash', 'Islamabad'),
(1023, 3, '2025-08-18', 'Pending', 'Card', 'Lahore'),
(1024, 5, '2025-09-03', 'Delivered', 'Online', 'Peshawar'),
(1025, 8, '2025-09-12', 'Delivered', 'Cash', 'Lahore'),
(1026, 10, '2025-10-05', 'Delivered', 'Card', 'Peshawar'),
(1027, 12, '2025-10-14', 'Cancelled', 'Online', 'Islamabad'),
(1028, 15, '2025-11-02', 'Delivered', 'Cash', 'Peshawar'),
(1029, 18, '2025-11-15', 'Delivered', 'Card', 'Lahore'),
(1030, 20, '2025-12-01', 'Delivered', 'Online', 'Karachi');

select *from orders;

select count(*) as total_orders from orders;
USE retail_sales_project;

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
USE retail_sales_project;

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price, discount)
VALUES
(1,1001,101,1,150000,5000),
(2,1001,103,2,2500,0),
(3,1002,102,1,85000,2000),
(4,1002,106,2,8000,500),
(5,1003,105,2,45000,2000),
(6,1003,104,1,4500,0),
(7,1004,109,1,32000,1000),
(8,1004,110,3,1800,0),
(9,1005,107,2,22000,1000),
(10,1005,112,1,6500,0),
(11,1006,113,1,95000,3000),
(12,1006,114,1,28000,1000),
(13,1007,116,2,7500,0),
(14,1008,108,1,35000,1500),
(15,1008,115,2,18000,1000),
(16,1009,118,1,210000,10000),
(17,1009,117,2,5500,0),
(18,1010,103,3,2500,0),
(19,1011,119,2,12000,500),
(20,1011,111,1,18000,0),
(21,1012,102,2,85000,4000),
(22,1012,106,1,8000,0),
(23,1013,104,2,4500,0),
(24,1013,110,5,1800,200),
(25,1014,105,1,45000,1500),
(26,1014,112,2,6500,0),
(27,1015,101,1,150000,5000),
(28,1015,116,1,7500,0),
(29,1016,107,1,22000,500),
(30,1016,117,2,5500,0),
(31,1017,109,2,32000,2000),
(32,1017,119,1,12000,0),
(33,1018,113,1,95000,2500),
(34,1018,114,2,28000,1000),
(35,1019,115,1,18000,0),
(36,1020,118,1,210000,8000),
(37,1020,103,2,2500,0),
(38,1021,102,1,85000,2000),
(39,1021,104,2,4500,0),
(40,1022,108,1,35000,1000),
(41,1023,111,2,18000,500),
(42,1024,106,3,8000,500),
(43,1025,117,1,5500,0),
(44,1026,105,2,45000,2000),
(45,1027,110,4,1800,0),
(46,1028,101,1,150000,7000),
(47,1028,112,2,6500,0),
(48,1029,109,1,32000,1000),
(49,1030,113,1,95000,3000),
(50,1030,119,2,12000,500);
SELECT COUNT(*) AS total_order_items
FROM order_items;
select *
from order_items
order by order_id;

select count(distinct order_id) as total_order
from order_items;

USE retail_sales_project;

SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.city AS customer_city,
    o.shipping_city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    oi.discount,
    (oi.quantity * oi.unit_price) AS gross_sales,
    (oi.quantity * oi.unit_price - oi.discount) AS net_sales

FROM orders o

INNER JOIN customers c
    ON o.customer_id = c.customer_id

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

INNER JOIN products p
    ON oi.product_id = p.product_id

ORDER BY o.order_id, oi.order_item_id;

SELECT
    SUM(oi.quantity * oi.unit_price) AS gross_sales,

    SUM(oi.discount) AS total_discount,

    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS net_sales

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Delivered';

SELECT
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue,
    SUM(oi.discount) AS total_discount,
    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS net_revenue

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

INNER JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY p.category

ORDER BY net_revenue DESC;

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,

    SUM(oi.quantity * oi.unit_price) AS gross_sales,

    SUM(oi.discount) AS total_discount,

    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS net_revenue

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Delivered'

GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')

ORDER BY sales_month;

SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(oi.quantity) AS total_units_sold,

    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS net_revenue

FROM orders o

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

INNER JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Delivered'

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_units_sold DESC

LIMIT 5;

SELECT
    c.customer_id,
    c.customer_name,
    c.city,

    COUNT(DISTINCT o.order_id) AS total_orders,

    SUM(oi.quantity) AS total_items_purchased,

    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS total_spent

FROM customers c

INNER JOIN orders o
    ON c.customer_id = o.customer_id

INNER JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Delivered'

GROUP BY
    c.customer_id,
    c.customer_name,
    c.city

ORDER BY total_spent DESC;

SELECT
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,

    COUNT(DISTINCT o.customer_id) AS total_customers,

    SUM(oi.quantity) AS total_units_sold,

    SUM(oi.quantity * oi.unit_price) AS gross_sales,

    SUM(oi.discount) AS total_discount,

    SUM(
        oi.quantity * oi.unit_price - oi.discount
    ) AS net_revenue,

    ROUND(
        SUM(oi.quantity * oi.unit_price - oi.discount)
        / COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';



